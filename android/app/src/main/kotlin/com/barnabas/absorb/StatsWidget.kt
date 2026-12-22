package com.barnabas.absorb

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.RectF
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.Log
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin

class StatsWidget : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            try {
                updateWidget(context, appWidgetManager, appWidgetId)
            } catch (e: Exception) {
                Log.e("StatsWidget", "updateWidget failed", e)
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
            Log.e("StatsWidget", "resize update failed", e)
        }
    }

    companion object {
        // Row heights as launchers report them are in NowPlayingWidgetTiny:
        // one row tops out near 121dp, three start near 363dp.
        private const val STRIP_MAX_HEIGHT_DP = 150
        private const val TALL_MIN_HEIGHT_DP = 300
        // Narrower than this the labels have no room to share with the bars.
        private const val SIDE_BARS_MIN_WIDTH_DP = 300

        private const val BAR_PAST = 0x99FFFFFF.toInt()
        private const val BAR_AHEAD = 0x33FFFFFF
        private const val MAX_BARS_WIDTH_PX = 900
        private const val MAX_BARS_HEIGHT_PX = 450

        private fun formatTime(seconds: Int): String {
            if (seconds <= 0) return "0m"
            val hours = seconds / 3600
            val minutes = (seconds % 3600) / 60
            return if (hours > 0) {
                if (minutes == 0) "${hours}h" else "${hours}h ${minutes}m"
            } else {
                "${minutes}m"
            }
        }

        // The plugin stores a Dart int as a long once it is past Int32, and
        // getInt on a long throws.
        private fun readColor(prefs: SharedPreferences, key: String, fallback: Int): Int {
            if (!prefs.contains(key)) return fallback
            return try {
                prefs.getInt(key, fallback)
            } catch (e: ClassCastException) {
                try {
                    prefs.getLong(key, fallback.toLong()).toInt()
                } catch (e2: ClassCastException) {
                    Log.w("StatsWidget", "$key is not a number, using the fallback")
                    fallback
                }
            }
        }

        private fun parseDays(raw: String?): IntArray? {
            if (raw.isNullOrEmpty()) return null
            val parts = raw.split(',')
            if (parts.size != 7) return null
            val days = IntArray(7)
            for (i in parts.indices) {
                days[i] = parts[i].trim().toIntOrNull() ?: return null
            }
            return days
        }

        // The week as seven rounded bars centered on a line, like the app
        // icon. Only today's bar takes the accent.
        private fun drawWeekBars(
            widthPx: Int,
            heightPx: Int,
            days: IntArray,
            todayIndex: Int,
            accent: Int,
            density: Float
        ): Bitmap {
            val w = widthPx.coerceIn(1, MAX_BARS_WIDTH_PX)
            val h = heightPx.coerceIn(1, MAX_BARS_HEIGHT_PX)
            val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val paint = Paint(Paint.ANTI_ALIAS_FLAG)
            val pitch = minOf(w / 7f, 26f * density)
            val barWidth = minOf(pitch * 0.45f, h.toFloat())
            val left = (w - pitch * 7f) / 2f
            val peak = (days.maxOrNull() ?: 0).coerceAtLeast(1)
            val rect = RectF()
            for (i in days.indices) {
                val share = days[i].coerceAtLeast(0) / peak.toFloat()
                val barHeight = (h * share).coerceIn(barWidth, h.toFloat())
                val centerX = left + pitch * (i + 0.5f)
                rect.set(
                    centerX - barWidth / 2f,
                    (h - barHeight) / 2f,
                    centerX + barWidth / 2f,
                    (h + barHeight) / 2f
                )
                paint.color = when {
                    i == todayIndex -> accent
                    i < todayIndex -> BAR_PAST
                    else -> BAR_AHEAD
                }
                canvas.drawRoundRect(rect, barWidth / 2f, barWidth / 2f, paint)
            }
            return bmp
        }

        fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            val widgetData = HomeWidgetPlugin.getData(context)
            val options = appWidgetManager.getAppWidgetOptions(appWidgetId)
            val widthDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0)
            val heightDp = WidgetClock.portraitHeightDp(options)
            // A launcher that reports no size gets the two-row layout the
            // widget is placed at by default.
            val strip = heightDp in 1 until STRIP_MAX_HEIGHT_DP
            val views = RemoteViews(
                context.packageName,
                if (strip) R.layout.stats_widget_strip else R.layout.stats_widget
            )

            // OnePlus and Nothing launchers add their own generous widget
            // padding, so zero ours out to avoid double-padding.
            val flush = Build.MANUFACTURER.lowercase() in setOf("oneplus", "nothing")
            if (flush) {
                views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            }

            val todaySeconds = widgetData.getInt("widget_stats_today", 0)
            val weekSeconds = widgetData.getInt("widget_stats_week", 0)
            val streakDays = widgetData.getInt("widget_stats_streak", 0)
            val booksYear = widgetData.getInt("widget_stats_books_year", 0)
            val accent = readColor(widgetData, "widget_stats_accent", Color.WHITE)

            Log.d(
                "StatsWidget",
                "update id=$appWidgetId ${widthDp}x${heightDp}dp today=${todaySeconds}s week=${weekSeconds}s streak=${streakDays}d booksYear=$booksYear"
            )

            views.setTextViewText(R.id.widget_stat_today_value, formatTime(todaySeconds))
            views.setTextViewText(R.id.widget_stat_week_value, formatTime(weekSeconds))
            views.setTextViewText(R.id.widget_stat_streak_value, streakDays.toString())
            views.setTextViewText(R.id.widget_stat_books_year_value, booksYear.toString())
            // The streak takes the accent once today has been added to it.
            views.setTextColor(
                R.id.widget_stat_streak_value,
                if (todaySeconds > 0 && streakDays > 0) accent else Color.WHITE
            )

            if (!strip) {
                val days = parseDays(widgetData.getString("widget_stats_days", null))
                val todayIndex = widgetData.getInt("widget_stats_day_index", -1)
                val below = heightDp >= TALL_MIN_HEIGHT_DP
                val side = !below && widthDp >= SIDE_BARS_MIN_WIDTH_DP
                val barsView = when {
                    days == null || todayIndex !in 0..6 -> 0
                    below -> R.id.widget_stats_bars_below
                    side -> R.id.widget_stats_bars_side
                    else -> 0
                }
                views.setViewVisibility(
                    R.id.widget_stats_bars_side,
                    if (barsView == R.id.widget_stats_bars_side) View.VISIBLE else View.GONE
                )
                views.setViewVisibility(
                    R.id.widget_stats_bars_below,
                    if (barsView == R.id.widget_stats_bars_below) View.VISIBLE else View.GONE
                )
                if (barsView != 0 && days != null) {
                    val density = context.resources.displayMetrics.density
                    // Card edge to edge, less the outer padding and the card's own.
                    val innerWidthDp = widthDp - 30
                    val knownHeightDp = if (heightDp > 0) heightDp else 180
                    val innerHeightDp = knownHeightDp - (if (flush) 0 else 70) - 20
                    val barsWidthDp = if (below) innerWidthDp else (innerWidthDp - 6) * 2 / 5
                    val barsHeightDp = if (below) (innerHeightDp - 6) * 4 / 9 else innerHeightDp
                    views.setImageViewBitmap(
                        barsView,
                        drawWeekBars(
                            (barsWidthDp.coerceAtLeast(40) * density).toInt(),
                            (barsHeightDp.coerceAtLeast(24) * density).toInt(),
                            days,
                            todayIndex,
                            accent,
                            density
                        )
                    )
                }
            }

            views.setOnClickPendingIntent(
                R.id.widget_root,
                HomeWidgetLaunchIntent.getActivity(
                    context, MainActivity::class.java, Uri.parse("absorb://widget/stats")
                )
            )

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
