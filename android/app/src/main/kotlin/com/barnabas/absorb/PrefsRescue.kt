package com.barnabas.absorb

import android.content.Context
import android.util.Log
import java.io.BufferedOutputStream
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import java.io.IOException
import java.io.InputStream
import java.io.OutputStream

/**
 * Gets an install going again whose Flutter preferences file has grown too
 * big for Android to load (GH #506). `absorbing_item_cache_v2` can hold a
 * show's whole episode list for every queued episode. Past a certain size
 * SharedPreferences runs out of memory reading the file, keeps that error
 * for the life of the process, and the app sits on the loading screen for
 * good.
 *
 * The way out is to copy the file without that one entry. It is a cache:
 * the queue's ids, order and progress live in other keys, and a card comes
 * back when its item is on one of the server's shelves or downloaded. A
 * queued item that is neither loses its card. The copy has to happen before
 * anything opens the file, which is why CoverContentProvider.onCreate calls
 * it: providers are created ahead of every activity, service and receiver
 * of a fresh process.
 */
object PrefsRescue {
    private const val TAG = "PrefsRescue"
    private const val PREFS_FILE = "shared_prefs/FlutterSharedPreferences.xml"

    // Files up to this size are left alone: they still load, and nothing in
    // them has to be given up. How much loads goes with the heap: Android's
    // XML parser collects a value in a buffer of two bytes a character that
    // doubles as it fills, the old and the new one side by side while it
    // grows. With a heap limit of 512m a 113 MB file still loaded and a
    // 136 MB one did not. A sixth of the heap puts the line at 89 MB there,
    // on the side of cutting too early: a file that is cut loses queue
    // cards, one that is not and then fails to load leaves the app hung.
    private fun limit(): Long = Runtime.getRuntime().maxMemory() / 6

    /** Never throws. Two file stats when there is nothing to do. */
    fun trimIfTooBig(context: Context) {
        try {
            val xml = File(context.applicationInfo.dataDir, PREFS_FILE)
            val bak = File(xml.path + ".bak")
            // A write that never finished leaves the last good file as .bak,
            // and Android then loads that one over the .xml
            // (SharedPreferencesImpl.loadFromDisk).
            val source = if (bak.exists()) bak else xml
            val size = source.length()
            if (size <= limit()) return
            val started = System.nanoTime()

            // Same folder, so the rename swaps the file in one step.
            val tmp = File(xml.path + ".rescue")
            try {
                val skipped = FileInputStream(source).use { input ->
                    FileOutputStream(tmp).use { file ->
                        val out = BufferedOutputStream(file, 64 * 1024)
                        val result = copyWithoutItemCache(input, out)
                        out.flush()
                        file.fd.sync()
                        result
                    }
                }
                val newSize = tmp.length()
                if (skipped.elements == 0 || newSize != size - skipped.bytes) {
                    Log.w(TAG, "$size bytes but nothing to cut (${skipped.elements} entries, $newSize bytes left)")
                    return
                }
                if (!tmp.renameTo(xml)) {
                    Log.w(TAG, "could not replace the $size byte file")
                    return
                }
                // If this fails Android puts the backup back and the next
                // start cuts it again.
                bak.delete()
                val ms = (System.nanoTime() - started) / 1_000_000
                Log.i(TAG, "cut ${skipped.elements} cache entries in $ms ms, $size -> $newSize bytes")
            } finally {
                tmp.delete()
            }
        } catch (t: Throwable) {
            Log.w(TAG, "left the preferences file as it is", t)
        }
    }
}

/** What [copyWithoutItemCache] left out. */
internal class Skipped(val elements: Int, val bytes: Long)

private const val MAX_TAG = 4096
private val STRING_TAG = "<string name=\"".toByteArray()
private val CACHE_NAME_END = "absorbing_item_cache_v2\">".toByteArray()
private val STRING_END = "</string>".toByteArray()
private val MAP_END = "</map>".toByteArray()

/**
 * Copies a SharedPreferences file from [input] to [output] without the
 * `<string name="…absorbing_item_cache_v2">…</string>` lines (one per
 * account), and says how many there were and how many bytes they took.
 *
 * Goes byte by byte with fixed buffers, so the value never sits in memory
 * and a match can straddle any read. It leans on how Android writes the
 * file: `<`, `>` and `"` inside names and values come out as `&lt;`, `&gt;`
 * and `&quot;`, so a raw `<` always opens a tag, the next `>` closes it and
 * the first `</string>` after ours ends it. Everything else is passed
 * through as it is.
 *
 * Throws when the input doesn't end in `</map>` (cut short, or not a
 * preferences file) so the caller keeps the original. Writes single bytes;
 * hand it a buffered [output].
 */
@Throws(IOException::class)
internal fun copyWithoutItemCache(input: InputStream, output: OutputStream): Skipped {
    val buffer = ByteArray(64 * 1024)
    val tag = ByteArray(MAX_TAG) // the tag being read, held back until its '>'
    var tagLength = -1           // -1: not inside a tag
    var indent = 0L              // spaces held back in case a cut tag follows
    var endMatched = -1          // >= 0: in a cut value, this much of </string> seen
    var dropNewline = false      // the line break after a cut element
    var closed = false           // </map> seen, only spaces and line breaks since
    var elements = 0
    var bytes = 0L

    fun writeIndent() {
        while (indent > 0) {
            output.write(' '.code)
            indent--
        }
    }

    while (true) {
        val read = input.read(buffer)
        if (read < 0) break
        for (i in 0 until read) {
            val c = buffer[i].toInt()
            if (endMatched >= 0) {
                bytes++
                endMatched = when (c) {
                    STRING_END[endMatched].toInt() -> endMatched + 1
                    '<'.code -> 1
                    else -> 0
                }
                if (endMatched == STRING_END.size) {
                    endMatched = -1
                    dropNewline = true
                }
                continue
            }
            if (dropNewline) {
                dropNewline = false
                if (c == '\n'.code) {
                    bytes++
                    continue
                }
            }
            if (tagLength >= 0) {
                tag[tagLength++] = buffer[i]
                if (c == '>'.code) {
                    if (startsWith(tag, tagLength, STRING_TAG) && endsWith(tag, tagLength, CACHE_NAME_END)) {
                        elements++
                        bytes += indent + tagLength
                        indent = 0
                        endMatched = 0
                        closed = false
                    } else {
                        writeIndent()
                        output.write(tag, 0, tagLength)
                        closed = tagLength == MAP_END.size && startsWith(tag, tagLength, MAP_END)
                    }
                    tagLength = -1
                } else if (tagLength == tag.size) {
                    // Longer than any name we look for: pass it through.
                    writeIndent()
                    output.write(tag, 0, tagLength)
                    tagLength = -1
                    closed = false
                }
                continue
            }
            when (c) {
                '<'.code -> {
                    tag[0] = buffer[i]
                    tagLength = 1
                }
                ' '.code -> indent++
                else -> {
                    writeIndent()
                    output.write(c)
                    if (c != '\n'.code) closed = false
                }
            }
        }
    }
    if (endMatched >= 0 || tagLength >= 0 || !closed) {
        throw IOException("not a complete preferences file")
    }
    writeIndent()
    return Skipped(elements, bytes)
}

private fun startsWith(tag: ByteArray, length: Int, prefix: ByteArray): Boolean {
    if (length < prefix.size) return false
    for (i in prefix.indices) {
        if (tag[i] != prefix[i]) return false
    }
    return true
}

private fun endsWith(tag: ByteArray, length: Int, suffix: ByteArray): Boolean {
    if (length < suffix.size) return false
    for (i in suffix.indices) {
        if (tag[length - suffix.size + i] != suffix[i]) return false
    }
    return true
}
