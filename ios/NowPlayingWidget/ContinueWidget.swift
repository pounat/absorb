import AbsorbPlayerCore
import AppIntents
import WidgetKit
import SwiftUI
import CoreImage
import ImageIO

// Books to pick up again, always over their covers: one big card, the card
// with a list under it, a list, or a row of covers. The books come from the
// app's saved widget_books list; the loaded one moves with the player.

private let continueGroup = "group.com.barnabas.absorb"
private let continueMaxBooks = 7
private let continueOpenAppURL = URL(string: "audiobookshelf://widget/open?homeWidget")!

// MARK: - Reading the app group

private func continueString(_ d: UserDefaults?, _ key: String) -> String {
    return (d?.object(forKey: key) as? String) ?? ""
}

private func continueBool(_ d: UserDefaults?, _ key: String, _ fallback: Bool) -> Bool {
    guard let value = d?.object(forKey: key) else { return fallback }
    if let b = value as? Bool { return b }
    if let n = value as? NSNumber { return n.boolValue }
    return fallback
}

private func continueDouble(_ d: UserDefaults?, _ key: String) -> Double? {
    guard let n = d?.object(forKey: key) as? NSNumber else { return nil }
    let v = n.doubleValue
    return v.isFinite ? v : nil
}

private func continueInt(_ v: Double) -> Int {
    guard v.isFinite else { return 0 }
    return Int(min(1_000_000_000, max(-1_000_000_000, v)))
}

private func continueTrimmed(_ v: Any?) -> String {
    return ((v as? String) ?? "").trimmingCharacters(in: .whitespacesAndNewlines)
}

struct ContinueBook {
    let id: String
    let episodeId: String?
    let title: String
    let author: String
    let chapter: String
    let progress: Double
    let leftS: Int
    let chapterLeftS: Int?
    let cover: String

    var key: String {
        if let ep = episodeId { return "\(id)|\(ep)" }
        return id
    }
}

func readContinueBooks(_ d: UserDefaults?) -> [ContinueBook] {
    let raw = continueString(d, "widget_books")
    guard !raw.isEmpty,
          let data = raw.data(using: .utf8),
          let parsed = try? JSONSerialization.jsonObject(with: data),
          let list = parsed as? [Any]
    else { return [] }
    var out: [ContinueBook] = []
    var seen = Set<String>()
    for element in list {
        guard let o = element as? [String: Any] else { continue }
        let id = continueTrimmed(o["id"])
        let title = continueTrimmed(o["title"])
        if id.isEmpty || title.isEmpty { continue }
        let ep = continueTrimmed(o["ep"])
        let rawProgress = (o["progress"] as? NSNumber)?.doubleValue ?? 0
        let progress = rawProgress.isFinite ? min(1, max(0, rawProgress)) : 0
        let rawLeft = (o["leftS"] as? NSNumber)?.doubleValue ?? 0
        var chapterLeft: Int? = nil
        if let c = (o["chapterLeftS"] as? NSNumber)?.doubleValue, c.isFinite, c >= 0 {
            chapterLeft = continueInt(c)
        }
        let book = ContinueBook(
            id: id,
            episodeId: ep.isEmpty ? nil : ep,
            title: title,
            author: continueTrimmed(o["author"]),
            chapter: continueTrimmed(o["chapter"]),
            progress: progress,
            leftS: max(0, continueInt(rawLeft)),
            chapterLeftS: chapterLeft,
            cover: continueTrimmed(o["cover"])
        )
        if seen.insert(book.key).inserted { out.append(book) }
    }
    return out
}

/// The app's wording for the widget, in its language, with English for
/// anything it has not saved yet.
struct ContinueWords {
    let saved: [String: String]

    static let english: [String: String] = [
        "left": "{time} left",
        "chapter_left": "{time} left in chapter",
        "empty": "Nothing to continue",
        "continue": "Continue listening",
    ]

    func get(_ key: String) -> String {
        if let v = saved[key], !v.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty { return v }
        return ContinueWords.english[key] ?? ""
    }

    func fill(_ key: String, time: String) -> String {
        return get(key).replacingOccurrences(of: "{time}", with: time)
    }

    static func read(_ d: UserDefaults?) -> ContinueWords {
        let raw = continueString(d, "widget_text")
        guard !raw.isEmpty,
              let data = raw.data(using: .utf8),
              let parsed = try? JSONSerialization.jsonObject(with: data),
              let map = parsed as? [String: Any]
        else { return ContinueWords(saved: [:]) }
        var out: [String: String] = [:]
        for (k, v) in map {
            if let s = v as? String { out[k] = s }
        }
        return ContinueWords(saved: out)
    }
}

/// A cover path saved by the app, or the same file name in the app group's
/// cover folder when the saved path no longer resolves.
private func continueCoverFile(_ path: String) -> String? {
    if path.isEmpty { return nil }
    if FileManager.default.fileExists(atPath: path) { return path }
    let name = (path as NSString).lastPathComponent
    guard !name.isEmpty,
          let base = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: continueGroup)
    else { return nil }
    let candidate = base.appendingPathComponent("widget_covers").appendingPathComponent(name).path
    return FileManager.default.fileExists(atPath: candidate) ? candidate : nil
}

/// Decoded no bigger than `maxDimension` px, to stay inside the extension's
/// memory cap with seven covers.
private func loadContinueCover(path: String, maxDimension: CGFloat) -> UIImage? {
    let url = URL(fileURLWithPath: path)
    let opts: [CFString: Any] = [
        kCGImageSourceCreateThumbnailFromImageAlways: true,
        kCGImageSourceCreateThumbnailWithTransform: true,
        kCGImageSourceThumbnailMaxPixelSize: maxDimension,
    ]
    guard let src = CGImageSourceCreateWithURL(url as CFURL, nil),
          let cg = CGImageSourceCreateThumbnailAtIndex(src, 0, opts as CFDictionary)
    else { return nil }
    return UIImage(cgImage: cg)
}

/// The cover's width over its height, kept between 0.6 and 1.
private func continueRatio(_ image: UIImage?) -> CGFloat {
    guard let image = image, image.size.width > 0, image.size.height > 0 else { return 1 }
    return min(1, max(0.6, image.size.width / image.size.height))
}

/// The first cover shrunk and blurred, to sit darkened behind the lists.
private func continueSoftened(_ image: UIImage) -> UIImage {
    let side: CGFloat = 24
    let format = UIGraphicsImageRendererFormat()
    format.scale = 1
    format.opaque = true
    let small = UIGraphicsImageRenderer(
        size: CGSize(width: side, height: side), format: format
    ).image { _ in
        image.draw(in: CGRect(x: 0, y: 0, width: side, height: side))
    }
    guard let input = CIImage(image: small) else { return small }
    let blurred = input
        .clampedToExtent()
        .applyingGaussianBlur(sigma: 3)
        .cropped(to: input.extent)
    guard let cg = CIContext().createCGImage(blurred, from: input.extent) else { return small }
    return UIImage(cgImage: cg)
}

// MARK: - Options

enum ContinueCorner: String, AppEnum {
    case topLeft, topRight, bottomLeft, bottomRight

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Play button corner"
    static var caseDisplayRepresentations: [ContinueCorner: DisplayRepresentation] = [
        .topLeft: "Top left",
        .topRight: "Top right",
        .bottomLeft: "Bottom left",
        .bottomRight: "Bottom right",
    ]

    var isTop: Bool { self == .topLeft || self == .topRight }
    var isLeft: Bool { self == .topLeft || self == .bottomLeft }
}

enum ContinueLayoutChoice: String, AppEnum {
    case automatic = "auto"
    case single, featured, list, row

    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Layout"
    static var caseDisplayRepresentations: [ContinueLayoutChoice: DisplayRepresentation] = [
        .automatic: "Automatic",
        .single: "Single",
        .featured: "Featured",
        .list: "List",
        .row: "Row",
    ]
}

struct ContinueBookEntity: AppEntity {
    static var typeDisplayRepresentation: TypeDisplayRepresentation = "Book"
    static var defaultQuery = ContinueBookQuery()

    static let recentId = "recent"
    static let recent = ContinueBookEntity(id: recentId, title: "Most recent", subtitle: "The book you played last")

    let id: String
    let title: String
    let subtitle: String

    var displayRepresentation: DisplayRepresentation {
        if subtitle.isEmpty {
            return DisplayRepresentation(title: "\(title)")
        }
        return DisplayRepresentation(title: "\(title)", subtitle: "\(subtitle)")
    }
}

private func continueBookChoices() -> [ContinueBookEntity] {
    var out: [ContinueBookEntity] = [ContinueBookEntity.recent]
    for b in readContinueBooks(UserDefaults(suiteName: continueGroup)) {
        out.append(ContinueBookEntity(id: b.key, title: b.title, subtitle: b.author))
    }
    return out
}

struct ContinueBookQuery: EntityQuery {
    func entities(for identifiers: [String]) async throws -> [ContinueBookEntity] {
        let all = continueBookChoices()
        return identifiers.map { id in
            all.first(where: { $0.id == id })
                ?? ContinueBookEntity(id: id, title: "Book not in the list", subtitle: "Shows the most recent instead")
        }
    }

    func suggestedEntities() async throws -> [ContinueBookEntity] {
        return continueBookChoices()
    }

    func defaultResult() async -> ContinueBookEntity? {
        return ContinueBookEntity.recent
    }
}

struct ContinueWidgetIntent: WidgetConfigurationIntent {
    static var title: LocalizedStringResource = "Continue"
    static var description = IntentDescription("Pick up your books where you left off.")

    @Parameter(title: "Book")
    var book: ContinueBookEntity?

    @Parameter(title: "Time left in chapter", default: false)
    var chapterLeft: Bool

    @Parameter(title: "Play button corner", default: .topRight)
    var playCorner: ContinueCorner

    @Parameter(title: "Layout", default: .automatic)
    var layout: ContinueLayoutChoice

    init() {}
}

// MARK: - Entry

struct ContinueItem {
    let book: ContinueBook
    let cover: UIImage?
    let ratio: CGFloat
    var fraction: Double
    var leftS: Int
    /// The time left is the chapter's, not the book's.
    var chapter: Bool
    /// The book loaded in the player, so play toggles it in place.
    let live: Bool
    let playing: Bool
}

/// The loaded book's numbers from the player's last save, moved forward at
/// playback speed for the projected entries.
struct ContinueClock {
    let positionS: Double
    let totalS: Double
    let speed: Double
    let speedAdjusted: Bool
    let chapters: [WChapter]

    func shown(after t: TimeInterval, chapterLeft: Bool) -> (fraction: Double, leftS: Int, chapter: Bool) {
        let pos = min(totalS, positionS + max(0, t) * speed)
        let fraction = totalS > 0 ? min(1, max(0, pos / totalS)) : 0
        let divisor = speedAdjusted ? max(0.1, speed) : 1.0
        if chapterLeft, let ch = chapterAt(pos, in: chapters) {
            return (fraction, continueInt(max(0, ch.end - pos) / divisor), true)
        }
        return (fraction, continueInt(max(0, totalS - pos) / divisor), false)
    }
}

struct ContinueEntry: TimelineEntry {
    let date: Date
    let items: [ContinueItem]
    let corner: ContinueCorner
    let layout: ContinueLayoutChoice
    let words: ContinueWords
    let soft: UIImage?
}

struct ContinueSnapshot {
    let items: [ContinueItem]
    let clock: ContinueClock?
    let liveIndex: Int?
    let chapterLeft: Bool
    let corner: ContinueCorner
    let layout: ContinueLayoutChoice
    let words: ContinueWords
    let soft: UIImage?

    var livePlaying: Bool {
        guard let i = liveIndex, i < items.count else { return false }
        return items[i].playing
    }

    func entry(at date: Date, elapsed: TimeInterval) -> ContinueEntry {
        var shown = items
        if let i = liveIndex, let clock = clock, i < shown.count {
            let now = clock.shown(after: shown[i].playing ? elapsed : 0, chapterLeft: chapterLeft)
            shown[i].fraction = now.fraction
            shown[i].leftS = now.leftS
            shown[i].chapter = now.chapter
        }
        return ContinueEntry(date: date, items: shown, corner: corner, layout: layout, words: words, soft: soft)
    }
}

// MARK: - Provider

struct ContinueProvider: AppIntentTimelineProvider {
    func placeholder(in context: Context) -> ContinueEntry {
        let samples: [(String, String, Double, Int)] = [
            ("Audiobook Title", "Author Name", 0.42, 15000),
            ("Another Book", "Author Name", 0.18, 30000),
            ("A Third Book", "Author Name", 0.73, 6000),
            ("One More Book", "Author Name", 0.05, 40000),
        ]
        var items: [ContinueItem] = []
        for (i, s) in samples.enumerated() {
            let book = ContinueBook(
                id: "sample\(i)", episodeId: nil, title: s.0, author: s.1, chapter: "",
                progress: s.2, leftS: s.3, chapterLeftS: nil, cover: ""
            )
            items.append(ContinueItem(
                book: book, cover: nil, ratio: 1, fraction: s.2, leftS: s.3,
                chapter: false, live: false, playing: false
            ))
        }
        return ContinueEntry(
            date: .now, items: items, corner: .topRight, layout: .automatic,
            words: ContinueWords(saved: [:]), soft: nil
        )
    }

    func snapshot(for configuration: ContinueWidgetIntent, in context: Context) async -> ContinueEntry {
        let snap = ContinueProvider.read(configuration)
        if context.isPreview && snap.items.isEmpty { return placeholder(in: context) }
        return snap.entry(at: Date(), elapsed: 0)
    }

    func timeline(for configuration: ContinueWidgetIntent, in context: Context) async -> Timeline<ContinueEntry> {
        let snap = ContinueProvider.read(configuration)
        let now = Date()
        guard snap.livePlaying, let clock = snap.clock else {
            return Timeline(entries: [snap.entry(at: now, elapsed: 0)], policy: .after(now.addingTimeInterval(900)))
        }
        // Playing: the time left is shown in minutes, so one entry a minute
        // keeps it and the bar moving without the app.
        var entries: [ContinueEntry] = []
        var t: TimeInterval = 0
        while t <= 30 * 60 {
            entries.append(snap.entry(at: now.addingTimeInterval(t), elapsed: t))
            if clock.positionS + t * clock.speed >= clock.totalS { break }
            t += 60
        }
        return Timeline(entries: entries, policy: .atEnd)
    }

    static func read(_ configuration: ContinueWidgetIntent) -> ContinueSnapshot {
        let d = UserDefaults(suiteName: continueGroup)
        let all = readContinueBooks(d)
        let picked = configuration.book?.id ?? ContinueBookEntity.recentId

        // The picked book while it is still in the list, otherwise the last
        // played, then the rest in the saved order.
        var ordered: [ContinueBook] = []
        var pickedBook: ContinueBook? = nil
        if picked != ContinueBookEntity.recentId {
            pickedBook = all.first(where: { $0.key == picked })
        }
        if let first = pickedBook ?? all.first {
            ordered = [first] + all.filter { $0.key != first.key }
        }
        ordered = Array(ordered.prefix(continueMaxBooks))

        let liveKey = continueBool(d, "widget_has_book", false) ? continueString(d, "widget_np_item") : ""
        // A stored "playing" can outlive the app; trust it only while
        // something proves audio is live, as the Now Playing widget does.
        let playing = continueBool(d, "widget_is_playing", false) &&
            (absorbFlutterAlive(pid: absorbAudioOwnerPid()) || absorbAudioActivityFresh())
        let clock = readClock(d)
        let npItem = continueString(d, "np_item_id")
        let npEpisode = continueString(d, "np_episode_id")
        let chapterLeft = configuration.chapterLeft

        var items: [ContinueItem] = []
        var liveIndex: Int? = nil
        for (i, b) in ordered.enumerated() {
            let image = continueCoverFile(b.cover).flatMap {
                loadContinueCover(path: $0, maxDimension: i == 0 ? 700 : 260)
            }
            let live = !liveKey.isEmpty && b.key == liveKey && clock != nil &&
                npItem == b.id && npEpisode == (b.episodeId ?? "")
            let savedChapter = chapterLeft ? b.chapterLeftS : nil
            if live && liveIndex == nil { liveIndex = i }
            items.append(ContinueItem(
                book: b,
                cover: image,
                ratio: continueRatio(image),
                fraction: b.progress,
                leftS: savedChapter ?? b.leftS,
                chapter: savedChapter != nil,
                live: live,
                playing: live && playing
            ))
        }

        let soft = items.first?.cover.map(continueSoftened)
        return ContinueSnapshot(
            items: items,
            clock: clock,
            liveIndex: liveIndex,
            chapterLeft: chapterLeft,
            corner: configuration.playCorner,
            layout: configuration.layout,
            words: ContinueWords.read(d),
            soft: soft
        )
    }

    private static func readClock(_ d: UserDefaults?) -> ContinueClock? {
        let display = continueDouble(d, "np_display_total_s") ?? 0
        let total = display > 0 ? display : (continueDouble(d, "np_total_s") ?? 0)
        guard total > 0 else { return nil }
        let pos = min(max(0, continueDouble(d, "np_position_s") ?? 0), total)
        let rawSpeed = continueDouble(d, "np_speed") ?? 1
        return ContinueClock(
            positionS: pos,
            totalS: total,
            speed: rawSpeed > 0 ? rawSpeed : 1,
            speedAdjusted: continueBool(d, "np_speed_adjusted", true),
            chapters: loadChapters(d)
        )
    }
}

// MARK: - Wording

private func continueDuration(_ seconds: Int) -> String {
    if seconds <= 0 { return "0m" }
    let h = seconds / 3600
    let m = (seconds % 3600) / 60
    if h > 0 && m > 0 { return "\(h)h \(m)m" }
    if h > 0 { return "\(h)h" }
    if m > 0 { return "\(m)m" }
    return "<1m"
}

private func continuePercent(_ fraction: Double) -> String {
    return "\(min(100, max(0, continueInt(fraction * 100))))%"
}

private func continueLeftText(_ words: ContinueWords, _ item: ContinueItem) -> String {
    return words.fill(item.chapter ? "chapter_left" : "left", time: continueDuration(item.leftS))
}

/// The gray line's wordings from longest to shortest: with the word "left"
/// when `withWord`, percent and time, time, then percent.
private func continueMetaForms(_ words: ContinueWords, _ item: ContinueItem, withWord: Bool) -> [String] {
    let percent = continuePercent(item.fraction)
    let time = continueDuration(item.leftS)
    var forms: [String] = []
    if withWord { forms.append("\(percent) \u{00B7} \(continueLeftText(words, item))") }
    forms.append("\(percent) \u{00B7} \(time)")
    if withWord { forms.append(continueLeftText(words, item)) }
    forms.append(time)
    forms.append(percent)
    return forms
}

// A rough width leaning wide, so a picked form never needs an ellipsis.
private func continueTextWidth(_ text: String, size: CGFloat) -> CGFloat {
    return CGFloat(text.count) * size * 0.55
}

/// The first wording every one of `items` fits in `width`, so the gray lines
/// match from book to book.
private func continueMetaForm(_ words: ContinueWords, _ items: [ContinueItem], width: CGFloat, withWord: Bool) -> Int {
    let all = items.map { continueMetaForms(words, $0, withWord: withWord) }
    let last = (all.first?.count ?? 1) - 1
    if last <= 0 { return 0 }
    for i in 0..<last {
        if all.allSatisfy({ i < $0.count && continueTextWidth($0[i], size: 11) <= width }) { return i }
    }
    return last
}

private func continueMeta(_ words: ContinueWords, _ item: ContinueItem, form: Int, withWord: Bool) -> String {
    let forms = continueMetaForms(words, item, withWord: withWord)
    return forms[min(max(0, form), forms.count - 1)]
}

private func continueURL(_ path: String, _ book: ContinueBook) -> URL {
    var c = URLComponents()
    c.scheme = "audiobookshelf"
    c.host = "widget"
    c.path = "/" + path
    c.queryItems = [
        URLQueryItem(name: "homeWidget", value: nil),
        URLQueryItem(name: "itemId", value: book.id),
        URLQueryItem(name: "episodeId", value: book.episodeId ?? ""),
    ]
    return c.url ?? continueOpenAppURL
}

// MARK: - Fitting

/// The big card: where play sits, and which text fits.
private struct ContinueCardPlan {
    let place: ContinueCorner
    let playShown: Bool
    let compact: Bool
    let showLeft: Bool
    let titleLines: Int
    let playSize: CGFloat
}

// Text first, then the button: a top corner too short for the row above
// moves beside the text on the same side, then text is dropped line by line
// until it all fits.
private func continuePlanCard(width: CGFloat, height: CGFloat, corner: ContinueCorner) -> ContinueCardPlan {
    let compact = height < 150
    let play: CGFloat = height >= 190 ? 44 : 40
    let innerW = max(40, width - 28)
    let innerH = height - 28
    let besideRoom = innerW - play - 10 >= 80
    let bottomSide: ContinueCorner = corner.isLeft ? .bottomLeft : .bottomRight
    let topSide: ContinueCorner = corner.isLeft ? .topLeft : .topRight
    let pickedRoom = innerW - play - 10 >= 48
    var place: ContinueCorner = corner.isTop ? corner : (pickedRoom ? corner : topSide)
    var shown = true
    var left = true
    var lines = 2
    let percentH: CGFloat = compact ? 28 : 35
    func needed() -> CGFloat {
        var h = percentH + 16
        if left { h += 2 + 16 }
        if lines > 0 { h += 4 + 18 * CGFloat(lines) }
        if shown && place.isTop { h += play + 4 }
        return h
    }
    while needed() > innerH {
        if shown && place.isTop && besideRoom {
            place = bottomSide
        } else if lines == 2 {
            lines = 1
        } else if shown && place.isTop {
            shown = false
        } else if left {
            left = false
        } else if lines == 1 {
            lines = 0
        } else {
            break
        }
    }
    return ContinueCardPlan(place: place, playShown: shown, compact: compact, showLeft: left, titleLines: lines, playSize: play)
}

/// List rows: how many, how many lines of text each, and their sizes.
private struct ContinueRowFit {
    let count: Int
    let lines: Int
    let cover: CGFloat
    let slot: CGFloat
    let play: CGFloat
    let textWidth: CGFloat

    var rowHeight: CGFloat { cover + 8 }
    var narrow: Bool { textWidth < 110 }
    var metaWidth: CGFloat { textWidth + (narrow ? 8 : 0) }
}

private func continueRowCover(_ lines: Int) -> CGFloat {
    return ceil(18 + 15 * CGFloat(lines - 1) + 8)
}

private func continueRowPlay(_ cover: CGFloat) -> CGFloat {
    return min(34, max(26, floor(cover * 0.55)))
}

private func continueExtraLines(_ book: ContinueBook) -> Int {
    return 1 + (book.author.isEmpty ? 0 : 1) + (book.chapter.isEmpty ? 0 : 1)
}

// As many books as fit with the title and the percent line, at least three
// when there are three; spare room then buys more lines. Too little room for
// that falls back to title only rows.
private func continueFitRows(height: CGFloat, width: CGFloat, items: [ContinueItem]) -> ContinueRowFit? {
    if items.isEmpty || height <= 0 { return nil }
    let maxRatio = min(1, max(0.6, items.map { $0.ratio }.max() ?? 1))
    let maxLines = 1 + (items.map { continueExtraLines($0.book) }.max() ?? 1)
    func slot(_ lines: Int) -> CGFloat { ceil(continueRowCover(lines) * maxRatio) }
    func widthOk(_ lines: Int) -> Bool {
        return slot(lines) + 20 + 56 + continueRowPlay(continueRowCover(lines)) <= width
    }
    func countAt(_ lines: Int) -> Int {
        if !widthOk(lines) { return 0 }
        return min(items.count, continueInt(Double(height / (continueRowCover(lines) + 8))))
    }
    let enough = min(items.count, 3)
    let two = countAt(2)
    let count: Int
    var lines: Int
    if two >= enough && two > 0 {
        count = two
        lines = 2
        if maxLines >= 3 {
            for l in 3...maxLines where countAt(l) >= count { lines = l }
        }
    } else {
        let one = countAt(1)
        if one > two {
            count = one
            lines = 1
        } else {
            count = two
            lines = 2
        }
    }
    if count <= 0 { return nil }
    let cover = continueRowCover(lines)
    let play = continueRowPlay(cover)
    let s = slot(lines)
    return ContinueRowFit(count: count, lines: lines, cover: cover, slot: s, play: play, textWidth: max(1, width - s - 20 - play))
}

/// Tiles: how many, the cover height, lines of text, how many lines of
/// tiles, and the play button on each cover (0 for none).
/// text: 0 none, 1 the title, 2 the title and a gray line, 3 a two line
/// title and the gray line.
private struct ContinueTileFit {
    let count: Int
    let cover: CGFloat
    let text: Int
    let gridLines: Int
    let play: CGFloat
    let pad: CGFloat
}

private func continueTileTextHeight(_ text: Int) -> CGFloat {
    switch text {
    case 0: return 0
    case 1: return 18
    case 2: return 33
    default: return 49
    }
}

private func continueTileWidth(_ cover: CGFloat, _ ratio: CGFloat, _ text: Int, _ pad: CGFloat) -> CGFloat {
    return max(cover * ratio, text > 0 ? 64 : 0) + pad
}

// How many lines of tiles the first `count` books take, or -1 when one tile
// is wider than the widget.
private func continueTileLines(count: Int, cover: CGFloat, text: Int, ratios: [CGFloat], width: CGFloat, pad: CGFloat) -> Int {
    var lines = 1
    var used: CGFloat = 0
    var i = 0
    while i < count {
        let r = i < ratios.count ? ratios[i] : 1
        let w = continueTileWidth(cover, r, text, pad)
        if w > width { return -1 }
        if used + w > width {
            lines += 1
            used = w
        } else {
            used += w
        }
        i += 1
    }
    return lines
}

// The tiles grouped into lines, each line as full as fits.
private func continueTileGroups(count: Int, fit: ContinueTileFit, ratios: [CGFloat], width: CGFloat) -> [[Int]] {
    var groups: [[Int]] = []
    var current: [Int] = []
    var used: CGFloat = 0
    var i = 0
    while i < count {
        let r = i < ratios.count ? ratios[i] : 1
        let w = continueTileWidth(fit.cover, r, fit.text, fit.pad)
        if !current.isEmpty && used + w > width {
            groups.append(current)
            current = []
            used = 0
        }
        current.append(i)
        used += w
        i += 1
    }
    if !current.isEmpty { groups.append(current) }
    return groups
}

private func continueFitTiles(width: CGFloat, height: CGFloat, ratios: [CGFloat], row: Bool) -> ContinueTileFit {
    let total = ratios.count
    let pad: CGFloat = row ? 8 : 6
    func coverMax(_ text: Int, _ lines: Int) -> Int {
        let v = (height - CGFloat(lines) * 6) / CGFloat(lines) - 8 - continueTileTextHeight(text)
        return min(170, continueInt(Double(v.rounded(.down))))
    }
    func biggest(_ count: Int, _ text: Int, _ lines: Int, _ minCover: Int) -> Int? {
        var cover = coverMax(text, lines)
        while cover >= minCover {
            let used = continueTileLines(count: count, cover: CGFloat(cover), text: text, ratios: ratios, width: width, pad: pad)
            if used >= 1 && used <= lines { return cover }
            cover -= 1
        }
        return nil
    }
    func most(_ text: Int, _ lines: Int, _ minCover: Int) -> (count: Int, cover: Int)? {
        var count = total
        while count >= 1 {
            if let c = biggest(count, text, lines, minCover) { return (count: count, cover: c) }
            count -= 1
        }
        return nil
    }
    func done(_ count: Int, _ cover: Int, _ text: Int) -> ContinueTileFit {
        let play: CGFloat = row && cover >= 64 ? (cover >= 110 ? 34 : 28) : 0
        let lines = max(1, continueTileLines(count: count, cover: CGFloat(cover), text: text, ratios: ratios, width: width, pad: pad))
        return ContinueTileFit(count: count, cover: CGFloat(cover), text: text, gridLines: lines, play: play, pad: pad)
    }
    if row {
        let titled = most(1, 1, 44)
        if let t = titled, t.count >= min(total, 3) {
            guard let two = biggest(t.count, 2, 1, 44) else { return done(t.count, t.cover, 1) }
            // A second title line only where it costs the covers nothing.
            if let three = biggest(t.count, 3, 1, 44), three >= two { return done(t.count, three, 3) }
            return done(t.count, two, 2)
        }
        if let b = most(0, 1, 36), b.count > (titled?.count ?? 0) { return done(b.count, b.cover, 0) }
        if let t = titled { return done(t.count, t.cover, 1) }
    } else {
        var best: (count: Int, cover: Int)? = nil
        for lines in 1...7 {
            guard let found = most(0, lines, 36) else { continue }
            if let b = best {
                if found.count > b.count || (found.count == b.count && found.cover > b.cover) { best = found }
            } else {
                best = found
            }
        }
        if let b = best { return done(b.count, b.cover, 0) }
    }
    // Smaller than any cover should be: still one, as big as fits.
    let ratio = max(0.1, ratios.first ?? 1)
    let cover = max(16, min(coverMax(0, 1), continueInt(Double((width - 8) / ratio))))
    return ContinueTileFit(count: 1, cover: CGFloat(cover), text: 0, gridLines: 1, play: 0, pad: pad)
}

private enum ContinueShape {
    case single(ContinueCardPlan)
    case featured(ContinueCardPlan, CGFloat, ContinueRowFit)
    case list(ContinueRowFit, Bool)
    case tiles(ContinueTileFit, Bool, Bool)
}

private func continueTileShape(size: CGSize, items: [ContinueItem], row: Bool) -> ContinueShape {
    let w = max(40, size.width)
    let h = max(40, size.height)
    let width = max(24, w - (row ? 24 : 12))
    let height = max(24, h - (row ? 24 : 12))
    let fit = continueFitTiles(width: width, height: height, ratios: items.map { $0.ratio }, row: row)
    // A row with no room for text is just covers, with the tighter padding.
    if row && fit.text == 0 { return continueTileShape(size: size, items: items, row: false) }
    let used = CGFloat(fit.gridLines) * (6 + 8 + continueTileTextHeight(fit.text) + fit.cover)
    let header = row && fit.count == items.count && height - used >= 22
    return .tiles(fit, header, row)
}

// One book gets the big card. Automatic picks by size: small the card,
// medium the row of covers, large the card with a list. A layout that
// cannot fit its size gives way to fewer lines, fewer books, then covers.
private func continueShape(size: CGSize, family: WidgetFamily, entry: ContinueEntry) -> ContinueShape {
    let w = max(40, size.width)
    let h = max(40, size.height)
    let items = entry.items
    let single = ContinueShape.single(continuePlanCard(width: w, height: h, corner: entry.corner))
    if items.count <= 1 { return single }
    var chosen = entry.layout
    if chosen == .featured && family != .systemLarge && family != .systemExtraLarge { chosen = .automatic }
    if chosen == .automatic {
        switch family {
        case .systemSmall: chosen = .single
        case .systemLarge, .systemExtraLarge: chosen = .featured
        default: chosen = .row
        }
    }
    switch chosen {
    case .single, .automatic:
        return single
    case .featured:
        let others = Array(items.dropFirst())
        let topMin = max(128, h * 0.45)
        guard let fit = continueFitRows(height: h - topMin - 14, width: max(24, w - 24), items: others) else { return single }
        let top = h - CGFloat(fit.count) * fit.rowHeight - 14
        return .featured(continuePlanCard(width: w, height: top, corner: entry.corner), top, fit)
    case .list:
        let booksH = max(24, h - 24)
        guard let fit = continueFitRows(height: booksH, width: max(24, w - 24), items: items) else {
            return continueTileShape(size: size, items: items, row: false)
        }
        let header = fit.count == items.count && booksH - CGFloat(fit.count) * fit.rowHeight >= 22
        return .list(fit, header)
    case .row:
        return continueTileShape(size: size, items: items, row: true)
    }
}

// MARK: - Views

private extension Image {
    /// Tinted and Clear home screens flatten an image to one flat color
    /// unless it asks to keep its own.
    @ViewBuilder
    func continueOwnColors() -> some View {
        if #available(iOS 18.0, *) {
            self.widgetAccentedRenderingMode(.fullColor)
        } else {
            self
        }
    }
}

// Keeps the top as it is and eases the bottom 40 percent to clear along a
// smoothstep curve, so no edge shows where it ends.
private let continueFadeStops: [Gradient.Stop] = {
    var stops: [Gradient.Stop] = [Gradient.Stop(color: .black, location: 0)]
    for i in 0...8 {
        let t = Double(i) / 8
        let keep = 1 - t * t * (3 - 2 * t)
        stops.append(Gradient.Stop(color: Color.black.opacity(keep), location: CGFloat(0.6 + 0.4 * t)))
    }
    return stops
}()

private struct ContinueCoverBackground: View {
    let image: UIImage?
    let fadeBottom: Bool
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        GeometryReader { geo in
            ZStack {
                if let image = image {
                    Image(uiImage: image)
                        .resizable()
                        .continueOwnColors()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                } else if renderingMode != .accented {
                    LinearGradient(
                        colors: [Color(white: 0.28), Color(white: 0.10)],
                        startPoint: .top, endPoint: .bottom
                    )
                }
                if renderingMode != .accented {
                    LinearGradient(
                        stops: [
                            .init(color: .black.opacity(0.35), location: 0),
                            .init(color: .black.opacity(0.55), location: 0.45),
                            .init(color: .black.opacity(0.85), location: 1),
                        ],
                        startPoint: .top, endPoint: .bottom
                    )
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
            .mask {
                if fadeBottom {
                    LinearGradient(stops: continueFadeStops, startPoint: .top, endPoint: .bottom)
                } else {
                    Color.black
                }
            }
        }
    }
}

private struct ContinueSoftBackground: View {
    let soft: UIImage?
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        GeometryReader { geo in
            ZStack {
                if let soft = soft {
                    Image(uiImage: soft)
                        .resizable()
                        .interpolation(.high)
                        .continueOwnColors()
                        .scaledToFill()
                        .frame(width: geo.size.width, height: geo.size.height)
                        .clipped()
                } else if renderingMode != .accented {
                    LinearGradient(
                        colors: [Color(white: 0.28), Color(white: 0.10)],
                        startPoint: .top, endPoint: .bottom
                    )
                }
                // On Tinted and Clear home screens a drawn wash turns into a haze.
                if renderingMode != .accented {
                    Color.black.opacity(0.77)
                }
            }
            .frame(width: geo.size.width, height: geo.size.height)
        }
    }
}

private struct ContinueCover: View {
    let image: UIImage?
    let ratio: CGFloat
    let height: CGFloat

    var body: some View {
        let width = height * ratio
        let radius = min(height * 0.2, 16)
        Group {
            if let image = image {
                Image(uiImage: image)
                    .resizable()
                    .continueOwnColors()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: width, height: height)
                    .clipped()
            } else {
                ZStack {
                    Color.white.opacity(0.12)
                    Image(systemName: "book.closed.fill")
                        .font(.system(size: max(8, height * 0.32)))
                        .foregroundStyle(.white.opacity(0.6))
                }
                .frame(width: width, height: height)
            }
        }
        .clipShape(RoundedRectangle(cornerRadius: radius, style: .continuous))
    }
}

private struct ContinueLine: View {
    let fraction: Double
    let height: CGFloat
    let fill: Color

    var body: some View {
        GeometryReader { geo in
            let f = CGFloat(min(1, max(0, fraction.isFinite ? fraction : 0)))
            ZStack(alignment: .leading) {
                Capsule().fill(Color.white.opacity(0.35))
                if f > 0 {
                    Capsule().fill(fill)
                        .frame(width: min(geo.size.width, max(height, geo.size.width * f)))
                }
            }
        }
        .frame(height: height)
    }
}

private struct ContinuePlayIcon: View {
    let playing: Bool
    let diameter: CGFloat
    let accent: Bool
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        let glyph = Image(systemName: playing ? "pause.fill" : "play.fill")
            .font(.system(size: diameter * 0.42, weight: .semibold))
        if renderingMode == .accented {
            glyph
                .foregroundStyle(.white)
                .frame(width: diameter, height: diameter)
                .background { Circle().strokeBorder(.white, lineWidth: 1.5) }
        } else if accent {
            glyph
                .foregroundStyle(.black)
                .frame(width: diameter, height: diameter)
                .background(.white, in: Circle())
        } else {
            glyph
                .foregroundStyle(.white)
                .frame(width: diameter, height: diameter)
                .background(Color.white.opacity(0.2), in: Circle())
        }
    }
}

/// The loaded book toggles in place, as the Now Playing widget's button
/// does; any other book opens the app to start it. A small widget sends
/// every tap to its one link, so there the button is only drawn: on the big
/// card that link starts the book, and on lists it is left out.
private struct ContinuePlayButton: View {
    let item: ContinueItem
    let size: CGFloat
    let accent: Bool
    var onCard: Bool = false
    @Environment(\.widgetFamily) private var family

    var body: some View {
        if item.live {
            Button(intent: AbsorbPlayPauseIntent()) {
                ContinuePlayIcon(playing: item.playing, diameter: size, accent: accent)
                    .contentShape(Circle())
            }
            .buttonStyle(.plain)
        } else if family == .systemSmall {
            ContinuePlayIcon(playing: false, diameter: size, accent: accent)
                .opacity(onCard ? 1 : 0)
        } else {
            Link(destination: continueURL("play_item", item.book)) {
                ContinuePlayIcon(playing: false, diameter: size, accent: accent)
                    .contentShape(Circle())
            }
        }
    }
}

private struct ContinueCard: View {
    let item: ContinueItem
    let plan: ContinueCardPlan
    let words: ContinueWords

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            if plan.playShown && plan.place.isTop {
                HStack(spacing: 0) {
                    if plan.place == .topLeft {
                        ContinuePlayButton(item: item, size: plan.playSize, accent: true, onCard: true)
                    }
                    Spacer(minLength: 0)
                    if plan.place == .topRight {
                        ContinuePlayButton(item: item, size: plan.playSize, accent: true, onCard: true)
                    }
                }
            }
            Spacer(minLength: 0)
            HStack(alignment: .bottom, spacing: 10) {
                if plan.playShown && plan.place == .bottomLeft {
                    ContinuePlayButton(item: item, size: plan.playSize, accent: true, onCard: true)
                }
                VStack(alignment: .leading, spacing: 0) {
                    Text(continuePercent(item.fraction))
                        .font(.system(size: plan.compact ? 24 : 30, weight: .bold))
                        .lineLimit(1)
                        .minimumScaleFactor(0.7)
                    if plan.showLeft {
                        Text(continueLeftText(words, item))
                            .font(.system(size: 12))
                            .foregroundStyle(.white.opacity(0.85))
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .padding(.top, 2)
                    }
                    if plan.titleLines > 0 {
                        Text(item.book.title)
                            .font(.system(size: 13, weight: .bold))
                            .lineLimit(plan.titleLines)
                            .padding(.top, 4)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                if plan.playShown && plan.place == .bottomRight {
                    ContinuePlayButton(item: item, size: plan.playSize, accent: true, onCard: true)
                }
            }
            ContinueLine(fraction: item.fraction, height: 6, fill: .white)
                .padding(.top, 6)
        }
        .padding(14)
        .foregroundStyle(.white)
    }
}

private struct ContinueRowView: View {
    let item: ContinueItem
    let fit: ContinueRowFit
    let accent: Bool
    let meta: String

    var body: some View {
        let extras = fit.lines - 1
        let showMeta = extras >= 1
        let showAuthor = !item.book.author.isEmpty && extras >= 2
        let showChapter = !item.book.chapter.isEmpty && extras >= (item.book.author.isEmpty ? 2 : 3)
        HStack(spacing: 0) {
            Link(destination: continueURL("open_item", item.book)) {
                HStack(spacing: 0) {
                    ContinueCover(image: item.cover, ratio: item.ratio, height: fit.cover)
                        .frame(width: fit.slot, alignment: .leading)
                    VStack(alignment: .leading, spacing: 0) {
                        Text(item.book.title)
                            .font(.system(size: fit.narrow ? 12 : 13, weight: .bold))
                            .foregroundStyle(.white)
                            .lineLimit(1)
                        if showAuthor {
                            Text(item.book.author)
                                .font(.system(size: 11))
                                .foregroundStyle(.white.opacity(0.85))
                                .lineLimit(1)
                        }
                        if showChapter {
                            Text(item.book.chapter)
                                .font(.system(size: 11))
                                .foregroundStyle(.white.opacity(0.85))
                                .lineLimit(1)
                        }
                        if showMeta {
                            Text(meta)
                                .font(.system(size: 11))
                                .foregroundStyle(.white.opacity(0.85))
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                        ContinueLine(fraction: item.fraction, height: 4, fill: accent ? .white : .white.opacity(0.6))
                            .padding(.top, 4)
                    }
                    .padding(.horizontal, fit.narrow ? 6 : 10)
                    .frame(maxWidth: .infinity, alignment: .leading)
                }
            }
            ContinuePlayButton(item: item, size: fit.play, accent: accent)
        }
        .frame(height: fit.rowHeight)
    }
}

private struct ContinueTileView: View {
    let item: ContinueItem
    let fit: ContinueTileFit
    let accent: Bool
    let meta: String

    var body: some View {
        let coverW = fit.cover * item.ratio
        let inner = max(coverW, fit.text > 0 ? 64 : 0)
        let textW = max(coverW, 64)
        ZStack(alignment: .topLeading) {
            Link(destination: continueURL("open_item", item.book)) {
                VStack(spacing: 0) {
                    ContinueCover(image: item.cover, ratio: item.ratio, height: fit.cover)
                    ContinueLine(fraction: item.fraction, height: 4, fill: accent ? .white : .white.opacity(0.6))
                        .frame(width: coverW)
                        .padding(.top, 4)
                    if fit.text >= 1 {
                        Text(item.book.title)
                            .font(.system(size: 12, weight: .bold))
                            .foregroundStyle(.white)
                            .lineLimit(fit.text >= 3 ? 2 : 1, reservesSpace: true)
                            .frame(width: textW, alignment: .leading)
                            .padding(.top, 2)
                    }
                    if fit.text >= 2 {
                        Text(meta)
                            .font(.system(size: 11))
                            .foregroundStyle(.white.opacity(0.85))
                            .lineLimit(1)
                            .minimumScaleFactor(0.8)
                            .frame(width: textW, alignment: .leading)
                    }
                }
                .frame(width: inner)
            }
            if fit.play > 0 {
                ContinuePlayButton(item: item, size: fit.play, accent: accent)
                    .padding(.leading, max(0, (inner - coverW) / 2 + coverW - fit.play - 4))
                    .padding(.top, max(0, fit.cover - fit.play - 4))
            }
        }
        .padding(.horizontal, fit.pad / 2)
    }
}

private struct ContinueHeader: View {
    let words: ContinueWords

    var body: some View {
        Text(words.get("continue"))
            .font(.system(size: 12, weight: .bold))
            .foregroundStyle(.white.opacity(0.85))
            .lineLimit(1)
            .minimumScaleFactor(0.8)
            .padding(.bottom, 6)
    }
}

private struct ContinueSingleView: View {
    let entry: ContinueEntry
    let plan: ContinueCardPlan
    @Environment(\.widgetFamily) private var family

    var body: some View {
        if let first = entry.items.first {
            // A small widget has one link: it starts the book unless the
            // book is loaded, when the button itself plays and pauses.
            let starts = family == .systemSmall && !first.live && plan.playShown
            ZStack {
                ContinueCoverBackground(image: first.cover, fadeBottom: false)
                ContinueCard(item: first, plan: plan, words: entry.words)
            }
            .widgetURL(continueURL(starts ? "play_item" : "open_item", first.book))
        }
    }
}

private struct ContinueFeaturedView: View {
    let entry: ContinueEntry
    let plan: ContinueCardPlan
    let top: CGFloat
    let fit: ContinueRowFit

    var body: some View {
        let others = Array(entry.items.dropFirst().prefix(fit.count))
        let form = continueMetaForm(entry.words, others, width: fit.metaWidth, withWord: true)
        if let first = entry.items.first {
            ZStack(alignment: .top) {
                ContinueSoftBackground(soft: entry.soft)
                VStack(spacing: 0) {
                    ZStack {
                        ContinueCoverBackground(image: first.cover, fadeBottom: true)
                        ContinueCard(item: first, plan: plan, words: entry.words)
                    }
                    .frame(height: max(1, top))
                    VStack(spacing: 0) {
                        ForEach(0..<others.count, id: \.self) { i in
                            ContinueRowView(
                                item: others[i], fit: fit, accent: false,
                                meta: continueMeta(entry.words, others[i], form: form, withWord: true)
                            )
                        }
                    }
                    .padding(.horizontal, 12)
                    .padding(.top, 6)
                    .padding(.bottom, 8)
                    Spacer(minLength: 0)
                }
            }
            .widgetURL(continueURL("open_item", first.book))
        }
    }
}

private struct ContinueListView: View {
    let entry: ContinueEntry
    let fit: ContinueRowFit
    let header: Bool

    var body: some View {
        let shown = Array(entry.items.prefix(fit.count))
        let form = continueMetaForm(entry.words, shown, width: fit.metaWidth, withWord: true)
        ZStack {
            ContinueSoftBackground(soft: entry.soft)
            VStack(alignment: .leading, spacing: 0) {
                if header { ContinueHeader(words: entry.words) }
                ForEach(0..<shown.count, id: \.self) { i in
                    ContinueRowView(
                        item: shown[i], fit: fit, accent: i == 0,
                        meta: continueMeta(entry.words, shown[i], form: form, withWord: true)
                    )
                }
            }
            .padding(12)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .widgetURL(continueOpenAppURL)
    }
}

private struct ContinueTilesView: View {
    let entry: ContinueEntry
    let fit: ContinueTileFit
    let header: Bool
    let row: Bool
    let size: CGSize

    var body: some View {
        let shown = Array(entry.items.prefix(fit.count))
        let ratios = shown.map { $0.ratio }
        let pad: CGFloat = row ? 12 : 6
        let width = max(24, size.width - pad * 2)
        let groups = continueTileGroups(count: shown.count, fit: fit, ratios: ratios, width: width)
        let textWidth = shown.map { max(fit.cover * $0.ratio, 64) }.min() ?? 64
        let form = continueMetaForm(entry.words, shown, width: textWidth, withWord: false)
        ZStack {
            ContinueSoftBackground(soft: entry.soft)
            VStack(alignment: .leading, spacing: 0) {
                if header { ContinueHeader(words: entry.words) }
                ForEach(0..<groups.count, id: \.self) { g in
                    HStack(alignment: .top, spacing: 0) {
                        ForEach(groups[g], id: \.self) { i in
                            ContinueTileView(
                                item: shown[i], fit: fit, accent: i == 0,
                                meta: continueMeta(entry.words, shown[i], form: form, withWord: false)
                            )
                        }
                    }
                    .padding(.vertical, 3)
                    .frame(maxWidth: .infinity)
                }
            }
            .padding(pad)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .widgetURL(continueOpenAppURL)
    }
}

// No books yet: the app's name and a plain line.
private struct ContinueEmptyView: View {
    let words: ContinueWords
    @Environment(\.widgetRenderingMode) private var renderingMode

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Spacer(minLength: 0)
            Text("Absorb")
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(.white)
                .lineLimit(2)
            Text(words.get("empty"))
                .font(.system(size: 12))
                .foregroundStyle(.white.opacity(0.85))
                .lineLimit(2)
        }
        .padding(14)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .leading)
        .background {
            if renderingMode != .accented {
                LinearGradient(
                    colors: [Color(white: 0.28), Color(white: 0.10)],
                    startPoint: .top, endPoint: .bottom
                )
            }
        }
        .widgetURL(continueOpenAppURL)
    }
}

private struct ContinueLaidOut: View {
    let entry: ContinueEntry
    let family: WidgetFamily
    let size: CGSize

    var body: some View {
        if entry.items.isEmpty {
            ContinueEmptyView(words: entry.words)
        } else {
            switch continueShape(size: size, family: family, entry: entry) {
            case .single(let plan):
                ContinueSingleView(entry: entry, plan: plan)
            case .featured(let plan, let top, let fit):
                ContinueFeaturedView(entry: entry, plan: plan, top: top, fit: fit)
            case .list(let fit, let header):
                ContinueListView(entry: entry, fit: fit, header: header)
            case .tiles(let fit, let header, let row):
                ContinueTilesView(entry: entry, fit: fit, header: header, row: row, size: size)
            }
        }
    }
}

struct ContinueWidgetView: View {
    @Environment(\.widgetFamily) var family
    let entry: ContinueEntry

    var body: some View {
        GeometryReader { geo in
            ContinueLaidOut(entry: entry, family: family, size: geo.size)
                .frame(width: geo.size.width, height: geo.size.height)
        }
        // The content always sits on a cover under a dark wash.
        .environment(\.colorScheme, .dark)
        .containerBackground(for: .widget) { Color.black }
    }
}

struct ContinueWidget: Widget {
    let kind = "ContinueWidget"

    var body: some WidgetConfiguration {
        AppIntentConfiguration(kind: kind, intent: ContinueWidgetIntent.self, provider: ContinueProvider()) { entry in
            ContinueWidgetView(entry: entry)
        }
        .configurationDisplayName("Continue")
        .description("Pick up your books where you left off.")
        .supportedFamilies([.systemSmall, .systemMedium, .systemLarge])
        .contentMarginsDisabled()
    }
}
