# Absorb for iPhone Duo

On iPhone Duo, Absorb uses the available window size to choose its layout.
Wide windows show a navigation rail and a two-pane book library. If you fold
or narrow the window with a book selected, its details fill the window.
Closing the details returns you to the same library search and filters. In a
compact window, a new book opens in the usual detail sheet.

In Audiobookshelf, select an ebook-only title or an audiobook with a companion
EPUB, then tap **Read** from the book details. The reader uses the full window
and keeps the existing font, margin, spread and reading-progress controls.
Audiobookshelf can store the EPUB position separately from the audio position.

In **Reading Settings**, turn on **Show cover when folded** to show the
current book's cover on the outer screen when you fold iPhone Duo while
reading. It is off by default. Unfold to return to your page, or tap
**Continue reading** to dismiss the cover and read on the outer screen.
Read Along and audiobook playback continue while the cover is visible.

## Build and install on iOS

Use a Mac with Xcode 26.6 or later, Flutter 3.47.0 from
[.flutter-version](../.flutter-version), and CocoaPods. The folded cover
feature requires both the iOS 27.1 or later SDK at build time and iOS 27.1 or
later on the device. Use Xcode 27.1 or later to test it. Check the active
Apple toolchain before building.

```sh
xcodebuild -version
xcrun --sdk iphoneos --show-sdk-version
flutter pub get
flutter devices
flutter run -d SIMULATOR_ID
```

In Xcode's Device Hub, boot the iPhone Duo simulator before running
`flutter devices`, then use its ID in the last command. For a simulator build you can install later, run
`flutter build ios --simulator --debug`.

To install on a connected iPhone, open `ios/Runner.xcworkspace` in Xcode,
select your signing team and give **Runner** and **NowPlayingWidget** unique
bundle identifiers. The widget identifier must start with the Runner
identifier. App Groups, Siri and CarPlay require compatible provisioning.
Use your team's App Group in both targets and in the matching Swift
constants if you want to test the widget. Remove any capability your test
profile cannot sign from your local signing configuration. Select your
iPhone and run the Runner scheme. A locally signed build does not require
TestFlight.

An unsigned device build is available with
`flutter build ios --release --no-codesign`. The resulting
`build/ios/iphoneos/Runner.app` needs signing before it can be installed.

## Test with a sample library

Use a test Audiobookshelf library containing an EPUB you may use and an audio
title. Include a companion EPUB on an audiobook if you use that arrangement.

1. Open Library, enter a search query, then select a result on the expanded
   display. Fold and unfold. Check that the query and detail stay open and
   that close and navigation controls remain reachable.
2. Tap **Read**, turn several pages or jump to a later chapter, then fold and
   unfold inside the reader. Check that the text stays within the display
   safe area and reading remains at the same passage.
3. Close the reader, wait for sync and reopen the title. Check the passage,
   then relaunch the app and verify it again. Repeat for the companion EPUB.
4. Play the audio title, pause, resume and skip a chapter. Open a separate
   ebook and check that the audio and EPUB progress behave independently.
5. Repeat on an ordinary iPhone, and on Duo in Split View, with large text
   and in each supported system pose.

For the available testing tools and SDK behavior, see
[Apple's iPhone Duo preparation guide](https://developer.apple.com/iphone-duo/prepare/).
