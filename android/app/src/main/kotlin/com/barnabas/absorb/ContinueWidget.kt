package com.barnabas.absorb

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.Intent
import android.content.SharedPreferences
import android.graphics.Bitmap
import android.graphics.BitmapFactory
import android.graphics.Canvas
import android.graphics.LinearGradient
import android.graphics.Paint
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Shader
import android.net.Uri
import android.os.Build
import android.os.Bundle
import android.util.TypedValue
import android.view.View
import android.widget.RemoteViews
import es.antonborri.home_widget.HomeWidgetLaunchIntent
import es.antonborri.home_widget.HomeWidgetPlugin
import java.io.File
import kotlin.math.ceil

// Books to pick up again, always over their covers: one big card, the card
// with a list under it, a list, a row of covers, or only covers on the
// smallest sizes. The books come from the app's saved list; the playing one
// moves live.
class ContinueWidget : AppWidgetProvider() {

    override fun onUpdate(context: Context, appWidgetManager: AppWidgetManager, appWidgetIds: IntArray) {
        for (appWidgetId in appWidgetIds) {
            try {
                updateWidget(context, appWidgetManager, appWidgetId)
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "updateWidget failed", e)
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
            android.util.Log.e("ContinueWidget", "resize update failed", e)
        }
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        WidgetPrefs.forgetOptions(context, appWidgetIds)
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
        const val ACTION_TOGGLE_PLAYBACK = "com.barnabas.absorb.ACTION_TOGGLE_PLAYBACK_CONTINUE"

        // Bitmap edges handed to RemoteViews; an oversized bitmap makes the
        // whole update fail without a word. Seven covers at this cap stay
        // far inside what one update may carry.
        private const val MAX_BACKGROUND_PX = 360
        private const val MAX_ITEM_COVER_PX = 320
        private const val BLUR_SMALL_PX = 8
        private const val BLUR_OUT_PX = 160

        private const val MAX_BOOKS = 7

        private const val CARD_PAD_DP = 14
        private const val BOOKS_PAD_DP = 12
        // The list under the big card: its top and bottom padding.
        private const val FEATURED_LIST_PAD_DP = 14
        private const val PLAY_GAP_DP = 10
        private const val MIN_TEXT_BESIDE_PLAY_DP = 80
        // A bottom corner the user picked is kept down to this much text.
        private const val MIN_TEXT_BESIDE_PICKED_DP = 48

        // A cover's width over its height is kept between these.
        private const val COVER_MIN_RATIO = 0.6f
        private const val COVER_MAX_RATIO = 1.0f
        // And a background's, beyond which the view crops it.
        private const val BG_MIN_ASPECT = 0.4f
        private const val BG_MAX_ASPECT = 2.5f

        private const val ROW_PAD_DP = 8
        private const val ROW_MARGINS_DP = 20
        private const val ROW_TEXT_MIN_DP = 56

        private const val TILE_PAD_DP = 8
        // Covers only: tighter padding so the covers get the room.
        private const val COVERS_PAD_DP = 6
        private const val COVERS_TILE_PAD_DP = 6
        // A list row's text column below this gets smaller titles and, from
        // Android 12, narrower margins.
        private const val NARROW_TEXT_DP = 110
        private const val NARROW_MARGIN_DP = 6
        private const val TILE_LINE_DP = 8
        private const val TILE_TEXT_MIN_DP = 64
        private const val TILE_COVER_MAX_DP = 170
        private const val TILE_PLAY_MIN_COVER_DP = 64
        private const val LINE_GAP_DP = 6
        private const val COVER_MIN_DP = 36
        private const val TEXT_COVER_MIN_DP = 44
        private const val MAX_GRID_LINES = 7

        private const val OTHER_FILL = 0x99FFFFFF.toInt()
        private val grayButtons = WidgetButtons.Colors(0x33FFFFFF, 0xFFFFFFFF.toInt(), 0x33FFFFFF, 0xFFFFFFFF.toInt())

        const val CORNER_TOP_LEFT = "topLeft"
        const val CORNER_TOP_RIGHT = "topRight"
        const val CORNER_BOTTOM_LEFT = "bottomLeft"
        const val CORNER_BOTTOM_RIGHT = "bottomRight"
        private val CORNERS = setOf(CORNER_TOP_LEFT, CORNER_TOP_RIGHT, CORNER_BOTTOM_LEFT, CORNER_BOTTOM_RIGHT)
        private val LAYOUTS = setOf("auto", "single", "featured", "list", "row")

        private fun isTop(corner: String?) = corner == CORNER_TOP_LEFT || corner == CORNER_TOP_RIGHT

        private class PlaySlot(val corner: String, val frame: Int, val button: Int, val pending: Int)

        private fun playSlots(): List<PlaySlot> = listOf(
            PlaySlot(CORNER_TOP_LEFT, R.id.cont_play_tl_slot, R.id.cont_play_tl, R.id.cont_play_tl_pending),
            PlaySlot(CORNER_TOP_RIGHT, R.id.cont_play_tr_slot, R.id.cont_play_tr, R.id.cont_play_tr_pending),
            PlaySlot(CORNER_BOTTOM_LEFT, R.id.cont_play_bl_slot, R.id.cont_play_bl, R.id.cont_play_bl_pending),
            PlaySlot(CORNER_BOTTOM_RIGHT, R.id.cont_play_br_slot, R.id.cont_play_br, R.id.cont_play_br_pending),
        )

        class Book(
            val id: String,
            val episodeId: String?,
            val title: String,
            val author: String,
            val chapter: String,
            val progress: Float,
            val leftS: Long,
            val chapterLeftS: Long?,
            val cover: String?,
        ) {
            val key: String get() = if (episodeId == null) id else "$id|$episodeId"
        }

        class Options(val book: String, val chapterLeft: Boolean, val playCorner: String, val layout: String)

        private enum class Layout { SINGLE, FEATURED, LIST, ROW, COVERS }

        fun readBooks(data: SharedPreferences): List<Book> {
            val array = WidgetPrefs.jsonArray(data, "widget_books") ?: return emptyList()
            val books = ArrayList<Book>()
            for (i in 0 until array.length()) {
                val o = array.optJSONObject(i) ?: continue
                val id = o.optString("id", "")
                val title = o.optString("title", "")
                if (id.isEmpty() || title.isEmpty()) continue
                val ep = if (o.isNull("ep")) null else o.optString("ep", "").takeIf { it.isNotEmpty() }
                val progress = o.optDouble("progress", 0.0).let { if (it.isNaN()) 0.0 else it }.toFloat().coerceIn(0f, 1f)
                val chapter = if (o.isNull("chapterLeftS")) null else o.optLong("chapterLeftS", -1L).takeIf { it >= 0 }
                books.add(
                    Book(
                        id = id,
                        episodeId = ep,
                        title = title,
                        author = if (o.isNull("author")) "" else o.optString("author", "").trim(),
                        chapter = if (o.isNull("chapter")) "" else o.optString("chapter", "").trim(),
                        progress = progress,
                        leftS = o.optLong("leftS", 0L).coerceAtLeast(0L),
                        chapterLeftS = chapter,
                        cover = o.optString("cover", "").takeIf { it.isNotEmpty() },
                    )
                )
            }
            return books
        }

        fun readOptions(data: SharedPreferences, appWidgetId: Int): Options {
            val o = WidgetPrefs.options(data, appWidgetId)
            val book = o?.optString("book", "recent")?.takeIf { it.isNotBlank() } ?: "recent"
            val corner = o?.opt("playCorner") as? String
            val layout = o?.opt("layout") as? String
            return Options(
                book = book,
                chapterLeft = o?.optBoolean("chapterLeft", false) ?: false,
                playCorner = if (corner != null && corner in CORNERS) corner else CORNER_TOP_RIGHT,
                layout = if (layout != null && layout in LAYOUTS) layout else "auto",
            )
        }

        // The picked book while it is still in the list, otherwise the last
        // played, then the rest in the saved order.
        private fun orderedBooks(books: List<Book>, options: Options): List<Book> {
            val first = (if (options.book != "recent") books.firstOrNull { it.key == options.book } else null)
                ?: books.firstOrNull()
                ?: return emptyList()
            return (listOf(first) + books.filter { it.key != first.key }).take(MAX_BOOKS)
        }

        private class Size(val widthDp: Int, val heightDp: Int, padDp: Int, val bare: Boolean, val fontScale: Float) {
            val cardW = (widthDp - padDp).coerceAtLeast(40)
            val cardH = (heightDp - padDp).coerceAtLeast(40)
            val booksW = (cardW - BOOKS_PAD_DP * 2).coerceAtLeast(24)
            val booksH = (cardH - BOOKS_PAD_DP * 2).coerceAtLeast(24).toFloat()
            val coversW = (cardW - COVERS_PAD_DP * 2).coerceAtLeast(24)
            val coversH = (cardH - COVERS_PAD_DP * 2).coerceAtLeast(24).toFloat()
        }

        private fun sizeOf(context: Context, mgr: AppWidgetManager, id: Int): Size {
            val options = mgr.getAppWidgetOptions(id)
            val widthDp = options.getInt(AppWidgetManager.OPTION_APPWIDGET_MIN_WIDTH, 0).let { if (it > 0) it else 180 }
            val heightDp = WidgetClock.portraitHeightDp(options).let { if (it > 0) it else 200 }
            // OnePlus and Nothing launchers add their own generous padding.
            val bare = Build.MANUFACTURER.lowercase() in setOf("oneplus", "nothing")
            val fontScale = context.resources.configuration.fontScale.let { if (it.isFinite() && it > 0f) it else 1f }.coerceIn(0.8f, 2f)
            return Size(widthDp, heightDp, if (bare) 0 else 10, bare, fontScale)
        }

        // The big card: where play sits, which text fits and the bar's width.
        private class CardPlan(
            val place: String?,
            val compact: Boolean,
            val showLeft: Boolean,
            val titleLines: Int,
            val playDp: Int,
            val barWidthDp: Int,
        )

        // Text first, then the button: a top corner too short for the row
        // above moves beside the text on the same side, then text is dropped
        // line by line until it all fits.
        private fun planCard(cardW: Int, cardH: Int, corner: String, fontScale: Float): CardPlan {
            val compact = cardH < 150
            val playDp = if (cardH >= 190) 44 else 40
            // Below Android 12 the button keeps the layout's 44dp.
            val playShown = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) playDp else 44
            val innerW = (cardW - CARD_PAD_DP * 2).coerceAtLeast(40)
            val innerH = (cardH - CARD_PAD_DP * 2).toFloat()
            val besideRoom = innerW - playShown - PLAY_GAP_DP >= MIN_TEXT_BESIDE_PLAY_DP
            val bottomSide = if (corner == CORNER_TOP_LEFT || corner == CORNER_BOTTOM_LEFT) CORNER_BOTTOM_LEFT else CORNER_BOTTOM_RIGHT
            val topSide = if (bottomSide == CORNER_BOTTOM_LEFT) CORNER_TOP_LEFT else CORNER_TOP_RIGHT
            val pickedRoom = innerW - playShown - PLAY_GAP_DP >= MIN_TEXT_BESIDE_PICKED_DP
            var place: String? = if (isTop(corner)) corner else if (pickedRoom) corner else topSide
            var left = true
            var lines = 2
            val percentH = (if (compact) 28f else 35f) * fontScale
            fun needed(): Float {
                var h = percentH + 16f
                if (left) h += 2f + 16f * fontScale
                if (lines > 0) h += 4f + 18f * fontScale * lines
                if (isTop(place)) h += playShown + 4f
                return h
            }
            while (needed() > innerH) {
                when {
                    isTop(place) && besideRoom -> place = bottomSide
                    lines == 2 -> lines = 1
                    isTop(place) -> place = null
                    left -> left = false
                    lines == 1 -> lines = 0
                    else -> break
                }
            }
            return CardPlan(place, compact, left, lines, playDp, innerW)
        }

        // List rows: how many, how many lines of text each, and their sizes.
        private class RowFit(val count: Int, val lines: Int, val coverDp: Int, val slotDp: Int, val playDp: Int, val textWidthDp: Int) {
            val rowDp: Int get() = coverDp + ROW_PAD_DP
        }

        private fun rowCoverDp(lines: Int, fontScale: Float): Int = ceil((18f + 15f * (lines - 1)) * fontScale + 8f).toInt()

        private fun rowPlayDp(coverDp: Int): Int = (coverDp * 0.55f).toInt().coerceIn(26, 34)

        private fun extraLines(book: Book): Int = 1 + (if (book.author.isNotEmpty()) 1 else 0) + (if (book.chapter.isNotEmpty()) 1 else 0)

        // As many books as fit with the title and the percent line, at least
        // three when there are three; spare room then buys more lines.
        // Too little room for that falls back to title only rows.
        private fun fitRows(heightDp: Float, widthDp: Int, books: List<Book>, ratios: List<Float>, fontScale: Float): RowFit? {
            if (books.isEmpty() || heightDp <= 0f) return null
            val maxRatio = ratios.maxOrNull()?.coerceIn(COVER_MIN_RATIO, COVER_MAX_RATIO) ?: COVER_MAX_RATIO
            val maxLines = 1 + (books.maxOfOrNull { extraLines(it) } ?: 1)
            fun slotDp(lines: Int) = ceil(rowCoverDp(lines, fontScale) * maxRatio).toInt()
            fun widthOk(lines: Int): Boolean {
                val cover = rowCoverDp(lines, fontScale)
                return slotDp(lines) + ROW_MARGINS_DP + ROW_TEXT_MIN_DP + rowPlayDp(cover) <= widthDp
            }
            fun countAt(lines: Int): Int {
                if (!widthOk(lines)) return 0
                return minOf(books.size, (heightDp / (rowCoverDp(lines, fontScale) + ROW_PAD_DP)).toInt())
            }
            val enough = minOf(books.size, 3)
            val two = countAt(2)
            var count: Int
            var lines: Int
            if (two >= enough && two > 0) {
                count = two
                lines = 2
                for (l in 3..maxLines) if (countAt(l) >= count) lines = l
            } else {
                val one = countAt(1)
                if (one > two) {
                    count = one
                    lines = 1
                } else {
                    count = two
                    lines = 2
                }
            }
            if (count <= 0) return null
            val cover = rowCoverDp(lines, fontScale)
            val play = rowPlayDp(cover)
            val slot = slotDp(lines)
            return RowFit(count, lines, cover, slot, play, (widthDp - slot - ROW_MARGINS_DP - play).coerceAtLeast(1))
        }

        // Tiles: how many, the cover height, lines of text, how many lines
        // of tiles, and whether a play button sits on each cover.
        // [text]: 0 none, 1 the title, 2 the title and a gray line, 3 a two
        // line title and the gray line.
        private class TileFit(val count: Int, val coverDp: Int, val text: Int, val gridLines: Int, val playDp: Int, val padDp: Int) {
            val play: Boolean get() = playDp > 0
        }

        private fun tileTextDp(text: Int, fontScale: Float): Float = when (text) {
            0 -> 0f
            1 -> 2f + 16f * fontScale
            2 -> 2f + 31f * fontScale
            else -> 2f + 47f * fontScale
        }

        private fun tileWidthDp(coverDp: Int, ratio: Float, text: Int, padDp: Int): Float =
            maxOf(coverDp * ratio, if (text > 0) TILE_TEXT_MIN_DP.toFloat() else 0f) + padDp

        // How many lines of tiles the first [count] books take, or -1 when
        // one tile is wider than the widget.
        private fun linesFor(count: Int, coverDp: Int, text: Int, ratios: List<Float>, widthDp: Int, padDp: Int): Int {
            var lines = 1
            var used = 0f
            for (i in 0 until count) {
                val w = tileWidthDp(coverDp, ratios[i], text, padDp)
                if (w > widthDp) return -1
                if (used + w > widthDp) {
                    lines++
                    used = w
                } else {
                    used += w
                }
            }
            return lines
        }

        private fun fitTiles(widthDp: Int, heightDp: Float, ratios: List<Float>, row: Boolean, fontScale: Float): TileFit {
            val total = ratios.size
            val pad = if (row) TILE_PAD_DP else COVERS_TILE_PAD_DP
            fun coverMax(text: Int, lines: Int): Int =
                ((heightDp - lines * LINE_GAP_DP) / lines - TILE_LINE_DP - tileTextDp(text, fontScale)).toInt().coerceAtMost(TILE_COVER_MAX_DP)
            fun biggest(count: Int, text: Int, lines: Int, minCover: Int): Int? {
                var cover = coverMax(text, lines)
                while (cover >= minCover) {
                    val used = linesFor(count, cover, text, ratios, widthDp, pad)
                    if (used in 1..lines) return cover
                    cover--
                }
                return null
            }
            fun most(text: Int, lines: Int, minCover: Int): Pair<Int, Int>? {
                for (count in total downTo 1) biggest(count, text, lines, minCover)?.let { return count to it }
                return null
            }
            fun done(count: Int, cover: Int, text: Int): TileFit {
                val play = if (row && cover >= TILE_PLAY_MIN_COVER_DP) (if (cover >= 110) 34 else 28) else 0
                val lines = linesFor(count, cover, text, ratios, widthDp, pad).coerceAtLeast(1)
                return TileFit(count, cover, text, lines, play, pad)
            }
            if (row) {
                val titled = most(1, 1, TEXT_COVER_MIN_DP)
                if (titled != null && titled.first >= minOf(total, 3)) {
                    val two = biggest(titled.first, 2, 1, TEXT_COVER_MIN_DP)
                        ?: return done(titled.first, titled.second, 1)
                    // A second title line only where it costs the covers nothing.
                    val three = biggest(titled.first, 3, 1, TEXT_COVER_MIN_DP)
                    return if (three != null && three >= two) done(titled.first, three, 3) else done(titled.first, two, 2)
                }
                val bare = most(0, 1, COVER_MIN_DP)
                if (bare != null && bare.first > (titled?.first ?: 0)) return done(bare.first, bare.second, 0)
                if (titled != null) return done(titled.first, titled.second, 1)
            } else {
                var best: Pair<Int, Int>? = null
                for (lines in 1..MAX_GRID_LINES) {
                    val found = most(0, lines, COVER_MIN_DP) ?: continue
                    val b = best
                    if (b == null || found.first > b.first || (found.first == b.first && found.second > b.second)) best = found
                }
                best?.let { return done(it.first, it.second, 0) }
            }
            // Smaller than any cover should be: still one, as big as fits.
            val ratio = ratios.firstOrNull() ?: 1f
            val cover = minOf(coverMax(0, 1), ((widthDp - TILE_PAD_DP) / ratio).toInt()).coerceAtLeast(16)
            return TileFit(1, cover, 0, 1, 0, pad)
        }

        private class Plan(
            val layout: Layout,
            val count: Int,
            val card: CardPlan? = null,
            val cardHeightDp: Int = 0,
            val rows: RowFit? = null,
            val tiles: TileFit? = null,
            val header: Boolean = false,
        )

        private fun headerDp(fontScale: Float): Float = 16f * fontScale + 6f

        private fun singlePlan(size: Size, options: Options): Plan =
            Plan(Layout.SINGLE, 1, card = planCard(size.cardW, size.cardH, options.playCorner, size.fontScale), cardHeightDp = size.cardH)

        private fun tilePlan(size: Size, books: List<Book>, ratios: List<Float>, row: Boolean): Plan {
            val fit = if (row) {
                fitTiles(size.booksW, size.booksH, ratios, true, size.fontScale)
            } else {
                fitTiles(size.coversW, size.coversH, ratios, false, size.fontScale)
            }
            // A row with no room for text is just covers: give them the tighter padding.
            if (row && fit.text == 0) return tilePlan(size, books, ratios, false)
            val used = fit.gridLines * (LINE_GAP_DP + TILE_LINE_DP + tileTextDp(fit.text, size.fontScale) + fit.coverDp)
            val header = row && fit.count == books.size && size.booksH - used >= headerDp(size.fontScale)
            return Plan(if (row) Layout.ROW else Layout.COVERS, fit.count, tiles = fit, header = header)
        }

        // Automatic: one book gets the big card; past that the smallest sizes
        // show covers only, wide and short a row, narrow and tall a list, and
        // big both ways the card with a list. A picked layout too small for
        // its books gives way to fewer lines, fewer books, then covers.
        private fun plan(size: Size, options: Options, books: List<Book>, ratios: List<Float>): Plan {
            val w = size.widthDp
            val h = size.heightDp
            val layout = when (options.layout) {
                "single" -> Layout.SINGLE
                "featured" -> Layout.FEATURED
                "list" -> Layout.LIST
                "row" -> Layout.ROW
                else -> when {
                    books.size <= 1 -> Layout.SINGLE
                    w < 150 -> Layout.COVERS
                    h < 130 -> if (w >= 250) Layout.ROW else Layout.COVERS
                    w < 250 -> Layout.LIST
                    h < 300 -> Layout.ROW
                    else -> Layout.FEATURED
                }
            }
            return when (layout) {
                Layout.SINGLE -> singlePlan(size, options)
                Layout.FEATURED -> {
                    val others = books.drop(1)
                    if (others.isEmpty()) return singlePlan(size, options)
                    val topMin = maxOf(128f * size.fontScale, size.cardH * 0.45f)
                    val fit = fitRows(size.cardH - topMin - FEATURED_LIST_PAD_DP, size.booksW, others, ratios.drop(1), size.fontScale)
                        ?: return singlePlan(size, options)
                    val top = size.cardH - fit.count * fit.rowDp - FEATURED_LIST_PAD_DP
                    Plan(
                        Layout.FEATURED,
                        fit.count + 1,
                        card = planCard(size.cardW, top, options.playCorner, size.fontScale),
                        cardHeightDp = top,
                        rows = fit,
                    )
                }
                Layout.LIST -> {
                    val fit = fitRows(size.booksH, size.booksW, books, ratios, size.fontScale)
                        ?: return tilePlan(size, books, ratios, false)
                    val header = fit.count == books.size && size.booksH - fit.count * fit.rowDp >= headerDp(size.fontScale)
                    Plan(Layout.LIST, fit.count, rows = fit, header = header)
                }
                Layout.ROW -> tilePlan(size, books, ratios, true)
                Layout.COVERS -> tilePlan(size, books, ratios, false)
            }
        }

        private fun linkIntent(context: Context, path: String, book: Book): PendingIntent {
            val uri = Uri.Builder()
                .scheme("absorb")
                .authority("widget")
                .path(path)
                .appendQueryParameter("itemId", book.id)
                .appendQueryParameter("episodeId", book.episodeId ?: "")
                .build()
            return HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, uri)
        }

        private fun openAppIntent(context: Context): PendingIntent =
            HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse("absorb://widget/open"))

        private fun togglePendingIntent(context: Context): PendingIntent {
            val intent = Intent(context, ContinueWidget::class.java).apply { action = ACTION_TOGGLE_PLAYBACK }
            return PendingIntent.getBroadcast(
                context, 2, intent,
                PendingIntent.FLAG_IMMUTABLE or PendingIntent.FLAG_UPDATE_CURRENT
            )
        }

        // The playing book toggles; any other starts.
        private fun playIntent(context: Context, book: Book, shown: Shown): PendingIntent = when {
            shown.live && WidgetClock.isEngineAlive() -> togglePendingIntent(context)
            shown.live -> HomeWidgetLaunchIntent.getActivity(context, MainActivity::class.java, Uri.parse("absorb://widget/play_pause"))
            else -> linkIntent(context, "/play_item", book)
        }

        private fun decodeSampled(path: String?, minSidePx: Float): Bitmap? {
            if (path.isNullOrEmpty()) return null
            val file = File(path)
            if (!file.isFile) return null
            val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
            BitmapFactory.decodeFile(file.absolutePath, bounds)
            if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null
            var sample = 1
            while (minOf(bounds.outWidth, bounds.outHeight) / (sample * 2) >= minSidePx) sample *= 2
            return BitmapFactory.decodeFile(file.absolutePath, BitmapFactory.Options().apply { inSampleSize = sample })
        }

        // The cover's width over its height as shown, read from the file's
        // header only; a missing cover shows the square app icon.
        private fun coverRatio(path: String?): Float {
            return try {
                if (path.isNullOrEmpty()) return 1f
                val bounds = BitmapFactory.Options().apply { inJustDecodeBounds = true }
                BitmapFactory.decodeFile(path, bounds)
                if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return 1f
                (bounds.outWidth.toFloat() / bounds.outHeight).coerceIn(COVER_MIN_RATIO, COVER_MAX_RATIO)
            } catch (e: Exception) {
                1f
            }
        }

        // The cover in its own shape, its width over its height kept between
        // COVER_MIN_RATIO and COVER_MAX_RATIO and cut from its middle past
        // that, [heightDp] tall or [capPx] at most, with rounded corners.
        // With [slotRatio] it sits at the left of a clear bitmap that wide,
        // so covers in a list line up.
        private fun loadCover(path: String?, heightDp: Int, radiusDp: Float, density: Float, capPx: Int, slotRatio: Float? = null): Bitmap? {
            return try {
                val target = (heightDp * density).coerceAtLeast(1f)
                val bitmap = decodeSampled(path, target * COVER_MIN_RATIO) ?: return null
                if (bitmap.width <= 0 || bitmap.height <= 0) return null
                val ratio = (bitmap.width.toFloat() / bitmap.height).coerceIn(COVER_MIN_RATIO, COVER_MAX_RATIO)
                var cutW = bitmap.width
                var cutH = bitmap.height
                if (cutW.toFloat() / cutH > ratio) {
                    cutW = (cutH * ratio).toInt().coerceIn(1, bitmap.width)
                } else {
                    cutH = (cutW / ratio).toInt().coerceIn(1, bitmap.height)
                }
                val left = (bitmap.width - cutW) / 2
                val top = (bitmap.height - cutH) / 2
                val outH = minOf(cutH, target.toInt(), capPx).coerceAtLeast(1)
                val outW = (outH * ratio).toInt().coerceIn(1, outH)
                val canvasW = slotRatio?.let { (outH * it).toInt().coerceIn(outW, outH) } ?: outW
                val output = Bitmap.createBitmap(canvasW, outH, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(output)
                val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
                val area = RectF(0f, 0f, outW.toFloat(), outH.toFloat())
                val radius = radiusDp * outH / heightDp.coerceAtLeast(1)
                canvas.drawRoundRect(area, radius, radius, paint)
                paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_IN)
                canvas.drawBitmap(bitmap, Rect(left, top, left + cutW, top + cutH), area, paint)
                bitmap.recycle()
                output
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "cover unreadable", e)
                null
            } catch (e: OutOfMemoryError) {
                null
            }
        }

        // The app icon in place of a cover that cannot be read.
        private fun iconCover(context: Context, widthPx: Int, heightPx: Int): Bitmap? {
            return try {
                val icon = context.getDrawable(R.mipmap.ic_launcher) ?: return null
                val w = widthPx.coerceAtLeast(1)
                val h = heightPx.coerceAtLeast(1)
                val side = minOf(w, h)
                val output = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
                icon.setBounds(0, (h - side) / 2, side, (h - side) / 2 + side)
                icon.draw(Canvas(output))
                output
            } catch (e: Exception) {
                null
            } catch (e: OutOfMemoryError) {
                null
            }
        }

        // Shown at [heightDp] even where the view cannot be sized (below
        // Android 12), by telling the bitmap its own density.
        private fun atHeight(bitmap: Bitmap, heightDp: Float): Bitmap {
            if (heightDp > 0f) bitmap.density = (bitmap.height * 160f / heightDp).toInt().coerceAtLeast(1)
            return bitmap
        }

        // The background's size in dp, its shape kept between BG_MIN_ASPECT
        // and BG_MAX_ASPECT; the view crops the rest.
        private fun backgroundShape(widthDp: Int, heightDp: Int): Pair<Float, Float> {
            var w = widthDp.coerceAtLeast(40).toFloat()
            var h = heightDp.coerceAtLeast(40).toFloat()
            if (w / h > BG_MAX_ASPECT) w = h * BG_MAX_ASPECT
            if (w / h < BG_MIN_ASPECT) h = w / BG_MIN_ASPECT
            return w to h
        }

        private fun cutMiddle(picture: Bitmap, aspect: Float): Rect {
            var cutW = picture.width
            var cutH = picture.height
            if (cutW.toFloat() / cutH > aspect) {
                cutW = (cutH * aspect).toInt().coerceIn(1, picture.width)
            } else {
                cutH = (cutW / aspect).toInt().coerceIn(1, picture.height)
            }
            val left = (picture.width - cutW) / 2
            val top = (picture.height - cutH) / 2
            return Rect(left, top, left + cutW, top + cutH)
        }

        private fun roundedArea(canvas: Canvas, w: Int, h: Int, radius: Float, roundBottom: Boolean) {
            val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply { color = 0xFF000000.toInt() }
            canvas.drawRoundRect(RectF(0f, 0f, w.toFloat(), h.toFloat()), radius, radius, paint)
            if (!roundBottom) canvas.drawRect(0f, h / 2f, w.toFloat(), h.toFloat(), paint)
        }

        // The cover filling the card's shape, under a dark wash so light
        // text stays readable on it.
        // With [fadeBottom] the lower part melts away to clear, for the soft
        // background under it, and its bottom corners stay square.
        private fun coverBackground(path: String?, widthDp: Int, heightDp: Int, radiusDp: Float, density: Float, fadeBottom: Boolean = false): Bitmap? {
            return try {
                val (wDp, hDp) = backgroundShape(widthDp, heightDp)
                val scale = minOf(density, MAX_BACKGROUND_PX / maxOf(wDp, hDp))
                val outW = (wDp * scale).toInt().coerceAtLeast(1)
                val outH = (hDp * scale).toInt().coerceAtLeast(1)
                val picture = decodeSampled(path, maxOf(outW, outH).toFloat()) ?: return null
                val output = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(output)
                roundedArea(canvas, outW, outH, radiusDp * scale, !fadeBottom)
                val area = RectF(0f, 0f, outW.toFloat(), outH.toFloat())
                val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
                paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP)
                canvas.drawBitmap(picture, cutMiddle(picture, outW.toFloat() / outH), area, paint)
                picture.recycle()
                paint.shader = LinearGradient(
                    0f, 0f, 0f, outH.toFloat(),
                    intArrayOf(0x59000000, 0x8C000000.toInt(), 0xD9000000.toInt()),
                    floatArrayOf(0f, 0.45f, 1f),
                    Shader.TileMode.CLAMP,
                )
                canvas.drawRect(area, paint)
                if (fadeBottom) fadeOut(canvas, outW, outH)
                output
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "cover background failed", e)
                null
            } catch (e: OutOfMemoryError) {
                null
            }
        }

        // Keeps the top as it is and eases the bottom 40 percent to clear
        // along a smoothstep curve, so no edge shows where it ends.
        private fun fadeOut(canvas: Canvas, w: Int, h: Int) {
            val start = 0.6f
            val steps = 8
            val stops = FloatArray(steps + 2)
            val colors = IntArray(steps + 2)
            stops[0] = 0f
            colors[0] = 0xFF000000.toInt()
            for (i in 0..steps) {
                val t = i / steps.toFloat()
                val keep = 1f - t * t * (3f - 2f * t)
                stops[i + 1] = start + (1f - start) * t
                colors[i + 1] = ((keep * 255).toInt().coerceIn(0, 255) shl 24)
            }
            val paint = Paint().apply {
                xfermode = PorterDuffXfermode(PorterDuff.Mode.DST_IN)
                shader = LinearGradient(0f, 0f, 0f, h.toFloat(), colors, stops, Shader.TileMode.CLAMP)
            }
            canvas.drawRect(0f, 0f, w.toFloat(), h.toFloat(), paint)
        }

        // Steps up a few pixels at a time, so the grown picture stays smooth
        // instead of showing the small one's grid.
        private fun growSoft(small: Bitmap, outW: Int, outH: Int): Bitmap {
            var current = small
            while (current.width * 3 < outW && current.height * 3 < outH) {
                val next = Bitmap.createScaledBitmap(current, current.width * 3, current.height * 3, true)
                if (current != small && next != current) current.recycle()
                current = next
            }
            val out = Bitmap.createScaledBitmap(current, outW, outH, true)
            if (current != small && out != current) current.recycle()
            return out
        }

        // The cover filling the widget, shrunk to a few pixels and grown back
        // so it comes out soft, under an even dark wash for text anywhere.
        private fun blurredBackground(path: String?, widthDp: Int, heightDp: Int, radiusDp: Float): Bitmap? {
            return try {
                val (wDp, hDp) = backgroundShape(widthDp, heightDp)
                val aspect = wDp / hDp
                val smallW = (if (aspect >= 1f) BLUR_SMALL_PX.toFloat() else BLUR_SMALL_PX * aspect).toInt().coerceAtLeast(2)
                val smallH = (if (aspect >= 1f) BLUR_SMALL_PX / aspect else BLUR_SMALL_PX.toFloat()).toInt().coerceAtLeast(2)
                val picture = decodeSampled(path, 32f) ?: return null
                val small = Bitmap.createBitmap(smallW, smallH, Bitmap.Config.ARGB_8888)
                Canvas(small).drawBitmap(
                    picture, cutMiddle(picture, aspect), RectF(0f, 0f, smallW.toFloat(), smallH.toFloat()),
                    Paint(Paint.FILTER_BITMAP_FLAG),
                )
                picture.recycle()
                val scale = BLUR_OUT_PX / maxOf(wDp, hDp)
                val outW = (wDp * scale).toInt().coerceAtLeast(1)
                val outH = (hDp * scale).toInt().coerceAtLeast(1)
                val soft = growSoft(small, outW, outH)
                if (soft != small) small.recycle()
                val output = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888)
                val canvas = Canvas(output)
                roundedArea(canvas, outW, outH, radiusDp * scale, true)
                val paint = Paint(Paint.ANTI_ALIAS_FLAG or Paint.FILTER_BITMAP_FLAG)
                paint.xfermode = PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP)
                canvas.drawBitmap(soft, 0f, 0f, paint)
                soft.recycle()
                paint.color = 0xC4000000.toInt()
                canvas.drawRect(0f, 0f, outW.toFloat(), outH.toFloat(), paint)
                output
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "blurred background failed", e)
                null
            } catch (e: OutOfMemoryError) {
                null
            }
        }

        private fun drawLine(widthPx: Int, heightPx: Int, fraction: Float, fill: Int, track: Int): Bitmap {
            val w = widthPx.coerceAtLeast(1)
            val h = heightPx.coerceAtLeast(1)
            val bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888)
            val canvas = Canvas(bmp)
            val paint = Paint(Paint.ANTI_ALIAS_FLAG)
            val r = h / 2f
            paint.color = track
            canvas.drawRoundRect(RectF(0f, 0f, w.toFloat(), h.toFloat()), r, r, paint)
            val filled = (w * fraction.coerceIn(0f, 1f)).coerceAtLeast(if (fraction > 0f) h.toFloat() else 0f).coerceAtMost(w.toFloat())
            if (filled > 0f) {
                paint.color = fill
                canvas.drawRoundRect(RectF(0f, 0f, filled, h.toFloat()), r, r, paint)
            }
            return bmp
        }

        private fun coverRadiusDp(sizeDp: Int, expressive: Boolean): Float =
            if (expressive) minOf(sizeDp * 0.26f, 22f) else minOf(sizeDp * 0.2f, 16f)

        private class Shown(val fraction: Float, val leftS: Long, val chapter: Boolean, val live: Boolean)

        private fun liveKey(data: SharedPreferences): String? =
            if (WidgetPrefs.bool(data, "widget_has_book", false)) WidgetPrefs.string(data, "widget_np_item") else null

        // The playing book's numbers move with the player; any other comes
        // from the saved list.
        private fun shown(data: SharedPreferences, book: Book, options: Options): Shown {
            if (liveKey(data) == book.key) {
                val bookTimes = WidgetClock.computeTimes(data, WidgetClock.Scope.BOOK)
                if (bookTimes != null) {
                    val chapterTimes = if (options.chapterLeft) WidgetClock.computeTimes(data, WidgetClock.Scope.CHAPTER) else null
                    var leftMs = (chapterTimes ?: bookTimes).remainingMs
                    // The clocks count listening time; this setting asks for book time.
                    if (!WidgetPrefs.bool(data, "widget_speed_adjusted", true)) {
                        leftMs = leftMs * WidgetPrefs.int(data, "widget_speed_x100", 100).coerceAtLeast(1) / 100
                    }
                    return Shown(bookTimes.fraction, leftMs / 1000, chapterTimes != null, true)
                }
            }
            val chapterLeft = if (options.chapterLeft) book.chapterLeftS else null
            return Shown(book.progress, chapterLeft ?: book.leftS, chapterLeft != null, false)
        }

        private fun leftText(words: WidgetText.Words, shown: Shown): String =
            words.fill(if (shown.chapter) "chapter_left" else "left", "time" to WidgetPrefs.duration(shown.leftS))

        private fun percentText(fraction: Float): String = "${(fraction * 100).toInt().coerceIn(0, 100)}%"

        // A rough width for text, leaning wide so a picked form never needs
        // an ellipsis.
        private fun textWidthDp(text: String, sp: Float, fontScale: Float): Float = text.length * sp * 0.55f * fontScale

        // The gray line's wordings from longest to shortest: with the word
        // "left" when [withWord], percent and time, time, then percent.
        private fun metaForms(words: WidgetText.Words, shown: Shown, withWord: Boolean): List<String> {
            val percent = percentText(shown.fraction)
            val time = WidgetPrefs.duration(shown.leftS)
            val forms = ArrayList<String>()
            if (withWord) forms.add("$percent \u00B7 ${leftText(words, shown)}")
            forms.add("$percent \u00B7 $time")
            if (withWord) forms.add(leftText(words, shown))
            forms.add(time)
            forms.add(percent)
            return forms
        }

        // The first wording every one of [books] fits in [widthDp], so the
        // gray lines match from book to book.
        private fun metaForm(env: Env, books: List<Book>, widthDp: Float, withWord: Boolean): Int {
            val all = books.map { metaForms(env.words, shown(env.data, it, env.options), withWord) }
            val last = (all.firstOrNull()?.size ?: 1) - 1
            for (i in 0 until last) {
                if (all.all { textWidthDp(it[i], 11f, env.size.fontScale) <= widthDp }) return i
            }
            return last
        }

        private fun metaText(env: Env, shown: Shown, withWord: Boolean): String {
            val forms = metaForms(env.words, shown, withWord)
            return forms[env.metaForm.coerceIn(0, forms.size - 1)]
        }

        private fun rowNarrow(fit: RowFit): Boolean = fit.textWidthDp < NARROW_TEXT_DP

        private fun rowTextWidthDp(fit: RowFit): Float {
            val extra = if (rowNarrow(fit) && Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) (10 - NARROW_MARGIN_DP) * 2 else 0
            return (fit.textWidthDp + extra).toFloat()
        }

        private fun tileTextWidthDp(coverWidthDp: Float): Float = maxOf(coverWidthDp, TILE_TEXT_MIN_DP.toFloat())

        // The narrowest tile's text width among the first [count] books.
        private fun tilesTextWidthDp(fit: TileFit, ratios: List<Float>, count: Int): Float =
            (0 until count).minOfOrNull { tileTextWidthDp(fit.coverDp * (ratios.getOrNull(it) ?: 1f)) } ?: TILE_TEXT_MIN_DP.toFloat()

        private fun setProgress(
            views: RemoteViews,
            slots: WidgetLook.Slots,
            look: WidgetLook.Look,
            widthDp: Int,
            fraction: Float,
            playing: Boolean,
            density: Float,
        ) {
            val widthPx = (widthDp * density).toInt()
            val heightPx = (10 * density).toInt()
            WidgetLook.setBitmap(views, R.id.cont_progress, slots) {
                WidgetClock.drawProgressBar(
                    widthPx, heightPx, fraction, playing, density,
                    activeColor = it.colors.accent,
                    trackColor = it.colors.track,
                    wave = look.expressive && playing,
                )
            }
        }

        // Which look to wear: the card's own for the book it was made for,
        // the theme's plain one for any other, and light text when it sits
        // on a cover.
        private class Dress(val look: WidgetLook.Look, val slots: WidgetLook.Slots)

        private fun dress(context: Context, data: SharedPreferences, book: Book?, onCover: Boolean): Dress {
            val lookItem = WidgetPrefs.string(data, "widget_look_item")?.removeSuffix("|")
            val base = if (book == null || book.key == lookItem) WidgetLook.read(data) else WidgetLook.readPlain(data)
            if (!onCover) return Dress(base, WidgetLook.slots(context, base))
            val variant = WidgetLook.Variant(
                null,
                base.dark.colors.copy(
                    onSurface = 0xFFFFFFFF.toInt(),
                    onSurfaceVariant = 0xD9FFFFFF.toInt(),
                    track = 0x59FFFFFF,
                ),
            )
            return Dress(WidgetLook.Look(variant, variant, base.expressive, base.controlShapes), WidgetLook.Slots(variant, null))
        }

        private class Env(
            val context: Context,
            val data: SharedPreferences,
            val size: Size,
            val options: Options,
            val words: WidgetText.Words,
            val dress: Dress,
            val density: Float,
            val densityDpi: Int,
            val radiusDp: Float,
        ) {
            val playing: Boolean get() = WidgetPrefs.bool(data, "widget_is_playing", false)
            var metaForm: Int = 0
        }

        private fun setBackground(views: RemoteViews, picture: Bitmap?) {
            if (picture != null) {
                views.setViewVisibility(R.id.cont_bg, View.GONE)
                views.setViewVisibility(R.id.cont_bg_cover, View.VISIBLE)
                views.setImageViewBitmap(R.id.cont_bg_cover, picture)
            } else {
                views.setViewVisibility(R.id.cont_bg_cover, View.GONE)
                views.setViewVisibility(R.id.cont_bg, View.VISIBLE)
                views.setImageViewResource(R.id.cont_bg, R.drawable.widget_background)
            }
        }

        fun updateWidget(context: Context, appWidgetManager: AppWidgetManager, appWidgetId: Int) {
            val data = HomeWidgetPlugin.getData(context)
            val size = sizeOf(context, appWidgetManager, appWidgetId)
            val options = readOptions(data, appWidgetId)
            val books = orderedBooks(readBooks(data), options)
            val density = context.resources.displayMetrics.density
            val densityDpi = context.resources.displayMetrics.densityDpi
            val radiusDp = WidgetLook.cornerRadiusDp(context)
            val words = WidgetText.read(data)

            if (books.isEmpty()) {
                renderEmpty(context, appWidgetManager, appWidgetId, data, size, words, radiusDp, density)
                return
            }

            val ratios = books.map { coverRatio(it.cover) }
            val plan = plan(size, options, books, ratios)
            val env = Env(context, data, size, options, words, dress(context, data, books[0], true), density, densityDpi, radiusDp)
            val layout = when (plan.layout) {
                Layout.SINGLE -> R.layout.widget_continue
                Layout.FEATURED -> R.layout.widget_continue_featured
                else -> R.layout.widget_continue_books
            }
            val views = RemoteViews(context.packageName, layout)
            if (size.bare) views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            val first = books[0]

            when (plan.layout) {
                Layout.SINGLE -> {
                    setBackground(views, coverBackground(first.cover, size.cardW, size.cardH, radiusDp, density))
                    plan.card?.let { renderCard(env, views, first, it) }
                    views.setOnClickPendingIntent(R.id.widget_root, linkIntent(context, "/open_item", first))
                }
                Layout.FEATURED -> {
                    setBackground(views, blurredBackground(first.cover, size.cardW, size.cardH, radiusDp))
                    val top = coverBackground(first.cover, size.cardW, plan.cardHeightDp, radiusDp, density, fadeBottom = true)
                    if (top != null) {
                        views.setViewVisibility(R.id.cont_feat_bg, View.VISIBLE)
                        views.setImageViewBitmap(R.id.cont_feat_bg, top)
                    } else {
                        views.setViewVisibility(R.id.cont_feat_bg, View.GONE)
                    }
                    plan.card?.let { renderCard(env, views, first, it) }
                    views.setOnClickPendingIntent(R.id.cont_feat_top, linkIntent(context, "/open_item", first))
                    views.setOnClickPendingIntent(R.id.widget_root, linkIntent(context, "/open_item", first))
                    plan.rows?.let { fit ->
                        views.removeAllViews(R.id.cont_books)
                        val others = books.drop(1).take(fit.count)
                        val slot = ratios.drop(1).take(fit.count).maxOrNull() ?: 1f
                        env.metaForm = metaForm(env, others, rowTextWidthDp(fit), true)
                        for (book in others) bookRow(env, book, false, fit, slot)?.let { views.addView(R.id.cont_books, it) }
                    }
                }
                Layout.LIST -> {
                    setBackground(views, blurredBackground(first.cover, size.cardW, size.cardH, radiusDp))
                    renderHeader(env, views, plan.header)
                    val pad = (BOOKS_PAD_DP * density).toInt()
                    views.setViewPadding(R.id.cont_books_box, pad, pad, pad, pad)
                    views.setOnClickPendingIntent(R.id.widget_root, openAppIntent(context))
                    views.removeAllViews(R.id.cont_books)
                    plan.rows?.let { fit ->
                        val slot = ratios.take(fit.count).maxOrNull() ?: 1f
                        env.metaForm = metaForm(env, books.take(fit.count), rowTextWidthDp(fit), true)
                        books.take(fit.count).forEachIndexed { i, book ->
                            bookRow(env, book, i == 0, fit, slot)?.let { views.addView(R.id.cont_books, it) }
                        }
                    }
                }
                Layout.ROW, Layout.COVERS -> {
                    setBackground(views, blurredBackground(first.cover, size.cardW, size.cardH, radiusDp))
                    renderHeader(env, views, plan.header)
                    val pad = ((if (plan.layout == Layout.COVERS) COVERS_PAD_DP else BOOKS_PAD_DP) * density).toInt()
                    views.setViewPadding(R.id.cont_books_box, pad, pad, pad, pad)
                    views.setOnClickPendingIntent(R.id.widget_root, openAppIntent(context))
                    plan.tiles?.let { renderTiles(env, views, books.take(it.count), ratios, it) }
                }
            }

            appWidgetManager.updateAppWidget(appWidgetId, views)
            WidgetClock.syncTicker(context)
        }

        // No books yet: the card's own look with the app's name, as before.
        private fun renderEmpty(
            context: Context,
            mgr: AppWidgetManager,
            id: Int,
            data: SharedPreferences,
            size: Size,
            words: WidgetText.Words,
            radiusDp: Float,
            density: Float,
        ) {
            val views = RemoteViews(context.packageName, R.layout.widget_continue)
            if (size.bare) views.setViewPadding(R.id.widget_outer, 0, 0, 0, 0)
            val slots = dress(context, data, null, false).slots
            views.setViewVisibility(R.id.cont_bg_cover, View.GONE)
            views.setViewVisibility(R.id.cont_bg, View.VISIBLE)
            WidgetLook.setBitmap(views, R.id.cont_bg, slots) {
                WidgetLook.background(it, size.cardW, size.cardH, radiusDp, density)
            }
            WidgetLook.setColor(views, R.id.cont_title, "setTextColor", slots) { it.onSurface }
            WidgetLook.setColor(views, R.id.cont_left, "setTextColor", slots) { it.onSurfaceVariant }
            showPlaySlot(views, null)
            views.setTextViewText(R.id.cont_title, "Absorb")
            views.setInt(R.id.cont_title, "setMaxLines", 2)
            views.setViewVisibility(R.id.cont_title, View.VISIBLE)
            views.setTextViewText(R.id.cont_left, words.get("empty"))
            views.setViewVisibility(R.id.cont_left, View.VISIBLE)
            views.setViewVisibility(R.id.cont_percent, View.GONE)
            views.setViewVisibility(R.id.cont_progress, View.GONE)
            views.setViewVisibility(R.id.cont_top, if (size.heightDp < 160) View.GONE else View.VISIBLE)
            views.setViewVisibility(R.id.cont_icon, View.VISIBLE)
            views.setOnClickPendingIntent(R.id.widget_root, openAppIntent(context))
            mgr.updateAppWidget(id, views)
        }

        private fun renderHeader(env: Env, views: RemoteViews, shown: Boolean) {
            views.setViewVisibility(R.id.cont_header, if (shown) View.VISIBLE else View.GONE)
            if (shown) views.setTextViewText(R.id.cont_header, env.words.get("continue"))
        }

        private fun renderCard(env: Env, views: RemoteViews, book: Book, plan: CardPlan) {
            val slots = env.dress.slots
            val shown = shown(env.data, book, env.options)
            val isPlaying = shown.live && env.playing
            WidgetLook.setColor(views, R.id.cont_percent, "setTextColor", slots) { it.onSurface }
            WidgetLook.setColor(views, R.id.cont_title, "setTextColor", slots) { it.onSurface }
            WidgetLook.setColor(views, R.id.cont_left, "setTextColor", slots) { it.onSurfaceVariant }
            views.setViewVisibility(R.id.cont_icon, View.GONE)
            views.setViewVisibility(R.id.cont_top, if (isTop(plan.place)) View.VISIBLE else View.GONE)
            showPlaySlot(views, plan.place)

            views.setViewVisibility(R.id.cont_percent, View.VISIBLE)
            views.setTextViewText(R.id.cont_percent, percentText(shown.fraction))
            views.setTextViewTextSize(R.id.cont_percent, TypedValue.COMPLEX_UNIT_SP, if (plan.compact) 24f else 30f)
            views.setViewVisibility(R.id.cont_left, if (plan.showLeft) View.VISIBLE else View.GONE)
            views.setTextViewText(R.id.cont_left, leftText(env.words, shown))
            views.setViewVisibility(R.id.cont_title, if (plan.titleLines > 0) View.VISIBLE else View.GONE)
            views.setTextViewText(R.id.cont_title, book.title)
            views.setInt(R.id.cont_title, "setMaxLines", plan.titleLines.coerceAtLeast(1))
            views.setViewVisibility(R.id.cont_progress, View.VISIBLE)
            setProgress(views, slots, env.dress.look, plan.barWidthDp, shown.fraction, isPlaying, env.density)

            val slot = playSlots().firstOrNull { it.corner == plan.place } ?: return
            dressPlay(env, views, slot.button, slot.pending, plan.playDp, book, shown, isPlaying, true)
        }

        // Shows the play slot for [place] and hides the other three, with
        // every spinner off.
        private fun showPlaySlot(views: RemoteViews, place: String?) {
            for (slot in playSlots()) {
                views.setViewVisibility(slot.frame, if (slot.corner == place) View.VISIBLE else View.GONE)
                views.setViewVisibility(slot.pending, View.GONE)
            }
        }

        // One play button: the card's colors for the first book, gray for
        // the rest, a spinner while a tap waits for audio.
        private fun dressPlay(
            env: Env,
            views: RemoteViews,
            buttonId: Int,
            pendingId: Int,
            sizeDp: Int,
            book: Book,
            shown: Shown,
            isPlaying: Boolean,
            accent: Boolean,
        ) {
            val slots = env.dress.slots
            // Tap registered, audio not started yet: spin instead of looking dead.
            val pendingPlay = shown.live && WidgetClock.pendingPlay(env.data, isPlaying)
            val icon = when {
                pendingPlay -> WidgetButtons.Icon.NONE
                isPlaying -> WidgetButtons.Icon.PAUSE
                else -> WidgetButtons.Icon.PLAY
            }
            views.setViewVisibility(pendingId, if (pendingPlay) View.VISIBLE else View.GONE)
            WidgetLook.setTint(views, pendingId, "setIndeterminateTintList", slots) { if (accent) it.playInk else grayButtons.playInk }
            val px = (sizeDp * env.density).toInt()
            val style = if (env.dress.look.expressive) WidgetButtons.PlayStyle.EXPRESSIVE else WidgetButtons.PlayStyle.CIRCLE
            WidgetLook.setBitmap(views, buttonId, slots) {
                WidgetButtons.drawPlay(px, px, if (isPlaying) 1f else 0f, icon, if (accent) it.colors.buttons else grayButtons, env.densityDpi, style)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                views.setViewLayoutWidth(buttonId, sizeDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
                views.setViewLayoutHeight(buttonId, sizeDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
            }
            views.setOnClickPendingIntent(buttonId, playIntent(env.context, book, shown))
        }

        // A cover [heightDp] tall in its own shape, or the app icon.
        private fun coverFor(env: Env, book: Book, heightDp: Int, capPx: Int, slotRatio: Float?): Bitmap? {
            val radius = coverRadiusDp(heightDp, env.dress.look.expressive)
            val cover = loadCover(book.cover, heightDp, radius, env.density, capPx, slotRatio)
                ?: run {
                    val h = minOf((heightDp * env.density).toInt(), capPx).coerceAtLeast(1)
                    iconCover(env.context, (h * (slotRatio ?: 1f)).toInt().coerceAtLeast(1), h)
                }
            return cover?.let { atHeight(it, heightDp.toFloat()) }
        }

        private fun setCover(views: RemoteViews, id: Int, cover: Bitmap?, heightDp: Int) {
            if (cover == null) {
                views.setImageViewResource(id, R.mipmap.ic_launcher)
            } else {
                views.setImageViewBitmap(id, cover)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val widthDp = if (cover == null || cover.height <= 0) heightDp.toFloat() else heightDp * cover.width.toFloat() / cover.height
                views.setViewLayoutWidth(id, widthDp, TypedValue.COMPLEX_UNIT_DIP)
                views.setViewLayoutHeight(id, heightDp.toFloat(), TypedValue.COMPLEX_UNIT_DIP)
            }
        }

        private fun lineFill(colors: WidgetLook.Colors, accent: Boolean): Int = if (accent) colors.accent else OTHER_FILL

        // One list row; null when it cannot be drawn, so one bad book only
        // loses its own row.
        private fun bookRow(env: Env, book: Book, accent: Boolean, fit: RowFit, slotRatio: Float): RemoteViews? {
            return try {
                val item = RemoteViews(env.context.packageName, R.layout.widget_continue_row)
                val shown = shown(env.data, book, env.options)
                val isPlaying = shown.live && env.playing
                setCover(item, R.id.cont_item_cover, coverFor(env, book, fit.coverDp, MAX_ITEM_COVER_PX, slotRatio), fit.coverDp)
                item.setTextViewText(R.id.cont_item_title, book.title)
                item.setTextViewTextSize(R.id.cont_item_title, TypedValue.COMPLEX_UNIT_SP, if (rowNarrow(fit)) 12f else 13f)
                if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                    val margin = (if (rowNarrow(fit)) NARROW_MARGIN_DP else 10).toFloat()
                    item.setViewLayoutMargin(R.id.cont_item_text, RemoteViews.MARGIN_START, margin, TypedValue.COMPLEX_UNIT_DIP)
                    item.setViewLayoutMargin(R.id.cont_item_text, RemoteViews.MARGIN_END, margin, TypedValue.COMPLEX_UNIT_DIP)
                }
                val extras = ArrayList<Int>()
                extras.add(R.id.cont_item_meta)
                if (book.author.isNotEmpty()) extras.add(R.id.cont_item_author)
                if (book.chapter.isNotEmpty()) extras.add(R.id.cont_item_chapter)
                val shownExtras = extras.take(fit.lines - 1).toSet()
                for (id in listOf(R.id.cont_item_meta, R.id.cont_item_author, R.id.cont_item_chapter)) {
                    item.setViewVisibility(id, if (id in shownExtras) View.VISIBLE else View.GONE)
                }
                item.setTextViewText(R.id.cont_item_author, book.author)
                item.setTextViewText(R.id.cont_item_chapter, book.chapter)
                item.setTextViewText(R.id.cont_item_meta, metaText(env, shown, true))
                setRowLine(env, item, fit, shown.fraction, accent)
                dressPlay(env, item, R.id.cont_item_play, R.id.cont_item_pending, fit.playDp, book, shown, isPlaying, accent)
                item.setContentDescription(R.id.cont_item, book.title)
                item.setOnClickPendingIntent(R.id.cont_item, linkIntent(env.context, "/open_item", book))
                item
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "book row failed", e)
                null
            }
        }

        private fun setRowLine(env: Env, views: RemoteViews, fit: RowFit, fraction: Float, accent: Boolean) {
            val w = (fit.textWidthDp * env.density).toInt()
            val h = (4 * env.density).toInt()
            WidgetLook.setBitmap(views, R.id.cont_item_line, env.dress.slots) {
                drawLine(w, h, fraction, lineFill(it.colors, accent), it.colors.track)
            }
        }

        // Tiles in lines, each line as full as fits, as the fit worked out.
        private fun renderTiles(env: Env, views: RemoteViews, books: List<Book>, ratios: List<Float>, fit: TileFit) {
            views.removeAllViews(R.id.cont_books)
            env.metaForm = metaForm(env, books, tilesTextWidthDp(fit, ratios, books.size), false)
            var line: RemoteViews? = null
            var used = 0f
            books.forEachIndexed { i, book ->
                val w = tileWidthDp(fit.coverDp, ratios[i], fit.text, fit.padDp)
                val current = line
                val width = if (fit.padDp == COVERS_TILE_PAD_DP) env.size.coversW else env.size.booksW
                if (current == null || used + w > width) {
                    if (current != null) views.addView(R.id.cont_books, current)
                    line = RemoteViews(env.context.packageName, R.layout.widget_continue_line)
                    used = 0f
                }
                used += w
                bookTile(env, book, i == 0, fit)?.let { line?.addView(R.id.cont_line, it) }
            }
            line?.let { views.addView(R.id.cont_books, it) }
        }

        private fun bookTile(env: Env, book: Book, accent: Boolean, fit: TileFit): RemoteViews? {
            return try {
                val item = RemoteViews(env.context.packageName, R.layout.widget_continue_tile)
                val shown = shown(env.data, book, env.options)
                val isPlaying = shown.live && env.playing
                val cover = coverFor(env, book, fit.coverDp, MAX_ITEM_COVER_PX, null)
                setCover(item, R.id.cont_tile_cover, cover, fit.coverDp)
                val coverWidthDp = if (cover == null || cover.height <= 0) fit.coverDp.toFloat() else fit.coverDp * cover.width.toFloat() / cover.height
                setTileLine(env, item, coverWidthDp, shown.fraction, accent)
                val side = (fit.padDp / 2f * env.density).toInt()
                item.setViewPadding(R.id.cont_tile, side, 0, side, 0)
                val textWidthDp = tileTextWidthDp(coverWidthDp)
                val textWidthPx = (textWidthDp * env.density).toInt()
                item.setViewVisibility(R.id.cont_tile_title, if (fit.text >= 1) View.VISIBLE else View.GONE)
                item.setViewVisibility(R.id.cont_tile_meta, if (fit.text >= 2) View.VISIBLE else View.GONE)
                if (fit.text >= 1) {
                    item.setTextViewText(R.id.cont_tile_title, book.title)
                    item.setInt(R.id.cont_tile_title, "setWidth", textWidthPx)
                    item.setInt(R.id.cont_tile_title, "setLines", if (fit.text >= 3) 2 else 1)
                }
                if (fit.text >= 2) {
                    item.setTextViewText(R.id.cont_tile_meta, metaText(env, shown, false))
                    item.setInt(R.id.cont_tile_meta, "setWidth", textWidthPx)
                }
                item.setViewVisibility(R.id.cont_tile_play_slot, if (fit.play) View.VISIBLE else View.GONE)
                if (fit.play) dressPlay(env, item, R.id.cont_tile_play, R.id.cont_tile_pending, fit.playDp, book, shown, isPlaying, accent)
                item.setContentDescription(R.id.cont_tile, book.title)
                item.setOnClickPendingIntent(R.id.cont_tile, linkIntent(env.context, "/open_item", book))
                item
            } catch (e: Exception) {
                android.util.Log.e("ContinueWidget", "book tile failed", e)
                null
            }
        }

        private fun setTileLine(env: Env, views: RemoteViews, widthDp: Float, fraction: Float, accent: Boolean) {
            val w = (widthDp * env.density).toInt().coerceAtLeast(1)
            val h = (4 * env.density).toInt().coerceAtLeast(1)
            WidgetLook.setBitmap(views, R.id.cont_tile_line, env.dress.slots) {
                atHeight(drawLine(w, h, fraction, lineFill(it.colors, accent), it.colors.track), 4f)
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                views.setViewLayoutWidth(R.id.cont_tile_line, widthDp, TypedValue.COMPLEX_UNIT_DIP)
                views.setViewLayoutHeight(R.id.cont_tile_line, 4f, TypedValue.COMPLEX_UNIT_DIP)
            }
        }

        // The ticker's step while a book plays: only the playing book moves.
        // Its views are found by id, so a partial update reaches it when it
        // is the first book; anywhere else the widget is drawn again.
        internal fun tick(context: Context, mgr: AppWidgetManager, id: Int) {
            val data = HomeWidgetPlugin.getData(context)
            val options = readOptions(data, id)
            val books = orderedBooks(readBooks(data), options)
            val live = liveKey(data) ?: return
            val index = books.indexOfFirst { it.key == live }
            if (index < 0) return
            val shown = shown(data, books[index], options)
            if (!shown.live) return
            val size = sizeOf(context, mgr, id)
            val ratios = books.map { coverRatio(it.cover) }
            val plan = plan(size, options, books, ratios)
            if (index >= plan.count) return
            if (index > 0) {
                updateWidget(context, mgr, id)
                return
            }
            val density = context.resources.displayMetrics.density
            val env = Env(
                context, data, size, options, WidgetText.read(data), dress(context, data, books[0], true),
                density, context.resources.displayMetrics.densityDpi, WidgetLook.cornerRadiusDp(context),
            )
            val layout = when (plan.layout) {
                Layout.SINGLE -> R.layout.widget_continue
                Layout.FEATURED -> R.layout.widget_continue_featured
                else -> R.layout.widget_continue_books
            }
            val partial = RemoteViews(context.packageName, layout)
            val card = plan.card
            val rows = plan.rows
            val tiles = plan.tiles
            when {
                card != null -> {
                    partial.setTextViewText(R.id.cont_percent, percentText(shown.fraction))
                    partial.setTextViewText(R.id.cont_left, leftText(env.words, shown))
                    setProgress(partial, env.dress.slots, env.dress.look, card.barWidthDp, shown.fraction, true, density)
                }
                rows != null -> {
                    env.metaForm = metaForm(env, books.take(rows.count), rowTextWidthDp(rows), true)
                    partial.setTextViewText(R.id.cont_item_meta, metaText(env, shown, true))
                    setRowLine(env, partial, rows, shown.fraction, true)
                }
                tiles != null -> {
                    val coverWidthDp = tiles.coverDp * ratios[0]
                    env.metaForm = metaForm(env, books.take(tiles.count), tilesTextWidthDp(tiles, ratios, tiles.count), false)
                    partial.setTextViewText(R.id.cont_tile_meta, metaText(env, shown, false))
                    setTileLine(env, partial, coverWidthDp, shown.fraction, true)
                }
                else -> return
            }
            mgr.partiallyUpdateAppWidget(id, partial)
        }
    }
}
