package com.barnabas.absorb

import android.app.PictureInPictureParams
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.content.res.Configuration
import android.util.Rational
import android.hardware.display.DisplayManager
import android.media.AudioDeviceInfo
import android.media.AudioManager
import android.net.Uri
import android.provider.MediaStore
import androidx.documentfile.provider.DocumentFile
import java.io.File
import java.io.FileInputStream
import android.media.audiofx.Virtualizer
import android.os.Build
import android.os.Bundle
import android.os.Environment
import android.os.Handler
import android.os.Looper
import android.os.StatFs

import android.util.Log
import android.view.KeyEvent
import android.view.RoundedCorner
import android.view.Surface
import android.view.WindowManager
import com.ryanheise.audioservice.AudioService
import com.ryanheise.audioservice.AudioServiceActivity
import com.ryanheise.audioservice.AudioServicePlugin
import com.ryanheise.just_audio.EqController
import com.ryanheise.just_audio.GainController
import com.ryanheise.just_audio.MonoController
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel

class MainActivity : AudioServiceActivity() {
    private val TAG = "AbsorbEQ"
    private val CHANNEL = "com.absorb.equalizer"

    // Ebook reader: volume keys turn pages while watching is on. The keys are
    // consumed here so system volume doesn't change.
    private var volumeKeysChannel: MethodChannel? = null
    private var watchVolumeKeys = false

    // The band EQ, bass boost and loudness run inside the player's audio sink
    // (EqAudioProcessor, GainAudioProcessor), not as session effects, so they
    // survive the activity and work on phones whose effect stack is broken.
    // Only the virtualizer is still a session effect.
    private var virtualizer: Virtualizer? = null
    private var currentSessionId: Int = 0
    private var eqEnabled: Boolean = false
    private var eqLoudnessGainMb: Int = 0

    // Android brings a task back from a dead process by recreating its root
    // activity with the intent that first created it. When that was the
    // widget's play button, every later plain open (the widget cover, the
    // installer's Open button, Recents) replayed the play deep link and the
    // app started playing on its own. A real tap always creates the activity
    // fresh, so only a recreated one can be carrying a replay.
    override fun onCreate(savedInstanceState: Bundle?) {
        if (savedInstanceState != null &&
            intent?.action == HomeWidgetLaunchIntent.HOME_WIDGET_LAUNCH_ACTION) {
            Log.d(TAG, "Dropping replayed widget launch ${intent.data}")
            intent.action = Intent.ACTION_MAIN
            intent.data = null
        }
        super.onCreate(savedInstanceState)
    }

    override fun provideFlutterEngine(context: Context): FlutterEngine? {
        // Headless service starts (Android Auto binds, media buttons on a
        // dead process) boot the engine with no activity so the browse tree
        // works. Never attach the UI to such an engine unless it's actually
        // mid-playback - it has never rendered a frame and the launch sticks
        // on the splash screen. Tear it down and boot fresh instead.
        val cache = FlutterEngineCache.getInstance()
        val cached = cache.get(AudioServicePlugin.getFlutterEngineId())
        if (cached != null && AudioServicePlugin.wasEngineBornHeadless() &&
            !AudioService.isInstancePlaying()) {
            try {
                cache.remove(AudioServicePlugin.getFlutterEngineId())
                cached.destroy()
                Log.d(TAG, "Replaced idle headless-born engine with a fresh launch")
            } catch (e: Exception) {
                Log.e(TAG, "Headless engine teardown failed", e)
            }
        }
        return super.provideFlutterEngine(context)
    }

    // Which side of the screen the charger end of the phone is on, so the tabs
    // can stay at that end. Turning a phone from one side straight onto the
    // other changes nothing in its configuration, so the display is watched.
    private var turnChannel: MethodChannel? = null
    private var turnWatch: DisplayManager.DisplayListener? = null

    @Suppress("DEPRECATION")
    private fun chargerSide(): String? = when (windowManager.defaultDisplay.rotation) {
        Surface.ROTATION_90 -> "right"
        Surface.ROTATION_270 -> "left"
        else -> null
    }

    // The screen's corner radius in pixels, or 0 when the window doesn't
    // reach all four corners.
    private fun screenCorner(): Double {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return 0.0
        val insets = window?.decorView?.rootWindowInsets ?: windowManager.currentWindowMetrics.windowInsets
        val corners = listOf(
            RoundedCorner.POSITION_TOP_LEFT,
            RoundedCorner.POSITION_TOP_RIGHT,
            RoundedCorner.POSITION_BOTTOM_LEFT,
            RoundedCorner.POSITION_BOTTOM_RIGHT,
        ).map { insets.getRoundedCorner(it)?.radius ?: return 0.0 }
        return corners.minOrNull()?.toDouble() ?: 0.0
    }

    private fun watchTurns(flutterEngine: FlutterEngine) {
        val channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.barnabas.absorb/turn")
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "chargerSide" -> result.success(chargerSide())
                "screenCorner" -> result.success(screenCorner())
                else -> result.notImplemented()
            }
        }
        turnChannel = channel
        val displays = getSystemService(Context.DISPLAY_SERVICE) as DisplayManager
        turnWatch?.let { displays.unregisterDisplayListener(it) }
        var last = chargerSide()
        val watch = object : DisplayManager.DisplayListener {
            override fun onDisplayAdded(displayId: Int) {}
            override fun onDisplayRemoved(displayId: Int) {}
            override fun onDisplayChanged(displayId: Int) {
                val side = chargerSide()
                if (side == last) return
                last = side
                turnChannel?.invokeMethod("turned", side)
            }
        }
        turnWatch = watch
        displays.registerDisplayListener(watch, Handler(Looper.getMainLooper()))
        // The engine can outlive the activity, with the last one's answer.
        channel.invokeMethod("turned", last)
    }

    // TV picture-in-picture: Home while a book plays shrinks the app into
    // the corner window showing the cover. Never on phones.
    private var autoPip = false
    private var pipChannel: MethodChannel? = null

    private fun canPip(): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.O &&
            packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK) &&
            packageManager.hasSystemFeature(PackageManager.FEATURE_PICTURE_IN_PICTURE)

    private fun enterPip(): Boolean {
        if (!canPip() || Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            enterPictureInPictureMode(PictureInPictureParams.Builder().setAspectRatio(Rational(1, 1)).build())
        } catch (e: Exception) {
            Log.w("Absorb", "picture-in-picture refused: ${e.message}")
            false
        }
    }

    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (autoPip) enterPip()
    }

    override fun onPictureInPictureModeChanged(isInPictureInPictureMode: Boolean, newConfig: Configuration) {
        super.onPictureInPictureModeChanged(isInPictureInPictureMode, newConfig)
        pipChannel?.invokeMethod("pipChanged", isInPictureInPictureMode)
    }

    // Some TVs only start their keyboard service for a view that says it is a
    // text editor, which the Flutter view never does. Without the service a
    // phone used as the remote is never told there is a text box. This view
    // takes the focus while our own keyboard is up, says it is one, and hands
    // everything else through to the Flutter view.
    private class TextBoxStandIn(context: Context, private val flutter: android.view.View) :
        android.view.View(context) {
        init {
            isFocusable = true
            isFocusableInTouchMode = true
        }

        override fun onCheckIsTextEditor() = true

        override fun onCreateInputConnection(outAttrs: android.view.inputmethod.EditorInfo) =
            flutter.onCreateInputConnection(outAttrs)

        override fun checkInputConnectionProxy(view: android.view.View?) = view === flutter

        override fun dispatchKeyEvent(event: android.view.KeyEvent) =
            flutter.dispatchKeyEvent(event) || event.keyCode in arrows

        override fun focusSearch(direction: Int): android.view.View = this

        private companion object {
            val arrows = setOf(
                android.view.KeyEvent.KEYCODE_DPAD_UP, android.view.KeyEvent.KEYCODE_DPAD_DOWN,
                android.view.KeyEvent.KEYCODE_DPAD_LEFT, android.view.KeyEvent.KEYCODE_DPAD_RIGHT)
        }
    }

    private var textBoxStandIn: TextBoxStandIn? = null

    private fun holdTextBox(hold: Boolean) {
        val flutter = findViewById<android.view.View>(FLUTTER_VIEW_ID) ?: return
        val had = textBoxStandIn
        if (hold) {
            if (had != null) {
                had.requestFocus()
                return
            }
            val view = TextBoxStandIn(this, flutter)
            textBoxStandIn = view
            addContentView(view, android.view.ViewGroup.LayoutParams(1, 1))
            view.requestFocus()
        } else if (had != null) {
            textBoxStandIn = null
            flutter.requestFocus()
            (had.parent as? android.view.ViewGroup)?.removeView(had)
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        watchTurns(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.barnabas.absorb/tv_keyboard")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "holdTextBox" -> {
                        holdTextBox(call.arguments == true)
                        result.success(null)
                    }
                    else -> result.notImplemented()
                }
            }

        pipChannel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.barnabas.absorb/tv_pip").also {
            it.setMethodCallHandler { call, result ->
                when (call.method) {
                    "setAutoPip" -> {
                        autoPip = call.arguments == true && canPip()
                        result.success(autoPip)
                    }
                    "enter" -> result.success(enterPip())
                    else -> result.notImplemented()
                }
            }
        }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.barnabas.absorb/app_icon")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "get" -> result.success(AppIcons.current(this))
                    "enableShortcuts" -> {
                        AppIcons.enableShortcuts(this, call.argument<List<String>>("ids") ?: emptyList())
                        result.success(true)
                    }
                    "set" -> {
                        val id = call.argument<String>("icon") ?: "classic"
                        if (AppIcons.set(this, id)) result.success(id)
                        else result.error("ICON", "Could not switch to $id", null)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "moveToBackground" -> {
                        moveTaskToBack(true)
                        result.success(true)
                    }

                    "isBluetoothAudioConnected" -> {
                        result.success(isBluetoothAudioConnected())
                    }
                    // 0 normal, 1 ringing, 2 in a call, 3 in a VoIP call.
                    "audioMode" -> {
                        val am = getSystemService(Context.AUDIO_SERVICE) as AudioManager
                        result.success(am.mode)
                    }
                    "init" -> handleInit(result)
                    "attachSession" -> {
                        val sessionId = call.argument<Int>("sessionId") ?: 0
                        handleAttachSession(sessionId, result)
                    }
                    "setEnabled" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        handleSetEnabled(enabled, result)
                    }
                    "setBand" -> {
                        val band = call.argument<Int>("band") ?: 0
                        val level = call.argument<Int>("level") ?: 0
                        handleSetBand(band, level, result)
                    }
                    "setBassBoost" -> {
                        val strength = call.argument<Int>("strength") ?: 0
                        handleSetBassBoost(strength, result)
                    }
                    "setVirtualizer" -> {
                        val strength = call.argument<Int>("strength") ?: 0
                        handleSetVirtualizer(strength, result)
                    }
                    "setLoudness" -> {
                        val gain = call.argument<Int>("gain") ?: 0
                        handleSetLoudness(gain, result)
                    }
                    "setMono" -> {
                        val enabled = call.argument<Boolean>("enabled") ?: false
                        MonoController.setMonoEnabled(enabled)
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
        Log.d(TAG, "EQ method channel registered")

        // Auto scroll in the ebook reader keeps the screen on for as long as it
        // runs; the reader releases it when the scroll stops or it closes.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.absorb.screen_wake")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "set" -> {
                        val on = call.argument<Boolean>("on") ?: false
                        if (on) {
                            window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        } else {
                            window.clearFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
                        }
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.absorb.update")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getBaseBuildNumber" ->
                        result.success(BuildConfig.ABSORB_BASE_VERSION_CODE)
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.absorb.storage")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "getDeviceStorage" -> {
                        try {
                            val stat = StatFs(Environment.getDataDirectory().path)
                            result.success(mapOf(
                                "totalBytes" to stat.totalBytes,
                                "availableBytes" to stat.availableBytes
                            ))
                        } catch (e: Exception) {
                            result.error("STORAGE_ERROR", e.message, null)
                        }
                    }
                    "moveBookToSaf" -> handleMoveBookToSaf(call, result)
                    "contentLength" -> handleContentLength(call, result)
                    "readContent" -> handleReadContent(call, result)
                    else -> result.notImplemented()
                }
            }

        // The phone's time zone, and how far another one (the zone BookOrbit
        // counts days in) is from UTC right now, so the Stats screen can say
        // when the two split days differently.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.absorb.time_zone")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "compare" -> {
                        val now = System.currentTimeMillis()
                        val here = java.util.TimeZone.getDefault()
                        val otherId = call.argument<String>("other")
                        // getTimeZone falls back to GMT for a name it doesn't know.
                        val other = otherId
                            ?.takeIf { java.util.TimeZone.getAvailableIDs().contains(it) }
                            ?.let { java.util.TimeZone.getTimeZone(it) }
                        result.success(mapOf(
                            "id" to here.id,
                            "offsetSeconds" to here.getOffset(now) / 1000,
                            "otherOffsetSeconds" to other?.getOffset(now)?.div(1000),
                        ))
                    }
                    else -> result.notImplemented()
                }
            }

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.absorb.clip")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "exportClip" -> handleExportClip(call, result)
                    else -> result.notImplemented()
                }
            }

        // On-device bookmark transcription: decode a window of a downloaded
        // audio file into 16kHz mono WAV for Whisper. Heavy work runs on a
        // worker thread; the result is posted back on the main thread.
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "com.barnabas.absorb/transcription")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "extractWav" -> {
                        val sourcePath = call.argument<String>("sourcePath")
                        val outPath = call.argument<String>("outPath")
                        val startSeconds = call.argument<Double>("startSeconds") ?: 0.0
                        val durationSeconds = call.argument<Double>("durationSeconds") ?: 0.0
                        val headers = call.argument<Map<String, String>>("headers") ?: emptyMap()
                        if (sourcePath == null || outPath == null) {
                            result.error("ARGS", "sourcePath and outPath are required", null)
                        } else {
                            Thread {
                                val problem = try {
                                    AudioWindowExtractor.extractWav(applicationContext, sourcePath, startSeconds, durationSeconds, outPath, headers)
                                } catch (e: Exception) {
                                    Log.e(TAG, "extractWav crashed: ${e.message}")
                                    e.javaClass.simpleName
                                }
                                Handler(Looper.getMainLooper()).post {
                                    if (problem == null) result.success(true) else result.error("EXTRACT", problem, null)
                                }
                            }.start()
                        }
                    }
                    else -> result.notImplemented()
                }
            }

        volumeKeysChannel = MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger, "com.absorb.volume_keys")
        volumeKeysChannel?.setMethodCallHandler { call, result ->
            when (call.method) {
                "watch" -> { watchVolumeKeys = true; result.success(true) }
                "clearWatch" -> { watchVolumeKeys = false; result.success(true) }
                else -> result.notImplemented()
            }
        }

        // GMS-backed channels (cast foreground service, wear bridges).
        // Resolves to the real impl in github/playstore, no-op in fdroid.
        PlatformIntegration.registerChannels(this, flutterEngine)
    }

    override fun onKeyDown(keyCode: Int, event: KeyEvent?): Boolean {
        if (watchVolumeKeys) {
            when (keyCode) {
                KeyEvent.KEYCODE_VOLUME_UP -> {
                    volumeKeysChannel?.invokeMethod("volumePressed", "up")
                    return true
                }
                KeyEvent.KEYCODE_VOLUME_DOWN -> {
                    volumeKeysChannel?.invokeMethod("volumePressed", "down")
                    return true
                }
            }
        }
        return super.onKeyDown(keyCode, event)
    }

    // Consume the matching key-up too so the system doesn't act on it.
    override fun onKeyUp(keyCode: Int, event: KeyEvent?): Boolean {
        if (watchVolumeKeys &&
            (keyCode == KeyEvent.KEYCODE_VOLUME_UP || keyCode == KeyEvent.KEYCODE_VOLUME_DOWN)) {
            return true
        }
        return super.onKeyUp(keyCode, event)
    }

    // Physical page-turn keys - e-ink devices like the Boox Palma map their
    // side button to these. They must be grabbed BEFORE the view tree: a
    // focused WebView treats PAGE_UP/DOWN as scroll keys and shifts the
    // paginated book vertically instead of letting the app turn the page.
    // The Dart side decides what they do (page turn in the reader, play/pause
    // toggle otherwise).
    override fun dispatchKeyEvent(event: KeyEvent): Boolean {
        if (event.keyCode == KeyEvent.KEYCODE_PAGE_UP ||
            event.keyCode == KeyEvent.KEYCODE_PAGE_DOWN) {
            if (event.action == KeyEvent.ACTION_DOWN) {
                volumeKeysChannel?.invokeMethod(
                    "pagePressed",
                    if (event.keyCode == KeyEvent.KEYCODE_PAGE_UP) "up" else "down")
            }
            return true
        }
        // On a TV a game controller's A is OK and B is Back, so it works on
        // every screen the remote does (a Shield is often run by its controller).
        val asRemote = when (event.keyCode) {
            KeyEvent.KEYCODE_BUTTON_A -> KeyEvent.KEYCODE_DPAD_CENTER
            KeyEvent.KEYCODE_BUTTON_B -> KeyEvent.KEYCODE_BACK
            else -> null
        }
        if (asRemote != null && packageManager.hasSystemFeature(PackageManager.FEATURE_LEANBACK)) {
            return super.dispatchKeyEvent(KeyEvent(
                event.downTime, event.eventTime, event.action, asRemote, event.repeatCount,
                event.metaState, event.deviceId, event.scanCode, event.flags, event.source))
        }
        return super.dispatchKeyEvent(event)
    }

    // Move downloaded temp files into the user's SAF folder, creating the nested
    // [subfolder] (e.g. "Author/Title") under the granted tree via the DocumentFile
    // chain so files nest correctly and stay readable through the original grant.
    // The byte copy runs off the main thread.
    // A book in a download folder the user picked is reached by a content
    // address, not a file path. Casting it from this phone means handing its
    // bytes out a piece at a time, which these two read.
    private fun handleContentLength(call: MethodCall, result: MethodChannel.Result) {
        val uri = call.argument<String>("uri")
        if (uri == null) {
            result.error("CONTENT_ARGS", "Missing uri", null)
            return
        }
        Thread {
            try {
                val length = contentResolver.openFileDescriptor(Uri.parse(uri), "r")?.use { it.statSize } ?: -1L
                Handler(Looper.getMainLooper()).post { result.success(length) }
            } catch (e: Exception) {
                Handler(Looper.getMainLooper()).post { result.error("CONTENT_READ", e.message, null) }
            }
        }.start()
    }

    private fun handleReadContent(call: MethodCall, result: MethodChannel.Result) {
        val uri = call.argument<String>("uri")
        val offset = (call.argument<Number>("offset") ?: 0).toLong()
        val length = (call.argument<Number>("length") ?: 0).toInt()
        if (uri == null || offset < 0 || length <= 0 || length > 4 * 1024 * 1024) {
            result.error("CONTENT_ARGS", "Invalid arguments", null)
            return
        }
        Thread {
            try {
                val bytes = contentResolver.openFileDescriptor(Uri.parse(uri), "r")?.use { pfd ->
                    FileInputStream(pfd.fileDescriptor).use { input ->
                        input.channel.position(offset)
                        val buffer = ByteArray(length)
                        var filled = 0
                        while (filled < length) {
                            val n = input.read(buffer, filled, length - filled)
                            if (n < 0) break
                            filled += n
                        }
                        if (filled == length) buffer else buffer.copyOf(filled)
                    }
                } ?: ByteArray(0)
                Handler(Looper.getMainLooper()).post { result.success(bytes) }
            } catch (e: Exception) {
                Handler(Looper.getMainLooper()).post { result.error("CONTENT_READ", e.message, null) }
            }
        }.start()
    }

    private fun handleMoveBookToSaf(call: MethodCall, result: MethodChannel.Result) {
        val treeUri = call.argument<String>("treeUri")
        val subfolder = call.argument<String>("subfolder") ?: ""
        val filenames = call.argument<List<String>>("filenames")
        val tempPaths = call.argument<List<String>>("tempPaths")
        if (treeUri == null || filenames == null || tempPaths == null || filenames.size != tempPaths.size) {
            result.error("SAF_ARGS", "Invalid arguments", null)
            return
        }
        Thread {
            try {
                val tree = DocumentFile.fromTreeUri(applicationContext, Uri.parse(treeUri))
                    ?: throw IllegalStateException("Download folder not accessible")
                var dir: DocumentFile = tree
                for (segment in subfolder.split('/').filter { it.isNotBlank() }) {
                    val existing = dir.findFile(segment)
                    dir = if (existing != null && existing.isDirectory) existing
                        else (dir.createDirectory(segment)
                            ?: throw IllegalStateException("Could not create folder: $segment"))
                }
                val fileUris = ArrayList<String>(filenames.size)
                val temps = ArrayList<File>(filenames.size)
                for (i in filenames.indices) {
                    val name = filenames[i]
                    val temp = File(tempPaths[i])
                    if (!temp.exists()) throw IllegalStateException("Missing downloaded file: ${tempPaths[i]}")
                    // Replace any existing file of the same name (e.g. re-download).
                    dir.findFile(name)?.delete()
                    // octet-stream so SAF keeps the exact filename + extension (a
                    // real audio MIME makes the provider rewrite e.g. .m4b to .m4a).
                    // ExoPlayer detects the format from the file content anyway.
                    val doc = dir.createFile("application/octet-stream", name)
                        ?: throw IllegalStateException("Could not create file: $name")
                    contentResolver.openOutputStream(doc.uri)?.use { output ->
                        FileInputStream(temp).use { input -> input.copyTo(output, 64 * 1024) }
                    } ?: throw IllegalStateException("Could not write: $name")
                    temps.add(temp)
                    fileUris.add(doc.uri.toString())
                }
                // Only remove the internal copies once every file moved, so a
                // mid-way failure leaves the internal download intact to fall back on.
                temps.forEach { it.delete() }
                val dirUri = dir.uri.toString()
                runOnUiThread { result.success(mapOf("dirUri" to dirUri, "fileUris" to fileUris)) }
            } catch (e: Exception) {
                Log.e(TAG, "moveBookToSaf failed: ${e.message}", e)
                runOnUiThread { result.error("SAF_MOVE_ERROR", e.message, null) }
            }
        }.start()
    }

    // Extract a short audio window starting at a bookmark and write it as an
    // AAC .m4a clip (bookmark clip export). Runs off the main thread.
    private fun handleExportClip(call: MethodCall, result: MethodChannel.Result) {
        val source = call.argument<String>("source")
        val isLocal = call.argument<Boolean>("isLocal") ?: true
        val headers = call.argument<Map<String, String>>("headers")
        val startSeconds = call.argument<Double>("startSeconds") ?: 0.0
        val durationSeconds = call.argument<Double>("durationSeconds") ?: 60.0
        val outPath = call.argument<String>("outPath")
        if (source == null || outPath == null) {
            result.error("CLIP_ARGS", "Missing source or outPath", null)
            return
        }
        Thread {
            val ok = AudioClipExporter.exportM4a(
                applicationContext, source, isLocal, headers, startSeconds, durationSeconds, outPath)
            runOnUiThread {
                if (ok) result.success(true)
                else result.error("CLIP_FAILED", "Could not export clip", null)
            }
        }.start()
    }

    private fun handleInit(result: MethodChannel.Result) {
        // The bands live in the player's audio sink and are the same on every
        // phone, so there is nothing to probe.
        result.success(mapOf(
            "bands" to EqController.BANDS,
            "frequencies" to EqController.BAND_HZ.toList(),
            "minLevel" to -15.0,
            "maxLevel" to 15.0
        ))
    }

    private fun handleAttachSession(sessionId: Int, result: MethodChannel.Result) {
        try {
            Log.d(TAG, "attachSession: $sessionId (previous: $currentSessionId, haveVirtualizer=${virtualizer != null})")
            // ExoPlayer reuses one audio session id across books. Re-attaching to
            // the SAME live session must reuse the effect already bound to it:
            // building a second Virtualizer on that session without releasing
            // the old one leaks native effects every book switch. Only tear down
            // and rebuild when the session actually changed. Dart re-pushes the
            // effect values right after this call in either case.
            if (sessionId != 0 && sessionId == currentSessionId && virtualizer != null) {
                result.success(true)
                return
            }
            releaseEffects()
            currentSessionId = sessionId

            if (sessionId == 0) {
                result.success(true)
                return
            }

            virtualizer = try {
                Virtualizer(0, sessionId).apply { enabled = false }
            } catch (e: Exception) {
                Log.w(TAG, "Virtualizer not supported: ${e.message}"); null
            }
            Log.d(TAG, "Effects attached to session $sessionId: eqEnabled=$eqEnabled loudnessGainMb=$eqLoudnessGainMb")
            result.success(true)
        } catch (e: Exception) {
            Log.e(TAG, "attachSession failed: ${e.message}")
            result.error("EQ_ATTACH_ERROR", e.message, null)
        }
    }

    private fun handleSetEnabled(enabled: Boolean, result: MethodChannel.Result) {
        try {
            // Master switch gates only the band EQ. Bass / virtualizer /
            // loudness are independent and track their own values, so they
            // keep working with the equalizer off.
            eqEnabled = enabled
            EqController.setEnabled(enabled)
            result.success(true)
        } catch (e: Exception) {
            result.error("EQ_ERROR", e.message, null)
        }
    }

    private fun handleSetBand(band: Int, level: Int, result: MethodChannel.Result) {
        try {
            EqController.setBandMb(band, level)
            result.success(true)
        } catch (e: Exception) {
            result.error("EQ_ERROR", e.message, null)
        }
    }

    private fun handleSetBassBoost(strength: Int, result: MethodChannel.Result) {
        try {
            EqController.setBassStrength(strength)
            result.success(true)
        } catch (e: Exception) {
            result.error("EQ_ERROR", e.message, null)
        }
    }

    private fun handleSetVirtualizer(strength: Int, result: MethodChannel.Result) {
        try {
            val s = strength.toShort().coerceIn(0, 1000)
            virtualizer?.setStrength(s)
            virtualizer?.enabled = s > 0
            result.success(true)
        } catch (e: Exception) {
            result.error("EQ_ERROR", e.message, null)
        }
    }

    private fun handleSetLoudness(gain: Int, result: MethodChannel.Result) {
        try {
            eqLoudnessGainMb = gain
            GainController.setGainMb(gain)
            result.success(true)
        } catch (e: Exception) {
            result.error("EQ_ERROR", e.message, null)
        }
    }

    private fun releaseEffects() {
        try { virtualizer?.release() } catch (_: Exception) {}
        virtualizer = null
    }

    private fun isBluetoothAudioConnected(): Boolean {
        val am = getSystemService(Context.AUDIO_SERVICE) as AudioManager
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            val devices = am.getDevices(AudioManager.GET_DEVICES_OUTPUTS)
            return devices.any {
                it.type == AudioDeviceInfo.TYPE_BLUETOOTH_A2DP ||
                it.type == AudioDeviceInfo.TYPE_BLUETOOTH_SCO
            }
        }
        @Suppress("DEPRECATION")
        return am.isBluetoothA2dpOn || am.isBluetoothScoOn
    }

    // Discard media search intents from Google Assistant / Android Auto so the
    // voice query text doesn't leak into the app's search field.
    override fun onNewIntent(intent: Intent) {
        val action = intent.action
        if (action == MediaStore.INTENT_ACTION_MEDIA_PLAY_FROM_SEARCH ||
            action == Intent.ACTION_SEARCH ||
            action == "android.media.action.MEDIA_PLAY_FROM_SEARCH") {
            Log.d(TAG, "Discarding search intent: $action")
            return
        }
        // FlutterActivity never adopts a new intent, so the widget's "launched
        // from" query kept answering with whatever intent created the activity.
        // On a task restored from a dead process that lost a fresh play-button
        // tap and replayed an old one. Keep the latest so the query sees the
        // tap that actually opened the app this time.
        setIntent(intent)
        super.onNewIntent(intent)
    }

    override fun onDestroy() {
        turnWatch?.let { (getSystemService(Context.DISPLAY_SERVICE) as DisplayManager).unregisterDisplayListener(it) }
        turnWatch = null
        turnChannel = null
        releaseEffects()
        super.onDestroy()
    }

}
