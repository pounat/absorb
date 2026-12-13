package com.barnabas.absorb

import android.content.Context
import android.net.Uri
import android.os.Handler
import android.os.Looper
import android.util.Log
import com.google.android.gms.wearable.DataMapItem
import com.google.android.gms.wearable.PutDataMapRequest
import com.google.android.gms.wearable.Wearable
import com.ryanheise.audioservice.AudioServicePlugin
import io.flutter.embedding.engine.FlutterEngineCache
import io.flutter.plugin.common.BinaryMessenger
import io.flutter.plugin.common.MethodChannel
import kotlinx.coroutines.CoroutineScope
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.SupervisorJob
import kotlinx.coroutines.launch
import kotlinx.coroutines.tasks.await
import org.json.JSONArray
import org.json.JSONObject

/**
 * Pushes the current ABS playback snapshot to the paired Wear OS app
 * (AbsorbWear) so the watch can render "Now Playing" without making any
 * direct calls to the server.
 *
 * Keep the field set in sync with `com.barnabas.absorb.wear.player.PlayerState`
 * on the watch side. Bump the path version (`v1` → `v2`) when the shape
 * changes — DataItems are persistent and stale watches will still see the
 * last published payload until you republish.
 */
object WearPlayerBridge {
    private const val TAG = "WearPlayerBridge"

    const val STATE_PATH = "/absorb/player/state/v1"
    const val CHAPTERS_PATH = "/absorb/player/chapters/v1"
    const val BOOKMARKS_PATH = "/absorb/player/bookmarks/v1"
    const val DOWNLOADS_PATH = "/absorb/player/downloads/v1"
    const val UPDATE_PATH = "/absorb/player/update/v1"
    const val WATCH_APP_PATH = "/absorb/watch/app/v1"

    private const val KEY_PAYLOAD = "payload"
    private const val KEY_ISSUED_AT = "issuedAt"

    private val scope = CoroutineScope(SupervisorJob() + Dispatchers.IO)
    private val main = Handler(Looper.getMainLooper())

    /** The Dart side's channel while the engine is up; the watch's extra
     *  actions (chapters, bookmark, sleep timer, seek) go through it. */
    @Volatile
    var channel: MethodChannel? = null
        private set
    @Volatile
    private var channelMessenger: BinaryMessenger? = null
    @Volatile
    private var readyMessenger: BinaryMessenger? = null
    private val pending = mutableListOf<Map<String, Any?>>()

    fun attach(ch: MethodChannel, messenger: BinaryMessenger) {
        channel = ch
        channelMessenger = messenger
    }

    /** Dart has its handler up on [messenger]. Hands back what the watch
     *  asked for while it was starting. */
    fun ready(messenger: BinaryMessenger): List<Map<String, Any?>> {
        readyMessenger = messenger
        synchronized(pending) {
            val out = pending.toList()
            pending.clear()
            if (out.isNotEmpty()) Log.i(TAG, "handing ${out.size} held watch request(s) to the app")
            return out
        }
    }

    val isReady: Boolean
        get() = channel != null && readyMessenger != null && readyMessenger === channelMessenger

    /** Push the current playback snapshot. Call from the same throttle
     *  loop that updates the home widget — anything finer-grained than
     *  ~2s is wasted bandwidth. */
    fun publish(
        context: Context,
        hasBook: Boolean,
        itemId: String?,
        title: String?,
        author: String?,
        chapter: String?,
        episodeId: String? = null,
        isPlaying: Boolean,
        positionMs: Long,
        durationMs: Long,
        speed: Float,
        skipBackSec: Int,
        skipForwardSec: Int,
        chapterStartMs: Long = 0L,
        chapterEndMs: Long = 0L,
        autoRewindEnabled: Boolean = true,
        autoRewindMinSec: Double = 1.0,
        autoRewindMaxSec: Double = 30.0,
        autoRewindDelaySec: Double = 0.0,
        autoRewindChapterBarrier: Boolean = false,
        autoRewindSessionStart: Boolean = false,
        skipChapterBarrier: Boolean = true,
        speedAdjustedTime: Boolean = true,
        chapterIndex: Int = -1,
        chapterCount: Int = 0,
        sleepMode: String? = null,
        sleepEndsAtMs: Long = 0L,
        sleepChaptersLeft: Int = 0,
        sleepAddMinutes: Int = 5,
        speedPresets: List<Float> = emptyList(),
        themeColor: Long = 0L,
        tonal: Boolean = false,
        tonalStrength: Double = 0.5,
        tonalSoft: Boolean = false,
        coverVersion: Long = 0L,
        appIcon: String? = null,
        deleteFinished: Boolean = false,
        sleepFadeOut: Boolean = true,
        sleepFadeSec: Int = 30,
        sleepChime: Boolean = false,
        sleepChimeVolume: Double = 1.0,
    ) {
        scope.launch {
            try {
                val now = System.currentTimeMillis()
                val payload = JSONObject().apply {
                    put("hasBook", hasBook)
                    put("itemId", itemId ?: JSONObject.NULL)
                    put("episodeId", episodeId ?: JSONObject.NULL)
                    put("title", title ?: JSONObject.NULL)
                    put("author", author ?: JSONObject.NULL)
                    put("chapter", chapter ?: JSONObject.NULL)
                    put("isPlaying", isPlaying)
                    put("positionMs", positionMs)
                    put("durationMs", durationMs)
                    put("speed", speed.toDouble())
                    put("skipBackSec", skipBackSec)
                    put("skipForwardSec", skipForwardSec)
                    put("chapterStartMs", chapterStartMs)
                    put("chapterEndMs", chapterEndMs)
                    // The playback settings the watch copies, so a book sounds
                    // the same from either device.
                    put("autoRewindEnabled", autoRewindEnabled)
                    put("autoRewindMinSec", autoRewindMinSec)
                    put("autoRewindMaxSec", autoRewindMaxSec)
                    put("autoRewindDelaySec", autoRewindDelaySec)
                    put("autoRewindChapterBarrier", autoRewindChapterBarrier)
                    put("autoRewindSessionStart", autoRewindSessionStart)
                    put("skipChapterBarrier", skipChapterBarrier)
                    put("speedAdjustedTime", speedAdjustedTime)
                    put("chapterIndex", chapterIndex)
                    put("chapterCount", chapterCount)
                    put("sleepMode", sleepMode ?: JSONObject.NULL)
                    put("sleepEndsAtMs", sleepEndsAtMs)
                    put("sleepChaptersLeft", sleepChaptersLeft)
                    put("sleepAddMinutes", sleepAddMinutes)
                    put("speedPresets", JSONArray().apply { for (p in speedPresets) put(p.toDouble()) })
                    put("themeColor", themeColor)
                    put("tonal", tonal)
                    put("tonalStrength", tonalStrength)
                    put("tonalSoft", tonalSoft)
                    put("coverVersion", coverVersion)
                    put("appIcon", appIcon ?: JSONObject.NULL)
                    put("deleteFinished", deleteFinished)
                    put("sleepFadeOut", sleepFadeOut)
                    put("sleepFadeSec", sleepFadeSec)
                    put("sleepChime", sleepChime)
                    put("sleepChimeVolume", sleepChimeVolume)
                    put("issuedAt", now)
                }.toString()

                val request = PutDataMapRequest.create(STATE_PATH).apply {
                    // Both fields contribute to the diff hash — the timestamp
                    // alone keeps republishes of identical metadata flowing
                    // (so position-tick updates still propagate).
                    dataMap.putByteArray(KEY_PAYLOAD, payload.toByteArray(Charsets.UTF_8))
                    dataMap.putLong(KEY_ISSUED_AT, now)
                }.asPutDataRequest().setUrgent()

                Wearable.getDataClient(context.applicationContext).putDataItem(request).await()
            } catch (e: Exception) {
                Log.w(TAG, "Failed to publish player state", e)
            }
        }
    }

    /** The playing book's chapter list, once per book, for the watch's
     *  chapter page. [chaptersJson] is a JSON array of
     *  `{"title","start","end"}` with seconds. */
    fun publishChapters(context: Context, itemId: String, chaptersJson: String) {
        scope.launch {
            try {
                val payload = JSONObject().apply {
                    put("itemId", itemId)
                    put("chapters", JSONArray(chaptersJson))
                }.toString()
                val request = PutDataMapRequest.create(CHAPTERS_PATH).apply {
                    dataMap.putByteArray(KEY_PAYLOAD, payload.toByteArray(Charsets.UTF_8))
                    dataMap.putLong(KEY_ISSUED_AT, System.currentTimeMillis())
                }.asPutDataRequest().setUrgent()
                Wearable.getDataClient(context.applicationContext).putDataItem(request).await()
                Log.i(TAG, "published chapters for $itemId")
            } catch (e: Exception) {
                Log.w(TAG, "Failed to publish chapters", e)
            }
        }
    }

    /** What this phone has downloaded, for the watch's auto download.
     *  [downloadsJson] is `{"serverUrl":"..","items":[{"itemId","episodeId",
     *  "title","author"}]}`. Not urgent: the watch fetches when it can. */
    fun publishDownloads(context: Context, downloadsJson: String) {
        scope.launch {
            try {
                val request = PutDataMapRequest.create(DOWNLOADS_PATH).apply {
                    dataMap.putByteArray(KEY_PAYLOAD, downloadsJson.toByteArray(Charsets.UTF_8))
                }.asPutDataRequest()
                Wearable.getDataClient(context.applicationContext).putDataItem(request).await()
                Log.i(TAG, "published the downloads list")
            } catch (e: Exception) {
                Log.w(TAG, "Failed to publish downloads", e)
            }
        }
    }

    /** This phone's build and where its watch APK is, for a sideloaded watch
     *  app to update itself. [offerJson] is `{"build":n,"versionName":"..",
     *  "url":".."}`. The time goes in beside it so the
     *  same offer sent again still reaches the watch. */
    fun publishUpdate(context: Context, offerJson: String) {
        scope.launch {
            try {
                val request = PutDataMapRequest.create(UPDATE_PATH).apply {
                    dataMap.putByteArray(KEY_PAYLOAD, offerJson.toByteArray(Charsets.UTF_8))
                    dataMap.putLong(KEY_ISSUED_AT, System.currentTimeMillis())
                }.asPutDataRequest().setUrgent()
                Wearable.getDataClient(context.applicationContext).putDataItem(request).await()
            } catch (e: Exception) {
                Log.w(TAG, "Failed to publish the watch update offer", e)
            }
        }
    }

    /** What the watch app last said about itself, as its JSON, or null when
     *  no watch has said anything. */
    fun watchApp(context: Context, done: (String?) -> Unit) {
        scope.launch {
            var found: String? = null
            try {
                val uri = Uri.Builder().scheme("wear").authority("*").path(WATCH_APP_PATH).build()
                val items = Wearable.getDataClient(context.applicationContext).getDataItems(uri).await()
                try {
                    var newest = Long.MIN_VALUE
                    for (item in items) {
                        val map = DataMapItem.fromDataItem(item).dataMap
                        val payload = map.getByteArray(KEY_PAYLOAD) ?: continue
                        val at = map.getLong(KEY_ISSUED_AT)
                        if (at >= newest) {
                            newest = at
                            found = payload.toString(Charsets.UTF_8)
                        }
                    }
                } finally {
                    items.release()
                }
            } catch (e: Exception) {
                Log.w(TAG, "Failed to read the watch app's report", e)
            }
            Handler(Looper.getMainLooper()).post { done(found) }
        }
    }

    /** The playing book's bookmarks as the phone lists them, for the watch's
     *  bookmarks page. [bookmarksJson] is a JSON array of
     *  `{"id","time","title","note","createdAt"}` with seconds and millis. */
    fun publishBookmarks(context: Context, itemId: String, bookmarksJson: String) {
        scope.launch {
            try {
                val payload = JSONObject().apply {
                    put("itemId", itemId)
                    put("bookmarks", JSONArray(bookmarksJson))
                }.toString()
                val request = PutDataMapRequest.create(BOOKMARKS_PATH).apply {
                    dataMap.putByteArray(KEY_PAYLOAD, payload.toByteArray(Charsets.UTF_8))
                    dataMap.putLong(KEY_ISSUED_AT, System.currentTimeMillis())
                }.asPutDataRequest().setUrgent()
                Wearable.getDataClient(context.applicationContext).putDataItem(request).await()
                Log.i(TAG, "published bookmarks for $itemId")
            } catch (e: Exception) {
                Log.w(TAG, "Failed to publish bookmarks", e)
            }
        }
    }

    /** Hands a watch command to the Dart player. When the app is not
     *  running it is started in the background, the way Android Auto starts
     *  it, and the command waits until it is ready. */
    fun command(context: Context, name: String, args: Map<String, Any?> = emptyMap()) {
        val call = HashMap<String, Any?>(args).apply { put("name", name) }
        if (isReady) {
            val ch = channel ?: return
            main.post {
                try {
                    ch.invokeMethod("command", call)
                } catch (e: Exception) {
                    Log.w(TAG, "command $name failed", e)
                }
            }
            return
        }
        synchronized(pending) {
            pending.add(call)
            while (pending.size > 20) pending.removeAt(0)
        }
        val app = context.applicationContext
        main.post { wake(app) }
    }

    private fun wake(context: Context) {
        try {
            val existing = FlutterEngineCache.getInstance().get(AudioServicePlugin.getFlutterEngineId())
            val engine = existing ?: AudioServicePlugin.getFlutterEngine(context)
            Log.i(TAG, if (existing == null) "app not running, starting it for the watch" else "app still starting, watch request held")
            val messenger = engine.dartExecutor.binaryMessenger
            if (channelMessenger !== messenger) PlatformIntegration.registerWearPlayer(context, messenger)
        } catch (e: Exception) {
            Log.w(TAG, "starting the app for the watch failed", e)
        }
    }
}
