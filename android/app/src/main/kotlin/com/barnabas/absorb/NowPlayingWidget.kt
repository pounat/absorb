package com.barnabas.absorb

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.app.PendingIntent
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.RectF
import android.view.KeyEvent
import android.view.View
import android.net.Uri
import android.os.Build
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File

class NowPlayingWidget : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            // Never let a widget render failure crash the whole app.
            try {
                updateWidget(context, appWidgetManager, appWidgetId)
            } catch (e: Exception) {
                android.util.Log.e("NowPlayingWidget", "updateWidget failed", e)
            }
        }
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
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
        const val ACTION_TOGGLE_PLAYBACK = "com.barnabas.absorb.ACTION_TOGGLE_PLAYBACK"

        private fun roundBitmap(bitmap: Bitmap, radiusDp: Float, context: Context): Bitmap {
            val density = context.resources.displayMetrics.density
            // Scale radius relative to the bitmap so corners look correct
            // after the ImageView's centerCrop scales the bitmap to fit.
            // Target: cover displays at ~150dp, so ratio = bitmapPx / 150dp_in_px.
            val displayPx = 150f * density
            val scale = minOf(bitmap.width, bitmap.height).toFloat() / displayPx
            val radiusPx = radiusDp * density * scale
            val output = Bitmap.createBitmap(bitmap.width, bitmap.height, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(output)
            val paint = Paint(Paint.ANTI_ALIAS_FLAG)
            val rect = RectF(0f, 0f, bitmap.width.toFloat(), bitmap.height.toFloat())
            canvas.drawRoundRect(rect, radiusPx, radiusPx, paint)
            paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_IN)
            canvas.drawBitmap(bitmap, 0f, 0f, paint)
            return output
        }

        private fun mediaButtonPendingIntent(
            context: Context,
            keyCode: Int,
            requestCode: Int
        ): PendingIntent {
            val intent = Intent(Intent.ACTION_MEDIA_BUTTON).apply {
                component = ComponentName(
                    context,
                    "com.ryanheise.audioservice.MediaButtonReceiver"
                )
                putExtra(
                    Intent.EXTRA_KEY_EVENT,
                    KeyEvent(KeyEvent.ACTION_DOWN, keyCode)
                )
            }
            return PendingIntent.getBroadcast(
                context, requestCode, intent,
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
        }

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val widgetData = HomeWidgetPlugin.getData(context)
            val views = RemoteViews(context.packageName, R.layout.now_playing_widget)

            // OnePlus and Nothing launchers add their own generous widget
            // padding, so zero ours out to avoid double-padding.
            if (Build.MANUFACTURER.lowercase() in setOf("oneplus", "nothing")) {
                views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            }

            val title = widgetData.getString("widget_title", null)
            val hasBook = widgetData.getBoolean("widget_has_book", false)
            val canControl = (hasBook || !title.isNullOrEmpty()) && WidgetClock.isEngineAlive()
            val author = widgetData.getString("widget_author", null)
            val chapter = widgetData.getString("widget_chapter", null)
            val isPlaying = widgetData.getBoolean("widget_is_playing", false)
            val progress = widgetData.getInt("widget_progress", 0)
            val coverPath = widgetData.getString("widget_cover_path", null)
            val skipBack = widgetData.getInt("widget_skip_back", 10)
            val skipForward = widgetData.getInt("widget_skip_forward", 30)
            val palette = WidgetPalette.read(context, widgetData)
            WidgetPalette.paintPlayer(
                views, palette,
                listOf(
                    R.id.widget_author to 0x99FFFFFF.toInt(),
                    R.id.widget_chapter to 0x77FFFFFF,
                    R.id.widget_time_elapsed to 0x99FFFFFF.toInt(),
                    R.id.widget_time_remaining to 0x99FFFFFF.toInt(),
                ),
            )

            views.setTextViewText(R.id.widget_skip_back_text, skipBack.toString())
            views.setTextViewText(R.id.widget_skip_forward_text, skipForward.toString())

            if (!title.isNullOrEmpty()) {
                views.setTextViewText(R.id.widget_title, title)
                views.setTextViewText(R.id.widget_author, author ?: "")
                if (!chapter.isNullOrEmpty()) {
                    views.setTextViewText(R.id.widget_chapter, chapter)
                    views.setViewVisibility(R.id.widget_chapter, View.VISIBLE)
                } else {
                    views.setViewVisibility(R.id.widget_chapter, View.GONE)
                }

                // Squiggle bar + elapsed/remaining clocks; the WidgetClock
                // ticker keeps them live while playing.
                val times = WidgetClock.computeTimes(widgetData)
                val fraction = times?.fraction ?: (progress / 1000f)
                val density = context.resources.displayMetrics.density
                val widthDp = appWidgetManager.getAppWidgetOptions(appWidgetId)
                    .getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 250)
                WidgetClock.bigBar(views, palette, widthDp, fraction, isPlaying, density)
                if (times != null) {
                    views.setTextViewText(R.id.widget_time_elapsed, WidgetClock.fmtTime(times.elapsedMs))
                    views.setTextViewText(R.id.widget_time_remaining, "-" + WidgetClock.fmtTime(times.remainingMs))
                    views.setViewVisibility(R.id.widget_time_elapsed, View.VISIBLE)
                    views.setViewVisibility(R.id.widget_time_remaining, View.VISIBLE)
                } else {
                    views.setViewVisibility(R.id.widget_time_elapsed, View.GONE)
                    views.setViewVisibility(R.id.widget_time_remaining, View.GONE)
                }
                views.setViewVisibility(R.id.widget_progress_row, View.VISIBLE)
                views.setViewVisibility(R.id.widget_controls, View.VISIBLE)

                if (WidgetClock.pendingPlay(widgetData, isPlaying)) {
                    // Tap registered, audio not started yet (cold start can
                    // take seconds) - spin instead of looking dead.
                    views.setImageViewResource(R.id.widget_play_pause, android.R.color.transparent)
                    views.setViewVisibility(R.id.widget_play_pending, View.VISIBLE)
                } else {
                    views.setViewVisibility(R.id.widget_play_pending, View.GONE)
                    if (isPlaying) {
                        views.setImageViewResource(R.id.widget_play_pause, R.drawable.ic_widget_pause_dark)
                    } else {
                        views.setImageViewResource(R.id.widget_play_pause, R.drawable.ic_widget_play_dark)
                    }
                }

                // Cover art from file (rounded corners)
                if (coverPath != null) {
                    val file = File(coverPath)
                    if (file.exists()) {
                        val options = BitmapFactory.Options().apply { inSampleSize = 2 }
                        val bitmap = BitmapFactory.decodeFile(file.absolutePath, options)
                        if (bitmap != null) {
                            val rounded = roundBitmap(bitmap, 18f, context)
                            views.setImageViewBitmap(R.id.widget_cover, rounded)
                            // Recycle only the source. RemoteViews serialises
                            // `rounded` later in updateAppWidget (Android 17 copies
                            // it to shared memory at that point) - recycling it here
                            // throws "Can't copy a recycled bitmap" and crashes the
                            // whole app when the widget is on the home screen.
                            bitmap.recycle()
                        } else {
                            views.setImageViewResource(R.id.widget_cover, R.mipmap.ic_launcher)
                        }
                    } else {
                        views.setImageViewResource(R.id.widget_cover, R.mipmap.ic_launcher)
                    }
                } else {
                    views.setImageViewResource(R.id.widget_cover, R.mipmap.ic_launcher)
                }
            } else {
                // Idle state
                views.setTextViewText(R.id.widget_title, "Absorb")
                views.setTextViewText(R.id.widget_author, "Not playing")
                views.setViewVisibility(R.id.widget_progress_row, View.INVISIBLE)
                views.setViewVisibility(R.id.widget_controls, View.GONE)
                views.setViewVisibility(R.id.widget_chapter, View.GONE)
                views.setViewVisibility(R.id.widget_play_pending, View.GONE)
                views.setImageViewResource(R.id.widget_cover, R.mipmap.ic_launcher)
            }

            // Tap widget body to bring existing app to front
            val launchIntent = context.packageManager.getLaunchIntentForPackage(context.packageName)
            if (launchIntent != null) {
                launchIntent.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_CLEAR_TOP)
                val pendingIntent = PendingIntent.getActivity(
                    context, 0, launchIntent,
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                )
                views.setOnClickPendingIntent(R.id.widget_root, pendingIntent)
            }

            // Playback controls via MediaSession (same as notification/headphone buttons)
            views.setOnClickPendingIntent(
                R.id.widget_skip_back,
                mediaButtonPendingIntent(context, KeyEvent.KEYCODE_MEDIA_REWIND, 2)
            )
            // Use MediaSession whenever the widget has a remembered item, but
            // never mark it playing until Dart confirms audio actually started.
            val playPauseIntent = if (canControl) {
                val toggleIntent = Intent(context, NowPlayingWidget::class.java).apply {
                    action = ACTION_TOGGLE_PLAYBACK
                }
                PendingIntent.getBroadcast(
                    context, 1, toggleIntent,
                    PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
                )
            } else {
                HomeWidgetLaunchIntent.getActivity(
                    context,
                    MainActivity::class.java,
                    Uri.parse("absorb://widget/play_pause")
                )
            }
            views.setOnClickPendingIntent(R.id.widget_play_pause, playPauseIntent)
            views.setOnClickPendingIntent(
                R.id.widget_skip_forward,
                mediaButtonPendingIntent(context, KeyEvent.KEYCODE_MEDIA_FAST_FORWARD, 3)
            )
            appWidgetManager.updateAppWidget(appWidgetId, views)
            WidgetClock.syncTicker(context)
        }
    }
}
