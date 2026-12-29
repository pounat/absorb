package com.barnabas.absorb

import android.content.Context
import android.content.SharedPreferences
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.drawable.Icon
import android.os.Build
import android.widget.RemoteViews
import java.io.File
import kotlin.math.cos
import kotlin.math.sin

// The playing card's look for the home screen widgets: a background picture
// and nine colors the app saves for dark and light, and whether the
// Expressive look is on. Every read can be missing or malformed, so each
// falls back to the plain dark look the widgets had before.
internal object WidgetLook {
    data class Colors(
        val surface: Int,
        val onSurface: Int,
        val onSurfaceVariant: Int,
        val accent: Int,
        val playFill: Int,
        val playInk: Int,
        val skipFill: Int,
        val skipInk: Int,
        val track: Int,
    ) {
        val buttons: WidgetButtons.Colors get() = WidgetButtons.Colors(playFill, playInk, skipFill, skipInk)
    }

    class Variant(val background: String?, val colors: Colors)

    class Look(val light: Variant, val dark: Variant, val expressive: Boolean, val controlShapes: Boolean)

    // One variant for both, or a day and a night one the launcher picks
    // between by itself (Android 12 and up).
    class Slots(val day: Variant, val night: Variant?)

    private val plainColors = Colors(
        surface = 0xCC000000.toInt(),
        onSurface = 0xFFFFFFFF.toInt(),
        onSurfaceVariant = 0xCCFFFFFF.toInt(),
        accent = 0xFFFFFFFF.toInt(),
        playFill = 0xFFFFFFFF.toInt(),
        playInk = 0xFF1A1A1A.toInt(),
        skipFill = 0x33FFFFFF,
        skipInk = 0xFFFFFFFF.toInt(),
        track = 0x66FFFFFF,
    )
    private val plain = Variant(null, plainColors)

    private fun string(data: SharedPreferences, key: String): String? = try {
        data.getString(key, null)
    } catch (_: ClassCastException) {
        null
    }

    private fun bool(data: SharedPreferences, key: String, fallback: Boolean): Boolean = try {
        data.getBoolean(key, fallback)
    } catch (_: ClassCastException) {
        fallback
    }

    fun parseColors(text: String?): Colors? {
        if (text.isNullOrEmpty()) return null
        val parts = text.split(',')
        if (parts.size != 9) return null
        val c = IntArray(9)
        for ((i, part) in parts.withIndex()) {
            val hex = part.trim()
            if (hex.length != 8) return null
            c[i] = hex.toLongOrNull(16)?.toInt() ?: return null
        }
        return Colors(c[0], c[1], c[2], c[3], c[4], c[5], c[6], c[7], c[8])
    }

    private fun variant(data: SharedPreferences, background: String, colors: String): Variant? {
        val parsed = parseColors(string(data, colors)) ?: return null
        return Variant(string(data, background)?.takeIf { it.isNotEmpty() }, parsed)
    }

    fun read(data: SharedPreferences): Look {
        val savedDark = variant(data, "widget_look_bg_dark", "widget_look_colors_dark")
        val savedLight = variant(data, "widget_look_bg_light", "widget_look_colors_light")
        val dark = savedDark ?: savedLight ?: plain
        val light = savedLight ?: savedDark ?: plain
        val expressive = bool(data, "widget_look_expressive", false)
        val shapes = bool(data, "widget_look_control_shapes", true)
        return when (string(data, "widget_look_theme")) {
            "dark" -> Look(dark, dark, expressive, shapes)
            "light" -> Look(light, light, expressive, shapes)
            else -> Look(light, dark, expressive, shapes)
        }
    }

    // The theme's own colors and no picture, for a book that is not the
    // playing one. Until the app saves them, the playing look's colors.
    fun readPlain(data: SharedPreferences): Look {
        val look = read(data)
        val savedDark = parseColors(string(data, "widget_look_plain_dark"))?.let { Variant(null, it) }
        val savedLight = parseColors(string(data, "widget_look_plain_light"))?.let { Variant(null, it) }
        val dark = savedDark ?: savedLight ?: Variant(null, look.dark.colors)
        val light = savedLight ?: savedDark ?: Variant(null, look.light.colors)
        return when (string(data, "widget_look_theme")) {
            "dark" -> Look(dark, dark, look.expressive, look.controlShapes)
            "light" -> Look(light, light, look.expressive, look.controlShapes)
            else -> Look(light, dark, look.expressive, look.controlShapes)
        }
    }

    fun nightNow(context: Context): Boolean =
        (context.resources.configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK) == Configuration.UI_MODE_NIGHT_YES

    fun current(context: Context, look: Look): Variant = if (nightNow(context)) look.dark else look.light

    fun slots(context: Context, look: Look): Slots = when {
        Build.VERSION.SDK_INT < Build.VERSION_CODES.S -> Slots(current(context, look), null)
        look.light === look.dark -> Slots(look.dark, null)
        else -> Slots(look.light, look.dark)
    }

    fun setBitmap(views: RemoteViews, id: Int, slots: Slots, draw: (Variant) -> Bitmap) {
        val day = draw(slots.day)
        val night = slots.night?.let(draw)
        if (night != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            views.setIcon(id, "setImageIcon", Icon.createWithBitmap(day), Icon.createWithBitmap(night))
        } else {
            views.setImageViewBitmap(id, day)
        }
    }

    fun setColor(views: RemoteViews, id: Int, method: String, slots: Slots, pick: (Colors) -> Int) {
        val day = pick(slots.day.colors)
        val night = slots.night?.let { pick(it.colors) }
        if (night != null && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            views.setColorInt(id, method, day, night)
        } else {
            views.setInt(id, method, day)
        }
    }

    fun setTint(views: RemoteViews, id: Int, method: String, slots: Slots, pick: (Colors) -> Int) {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return
        val day = ColorStateList.valueOf(pick(slots.day.colors))
        val night = slots.night?.let { ColorStateList.valueOf(pick(it.colors)) }
        if (night != null) {
            views.setColorStateList(id, method, day, night)
        } else {
            views.setColorStateList(id, method, day)
        }
    }

    // The launcher's own widget corner on Android 12 and up.
    fun cornerRadiusDp(context: Context): Float {
        val density = context.resources.displayMetrics.density
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            try {
                return context.resources.getDimension(android.R.dimen.system_app_widget_background_radius) / density
            } catch (_: Exception) {
            }
        }
        return 24f
    }

    // Longest edge of the background handed to RemoteViews: it is a blur or
    // soft shapes, so more pixels would only make the update heavier.
    private const val MAX_BACKGROUND_PX = 360

    private fun decode(path: String?): Bitmap? {
        if (path.isNullOrEmpty()) return null
        return try {
            val file = File(path)
            if (!file.isFile) return null
            val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeFile(file.absolutePath, bounds)
            if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null
            var sample = 1
            while (maxOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= 1024) sample *= 2
            BitmapFactory.decodeFile(file.absolutePath, BitmapFactory.Options().apply { inSampleSize = sample })
        } catch (e: Exception) {
            android.util.Log.e("WidgetLook", "background unreadable", e)
            null
        } catch (e: OutOfMemoryError) {
            null
        }
    }

    // The variant's background cut to the widget's shape with rounded
    // corners, over its surface color. With no picture it is the surface
    // alone.
    fun background(variant: Variant, widthDp: Int, heightDp: Int, radiusDp: Float, density: Float): Bitmap {
        val wDp = widthDp.coerceAtLeast(40)
        val hDp = heightDp.coerceAtLeast(40)
        val scale = minOf(density, MAX_BACKGROUND_PX.toFloat() / maxOf(wDp, hDp))
        val outW = (wDp * scale).toInt().coerceAtLeast(1)
        val outH = (hDp * scale).toInt().coerceAtLeast(1)
        val output = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888)
        val canvas = Canvas(output)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
        paint.color = variant.colors.surface
        val radius = radiusDp * scale
        val area = RectF(0f, 0f, outW.toFloat(), outH.toFloat())
        canvas.drawRoundRect(area, radius, radius, paint)
        val picture = decode(variant.background) ?: return output
        val aspect = outW.toFloat() / outH
        var cutW = picture.width
        var cutH = picture.height
        if (cutW.toFloat() / cutH > aspect) {
            cutW = (cutH * aspect).toInt().coerceIn(1, picture.width)
        } else {
            cutH = (cutW / aspect).toInt().coerceIn(1, picture.height)
        }
        val left = (picture.width - cutW) / 2
        val top = (picture.height - cutH) / 2
        paint.color = 0xFF000000.toInt()
        paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP)
        canvas.drawBitmap(picture, Rect(left, top, left + cutW, top + cutH), area, paint)
        picture.recycle()
        return output
    }

    // A round shape with soft bumps around its edge, as the app draws its
    // Expressive shapes: [lobes] bumps, [depth] how deep the dips go.
    class WavyShape(val lobes: Int, val depth: Float) {
        fun radiusAt(angle: Double): Double = 1.0 - depth + depth * cos(lobes * angle)
    }

    val CIRCLE = WavyShape(1, 0f)
    val SOFT_SQUARE = WavyShape(4, 0.045f)
    val PLAY_COOKIE = WavyShape(8, 0.055f)

    private const val SAMPLES = 144

    // The outline of [a] morphed toward [b] by [t], centred on the origin
    // with a radius of 1 at its widest.
    fun wavyPath(a: WavyShape, b: WavyShape? = null, t: Float = 0f): Path {
        val path = Path()
        for (i in 0 until SAMPLES) {
            val angle = i.toDouble() / SAMPLES * Math.PI * 2
            var r = a.radiusAt(angle)
            if (b != null) r += (b.radiusAt(angle) - r) * t
            val x = (r * cos(angle)).toFloat()
            val y = (r * sin(angle)).toFloat()
            if (i == 0) path.moveTo(x, y) else path.lineTo(x, y)
        }
        path.close()
        return path
    }
}
