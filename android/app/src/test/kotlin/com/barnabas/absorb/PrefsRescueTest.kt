package com.barnabas.absorb

import java.io.ByteArrayOutputStream
import java.io.IOException
import java.io.InputStream
import org.junit.Assert.assertEquals
import org.junit.Assert.assertThrows
import org.junit.Test

class PrefsRescueTest {
    private val head = "<?xml version='1.0' encoding='utf-8' standalone='yes' ?>\n<map>\n"
    private val token = "    <string name=\"flutter.token\">a &lt;/string&gt; b</string>\n"
    private val dark = "    <boolean name=\"flutter.dark\" value=\"true\" />\n"
    private val foot = "</map>\n"

    private fun cache(account: String, value: String) =
        "    <string name=\"flutter.$account:absorbing_item_cache_v2\">$value</string>\n"

    /** Hands the bytes out [step] at a time, so a match straddles reads. */
    private class Trickle(private val data: ByteArray, private val step: Int) : InputStream() {
        private var pos = 0

        override fun read(): Int = if (pos < data.size) data[pos++].toInt() and 0xff else -1

        override fun read(b: ByteArray, off: Int, len: Int): Int {
            if (pos >= data.size) return -1
            val n = minOf(step, len, data.size - pos)
            System.arraycopy(data, pos, b, off, n)
            pos += n
            return n
        }
    }

    private fun copy(text: String, step: Int = 64 * 1024): Pair<String, Skipped> {
        val out = ByteArrayOutputStream()
        val skipped = copyWithoutItemCache(Trickle(text.toByteArray(), step), out)
        return out.toString("UTF-8") to skipped
    }

    @Test
    fun cutsTheCacheLineAndNothingElse() {
        val entry = cache("localhost:13378_test", "[{&quot;id&quot;:&quot;ep1&quot;}]")
        val (out, skipped) = copy(head + token + entry + dark + foot)

        assertEquals(head + token + dark + foot, out)
        assertEquals(1, skipped.elements)
        assertEquals(entry.length.toLong(), skipped.bytes)
    }

    @Test
    fun cutsEveryAccount() {
        val first = cache("abs.example.org_anna", "[]")
        val second = cache("localhost:13378_test", "")
        val (out, skipped) = copy(head + first + token + second + foot)

        assertEquals(head + token + foot, out)
        assertEquals(2, skipped.elements)
        assertEquals((first.length + second.length).toLong(), skipped.bytes)
    }

    @Test
    fun sameResultWhereverAReadEnds() {
        val text = head + token + cache("a_b", "[{&quot;t&quot;:&quot;x  y&quot;}]") + dark + foot
        for (step in 1..text.length) {
            val (out, skipped) = copy(text, step)
            assertEquals("step $step", head + token + dark + foot, out)
            assertEquals("step $step", 1, skipped.elements)
        }
    }

    @Test
    fun leavesAFileWithoutTheCacheAsItIs() {
        val text = head + token + dark + foot
        val (out, skipped) = copy(text)

        assertEquals(text, out)
        assertEquals(0, skipped.elements)
        assertEquals(0L, skipped.bytes)
    }

    @Test
    fun refusesAFileThatStopsInsideTheEntry() {
        val text = head + token + cache("a_b", "[{&quot;id&quot;:1}]") + foot
        val inValue = text.indexOf("&quot;id") + 3
        val inEndTag = text.indexOf("</string>", inValue) + 4

        assertThrows(IOException::class.java) { copy(text.substring(0, inValue)) }
        assertThrows(IOException::class.java) { copy(text.substring(0, inEndTag)) }
        assertThrows(IOException::class.java) { copy(text.substring(0, text.length - foot.length)) }
    }

    @Test
    fun keepsWhatOnlyLooksLikeTheCache() {
        val text = head +
            "    <string name=\"flutter.note\">a  &lt;b&gt;  &#10;    </string>\n" +
            "    <int name=\"flutter.a:absorbing_item_cache_v2\" value=\"3\" />\n" +
            "    <set name=\"flutter.b:absorbing_item_cache_v2\">\n" +
            "        <string>ä absorbing_item_cache_v2&quot;&gt;</string>\n" +
            "    </set>\n" +
            cache("k".repeat(5000), "a tag longer than the buffer") +
            foot
        val (out, skipped) = copy(text)

        assertEquals(text, out)
        assertEquals(0, skipped.elements)
    }

    @Test
    fun cutsNeighbouringEntriesAndTheLastLine() {
        val (out, skipped) = copy(head + token + cache("a_b", "[]") + cache("c_d", "x  &#10;    ") + foot)

        assertEquals(head + token + foot, out)
        assertEquals(2, skipped.elements)
    }
}
