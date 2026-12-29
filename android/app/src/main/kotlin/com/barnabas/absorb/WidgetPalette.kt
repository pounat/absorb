package com.barnabas.absorb

import android.content.Context
import android.content.SharedPreferences
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.drawable.Icon
import android.os.Build
import android.util.Log
import android.widget.RemoteViews

// Colors for the widgets that are black by default: the black look, or on
// Android 12 and up the phone's own colors when the app's setting asks for
// them. A missing or unknown setting, older Android, or anything that fails
// to read gives the black look.
internal object WidgetPalette {
    data class Colors(
        val onSurface: Int,
        val onSurfaceVariant: Int,
        val accent: Int,
        val onAccent: Int,
        val track: Int,
    )

    enum class Role(val res: Int) {
        ON_SURFACE(R.color.widget_system_on_surface),
        ON_SURFACE_VARIANT(R.color.widget_system_on_surface_variant),
        ACCENT(R.color.widget_system_accent),
        ON_ACCENT(R.color.widget_system_on_accent),
        TRACK(R.color.widget_system_track);

        fun of(colors: Colors): Int = when (this) {
            ON_SURFACE -> colors.onSurface
            ON_SURFACE_VARIANT -> colors.onSurfaceVariant
            ACCENT -> colors.accent
            ON_ACCENT -> colors.onAccent
            TRACK -> colors.track
        }
    }

    val BLACK = Colors(
        onSurface = 0xFFFFFFFF.toInt(),
        onSurfaceVariant = 0x99FFFFFF.toInt(),
        accent = 0xFFFFFFFF.toInt(),
        onAccent = 0xFF1A1A1A.toInt(),
        track = 0x66FFFFFF,
    )

    fun wantsSystem(data: SharedPreferences): Boolean =
        Build.VERSION.SDK_INT >= Build.VERSION_CODES.S &&
            WidgetPrefs.string(data, "widget_colors") == "system"

    private fun resolve(context: Context, night: Boolean): Colors {
        val config = Configuration(context.resources.configuration)
        val mode = if (night) Configuration.UI_MODE_NIGHT_YES else Configuration.UI_MODE_NIGHT_NO
        config.uiMode = (config.uiMode and Configuration.UI_MODE_NIGHT_MASK.inv()) or mode
        val themed = context.createConfigurationContext(config)
        return Colors(
            onSurface = themed.getColor(R.color.widget_system_on_surface),
            onSurfaceVariant = themed.getColor(R.color.widget_system_on_surface_variant),
            accent = themed.getColor(R.color.widget_system_accent),
            onAccent = themed.getColor(R.color.widget_system_on_accent),
            track = themed.getColor(R.color.widget_system_track),
        )
    }

    fun read(context: Context, data: SharedPreferences, black: Colors = BLACK): Palette {
        if (!wantsSystem(data)) return Palette(black, null, null)
        return try {
            Palette(black, resolve(context, false), resolve(context, true))
        } catch (e: Exception) {
            Log.e("WidgetPalette", "system colors unreadable, staying black", e)
            Palette(black, null, null)
        }
    }

    class Palette(val black: Colors, private val day: Colors?, private val night: Colors?) {
        val system: Boolean get() = day != null && night != null

        // Launchers reuse a widget's views between updates, so once the
        // system colors could have been set (Android 12 and up) the black
        // look is set again instead of left to the layout.
        val resets: Boolean get() = system || Build.VERSION.SDK_INT >= Build.VERSION_CODES.S

        fun text(views: RemoteViews, id: Int, role: Role, blackColor: Int = role.of(black)) {
            if (system) {
                views.setColor(id, "setTextColor", role.res)
            } else {
                views.setTextColor(id, blackColor)
            }
        }

        // A tint list by [method]; the black look clears it, or sets
        // [blackTint] when the layout has one of its own.
        fun tint(views: RemoteViews, id: Int, method: String, role: Role, blackTint: Int? = null) {
            if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return
            when {
                system -> views.setColorStateList(id, method, role.res)
                blackTint != null -> views.setColorStateList(id, method, ColorStateList.valueOf(blackTint))
                else -> views.setColorStateList(id, method, null as ColorStateList?)
            }
        }

        fun background(views: RemoteViews, id: Int, method: String, blackRes: Int) {
            views.setInt(id, method, if (system) R.drawable.widget_background_system else blackRes)
        }

        // A light and a dark picture the launcher picks between by itself,
        // or the black one.
        fun bitmap(views: RemoteViews, id: Int, draw: (Colors) -> Bitmap) {
            val d = day
            val n = night
            if (d != null && n != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                try {
                    views.setIcon(id, "setImageIcon", Icon.createWithBitmap(draw(d)), Icon.createWithBitmap(draw(n)))
                    return
                } catch (e: Exception) {
                    Log.e("WidgetPalette", "system picture failed, drawing it black", e)
                }
            }
            views.setImageViewBitmap(id, draw(black))
        }
    }

    // The card, words and buttons of the Now playing and Now playing bar
    // widgets. [faint] holds each dimmer line with its black color.
    fun paintPlayer(views: RemoteViews, palette: Palette, faint: List<Pair<Int, Int>>) {
        if (!palette.resets) return
        palette.background(views, R.id.widget_root, "setBackgroundResource", R.drawable.widget_background)
        palette.text(views, R.id.widget_title, Role.ON_SURFACE)
        for ((id, blackColor) in faint) palette.text(views, id, Role.ON_SURFACE_VARIANT, blackColor)
        palette.text(views, R.id.widget_skip_back_text, Role.ON_SURFACE)
        palette.text(views, R.id.widget_skip_forward_text, Role.ON_SURFACE)
        palette.tint(views, R.id.widget_skip_back_icon, "setImageTintList", Role.ON_SURFACE)
        palette.tint(views, R.id.widget_skip_forward_icon, "setImageTintList", Role.ON_SURFACE)
        palette.tint(views, R.id.widget_play_pause, "setBackgroundTintList", Role.ACCENT)
        palette.tint(views, R.id.widget_play_pause, "setImageTintList", Role.ON_ACCENT)
        palette.tint(views, R.id.widget_play_pending, "setIndeterminateTintList", Role.ON_ACCENT, 0xFF1A1A1A.toInt())
    }
}
