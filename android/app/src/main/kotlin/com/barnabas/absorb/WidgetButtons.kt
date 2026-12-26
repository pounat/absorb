package com.barnabas.absorb

import android.content.Context
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.os.SystemClock
import android.provider.Settings

// The adaptive widget's buttons, drawn as bitmaps: RemoteViews can only swap
// fixed drawables, and these take the playing cover's colors and change shape
// between paused and playing.
internal object WidgetButtons {
    enum class Icon { PLAY, PAUSE, NONE }

    data class Colors(val playFill: Int, val playInk: Int, val skipFill: Int, val skipInk: Int)

    // PILL squares off while playing; CIRCLE stays round; EXPRESSIVE morphs
    // from the play cookie to a soft square turned on its corner.
    enum class PlayStyle { PILL, CIRCLE, EXPRESSIVE }

    enum class BoxStyle { ROUNDED, CIRCLE, SOFT }

    // White pill, dark icon: what the buttons wear when the app has handed
    // over no colors for the book showing.
    private val plain = Colors(0xFFFFFFFF.toInt(), 0xFF1A1A1A.toInt(), 0x33FFFFFF, 0xFFFFFFFF.toInt())

    // Saved by the app as "aarrggbb,aarrggbb,aarrggbb,aarrggbb": play fill,
    // play icon, skip fill, skip icon.
    fun colors(widgetData: SharedPreferences): Colors {
        val saved = try {
            widgetData.getString("widget_control_colors", null)
        } catch (_: ClassCastException) {
            null
        }
        if (saved.isNullOrEmpty()) return plain
        val parts = saved.split(',')
        if (parts.size != 4) return plain
        return try {
            val c = parts.map { it.trim().toLong(16).toInt() }
            Colors(c[0], c[1], c[2], c[3])
        } catch (_: NumberFormatException) {
            plain
        }
    }

    // A pill at [morph] 0 that squares off into a rounded rectangle at 1,
    // with the icon drawn in.
    // [densityDpi] is the screen's own, so the bitmap is shown at its pixel
    // size even when the display size setting is not the default.
    fun drawPlay(
        widthPx: Int,
        heightPx: Int,
        morph: Float,
        icon: Icon,
        colors: Colors,
        densityDpi: Int,
        style: PlayStyle = PlayStyle.PILL,
    ): Bitmap {
        val w = widthPx.coerceAtLeast(1)
        val h = heightPx.coerceAtLeast(1)
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        bmp.density = densityDpi
        val canvas = Canvas(bmp)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = colors.playFill }
        val t = morph.coerceIn(0f, 1f)
        when (style) {
            PlayStyle.PILL -> {
                val radius = h * (0.5f - 0.2f * t)
                canvas.drawRoundRect(RectF(0f, 0f, w.toFloat(), h.toFloat()), radius, radius, paint)
            }
            PlayStyle.CIRCLE -> canvas.drawCircle(w / 2f, h / 2f, minOf(w, h) / 2f, paint)
            PlayStyle.EXPRESSIVE -> {
                val radius = minOf(w, h) / 2f
                canvas.save()
                canvas.translate(w / 2f, h / 2f)
                canvas.rotate(45f * t)
                canvas.scale(radius, radius)
                canvas.drawPath(WidgetLook.wavyPath(WidgetLook.PLAY_COOKIE, WidgetLook.SOFT_SQUARE, t), paint)
                canvas.restore()
            }
        }
        if (icon == Icon.NONE) return bmp

        // The icons' 24-unit drawings, scaled to a little over half the
        // height, or about half a round button.
        val unit = if (style == PlayStyle.PILL) h * 0.54f / 24f else minOf(w, h) * 0.49f / 24f
        val left = (w - 24f * unit) / 2f
        val top = (h - 24f * unit) / 2f
        paint.color = colors.playInk
        if (icon == Icon.PLAY) {
            val path = Path().apply {
                moveTo(left + 8f * unit, top + 5f * unit)
                lineTo(left + 8f * unit, top + 19f * unit)
                lineTo(left + 19f * unit, top + 12f * unit)
                close()
            }
            canvas.drawPath(path, paint)
        } else {
            canvas.drawRect(left + 6f * unit, top + 5f * unit, left + 10f * unit, top + 19f * unit, paint)
            canvas.drawRect(left + 14f * unit, top + 5f * unit, left + 18f * unit, top + 19f * unit, paint)
        }
        return bmp
    }

    fun drawSkipBox(
        widthPx: Int,
        heightPx: Int,
        colors: Colors,
        densityDpi: Int,
        style: BoxStyle = BoxStyle.ROUNDED,
    ): Bitmap {
        val w = widthPx.coerceAtLeast(1)
        val h = heightPx.coerceAtLeast(1)
        val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
        bmp.density = densityDpi
        val canvas = Canvas(bmp)
        val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = colors.skipFill }
        when (style) {
            BoxStyle.ROUNDED -> {
                val radius = minOf(w, h) * 0.32f
                canvas.drawRoundRect(RectF(0f, 0f, w.toFloat(), h.toFloat()), radius, radius, paint)
            }
            BoxStyle.CIRCLE -> canvas.drawCircle(w / 2f, h / 2f, minOf(w, h) / 2f * 0.84f, paint)
            BoxStyle.SOFT -> {
                val radius = minOf(w, h) / 2f * 0.98f
                canvas.translate(w / 2f, h / 2f)
                canvas.rotate(45f)
                canvas.scale(radius, radius)
                canvas.drawPath(WidgetLook.wavyPath(WidgetLook.SOFT_SQUARE), paint)
            }
        }
        return bmp
    }

    // Where one widget's play shape is on the way between the two, and how to
    // draw the next step of it.
    private class Morph(var shown: Float) {
        var from = shown
        var target = shown
        var startedAt = 0L
        var lengthMs = 0L
        var moving = false
        var frame: ((Float) -> Unit)? = null
        var settled: (() -> Unit)? = null
    }

    data class Shape(val morph: Float, val moving: Boolean)

    private const val MORPH_MS = 280L
    private const val FRAME_MS = 16L
    private const val PREFS = "widget_buttons"

    private val handler = Handler(Looper.getMainLooper())
    private val morphs = HashMap<Int, Morph>()
    private var stepping = false

    // The shape to draw for widget [id] right now. Asking for the other state
    // than the one it shows starts the change: [frame] is called with each
    // step in between and [settled] once at the end, which is when the widget
    // should be drawn in full again. While a change runs the caller's views
    // are steps too, so they must not replace the widget's kept ones.
    fun playShape(
        context: Context,
        id: Int,
        playing: Boolean,
        widgetData: SharedPreferences,
        frame: (Float) -> Unit,
        settled: () -> Unit,
    ): Shape {
        val target = if (playing) 1f else 0f
        val prefs = context.applicationContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
        val morph = morphs.getOrPut(id) { Morph(prefs.getFloat("shape_$id", target)) }
        if (morph.target != target) {
            val lengthMs = morphLengthMs(context, widgetData)
            morph.target = target
            if (lengthMs <= 0L) {
                morph.shown = target
                morph.moving = false
            } else {
                morph.from = morph.shown
                morph.startedAt = SystemClock.uptimeMillis()
                morph.lengthMs = lengthMs
                morph.moving = true
            }
        }
        if (!morph.moving) {
            morph.frame = null
            morph.settled = null
            if (prefs.getFloat("shape_$id", -1f) != target) {
                prefs.edit().putFloat("shape_$id", target).apply()
            }
            return Shape(target, false)
        }
        morph.frame = frame
        morph.settled = settled
        if (!stepping) {
            stepping = true
            handler.postDelayed(stepRunnable, FRAME_MS)
        }
        return Shape(morph.shown, true)
    }

    fun forget(context: Context, ids: IntArray) {
        val edit = context.applicationContext.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
        for (id in ids) {
            morphs.remove(id)
            edit.remove("shape_$id")
        }
        edit.apply()
    }

    // 0 when nothing should move: the screen is off, the system has animations
    // turned off, or the app's own Animations setting is Off.
    private fun morphLengthMs(context: Context, widgetData: SharedPreferences): Long {
        val power = context.getSystemService(Context.POWER_SERVICE) as? PowerManager
        if (power != null && !power.isInteractive) return 0L
        val scale = try {
            Settings.Global.getFloat(context.contentResolver, Settings.Global.ANIMATOR_DURATION_SCALE, 1f)
        } catch (_: Exception) {
            1f
        }
        if (scale <= 0f) return 0L
        val level = try {
            widgetData.getString("widget_motion", null)
        } catch (_: ClassCastException) {
            null
        }
        return when (level) {
            "off" -> 0L
            "faster" -> MORPH_MS / 2
            else -> MORPH_MS
        }
    }

    private val stepRunnable = object : Runnable {
        override fun run() {
            val now = SystemClock.uptimeMillis()
            var anyMoving = false
            // A step can end in a full redraw that asks for a shape again, so
            // work from a copy.
            for ((_, morph) in morphs.entries.toList()) {
                if (!morph.moving) continue
                val t = ((now - morph.startedAt).toFloat() / morph.lengthMs.coerceAtLeast(1L)).coerceIn(0f, 1f)
                if (t >= 1f) {
                    morph.shown = morph.target
                    morph.moving = false
                    val done = morph.settled
                    morph.frame = null
                    morph.settled = null
                    try {
                        done?.invoke()
                    } catch (e: Exception) {
                        android.util.Log.e("WidgetButtons", "settle failed", e)
                    }
                    continue
                }
                // Ease out: quick off the mark, gentle into the new shape.
                val eased = 1f - (1f - t) * (1f - t) * (1f - t)
                morph.shown = morph.from + (morph.target - morph.from) * eased
                anyMoving = true
                try {
                    morph.frame?.invoke(morph.shown)
                } catch (e: Exception) {
                    android.util.Log.e("WidgetButtons", "frame failed", e)
                }
            }
            if (anyMoving || morphs.values.any { it.moving }) {
                handler.postDelayed(this, FRAME_MS)
            } else {
                stepping = false
            }
        }
    }
}
