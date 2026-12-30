# Absorb

<a href="https://www.buymeacoffee.com/BarnabasApps"><img src="https://img.buymeacoffee.com/button-api/?text=Buy%20me%20a%20book&emoji=%F0%9F%93%96&slug=BarnabasApps&button_colour=40DCA5&font_colour=ffffff&font_family=Bree&outline_colour=000000&coffee_colour=FFDD00" alt="Buy me a book" /></a>

An audiobook and ebook app for [Audiobookshelf](https://www.audiobookshelf.org/) and [BookOrbit](https://bookorbit.app) servers. Listen, read, or do both at once with read along.

It runs on Android, iPhone and iPad, Windows, Wear OS, Android TV, in the car, and in a browser. On Android phones and tablets, iPhone and iPad you can also [listen to Audnext audiobooks](#audnext).

> **A note on AI:** Absorb is developed by a human with AI assistance (mostly Claude Code) helping write, refactor, and review code. It's not "vibe coded" or auto-generated, every change is reviewed, tested, and shipped intentionally. That said, I'm all in on AI as a development tool. It massively speeds up the work and lets a solo developer ship features and fixes at a pace that wouldn't be possible otherwise. I'm sharing this openly so you know what's behind the app.

## Screenshots

<p align="center">
  <img src="screenshots/absorbing.png" width="170" alt="Absorbing card">
  &nbsp;
  <img src="screenshots/home.png" width="170" alt="Home">
  &nbsp;
  <img src="screenshots/library.png" width="170" alt="Library">
  &nbsp;
  <img src="screenshots/details.png" width="170" alt="Book page">
  &nbsp;
  <img src="screenshots/stats.png" width="170" alt="Stats">
</p>
<p align="center">
  <img src="screenshots/reader.png" width="170" alt="Ebook reader">
  &nbsp;
  <img src="screenshots/readalong.png" width="170" alt="Read along">
  &nbsp;
  <img src="screenshots/settings.png" width="170" alt="Settings">
  &nbsp;
  <img src="screenshots/appearance.png" width="170" alt="Appearance">
</p>

## Where it runs

| | How to get it |
|---|---|
| **Android** | [GitHub](../../releases), Obtainium, or [Google Play](https://play.google.com/store/apps/details?id=com.barnabas.absorb) internal testing. Android 7.0 and up. |
| **iPhone and iPad** | [App Store](https://apps.apple.com/us/app/absorb-for-audiobookshelf/id6760673498) or [TestFlight](https://testflight.apple.com/join/GgUbDbve). iOS 16 and up. |
| **Windows** | The `windows-setup.exe` on the [releases page](../../releases). |
| **Wear OS** | The `absorbwear` APK on the [releases page](../../releases), or [Google Play](https://play.google.com/store/apps/details?id=com.barnabas.absorb) on the watch for internal testers. See [Wear OS](#wear-os). |
| **Android TV and Google TV** | Pre-releases only for now, by APK or [Google Play](https://play.google.com/store/apps/details?id=com.barnabas.absorb) internal testing. See [Android TV](#android-tv). |
| **Web** | Pre-releases only for now. See [Web](#web). |
| **Car** | Android Auto and Apple CarPlay come with the phone app. |

## Features

A few of these are only in the pre-release builds so far.

**Listening**
- Card-based player: full-screen "Absorbing" cards instead of a traditional player screen
- Downloads for offline listening
- Sleep timer with a fill bar countdown, auto-sleep schedule and shake to reset
- Playback speed per book and per library, auto-rewind after a pause, and an equalizer
- Chapters with book and chapter progress bars, bookmarks and notes
- Podcasts, with chapters and new episode notifications, on Audiobookshelf and, with the Absorb companion, on BookOrbit
- Auto-play the next book in a series or the next episode
- Listening stats and a playback history timeline

**Reading**
- Ebook reader for EPUB and PDF
- Sentence mode, several page turn styles and tap zones you can edit
- Highlights and a translate button

**Read along**
- EPUB 3 read-aloud books: the text lights up as the narration plays, streamed or downloaded
- Or just listen to a read-aloud EPUB like an audiobook, on both servers
- BookOrbit supports read-aloud EPUBs itself. Audiobookshelf does not, but they still work in Absorb with a few catches:
  - Audiobookshelf sees an ebook, so the book shows up under Continue Reading instead of Continue Listening
  - Its listening sessions have no audio length, but your listening time is still recorded
- Regular audiobooks with an ebook can read along too, from a transcript made on your device
- Jump between where you are listening and where you are reading

**Library**
- Search, filters and sorting, with series, collections and playlists
- Audible ratings and richer covers, descriptions and series info
- Finds the books you are missing in a series, and ones that are not out yet

**Servers and sign-in**
- Audiobookshelf, BookOrbit and Audnext accounts, with more than one account or server at a time
- OIDC/SSO, API keys and custom headers for reverse proxy setups
- Progress and library changes sync live
- Admin controls for Audiobookshelf and BookOrbit, like users and server settings, plus podcasts on Audiobookshelf and requests on BookOrbit
- Sign-in links and QR codes an admin can share, so someone is signed in without typing anything
- Automatic backup and restore of your settings across devices through your own WebDAV server, or a `.absorb` file you keep
- The [Absorb companion](https://github.com/pounat/absorb-companion), a small extra container you can run beside your server: settings kept in step between devices, ratings and reviews, recommendations, announcements, what others are reading, private notes, a series scan for the whole server, and podcasts on BookOrbit

**Other devices**
- Android Auto and Apple CarPlay, plus a big-button car mode for cars without either
- Wear OS app: controls, chapters, bookmarks, sleep timer and downloads on the watch
- Chromecast (Android)
- Home screen widgets on Android and iOS, and Siri on iPhone
- Media keys on Windows

**Look**
- Colors and card backgrounds made from the cover of what is playing
- Material 3 Expressive on Android and Liquid Glass on iOS 26, each a switch in Settings if you like the standard look better
- App icon colors

## Install

[![Get it on GitHub](https://img.shields.io/badge/Get_it_on-GitHub-blue?style=for-the-badge&logo=github)](../../releases)
[![Get it on Obtainium](https://img.shields.io/badge/Get_it_on-Obtainium-teal?style=for-the-badge&logo=data:image/svg+xml;base64,PHN2ZyB4bWxucz0iaHR0cDovL3d3dy53My5vcmcvMjAwMC9zdmciIHZpZXdCb3g9IjAgMCAyNCAyNCI+PHBhdGggZD0iTTEyIDJMMiAyMmgyMEwxMiAyeiIgZmlsbD0id2hpdGUiLz48L3N2Zz4=)](https://apps.obtainium.imranr.dev/redirect.html?r=obtainium://add/https://github.com/pounat/absorb)
[![Get it on Google Play](https://img.shields.io/badge/Google_Play-Internal_Testing-414141?style=for-the-badge&logo=google-play&logoColor=white)](https://play.google.com/store/apps/details?id=com.barnabas.absorb)
[![Download on the App Store](https://img.shields.io/badge/App_Store-iOS-007AFF?style=for-the-badge&logo=apple&logoColor=white)](https://apps.apple.com/us/app/absorb-for-audiobookshelf/id6760673498)
[![Join TestFlight](https://img.shields.io/badge/TestFlight-iOS-007AFF?style=for-the-badge&logo=apple&logoColor=white)](https://testflight.apple.com/join/GgUbDbve)

**Pre-releases** come out often with new features and fixes. In Obtainium you can turn them on or off.

**Full releases** are pre-releases that have settled. They match what goes to the App Store.

- **Google Play**: internal testing only, matching pre-releases. Ask on [Discord](https://discord.gg/vkEg8w7RUd) or email absorb@barnabashq.com with the email on your Play account, then install from the [Play listing](https://play.google.com/store/apps/details?id=com.barnabas.absorb). The same goes for the watch and TV.
- **App Store**: matches full releases. [TestFlight](https://testflight.apple.com/join/GgUbDbve) matches pre-releases, so it updates more often.
- **Sideloading on iOS**: pre-releases include an `.ipa` if you use AltStore, Sideloadly and the like. TestFlight is easier for most people.
- **Windows**: download the `windows-setup.exe` from a release and run it.
- **Wear OS and Android TV**: see their sections below.

## Audnext

Choose **Audnext** above the server address and enter the HTTPS root of your site, for example `https://books.example.org`. Leave off `/abs` and `/api/v1`. Sign in with your site username and password. Some sites also ask you to complete a GeeTest check or enter a Telegram binding code.

Absorb talks directly to Audnext's `/api/v1` API. The Audiobookshelf compatibility plugin can stay off. Use a site that allows playback through its web login. Sites that require a client certificate for audio may still let you browse.

- Browse or search a library, open a series, author or narrator, and tap **Favorites** for the books you saved across libraries.
- Where the site supports favorite tracks, open **Tracks** on a book to save individual files. Tap the music icon on **Favorites** to play one from its start.
- Stream, jump to chapters, save bookmarks and mark books finished. When a track needs conversion, the server can prepare an AAC/MP4 file for that track.
- If **Download** appears on a book, you can save it for offline listening. Keep Absorb open until it finishes. In **Settings → Downloads & Storage → Manage downloads**, you can resume interrupted transfers or remove a copy.
- The stats page shows the last 30 days. A book's details show your listening sessions.
- If two devices change your position, choose which position to save. Choosing the server keeps the rest of the current session in your history without moving your saved position. Stop and start the book to resume from the saved spot.

Offline copies belong to the account and device that downloaded them. Your site controls how long they work offline. Reconnect and play the book to renew access. If your download permission changes, you may still be able to stream it.

This integration covers audiobooks on sites that allow web playback. It does not support client certificates, automatic downloads, casting, watch transfers, clip export, transcription, podcasts, ebooks or server administration.

## Android Auto

Absorb supports Android Auto for browsing and listening from your car. If you are using the github version, you'll need to enable unknown sources in Android Auto:

> 1. Open **Android Auto** settings on your phone
> 2. Tap **Version** at the bottom repeatedly to enable Developer mode
> 3. Tap the three-dot menu (top right) and select **Developer settings**
> 4. Enable **Unknown sources**
>
> This is required because Absorb from Github is not distributed through Google Play's production track.

## Wear OS

The watch app has its own repo: [AbsorbWear](https://github.com/pounat/AbsorbWear).

Install the `absorbwear` APK from a [release](../../releases) on the watch, or get it from the Play Store on the watch if you are a [Google Play](https://play.google.com/store/apps/details?id=com.barnabas.absorb) internal tester.

The GitHub watch app can update itself along with the phone. Turn on **Auto update** in the watch's settings, and run this once with adb connected to the watch to allow installs from Absorb:

```
adb shell appops set com.barnabas.absorb REQUEST_INSTALL_PACKAGES allow
```

## Android TV

Most Android TVs need the 32-bit build, so grab the `armeabi-v7a` APK from a [pre-release](../../releases). The universal APK works on every TV too, but it is a lot bigger.

Or skip the APK: once you are a Play internal tester, Absorb shows up in the Play Store on your TV.

## Web

Absorb also runs in a browser. It has to be served from the same address as your server, at `/absorb/`, so there is a small Docker image for that. It serves Absorb at `/absorb/` and passes everything else through to your Audiobookshelf or BookOrbit server.

```yaml
services:
  absorb-web:
    image: ghcr.io/pounat/absorb-web:beta
    restart: unless-stopped
    environment:
      SERVER_URL: http://192.168.1.50:13378
    ports:
      - "8080:80"
```

Set `SERVER_URL` to wherever the container can reach your server (its IP and port, or its container name if they share a Docker network). Then open the container's address instead of the server's: `http://your-host:8080/` is your server like always, and `http://your-host:8080/absorb/` is Absorb.

Want Absorb at the bare address, with no `/absorb/`? Add `ABSORB_AT_ROOT: "true"` under `environment` and `http://your-host:8080/` is Absorb. That is handy for a port of its own or a subdomain like `absorb.example.com`. `/absorb/` keeps working too. Leave it off if your server's own web page should still show at that address.

You can also run the [Absorb companion](https://github.com/pounat/absorb-companion), a small store for things your server has no place for: keeping your Absorb settings in step between devices, star ratings and reviews that everyone on the server can see, recommending a book to someone else on the server, announcements from the server's admins, seeing what others are reading if they choose to share it, a private note on a book for Audiobookshelf, a series scan for the whole server, and podcasts for BookOrbit. Its own page has everything about setting it up, updating it and backing it up. It is its own container next to the web one, and the web container passes `/absorb/companion/` on to it. It is off unless you set `COMPANION_URL` on the web container. Run one companion per server, give it the same `SERVER_URL`, and give it somewhere to keep its files:

```yaml
services:
  absorb-web:
    image: ghcr.io/pounat/absorb-web:beta
    restart: unless-stopped
    environment:
      SERVER_URL: http://192.168.1.50:13378
      COMPANION_URL: http://absorb-companion:8787
    ports:
      - "8080:80"

  absorb-companion:
    image: ghcr.io/pounat/absorb-companion
    restart: unless-stopped
    environment:
      SERVER_URL: http://192.168.1.50:13378
    volumes:
      - ./absorb-data:/data
```

The companion needs no port of its own, since only the web container talks to it. `ABSORB_COMPANION_FEATURES` (below) and the data folder are set on the companion container.

Nobody signs in to it. The app sends the sign-in it already has, the companion asks your server who that is, and each person only ever reaches what is filed under their own account. Then pick Absorb companion under Settings > Backup and sync.

The phone and desktop apps find the companion on the address they are signed in at, so there is nothing to type in. That means people sign in with this container's address (it passes everything through to your server, so the apps work the same). If your server already has its own address behind a reverse proxy, send `/absorb/` on that address to this container instead and nobody has to change anything. In Caddy that is:

```
reverse_proxy /absorb/* absorb-web:80
```

No reverse proxy, and don't want everyone changing the port they sign in with (Tailscale users too)? Give this container the port your server used to have and move the server to another one. Every sign-in keeps working.

Custom headers set in the app go to the companion as well, and it hands them on when it asks your server who someone is. OpenID sign-ins work like any other. If people sign in with a new address, add that address to your identity provider's redirect list (`/auth/openid/callback` and `/auth/openid/mobile-redirect` on Audiobookshelf).

Your server's own web page stays where it was either way. Server admins get an Absorb companion page in the app's settings to choose which companion services are on for everyone, and to write announcements, for everyone or for the people they pick. Ratings and recommendations start off until an admin turns them on, since they show people each other's names. To keep a service away from the app altogether, list the ones you do want in `ABSORB_COMPANION_FEATURES` (`sync`, `ratings`, `rating-names`, `announcements`, `recommendations`, `notes`, `reading`, `series`, `podcasts`). Private notes are only offered on Audiobookshelf and podcasts only on BookOrbit, since each server already has the other.

An admin can also give the companion an API key of the server from that page, either by letting the app create one named Absorb companion or by pasting one in. The key has to have admin access, and on BookOrbit it also has to be able to make changes, not only read. The companion checks it with the server, keeps it in its data folder (`server-key.json`, so treat that folder like a password), and never sends it back to any app. Removing it from the page also deletes a key the app created from the server.

With a key the companion can do two things by itself. On Audiobookshelf it reads the listening progress of the people who chose to share it, so what others see is right whatever app they listen with. And with the series scan switched on it checks every series against Audible for upcoming and missing books, on a schedule an admin picks: every day, a day of the week, or a day of the month. Everyone who can open a library sees the result on the Scan Series page, and the web version, which cannot ask Audible itself, gets that page too. While the server scans, the apps stop scanning whole libraries themselves. An admin can start a scan from that page, quick or deep, link a series to Audible, and say which series are always or never scanned. Anyone can have one book or one series checked again, and what comes back shows for everyone. A book an admin removes for good is gone for everyone; a book anyone else removes is gone for them alone. With the series scan on, the companion also notices books added to the server, and the app tells you when one lands in a series you had finished every book of. Which series you read is worked out in your own app and never sent to the companion, and each person can turn these notes off for themselves.

It works the same on a home network address, over Tailscale, or behind a reverse proxy (point the proxy at this container instead of at the server). The web version is new, so for now it is only on the `beta` tag.

Already run a reverse proxy and don't want another container? Every release has an `absorb-<version>-web.zip`. Unzip it and serve it at `/absorb/` on the same site as your server. In Caddy that looks like this:

```
redir /absorb /absorb/ 308
handle_path /absorb/* {
    root * /srv/absorb-web
    try_files {path} /index.html
    file_server
}
```

## Translations

[![Crowdin](https://badges.crowdin.net/absorb/localized.svg)](https://crowdin.com/project/absorb)

Absorb is translated by the community on [Crowdin](https://crowdin.com/project/absorb). Want your language added or improved? Jump in, no coding needed.

## Requirements

- An [Audiobookshelf](https://www.audiobookshelf.org/), [BookOrbit](https://bookorbit.app) or [Audnext](#audnext) server
- Android 7.0+, iOS 16+, or Windows 10 or 11

## Help

Questions, bugs and ideas are welcome on [Discord](https://discord.gg/vkEg8w7RUd) or in [issues](../../issues).

## License

Copyright (C) 2026 Nathan Poulson

This program is free software: you can redistribute it and/or modify it under the terms of the GNU General Public License as published by the Free Software Foundation, either version 3 of the License, or (at your option) any later version.

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY; without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE. See the GNU General Public License for more details.

You should have received a copy of the GNU General Public License along with this program. If not, see <https://www.gnu.org/licenses/>.
