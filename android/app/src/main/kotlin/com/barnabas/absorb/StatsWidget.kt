package com.barnabas.absorb

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.DashPathEffect
import android.graphics.Paint
import android.graphics.RectF
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.Log
import android.util.TypedValue
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import java.util.Calendar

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

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetPrefs.forgetOptions(context, appWidgetIds)
    }

    companion object {
        // Row heights as launchers report them are in NowPlayingWidgetTiny:
        // one row tops out near 121dp, three start near 363dp.
        private const val STRIP_MAX_HEIGHT_DP = 150
        private const val BELOW_MIN_HEIGHT_DP = 230
        private const val GOAL_MIN_HEIGHT_DP = 300
        // Narrower than this the numbers have no room to share with the bars.
        private const val SIDE_BARS_MIN_WIDTH_DP = 300
        // About two cells: one number only.
        private const val SMALL_MAX_WIDTH_DP = 230

        private const val MAX_BARS_WIDTH_PX = 900
        private const val MAX_BARS_HEIGHT_PX = 450
        private const val MAX_RING_PX = 240

        private val PERIODS = listOf("daily", "weekly", "monthly")

        class Goal(val period: String, val targetS: Long, val doneS: Long) {
            val fraction: Float get() = if (targetS > 0) (doneS.toFloat() / targetS).coerceIn(0f, 1f) else 0f
            val reached: Boolean get() = targetS > 0 && doneS >= targetS
        }

        class Stats(
            val today: Int,
            val week: Int,
            val streak: Int,
            val booksYear: Int,
            val days: IntArray?,
            val todayIndex: Int,
            val prevDays: IntArray?,
            val average: Int,
            val goals: List<Goal>,
            val yearGoal: Int,
        ) {
            // This week against last week by the same day, or null when last
            // week had nothing by then or is not known.
            val changePercent: Int?
                get() {
                    val prev = prevDays ?: return null
                    if (todayIndex !in 0..6) return null
                    var before = 0L
                    for (i in 0..todayIndex) before += prev[i]
                    if (before <= 0) return null
                    return Math.round((week - before) * 100.0 / before).toInt()
                }

            fun goal(period: String): Goal? = when (period) {
                "year" -> if (yearGoal > 0) Goal("year", yearGoal.toLong(), booksYear.toLong()) else null
                else -> goals.firstOrNull { it.period == period }
            }
        }

        private fun formatTime(seconds: Int): String = WidgetPrefs.duration(seconds.toLong())

        private fun parseDays(raw: String?): IntArray? {
            if (raw.isNullOrEmpty()) return null
            val parts = raw.split(',')
            if (parts.size != 7) return null
            val days = IntArray(7)
            for (i in parts.indices) {
                days[i] = parts[i].trim().toIntOrNull()?.coerceAtLeast(0) ?: return null
            }
            return days
        }

        private fun parseGoals(data: SharedPreferences): List<Goal> {
            val array = WidgetPrefs.jsonArray(data, "widget_stats_goals") ?: return emptyList()
            val goals = ArrayList<Goal>()
            for (i in 0 until array.length()) {
                val o = array.optJSONObject(i) ?: continue
                val period = o.optString("period", "")
                val target = o.optLong("targetS", 0L)
                if (period !in PERIODS || target <= 0) continue
                goals.add(Goal(period, target, o.optLong("doneS", 0L).coerceAtLeast(0L)))
            }
            return goals
        }

        private fun dayKey(c: Calendar): String =
            String.format("%04d-%02d-%02d", c.get(Calendar.YEAR), c.get(Calendar.MONTH) + 1, c.get(Calendar.DAY_OF_MONTH))

        private fun parseDayKey(key: String?): Calendar? {
            if (key.isNullOrEmpty()) return null
            val parts = key.split('-')
            if (parts.size != 3) return null
            val y = parts[0].toIntOrNull() ?: return null
            val m = parts[1].toIntOrNull() ?: return null
            val d = parts[2].toIntOrNull() ?: return null
            if (m !in 1..12 || d !in 1..31) return null
            return Calendar.getInstance().apply {
                clear()
                set(y, m - 1, d, 12, 0, 0)
            }
        }

        // The saved numbers, moved on to today when the app last saved them on
        // an earlier day and has not run since: today starts at zero, and so
        // does the week once a new one has begun.
        fun readStats(data: SharedPreferences): Stats {
            var today = WidgetPrefs.int(data, "widget_stats_today", 0).coerceAtLeast(0)
            var week = WidgetPrefs.int(data, "widget_stats_week", 0).coerceAtLeast(0)
            var streak = WidgetPrefs.int(data, "widget_stats_streak", 0).coerceAtLeast(0)
            var booksYear = WidgetPrefs.int(data, "widget_stats_books_year", 0).coerceAtLeast(0)
            var days = parseDays(WidgetPrefs.string(data, "widget_stats_days"))
            var todayIndex = WidgetPrefs.int(data, "widget_stats_day_index", -1)
            var prevDays = parseDays(WidgetPrefs.string(data, "widget_stats_prev_days"))
            var average = if (data.contains("widget_stats_avg")) WidgetPrefs.int(data, "widget_stats_avg", 0) else -1
            var goals = parseGoals(data)
            val yearGoal = WidgetPrefs.int(data, "widget_stats_year_goal", 0).coerceAtLeast(0)

            val saved = parseDayKey(WidgetPrefs.string(data, "widget_stats_day_key"))
            val now = Calendar.getInstance()
            val noon = Calendar.getInstance().apply {
                clear()
                set(now.get(Calendar.YEAR), now.get(Calendar.MONTH), now.get(Calendar.DAY_OF_MONTH), 12, 0, 0)
            }
            val passed = if (saved == null) 0L else Math.round((noon.timeInMillis - saved.timeInMillis) / 86_400_000.0)
            if (saved != null && passed > 0 && dayKey(saved) != dayKey(now)) {
                today = 0
                if (passed >= 2) streak = 0
                if (todayIndex in 0..6) {
                    val moved = todayIndex + passed
                    when {
                        moved <= 6 -> todayIndex = moved.toInt()
                        moved <= 13 -> {
                            prevDays = days
                            days = IntArray(7)
                            week = 0
                            todayIndex = (moved - 7).toInt()
                        }
                        else -> {
                            prevDays = IntArray(7)
                            days = IntArray(7)
                            week = 0
                            todayIndex = (moved % 7).toInt()
                        }
                    }
                }
                val newMonth = saved.get(Calendar.YEAR) != now.get(Calendar.YEAR) ||
                    saved.get(Calendar.MONTH) != now.get(Calendar.MONTH)
                if (saved.get(Calendar.YEAR) != now.get(Calendar.YEAR)) booksYear = 0
                goals = goals.map {
                    when {
                        it.period == "daily" -> Goal(it.period, it.targetS, 0)
                        it.period == "weekly" -> Goal(it.period, it.targetS, week.toLong())
                        it.period == "monthly" && newMonth -> Goal(it.period, it.targetS, 0)
                        else -> it
                    }
                }
                average = -1
            }
            if (average < 0) average = if (todayIndex in 0..6) week / (todayIndex + 1) else 0
            return Stats(today, week, streak, booksYear, days, todayIndex, prevDays, average, goals, yearGoal)
        }

        private fun changeText(words: WidgetText.Words, percent: Int): String =
            words.fill("change", "percent" to if (percent > 0) "+$percent%" else "$percent%")

        // The week as seven bars from the bottom, a dotted line at the daily
        // average, and today's bar in the accent with a dot under it.
        private fun drawWeekBars(
            widthPx: Int,
            heightPx: Int,
            days: IntArray,
            todayIndex: Int,
            average: Int,
            colors: WidgetPalette.Colors,
            density: Float
        ): Bitmap {
            val w = widthPx.coerceIn(1, MAX_BARS_WIDTH_PX)
            val h = heightPx.coerceIn(1, MAX_BARS_HEIGHT_PX)
            val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val paint = Paint(Paint.ANTI_ALIAS_FLAG)
            val pitch = minOf(w / 7f, 28f * density)
            val barWidth = minOf(pitch * 0.5f, 14f * density)
            val left = (w - pitch * 7f) / 2f
            val dot = 2.5f * density
            val floor = h - dot * 2 - 3f * density
            val peak = maxOf(days.maxOrNull() ?: 0, average, 1)
            val rect = RectF()
            for (i in days.indices) {
                val share = days[i].coerceAtLeast(0) / peak.toFloat()
                val barHeight = (floor * share).coerceIn(barWidth, floor)
                val centerX = left + pitch * (i + 0.5f)
                rect.set(centerX - barWidth / 2f, floor - barHeight, centerX + barWidth / 2f, floor)
                paint.color = when {
                    i == todayIndex -> colors.accent
                    i < todayIndex -> (colors.onSurfaceVariant and 0x00FFFFFF) or (0x8C shl 24)
                    else -> colors.track
                }
                canvas.drawRoundRect(rect, barWidth / 2f, barWidth / 2f, paint)
                if (i == todayIndex) {
                    canvas.drawCircle(centerX, h - dot, dot, paint)
                }
            }
            if (average > 0) {
                val y = floor - floor * (average / peak.toFloat())
                val line = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                    color = colors.onSurfaceVariant
                    style = Paint.Style.STROKE
                    strokeWidth = 1.5f * density
                    strokeCap = Paint.Cap.ROUND
                    pathEffect = DashPathEffect(floatArrayOf(1f * density, 4f * density), 0f)
                }
                canvas.drawLine(left, y, left + pitch * 7f, y, line)
            }
            return bmp
        }

        private fun drawRing(sizePx: Int, fraction: Float, colors: WidgetPalette.Colors, density: Float): Bitmap {
            val s = sizePx.coerceIn(1, MAX_RING_PX)
            val bmp = Bitmap.createBitmap(s, s, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val stroke = maxOf(3f * density, s * 0.09f)
            val area = RectF(stroke / 2f, stroke / 2f, s - stroke / 2f, s - stroke / 2f)
            val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
                style = Paint.Style.STROKE
                strokeWidth = stroke
                strokeCap = Paint.Cap.ROUND
                color = colors.track
            }
            canvas.drawOval(area, paint)
            val sweep = 360f * fraction.coerceIn(0f, 1f)
            if (sweep > 0f) {
                paint.color = colors.accent
                canvas.drawArc(area, -90f, sweep, false, paint)
            }
            return bmp
        }

        private fun goalLabel(words: WidgetText.Words, goal: Goal): String = words.get("goal_${goal.period}")

        private fun goalProgress(words: WidgetText.Words, goal: Goal): String = when {
            goal.reached -> words.get("goal_reached")
            goal.period == "year" -> words.fill("goal_progress", "done" to goal.doneS.toString(), "target" to goal.targetS.toString())
            else -> words.fill(
                "goal_progress",
                "done" to WidgetPrefs.duration(goal.doneS),
                "target" to WidgetPrefs.duration(goal.targetS),
            )
        }

        // The small widget's pick, or the week when that goal is off.
        private fun smallPick(data: SharedPreferences, appWidgetId: Int, stats: Stats): String {
            val picked = WidgetPrefs.options(data, appWidgetId)?.optString("small", "week") ?: "week"
            return when (picked) {
                "today", "streak", "books", "week" -> picked
                "goal_daily", "goal_weekly", "goal_monthly", "goal_year" ->
                    if (stats.goal(picked.removePrefix("goal_")) != null) picked else "week"
                else -> "week"
            }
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
            val small = widthDp in 1 until SMALL_MAX_WIDTH_DP
            val strip = !small && heightDp in 1 until STRIP_MAX_HEIGHT_DP
            val layout = when {
                small -> R.layout.stats_widget_small
                strip -> R.layout.stats_widget_strip
                else -> R.layout.stats_widget
            }
            val views = RemoteViews(context.packageName, layout)

            // OnePlus and Nothing launchers add their own generous widget
            // padding, so zero ours out to avoid double-padding.
            val flush = Build.MANUFACTURER.lowercase() in setOf("oneplus", "nothing")
            if (flush) {
                views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            }
            val padDp = if (flush) 0 else 10
            val knownWidthDp = if (widthDp > 0) widthDp else 250
            val knownHeightDp = if (heightDp > 0) heightDp else 180
            val density = context.resources.displayMetrics.density
            val palette = WidgetPalette.read(context, widgetData, blackColors(widgetData))
            palette.background(views, R.id.stats_bg, "setImageResource", R.drawable.widget_background)
            val words = WidgetText.read(widgetData)
            val stats = readStats(widgetData)

            Log.d(
                "StatsWidget",
                "update id=$appWidgetId ${widthDp}x${heightDp}dp today=${stats.today}s week=${stats.week}s streak=${stats.streak}d booksYear=${stats.booksYear}"
            )

            when {
                small -> renderSmall(views, widgetData, appWidgetId, stats, words, palette, knownHeightDp, density)
                strip -> renderStrip(views, stats, words, palette)
                else -> renderFull(views, widgetData, appWidgetId, stats, words, palette, knownWidthDp, knownHeightDp, padDp, density)
            }

            views.setOnClickPendingIntent(
                R.id.widget_root,
                HomeWidgetLaunchIntent.getActivity(
                    context, MainActivity::class.java, Uri.parse("absorb://widget/stats")
                )
            )

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }

        // White and gray on black, with the app's accent as the dark theme
        // shows it for the active things.
        private fun blackColors(data: SharedPreferences): WidgetPalette.Colors = WidgetPalette.BLACK.copy(
            accent = WidgetPrefs.int(data, "widget_stats_accent", 0xFFFFFFFF.toInt()),
            track = 0x33FFFFFF,
        )

        private fun valueColors(views: RemoteViews, palette: WidgetPalette.Palette, values: IntArray, labels: IntArray) {
            for (id in values) palette.text(views, id, WidgetPalette.Role.ON_SURFACE)
            for (id in labels) palette.text(views, id, WidgetPalette.Role.ON_SURFACE_VARIANT)
        }

        // The streak takes the accent once today has been added to it.
        private fun streakColor(views: RemoteViews, palette: WidgetPalette.Palette, stats: Stats, id: Int) {
            val active = stats.today > 0 && stats.streak > 0
            palette.text(views, id, if (active) WidgetPalette.Role.ACCENT else WidgetPalette.Role.ON_SURFACE)
        }

        private fun renderStrip(views: RemoteViews, stats: Stats, words: WidgetText.Words, palette: WidgetPalette.Palette) {
            views.setTextViewText(R.id.widget_stat_today_value, formatTime(stats.today))
            views.setTextViewText(R.id.widget_stat_week_value, formatTime(stats.week))
            views.setTextViewText(R.id.widget_stat_streak_value, stats.streak.toString())
            views.setTextViewText(R.id.widget_stat_books_year_value, stats.booksYear.toString())
            views.setTextViewText(R.id.widget_stat_today_label, words.get("today"))
            views.setTextViewText(R.id.widget_stat_week_label, words.get("week"))
            views.setTextViewText(R.id.widget_stat_streak_label, words.get("streak"))
            views.setTextViewText(R.id.widget_stat_books_label, words.get("books"))
            valueColors(
                views, palette,
                intArrayOf(R.id.widget_stat_today_value, R.id.widget_stat_week_value, R.id.widget_stat_books_year_value),
                intArrayOf(R.id.widget_stat_today_label, R.id.widget_stat_week_label, R.id.widget_stat_streak_label, R.id.widget_stat_books_label),
            )
            streakColor(views, palette, stats, R.id.widget_stat_streak_value)
        }

        private fun renderFull(
            views: RemoteViews,
            data: SharedPreferences,
            appWidgetId: Int,
            stats: Stats,
            words: WidgetText.Words,
            palette: WidgetPalette.Palette,
            widthDp: Int,
            heightDp: Int,
            padDp: Int,
            density: Float,
        ) {
            views.setTextViewText(R.id.widget_stat_week_value, formatTime(stats.week))
            views.setTextViewText(R.id.widget_stat_today_value, formatTime(stats.today))
            views.setTextViewText(R.id.widget_stat_avg_value, formatTime(stats.average))
            views.setTextViewText(R.id.widget_stat_streak_value, stats.streak.toString())
            views.setTextViewText(R.id.widget_stat_books_year_value, stats.booksYear.toString())
            views.setTextViewText(R.id.widget_stat_week_label, words.get("week"))
            views.setTextViewText(R.id.widget_stat_today_label, words.get("today"))
            views.setTextViewText(R.id.widget_stat_avg_label, words.get("avg"))
            views.setTextViewText(R.id.widget_stat_streak_label, words.get("streak"))
            views.setTextViewText(R.id.widget_stat_books_label, words.get("books"))
            valueColors(
                views, palette,
                intArrayOf(
                    R.id.widget_stat_week_value, R.id.widget_stat_today_value, R.id.widget_stat_avg_value,
                    R.id.widget_stat_books_year_value, R.id.widget_stats_goal_label,
                ),
                intArrayOf(
                    R.id.widget_stat_week_label, R.id.widget_stat_change, R.id.widget_stat_today_label,
                    R.id.widget_stat_avg_label, R.id.widget_stat_streak_label, R.id.widget_stat_books_label,
                    R.id.widget_stats_goal_progress,
                ),
            )
            streakColor(views, palette, stats, R.id.widget_stat_streak_value)
            val change = stats.changePercent
            if (change == null) {
                views.setViewVisibility(R.id.widget_stat_change, View.GONE)
            } else {
                views.setTextViewText(R.id.widget_stat_change, changeText(words, change))
                views.setViewVisibility(R.id.widget_stat_change, View.VISIBLE)
            }

            val days = stats.days
            val below = heightDp >= BELOW_MIN_HEIGHT_DP
            val side = !below && widthDp >= SIDE_BARS_MIN_WIDTH_DP
            val barsView = when {
                days == null || stats.todayIndex !in 0..6 -> 0
                below -> R.id.widget_stats_bars_below
                side -> R.id.widget_stats_bars_side
                else -> 0
            }
            // Beside the bars there is room for three numbers, not four.
            views.setViewVisibility(R.id.widget_stat_books_cell, if (barsView == R.id.widget_stats_bars_side) View.GONE else View.VISIBLE)
            views.setViewVisibility(R.id.widget_stats_bars_side, if (barsView == R.id.widget_stats_bars_side) View.VISIBLE else View.GONE)
            views.setViewVisibility(R.id.widget_stats_bars_below, if (barsView == R.id.widget_stats_bars_below) View.VISIBLE else View.GONE)

            val goal = if (heightDp >= GOAL_MIN_HEIGHT_DP) fullGoal(data, appWidgetId, stats) else null
            if (goal == null) {
                views.setViewVisibility(R.id.widget_stats_goal_row, View.GONE)
            } else {
                views.setViewVisibility(R.id.widget_stats_goal_row, View.VISIBLE)
                views.setTextViewText(R.id.widget_stats_goal_label, goalLabel(words, goal))
                views.setTextViewText(R.id.widget_stats_goal_progress, goalProgress(words, goal))
                val ringPx = (32 * density).toInt()
                palette.bitmap(views, R.id.widget_stats_goal_ring) { drawRing(ringPx, goal.fraction, it, density) }
            }

            if (barsView != 0 && days != null) {
                val innerWidthDp = widthDp - padDp - 28
                val innerHeightDp = heightDp - padDp - 28
                val headerDp = 100
                val goalDp = if (goal != null) 46 else 0
                val barsWidthDp = if (below) innerWidthDp else (innerWidthDp - 12) / 2
                val barsHeightDp = if (below) innerHeightDp - headerDp - goalDp - 12 else headerDp - 10
                palette.bitmap(views, barsView) {
                    drawWeekBars(
                        (barsWidthDp.coerceAtLeast(40) * density).toInt(),
                        (barsHeightDp.coerceAtLeast(24) * density).toInt(),
                        days,
                        stats.todayIndex,
                        stats.average,
                        it,
                        density
                    )
                }
            }
        }

        // The goal the options picked, or the first that is on.
        private fun fullGoal(data: SharedPreferences, appWidgetId: Int, stats: Stats): Goal? {
            val picked = WidgetPrefs.options(data, appWidgetId)?.optString("small", "") ?: ""
            if (picked.startsWith("goal_")) stats.goal(picked.removePrefix("goal_"))?.let { return it }
            for (period in PERIODS) stats.goal(period)?.let { return it }
            return stats.goal("year")
        }

        private fun renderSmall(
            views: RemoteViews,
            data: SharedPreferences,
            appWidgetId: Int,
            stats: Stats,
            words: WidgetText.Words,
            palette: WidgetPalette.Palette,
            heightDp: Int,
            density: Float,
        ) {
            valueColors(
                views, palette,
                intArrayOf(R.id.stats_small_value, R.id.stats_small_ring_text),
                intArrayOf(R.id.stats_small_label, R.id.stats_small_sub),
            )
            views.setViewVisibility(R.id.stats_small_ring_box, View.GONE)
            views.setViewVisibility(R.id.stats_small_value, View.VISIBLE)
            views.setViewVisibility(R.id.stats_small_sub, View.GONE)
            val pick = smallPick(data, appWidgetId, stats)
            fun sub(text: String?) {
                if (text.isNullOrEmpty()) return
                views.setTextViewText(R.id.stats_small_sub, text)
                views.setViewVisibility(R.id.stats_small_sub, View.VISIBLE)
            }
            when (pick) {
                "today" -> {
                    views.setTextViewText(R.id.stats_small_value, formatTime(stats.today))
                    views.setTextViewText(R.id.stats_small_label, words.get("today"))
                }
                "streak" -> {
                    views.setTextViewText(R.id.stats_small_value, stats.streak.toString())
                    views.setTextViewText(R.id.stats_small_label, words.get("streak"))
                    streakColor(views, palette, stats, R.id.stats_small_value)
                }
                "books" -> {
                    views.setTextViewText(R.id.stats_small_value, stats.booksYear.toString())
                    views.setTextViewText(R.id.stats_small_label, words.get("books"))
                }
                "week" -> {
                    views.setTextViewText(R.id.stats_small_value, formatTime(stats.week))
                    views.setTextViewText(R.id.stats_small_label, words.get("week"))
                    stats.changePercent?.let { sub(changeText(words, it)) }
                }
                else -> {
                    val goal = stats.goal(pick.removePrefix("goal_")) ?: return
                    views.setViewVisibility(R.id.stats_small_value, View.GONE)
                    views.setViewVisibility(R.id.stats_small_ring_box, View.VISIBLE)
                    views.setTextViewText(R.id.stats_small_ring_text, "${(goal.fraction * 100).toInt()}%")
                    views.setTextViewText(R.id.stats_small_label, goalLabel(words, goal))
                    sub(goalProgress(words, goal))
                    // Short widgets get a smaller ring so the words still fit.
                    val ringDp = (heightDp - 80).coerceIn(32, 56)
                    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                        views.setViewLayoutWidth(R.id.stats_small_ring, ringDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
                        views.setViewLayoutHeight(R.id.stats_small_ring, ringDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
                    }
                    val ringPx = (ringDp * density).toInt()
                    palette.bitmap(views, R.id.stats_small_ring) { drawRing(ringPx, goal.fraction, it, density) }
                }
            }
        }
    }
}
