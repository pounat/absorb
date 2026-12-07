import AVFoundation
import Foundation
import Speech

enum AppleSpeechError: LocalizedError {
  case permissionDenied
  case unsupported
  case fileNotFound
  case transcribeFailed(String)

  var code: String {
    switch self {
    case .permissionDenied: return "PERMISSION_DENIED"
    case .unsupported: return "UNSUPPORTED"
    case .fileNotFound: return "FILE_NOT_FOUND"
    case .transcribeFailed: return "TRANSCRIBE_FAILED"
    }
  }

  var errorDescription: String? {
    switch self {
    case .permissionDenied:
      return "Speech recognition permission was denied."
    case .unsupported:
      return "On-device speech recognition is not supported for this locale on this device."
    case .fileNotFound:
      return "Audio file for transcription was not found."
    case .transcribeFailed(let detail):
      return detail
    }
  }
}

/// Hybrid Apple on-device speech recognition for iOS:
/// - iOS 26+ (when SpeechTranscriber.isAvailable): uses SpeechAnalyzer + SpeechTranscriber
/// - Earlier iOS or unsupported Neural Engine hardware: falls back to SFSpeechRecognizer with requiresOnDeviceRecognition = true
enum AppleSpeechTranscriber {
  static func status(langCode: String?) async -> [String: Any] {
    if #available(iOS 26.0, *), SpeechTranscriber.isAvailable {
      if let locale = await resolveAnalyzerLocale(langCode: langCode) {
        let transcriber = makeTranscriber(locale: locale)
        let assetStatus = await AssetInventory.status(forModules: [transcriber])
        return [
          "supported": assetStatus != .unsupported,
          "api": "speechAnalyzer",
          "locale": locale.identifier,
          "modelInstalled": assetStatus == .installed,
          "authorized": true,
          "authorizationStatus": "authorized",
        ]
      }
    }

    let authStatus = SFSpeechRecognizer.authorizationStatus()
    let locale = resolveLegacyLocale(langCode: langCode)
    let recognizer = SFSpeechRecognizer(locale: locale)
    let onDevice = recognizer?.supportsOnDeviceRecognition ?? false

    return [
      "supported": onDevice,
      "api": onDevice ? "sfSpeechRecognizer" : "none",
      "locale": locale.identifier,
      "modelInstalled": onDevice,
      "authorized": authStatus == .authorized,
      "authorizationStatus": authorizationString(authStatus),
    ]
  }

  static func prepare(langCode: String?) async throws -> [String: Any] {
    if #available(iOS 26.0, *), SpeechTranscriber.isAvailable {
      guard let locale = await resolveAnalyzerLocale(langCode: langCode) else {
        throw AppleSpeechError.unsupported
      }
      try await ensureAnalyzerReady(locale: locale)
      return [
        "ready": true,
        "api": "speechAnalyzer",
        "locale": locale.identifier,
      ]
    }

    let authStatus = await ensureLegacyAuthorization()
    guard authStatus == .authorized else {
      throw AppleSpeechError.permissionDenied
    }

    let locale = resolveLegacyLocale(langCode: langCode)
    guard let recognizer = SFSpeechRecognizer(locale: locale),
          recognizer.supportsOnDeviceRecognition else {
      throw AppleSpeechError.unsupported
    }

    return [
      "ready": true,
      "api": "sfSpeechRecognizer",
      "locale": locale.identifier,
    ]
  }

  static func transcribe(wavPath: String, langCode: String?, withTimestamps: Bool) async throws -> [String: Any] {
    let fileURL = URL(fileURLWithPath: wavPath)
    guard FileManager.default.fileExists(atPath: fileURL.path) else {
      throw AppleSpeechError.fileNotFound
    }

    if #available(iOS 26.0, *), SpeechTranscriber.isAvailable {
      if let locale = await resolveAnalyzerLocale(langCode: langCode) {
        return try await transcribeWithAnalyzer(
          fileURL: fileURL,
          locale: locale,
          withTimestamps: withTimestamps
        )
      }
    }

    return try await transcribeWithLegacy(
      fileURL: fileURL,
      langCode: langCode,
      withTimestamps: withTimestamps
    )
  }

  // MARK: - iOS 26+ SpeechAnalyzer

  @available(iOS 26.0, *)
  private static func makeTranscriber(locale: Locale) -> SpeechTranscriber {
    SpeechTranscriber(
      locale: locale,
      transcriptionOptions: [],
      reportingOptions: [],
      attributeOptions: [.audioTimeRange]
    )
  }

  @available(iOS 26.0, *)
  private static func resolveAnalyzerLocale(langCode: String?) async -> Locale? {
    let preferred = preferredLocale(for: langCode)
    if let match = await SpeechTranscriber.supportedLocale(equivalentTo: preferred) {
      return match
    }
    return await SpeechTranscriber.supportedLocale(equivalentTo: Locale.current)
  }

  @available(iOS 26.0, *)
  private static func ensureAnalyzerReady(locale: Locale) async throws {
    let transcriber = makeTranscriber(locale: locale)
    let status = await AssetInventory.status(forModules: [transcriber])
    switch status {
    case .installed:
      break
    case .supported, .downloading:
      if let request = try await AssetInventory.assetInstallationRequest(supporting: [transcriber]) {
        try await request.downloadAndInstall()
      }
      guard await AssetInventory.status(forModules: [transcriber]) == .installed else {
        throw AppleSpeechError.transcribeFailed("Speech model is still downloading.")
      }
    case .unsupported:
      throw AppleSpeechError.unsupported
    @unknown default:
      throw AppleSpeechError.unsupported
    }

    if await !AssetInventory.reservedLocales.contains(locale) {
      do {
        if try await !AssetInventory.reserve(locale: locale) {
          throw AppleSpeechError.transcribeFailed("Could not reserve speech locale \(locale.identifier).")
        }
      } catch {
        let reserved = await AssetInventory.reservedLocales
        if let evictable = reserved.first(where: { $0 != locale }) {
          _ = await AssetInventory.release(reservedLocale: evictable)
          if try await !AssetInventory.reserve(locale: locale) {
            throw AppleSpeechError.transcribeFailed("Could not reserve speech locale \(locale.identifier).")
          }
        } else {
          throw AppleSpeechError.transcribeFailed(error.localizedDescription)
        }
      }
    }
  }

  @available(iOS 26.0, *)
  private static func transcribeWithAnalyzer(
    fileURL: URL,
    locale: Locale,
    withTimestamps: Bool
  ) async throws -> [String: Any] {
    try await ensureAnalyzerReady(locale: locale)

    let audioFile = try AVAudioFile(forReading: fileURL)
    let transcriber = makeTranscriber(locale: locale)
    let analyzer = SpeechAnalyzer(modules: [transcriber])

    let collector = Task { () -> (parts: [String], segments: [[String: Any]]) in
      var parts: [String] = []
      var segments: [[String: Any]] = []
      for try await result in transcriber.results {
        let chunkText = String(result.text.characters).trimmingCharacters(in: .whitespacesAndNewlines)
        if !chunkText.isEmpty {
          parts.append(chunkText)
        }
        if withTimestamps {
          for run in result.text.runs {
            let runText = String(result.text[run.range].characters)
              .trimmingCharacters(in: .whitespacesAndNewlines)
            guard !runText.isEmpty, let timeRange = run.audioTimeRange else { continue }
            let start = max(0.0, timeRange.start.seconds)
            let end = max(start + 0.05, (timeRange.start + timeRange.duration).seconds)
            segments.append([
              "start": start,
              "end": end,
              "text": runText,
            ])
          }
        }
      }
      return (parts, segments)
    }

    do {
      if let lastSample = try await analyzer.analyzeSequence(from: audioFile) {
        try await analyzer.finalizeAndFinish(through: lastSample)
      } else {
        await analyzer.cancelAndFinishNow()
      }
      let collected = try await collector.value
      let joinedText = joinRecognizedParts(collected.parts)
      return [
        "text": joinedText,
        "locale": locale.identifier,
        "api": "speechAnalyzer",
        "segments": collected.segments,
      ]
    } catch {
      collector.cancel()
      await analyzer.cancelAndFinishNow()
      throw AppleSpeechError.transcribeFailed(error.localizedDescription)
    }
  }

  // MARK: - Legacy On-Device SFSpeechRecognizer

  private static func resolveLegacyLocale(langCode: String?) -> Locale {
    let preferred = preferredLocale(for: langCode)
    let supported = SFSpeechRecognizer.supportedLocales()
    if supported.contains(preferred) {
      return preferred
    }
    if let lang = preferred.languageCode {
      if let match = supported.first(where: { $0.languageCode == lang }) {
        return match
      }
    }
    if supported.contains(Locale.current) {
      return Locale.current
    }
    return Locale(identifier: "en-US")
  }

  private static func ensureLegacyAuthorization() async -> SFSpeechRecognizerAuthorizationStatus {
    let current = SFSpeechRecognizer.authorizationStatus()
    if current != .notDetermined {
      return current
    }
    return await withCheckedContinuation { continuation in
      SFSpeechRecognizer.requestAuthorization { status in
        continuation.resume(returning: status)
      }
    }
  }

  private static func transcribeWithLegacy(
    fileURL: URL,
    langCode: String?,
    withTimestamps: Bool
  ) async throws -> [String: Any] {
    let authStatus = await ensureLegacyAuthorization()
    guard authStatus == .authorized else {
      throw AppleSpeechError.permissionDenied
    }

    let locale = resolveLegacyLocale(langCode: langCode)
    guard let recognizer = SFSpeechRecognizer(locale: locale),
          recognizer.supportsOnDeviceRecognition else {
      throw AppleSpeechError.unsupported
    }
    guard recognizer.isAvailable else {
      throw AppleSpeechError.transcribeFailed("Speech recognizer is currently unavailable.")
    }

    let request = SFSpeechURLRecognitionRequest(url: fileURL)
    request.requiresOnDeviceRecognition = true
    request.shouldReportPartialResults = false
    if #available(iOS 16.0, *) {
      request.addsPunctuation = true
    }

    return try await withCheckedThrowingContinuation { continuation in
      let lock = NSLock()
      var resumed = false
      var task: SFSpeechRecognitionTask?

      func finish(_ result: Result<[String: Any], Error>) {
        lock.lock()
        let alreadyResumed = resumed
        resumed = true
        lock.unlock()
        guard !alreadyResumed else { return }
        switch result {
        case .success(let value):
          continuation.resume(returning: value)
        case .failure(let error):
          continuation.resume(throwing: error)
        }
      }

      task = recognizer.recognitionTask(with: request) { result, error in
        if let error {
          let nsError = error as NSError
          if isNoSpeechError(nsError) {
            finish(.success([
              "text": "",
              "locale": locale.identifier,
              "api": "sfSpeechRecognizer",
              "segments": [[String: Any]](),
            ]))
          } else {
            finish(.failure(AppleSpeechError.transcribeFailed(error.localizedDescription)))
          }
          task = nil
          return
        }

        guard let result, result.isFinal else { return }
        let formatted = result.bestTranscription.formattedString.trimmingCharacters(in: .whitespacesAndNewlines)
        var segments: [[String: Any]] = []
        if withTimestamps {
          for seg in result.bestTranscription.segments {
            let sub = seg.substring.trimmingCharacters(in: .whitespacesAndNewlines)
            guard !sub.isEmpty else { continue }
            let start = max(0.0, seg.timestamp)
            let end = start + max(seg.duration, 0.05)
            segments.append([
              "start": start,
              "end": end,
              "text": sub,
            ])
          }
        }
        finish(.success([
          "text": formatted,
          "locale": locale.identifier,
          "api": "sfSpeechRecognizer",
          "segments": segments,
        ]))
        task = nil
      }
      _ = task
    }
  }

  // MARK: - Helpers

  private static func preferredLocale(for langCode: String?) -> Locale {
    let trimmed = langCode?.trimmingCharacters(in: .whitespacesAndNewlines) ?? ""
    if trimmed.isEmpty || trimmed.caseInsensitiveCompare("auto") == .orderedSame {
      return Locale.current
    }
    return Locale(identifier: trimmed)
  }

  private static func authorizationString(_ status: SFSpeechRecognizerAuthorizationStatus) -> String {
    switch status {
    case .authorized: return "authorized"
    case .notDetermined: return "notDetermined"
    case .denied: return "denied"
    case .restricted: return "restricted"
    @unknown default: return "unknown"
    }
  }

  private static func isNoSpeechError(_ error: NSError) -> Bool {
    if error.domain == "kAFAssistantErrorDomain" && (error.code == 1110 || error.code == 203 || error.code == 216) {
      return true
    }
    return error.localizedDescription.localizedCaseInsensitiveContains("no speech")
  }

  private static func joinRecognizedParts(_ parts: [String]) -> String {
    var out = ""
    for part in parts {
      let trimmed = part.trimmingCharacters(in: .whitespacesAndNewlines)
      guard !trimmed.isEmpty else { continue }
      if out.isEmpty {
        out = trimmed
        continue
      }
      let prevCJK = out.unicodeScalars.last.map(isCJK) ?? false
      let nextCJK = trimmed.unicodeScalars.first.map(isCJK) ?? false
      if prevCJK && nextCJK {
        out += trimmed
      } else {
        out += " " + trimmed
      }
    }
    return out
  }

  private static func isCJK(_ scalar: UnicodeScalar) -> Bool {
    switch scalar.value {
    case 0x3000...0x303F,
      0x3040...0x309F,
      0x30A0...0x30FF,
      0x31F0...0x31FF,
      0x3400...0x4DBF,
      0x4E00...0x9FFF,
      0xF900...0xFAFF,
      0xFF00...0xFFEF:
      return true
    default:
      return false
    }
  }
}
