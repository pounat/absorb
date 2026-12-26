package com.barnabas.absorb

import android.content.Context
import android.content.SharedPreferences
import es.antonborri.home_widget.HomeWidgetPlugin
import org.json.JSONArray
import org.json.JSONObject

// The words the widgets show, in the app's language once the app has saved
// them, English until then.
internal object WidgetText {
    private val english = mapOf(
        "left" to "{time} left",
        "chapter_left" to "{time} left in chapter",
        "empty" to "Nothing to continue",
        "continue" to "Continue listening",
        "today" to "Today",
        "week" to "This week",
        "avg" to "Daily average",
        "streak" to "Day streak",
        "books" to "Books this year",
        "change" to "{percent} on last week",
        "goal_daily" to "Daily goal",
        "goal_weekly" to "Weekly goal",
        "goal_monthly" to "Monthly goal",
        "goal_year" to "Reading challenge",
        "goal_progress" to "{done} / {target}",
        "goal_reached" to "Goal reached",
    )

    class Words(private val saved: JSONObject?) {
        fun get(key: String): String {
            val text = saved?.optString(key, "")?.takeIf { it.isNotBlank() }
            return text ?: english[key] ?: ""
        }

        fun fill(key: String, vararg values: Pair<String, String>): String {
            var text = get(key)
            for ((name, value) in values) text = text.replace("{$name}", value)
            return text
        }
    }

    fun read(data: SharedPreferences): Words = Words(WidgetPrefs.json(data, "widget_text"))
}

internal object WidgetPrefs {
    fun string(data: SharedPreferences, key: String): String? = try {
        data.getString(key, null)
    } catch (_: ClassCastException) {
        null
    }

    // The plugin keeps a Dart int as a long once it is past Int32.
    fun int(data: SharedPreferences, key: String, fallback: Int): Int {
        if (!data.contains(key)) return fallback
        return try {
            data.getInt(key, fallback)
        } catch (_: ClassCastException) {
            try {
                data.getLong(key, fallback.toLong()).toInt()
            } catch (_: ClassCastException) {
                fallback
            }
        }
    }

    fun bool(data: SharedPreferences, key: String, fallback: Boolean): Boolean = try {
        data.getBoolean(key, fallback)
    } catch (_: ClassCastException) {
        fallback
    }

    fun json(data: SharedPreferences, key: String): JSONObject? {
        val text = string(data, key)
        if (text.isNullOrBlank()) return null
        return try {
            JSONObject(text)
        } catch (_: Exception) {
            null
        }
    }

    fun jsonArray(data: SharedPreferences, key: String): JSONArray? {
        val text = string(data, key)
        if (text.isNullOrBlank()) return null
        return try {
            JSONArray(text)
        } catch (_: Exception) {
            null
        }
    }

    // A placed widget's own options, saved by the app under its id.
    fun options(data: SharedPreferences, appWidgetId: Int): JSONObject? = json(data, "widget_cfg_$appWidgetId")

    fun forgetOptions(context: Context, appWidgetIds: IntArray) {
        try {
            val edit = HomeWidgetPlugin.getData(context).edit()
            for (id in appWidgetIds) edit.remove("widget_cfg_$id")
            edit.apply()
        } catch (e: Exception) {
            android.util.Log.e("WidgetPrefs", "forget options failed", e)
        }
    }

    // Seconds as "5h 3m", "12m" or "0m".
    fun duration(seconds: Long): String {
        if (seconds <= 0) return "0m"
        val hours = seconds / 3600
        val minutes = (seconds % 3600) / 60
        return when {
            hours > 0 && minutes > 0 -> "${hours}h ${minutes}m"
            hours > 0 -> "${hours}h"
            minutes > 0 -> "${minutes}m"
            else -> "<1m"
        }
    }
}
