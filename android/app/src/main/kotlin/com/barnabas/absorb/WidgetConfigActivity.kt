package com.barnabas.absorb

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.net.Uri
import android.os.Bundle
import android.util.Log
import es.antonborri.home_widget.HomeWidgetLaunchIntent

// The launcher's edit button for a placed widget. The options page lives in
// the app, so this hands the widget over to it and steps aside.
class WidgetConfigActivity : Activity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val id = intent?.extras?.getInt(AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
            ?: AppWidgetManager.INVALID_APPWIDGET_ID
        val kind = if (id == AppWidgetManager.INVALID_APPWIDGET_ID) null else kindOf(id)
        if (kind == null) {
            setResult(RESULT_CANCELED)
            finish()
            return
        }
        setResult(RESULT_OK, Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, id))
        val uri = Uri.Builder()
            .scheme("absorb")
            .authority("widget")
            .path("/configure")
            .appendQueryParameter("id", id.toString())
            .appendQueryParameter("kind", kind)
            .build()
        try {
            startActivity(
                Intent(this, MainActivity::class.java).apply {
                    action = HomeWidgetLaunchIntent.HOME_WIDGET_LAUNCH_ACTION
                    data = uri
                    addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
                }
            )
        } catch (e: Exception) {
            Log.e("WidgetConfigActivity", "could not open the app", e)
        }
        finish()
    }

    private fun kindOf(id: Int): String? {
        val provider = try {
            AppWidgetManager.getInstance(this).getAppWidgetInfo(id)?.provider
        } catch (e: Exception) {
            null
        } ?: return null
        if (provider.packageName != packageName) return null
        return when (provider.className) {
            ContinueWidget::class.java.name -> "continue"
            StatsWidget::class.java.name -> "stats"
            else -> null
        }
    }
}
