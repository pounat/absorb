package com.barnabas.absorb

import android.content.Context
import android.media.MediaExtractor
import android.media.MediaFormat
import android.net.Uri
import androidx.annotation.OptIn
import androidx.media3.common.util.UnstableApi
import androidx.media3.exoplayer.MediaExtractorCompat
import java.io.File
import java.nio.ByteBuffer

/**
 * What the decoders need from a file's compressed samples, so the same loop
 * runs on Android's own reader or on the player's. Some phones' own reader
 * opens a book the player plays fine and finds no audio in it.
 */
internal interface SampleReader {
    val trackCount: Int
    fun getTrackFormat(index: Int): MediaFormat
    fun selectTrack(index: Int)

    /** [mode] is one of [MediaExtractor]'s SEEK_TO_ values. */
    fun seekTo(timeUs: Long, mode: Int)
    val sampleTime: Long
    fun advance(): Boolean
    fun readSampleData(buffer: ByteBuffer, offset: Int): Int
    fun release()

    companion object {
        fun of(extractor: MediaExtractor): SampleReader = PlatformReader(extractor)

        /** The player's reader over a local file or a content:// URI. */
        fun playerReader(context: Context, source: String): SampleReader {
            val reader = PlayerReader(context)
            try {
                reader.open(context, source)
            } catch (e: Exception) {
                reader.release()
                throw e
            }
            return reader
        }
    }
}

private class PlatformReader(private val extractor: MediaExtractor) : SampleReader {
    override val trackCount get() = extractor.trackCount
    override fun getTrackFormat(index: Int): MediaFormat = extractor.getTrackFormat(index)
    override fun selectTrack(index: Int) = extractor.selectTrack(index)
    override fun seekTo(timeUs: Long, mode: Int) = extractor.seekTo(timeUs, mode)
    override val sampleTime get() = extractor.sampleTime
    override fun advance() = extractor.advance()
    override fun readSampleData(buffer: ByteBuffer, offset: Int) = extractor.readSampleData(buffer, offset)
    override fun release() = extractor.release()
}

@OptIn(markerClass = [UnstableApi::class])
private class PlayerReader(context: Context) : SampleReader {
    private val extractor = MediaExtractorCompat(context)

    fun open(context: Context, source: String) {
        if (source.startsWith("content://")) {
            extractor.setDataSource(context, Uri.parse(source), null)
        } else {
            extractor.setDataSource(Uri.fromFile(File(source)), 0L)
        }
    }

    override val trackCount get() = extractor.trackCount
    override fun getTrackFormat(index: Int): MediaFormat = extractor.getTrackFormat(index)
    override fun selectTrack(index: Int) = extractor.selectTrack(index)
    override fun seekTo(timeUs: Long, mode: Int) = extractor.seekTo(
        timeUs,
        when (mode) {
            MediaExtractor.SEEK_TO_NEXT_SYNC -> MediaExtractorCompat.SEEK_TO_NEXT_SYNC
            MediaExtractor.SEEK_TO_CLOSEST_SYNC -> MediaExtractorCompat.SEEK_TO_CLOSEST_SYNC
            else -> MediaExtractorCompat.SEEK_TO_PREVIOUS_SYNC
        },
    )
    override val sampleTime get() = extractor.sampleTime
    override fun advance() = extractor.advance()
    override fun readSampleData(buffer: ByteBuffer, offset: Int) = extractor.readSampleData(buffer, offset)
    override fun release() = extractor.release()
}
