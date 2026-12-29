package com.barnabas.absorb

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.Rect
import android.graphics.RectF
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.TypedValue
import android.view.KeyEvent
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File

// Now playing in the playing card's look: its background, colors and, with
// the Expressive look on, its shapes and wavy bar. Square sizes stack the
// cover and title over the bar and buttons; wide ones put the cover beside.
class CardPlayerWidget : AppWidgetProvider() {

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (appWidgetId in appWidgetIds) {
            try {
                updateWidget(context, appWidgetManager, appWidgetId)
            } catch (e: Exception) {
                android.util.Log.e("CardPlayerWidget", "updateWidget failed", e)
            }
        }
    }

    override fun onAppWidgetOptionsChanged(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetId: Int,
        newOptions: Bundle
    ) {
        try {
            updateWidget(context, appWidgetManager, appWidgetId)
        } catch (e: Exception) {
            android.util.Log.e("CardPlayerWidget", "resize update failed", e)
        }
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetButtons.forget(context, appWidgetIds)
        WidgetClock.syncTicker(context)
    }

    override fun onDisabled(context: Context) {
        WidgetClock.syncTicker(context)
    }

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == ACTION_TOGGLE_PLAYBACK) {
            WidgetClock.handleToggleTap(context)
            return
        }
        super.onReceive(context, intent)
    }

    companion object {
        const val ACTION_TOGGLE_PLAYBACK = "com.barnabas.absorb.ACTION_TOGGLE_PLAYBACK_CARD"

        // Widest cover edge handed to RemoteViews; an oversized bitmap makes
        // the whole update fail without a word.
        private const val MAX_COVER_PX = 512

        // The cover goes beside the text from about three cells wide, when
        // the widget is clearly wider than tall.
        private const val WIDE_MIN_WIDTH_DP = 250

        // Below this the clocks under the bar are left out.
        private const val TIMES_MIN_HEIGHT_DP = 180

        private const val PAD_DP = 14
        private const val PLAY_DP = 56
        private const val SKIP_BOX_DP = 48

        private class Size(val widthDp: Int, val heightDp: Int, val padDp: Int, val bare: Boolean) {
            val wide = widthDp >= WIDE_MIN_WIDTH_DP && widthDp > heightDp * 1.2f
            val showTimes = heightDp >= TIMES_MIN_HEIGHT_DP
            val bigCoverDp = minOf(heightDp - padDp - PAD_DP * 2, (widthDp * 0.4f).toInt()).coerceAtLeast(40)
            val smallCoverDp = when {
                heightDp >= 330 -> 104
                heightDp >= 260 -> 72
                else -> 52
            }
            val barWidthDp = (widthDp - padDp - PAD_DP * 2 - if (wide) bigCoverDp + PAD_DP else 0).coerceAtLeast(60)
        }

        private fun sizeOf(mgr: AppWidgetManager, id: Int): Size {
            val options = mgr.getAppWidgetOptions(id)
            val widthDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0).let { if (it > 0) it else 250 }
            val heightDp = WidgetClock.portraitHeightDp(options).let { if (it > 0) it else 180 }
            // OnePlus and Nothing launchers add their own generous padding.
            val bare = Build.MANUFACTURER.lowercase() in setOf("oneplus", "nothing")
            return Size(widthDp, heightDp, if (bare) 0 else 10, bare)
        }

        private fun mediaButtonPendingIntent(context: Context, keyCode: Int, requestCode: Int): PendingIntent {
            val intent = Intent(Intent.ACTION_MEDIA_BUTTON).apply {
                component = ComponentName(context, "com.ryanheise.audioservice.MediaButtonReceiver")
                putExtra(Intent.EXTRA_KEY_EVENT, KeyEvent(KeyEvent.ACTION_DOWN, keyCode))
            }
            return PendingIntent.getBroadcast(
                context, requestCode, intent,
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
        }

        private fun togglePendingIntent(context: Context): PendingIntent {
            val toggleIntent = Intent(context, CardPlayerWidget::class.java).apply {
                action = ACTION_TOGGLE_PLAYBACK
            }
            return PendingIntent.getBroadcast(
                context, 1, toggleIntent,
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
        }

        private fun openAppPendingIntent(context: Context): PendingIntent =
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse("absorb://widget/open"))

        // The middle square of the cover, no bigger than shown, with rounded
        // corners.
        private fun loadCover(path: String?, sizeDp: Int, radiusDp: Float, density: Float): Bitmap? {
            if (path.isNullOrEmpty()) return null
            return try {
                val file = File(path)
                if (!file.isFile) return null
                val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
                BitmapFactory.decodeFile(file.absolutePath, bounds)
                if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null
                val target = (sizeDp * density).coerceAtLeast(1f)
                var sample = 1
                while (minOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= target) sample *= 2
                val bitmap = BitmapFactory.decodeFile(file.absolutePath, BitmapFactory.Options().apply { inSampleSize = sample })
                    ?: return null
                val side = minOf(bitmap.width, bitmap.height)
                val left = (bitmap.width - side) / 2
                val top = (bitmap.height - side) / 2
                val out = minOf(side, target.toInt(), MAX_COVER_PX).coerceAtLeast(1)
                val output = Bitmap.createBitmap(out, out, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(output)
                val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
                val radius = radiusDp * out / sizeDp.coerceAtLeast(1)
                canvas.drawRoundRect(RectF(0f, 0f, out.toFloat(), out.toFloat()), radius, radius, paint)
                paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_IN)
                canvas.drawBitmap(bitmap, Rect(left, top, left + side, top + side), RectF(0f, 0f, out.toFloat(), out.toFloat()), paint)
                // Only the source: RemoteViews still has to send `output`.
                bitmap.recycle()
                output
            } catch (e: Exception) {
                android.util.Log.e("CardPlayerWidget", "cover unreadable", e)
                null
            } catch (e: OutOfMemoryError) {
                null
            }
        }

        private fun coverRadiusDp(sizeDp: Int, expressive: Boolean): Float =
            if (expressive) minOf(sizeDp * 0.26f, 22f) else minOf(sizeDp * 0.2f, 16f)

        private fun setProgress(
            views: RemoteViews,
            slots: WidgetLook.Slots,
            look: WidgetLook.Look,
            size: Size,
            fraction: Float,
            playing: Boolean,
            density: Float,
        ) {
            val widthPx = (size.barWidthDp * density).toInt()
            val heightPx = (12 * density).toInt()
            WidgetLook.setBitmap(views, R.id.card_progress, slots) {
                WidgetClock.drawProgressBar(
                    widthPx, heightPx, fraction, playing, density,
                    activeColor = it.colors.accent,
                    trackColor = it.colors.track,
                    wave = look.expressive && playing,
                )
            }
        }

        fun updateWidget(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int) {
            val widgetData = HomeWidgetPlugin.getData(context)
            val views = RemoteViews(context.packageName, R.layout.widget_card_player)
            val size = sizeOf(appWidgetManager, appWidgetId)
            if (size.bare) views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            val density = context.resources.displayMetrics.density
            val densityDpi = context.resources.displayMetrics.densityDpi
            val look = WidgetLook.read(widgetData)
            val slots = WidgetLook.slots(context, look)

            val radiusDp = WidgetLook.cornerRadiusDp(context)
            WidgetLook.setBitmap(views, R.id.card_bg, slots) {
                WidgetLook.background(it, size.widthDp - size.padDp, size.heightDp - size.padDp, radiusDp, density)
            }
            WidgetLook.setColor(views, R.id.card_title, "setTextColor", slots) { it.onSurface }
            WidgetLook.setColor(views, R.id.card_author, "setTextColor", slots) { it.onSurfaceVariant }
            WidgetLook.setColor(views, R.id.card_time_elapsed, "setTextColor", slots) { it.onSurfaceVariant }
            WidgetLook.setColor(views, R.id.card_time_remaining, "setTextColor", slots) { it.onSurfaceVariant }
            views.setOnClickPendingIntent(R.id.widget_root, openAppPendingIntent(context))

            val title = try { widgetData.getString("widget_title", null) } catch (_: ClassCastException) { null }
            if (title.isNullOrEmpty()) {
                views.setTextViewText(R.id.card_title, "Absorb")
                views.setTextViewText(R.id.card_author, "Not playing")
                views.setViewVisibility(R.id.card_author, View.VISIBLE)
                views.setViewVisibility(R.id.card_cover_big, View.GONE)
                views.setViewVisibility(R.id.card_cover_small, View.VISIBLE)
                views.setImageViewResource(R.id.card_cover_small, R.mipmap.ic_launcher)
                views.setViewVisibility(R.id.card_progress_row, View.GONE)
                views.setViewVisibility(R.id.card_controls, View.GONE)
                appWidgetManager.updateAppWidget(appWidgetId, views)
                WidgetClock.syncTicker(context)
                return
            }

            val hasBook = widgetData.getBoolean("widget_has_book", false)
            val isPlaying = widgetData.getBoolean("widget_is_playing", false)
            val canControl = WidgetClock.isEngineAlive() && (hasBook || title.isNotEmpty())
            val author = try { widgetData.getString("widget_author", null) } catch (_: ClassCastException) { null }
            views.setTextViewText(R.id.card_title, title)
            if (author.isNullOrEmpty()) {
                views.setViewVisibility(R.id.card_author, View.GONE)
            } else {
                views.setTextViewText(R.id.card_author, author)
                views.setViewVisibility(R.id.card_author, View.VISIBLE)
            }

            val coverPath = try { widgetData.getString("widget_cover_path", null) } catch (_: ClassCastException) { null }
            val coverDp = if (size.wide) size.bigCoverDp else size.smallCoverDp
            val coverView = if (size.wide) R.id.card_cover_big else R.id.card_cover_small
            val cover = loadCover(coverPath, coverDp, coverRadiusDp(coverDp, look.expressive), density)
            views.setViewVisibility(R.id.card_cover_big, if (size.wide) View.VISIBLE else View.GONE)
            views.setViewVisibility(R.id.card_cover_small, if (size.wide) View.GONE else View.VISIBLE)
            if (cover != null) {
                views.setImageViewBitmap(coverView, cover)
            } else {
                views.setImageViewResource(coverView, R.mipmap.ic_launcher)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                views.setViewLayoutWidth(coverView, coverDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
                views.setViewLayoutHeight(coverView, coverDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
            }

            val times = WidgetClock.computeTimes(widgetData)
            val fraction = times?.fraction ?: (widgetData.getInt("widget_progress", 0) / 1000f)
            views.setViewVisibility(R.id.card_progress_row, View.VISIBLE)
            setProgress(views, slots, look, size, fraction, isPlaying, density)
            if (size.showTimes && times != null) {
                views.setTextViewText(R.id.card_time_elapsed, WidgetClock.fmtTime(times.elapsedMs))
                views.setTextViewText(R.id.card_time_remaining, "-" + WidgetClock.fmtTime(times.remainingMs))
                views.setViewVisibility(R.id.card_times, View.VISIBLE)
            } else {
                views.setViewVisibility(R.id.card_times, View.GONE)
            }

            views.setViewVisibility(R.id.card_controls, View.VISIBLE)
            views.setTextViewText(R.id.card_skip_back_text, widgetData.getInt("widget_skip_back", 10).toString())
            views.setTextViewText(R.id.card_skip_forward_text, widgetData.getInt("widget_skip_forward", 30).toString())
            WidgetLook.setColor(views, R.id.card_skip_back_icon, "setColorFilter", slots) { it.skipInk }
            WidgetLook.setColor(views, R.id.card_skip_forward_icon, "setColorFilter", slots) { it.skipInk }
            WidgetLook.setColor(views, R.id.card_skip_back_text, "setTextColor", slots) { it.skipInk }
            WidgetLook.setColor(views, R.id.card_skip_forward_text, "setTextColor", slots) { it.skipInk }
            if (look.controlShapes) {
                val boxPx = (SKIP_BOX_DP * density).toInt()
                val boxStyle = if (look.expressive) WidgetButtons.BoxStyle.SOFT else WidgetButtons.BoxStyle.CIRCLE
                for (box in intArrayOf(R.id.card_skip_back_box, R.id.card_skip_forward_box)) {
                    WidgetLook.setBitmap(views, box, slots) {
                        WidgetButtons.drawSkipBox(boxPx, boxPx, it.colors.buttons, densityDpi, boxStyle)
                    }
                    views.setViewVisibility(box, View.VISIBLE)
                }
            } else {
                views.setViewVisibility(R.id.card_skip_back_box, View.GONE)
                views.setViewVisibility(R.id.card_skip_forward_box, View.GONE)
            }

            // Tap registered, audio not started yet: spin instead of looking dead.
            val pendingPlay = WidgetClock.pendingPlay(widgetData, isPlaying)
            val icon = when {
                pendingPlay -> WidgetButtons.Icon.NONE
                isPlaying -> WidgetButtons.Icon.PAUSE
                else -> WidgetButtons.Icon.PLAY
            }
            views.setViewVisibility(R.id.card_play_pending, if (pendingPlay) View.VISIBLE else View.GONE)
            WidgetLook.setTint(views, R.id.card_play_pending, "setIndeterminateTintList", slots) { it.playInk }
            val playPx = (PLAY_DP * density).toInt()
            val app = context.applicationContext
            val playStyle = if (look.expressive) WidgetButtons.PlayStyle.EXPRESSIVE else WidgetButtons.PlayStyle.CIRCLE
            // Only the Expressive shape changes between paused and playing.
            val shape = if (look.expressive) {
                WidgetButtons.playShape(
                    app, appWidgetId, isPlaying, widgetData,
                    frame = { morph ->
                        val step = RemoteViews(app.packageName, R.layout.widget_card_player)
                        val colors = WidgetLook.current(app, look).colors.buttons
                        step.setImageViewBitmap(R.id.card_play, WidgetButtons.drawPlay(playPx, playPx, morph, icon, colors, densityDpi, playStyle))
                        appWidgetManager.partiallyUpdateAppWidget(appWidgetId, step)
                    },
                    settled = { updateWidget(app, appWidgetManager, appWidgetId) },
                )
            } else {
                WidgetButtons.Shape(if (isPlaying) 1f else 0f, false)
            }
            views.setInt(R.id.card_play, "setBackgroundResource", 0)
            views.setViewPadding(R.id.card_play, 0, 0, 0, 0)
            WidgetLook.setBitmap(views, R.id.card_play, slots) {
                WidgetButtons.drawPlay(playPx, playPx, shape.morph, icon, it.colors.buttons, densityDpi, playStyle)
            }

            val playIntent = if (canControl) {
                togglePendingIntent(context)
            } else {
                HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse("absorb://widget/play_pause"))
            }
            views.setOnClickPendingIntent(R.id.card_play, playIntent)
            views.setOnClickPendingIntent(R.id.card_skip_back, mediaButtonPendingIntent(context, KeyEvent.KEYCODE_MEDIA_REWIND, 32))
            views.setOnClickPendingIntent(R.id.card_skip_forward, mediaButtonPendingIntent(context, KeyEvent.KEYCODE_MEDIA_FAST_FORWARD, 33))

            // While the play shape is changing these views are one step of it,
            // and the full update comes when it settles.
            if (shape.moving) {
                appWidgetManager.partiallyUpdateAppWidget(appWidgetId, views)
            } else {
                appWidgetManager.updateAppWidget(appWidgetId, views)
            }
            WidgetClock.syncTicker(context)
        }

        // The ticker's once-a-second step: the clocks, and every so often the bar.
        internal fun tick(
            context: Context,
            mgr: AppWidgetManager,
            id: Int,
            times: WidgetClock.ScopeTimes,
            refreshBar: Boolean,
            elapsed: String,
            remaining: String,
        ) {
            val size = sizeOf(mgr, id)
            if (!size.showTimes && !refreshBar) return
            val partial = RemoteViews(context.packageName, R.layout.widget_card_player)
            if (size.showTimes) {
                partial.setTextViewText(R.id.card_time_elapsed, elapsed)
                partial.setTextViewText(R.id.card_time_remaining, remaining)
            }
            if (refreshBar) {
                val look = WidgetLook.read(HomeWidgetPlugin.getData(context))
                setProgress(partial, WidgetLook.slots(context, look), look, size, times.fraction, true, context.resources.displayMetrics.density)
            }
            mgr.partiallyUpdateAppWidget(id, partial)
        }
    }
}
