# Privacy Policy

**Absorb**

Last updated: December 28, 2026

## Overview

Absorb connects directly to your Audiobookshelf, BookOrbit or Audnext server. Some features also contact the services listed below.

## Data Collection

Absorb does not send your server credentials or listening history to the developer.

## What the App Stores Locally

Absorb stores the following information on your device.

- Server URL and authentication information for connecting to your server
- For Audnext, session cookies and the registered device ID in platform secure storage, plus bookmarks, pending listening events and changes to a book’s finished status
- Playback preferences (speed, sleep timer, equalizer settings)
- Downloaded audiobook files for offline listening
- Cached cover images and metadata

Audnext session cookies are sent only to your configured site. Absorb excludes them from settings backups, widgets and watch sync. The audio player reads media through a temporary local server on your device. Offline copies are stored in the app’s private directory.

Signing out of Audnext removes the session cookies. The device ID, unconfirmed changes and offline files stay on the device for the same account and registered device. To remove a download, use **Manage downloads** before signing out.

## Network Communication

The services Absorb contacts depend on the features you use.

- Your self-hosted server (for library data, playback sync, and streaming)
- GeeTest, when required by your Audnext site for sign-in. The verification view receives the public challenge settings. Your password and any Telegram binding code are submitted directly to your site.
- Audnexus (for fetching audiobook ratings and metadata)
- Audible's public catalog API (for series, release dates, and book details; no account or login is involved)
- GitHub (for checking for app updates; GitHub release builds only)
- Apple iTunes Search API (used by admin users when browsing or searching the public podcast directory)
- Google Cast devices on your local network (only if you initiate casting)
- Your configured OIDC/SSO identity provider (only if you choose to log in via SSO)

No analytics, crash reporting, or tracking services are used.

## Third-Party Services

Absorb does not integrate with any advertising networks, analytics platforms, or data brokers.

## Children's Privacy

Absorb does not knowingly collect any information from children under 13.

## Changes to This Policy

Any updates to this privacy policy will be reflected on this page with an updated date.

## Contact

If you have questions about this privacy policy, you can reach the developer through the GitHub repository:

https://github.com/pounat/absorb
