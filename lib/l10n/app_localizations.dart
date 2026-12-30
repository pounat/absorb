import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_el.dart';
import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_it.dart';
import 'app_localizations_ja.dart';
import 'app_localizations_no.dart';
import 'app_localizations_pl.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ro.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_zh.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('el'),
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('it'),
    Locale('ja'),
    Locale('no'),
    Locale('pl'),
    Locale('pt'),
    Locale('ro'),
    Locale('ru'),
    Locale('zh'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'A B S O R B'**
  String get appTitle;

  /// No description provided for @audnextServerHint.
  ///
  /// In en, this message translates to:
  /// **'HTTPS site address without /abs'**
  String get audnextServerHint;

  /// No description provided for @audnextTelegram.
  ///
  /// In en, this message translates to:
  /// **'Telegram binding code'**
  String get audnextTelegram;

  /// No description provided for @audnextTelegramHint.
  ///
  /// In en, this message translates to:
  /// **'Enter the 12-character code from your site’s bot.'**
  String get audnextTelegramHint;

  /// No description provided for @audnextVerify.
  ///
  /// In en, this message translates to:
  /// **'Your site requires GeeTest verification'**
  String get audnextVerify;

  /// No description provided for @audnextVerifyError.
  ///
  /// In en, this message translates to:
  /// **'Verification was cancelled or expired. Please try again.'**
  String get audnextVerifyError;

  /// No description provided for @audnextConflict.
  ///
  /// In en, this message translates to:
  /// **'Which position should be saved?'**
  String get audnextConflict;

  /// No description provided for @audnextConflictHint.
  ///
  /// In en, this message translates to:
  /// **'Both histories will be kept. Choosing the server position keeps this session in history only until you stop playback.'**
  String get audnextConflictHint;

  /// No description provided for @audnextThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get audnextThisDevice;

  /// No description provided for @audnextServerPosition.
  ///
  /// In en, this message translates to:
  /// **'Saved on server'**
  String get audnextServerPosition;

  /// No description provided for @audnextFavoriteTracks.
  ///
  /// In en, this message translates to:
  /// **'Favorite tracks'**
  String get audnextFavoriteTracks;

  /// No description provided for @audnextSaveTrack.
  ///
  /// In en, this message translates to:
  /// **'Save track'**
  String get audnextSaveTrack;

  /// No description provided for @audnextRemoveTrack.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorite tracks'**
  String get audnextRemoveTrack;

  /// No description provided for @audnextNoTracks.
  ///
  /// In en, this message translates to:
  /// **'No favorite tracks yet'**
  String get audnextNoTracks;

  /// No description provided for @audnextOldTrack.
  ///
  /// In en, this message translates to:
  /// **'The audio has changed. Open the book to choose a current track.'**
  String get audnextOldTrack;

  /// No description provided for @audnextFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get audnextFavorites;

  /// No description provided for @audnextAddFavorite.
  ///
  /// In en, this message translates to:
  /// **'Add to favorites'**
  String get audnextAddFavorite;

  /// No description provided for @audnextRemoveFavorite.
  ///
  /// In en, this message translates to:
  /// **'Remove from favorites'**
  String get audnextRemoveFavorite;

  /// No description provided for @audnextNoPlayback.
  ///
  /// In en, this message translates to:
  /// **'This site or account does not allow playback of this book.'**
  String get audnextNoPlayback;

  /// No description provided for @audnextCompletionHint.
  ///
  /// In en, this message translates to:
  /// **'This changes the finished status without moving your saved position.'**
  String get audnextCompletionHint;

  /// No description provided for @audnextInterrupted.
  ///
  /// In en, this message translates to:
  /// **'Download interrupted. Tap Retry to resume.'**
  String get audnextInterrupted;

  /// No description provided for @audnextCheckDownload.
  ///
  /// In en, this message translates to:
  /// **'Offline access unavailable. Play online to check access again.'**
  String get audnextCheckDownload;

  /// No description provided for @audnextDeviceLimit.
  ///
  /// In en, this message translates to:
  /// **'Your device limit has been reached. Remove an unused device on your site before signing in.'**
  String get audnextDeviceLimit;

  /// No description provided for @audnextMembershipEnded.
  ///
  /// In en, this message translates to:
  /// **'Your membership has ended. Visit your site to renew it.'**
  String get audnextMembershipEnded;

  /// No description provided for @audnextSiteError.
  ///
  /// In en, this message translates to:
  /// **'Check the HTTPS address and your site’s certificate.'**
  String get audnextSiteError;

  /// No description provided for @audnextRevoked.
  ///
  /// In en, this message translates to:
  /// **'This device was revoked. Sign in again to register it.'**
  String get audnextRevoked;

  /// No description provided for @online.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get online;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @stillOffline.
  ///
  /// In en, this message translates to:
  /// **'Still offline. Tap to try again.'**
  String get stillOffline;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @listsNone.
  ///
  /// In en, this message translates to:
  /// **'No collections or playlists'**
  String get listsNone;

  /// No description provided for @listsNoneHint.
  ///
  /// In en, this message translates to:
  /// **'Collections and playlists are made on your Audiobookshelf server, and show up here.'**
  String get listsNoneHint;

  /// No description provided for @listsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your lists'**
  String get listsLoadFailed;

  /// No description provided for @listsLoadFailedHint.
  ///
  /// In en, this message translates to:
  /// **'Absorb couldn\'t reach your server for collections and playlists.'**
  String get listsLoadFailedHint;

  /// No description provided for @listsNoneBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'No collections or Smart Scopes'**
  String get listsNoneBookOrbit;

  /// No description provided for @listsNoneHintBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'Collections and Smart Scopes are made on your BookOrbit server, and show up here.'**
  String get listsNoneHintBookOrbit;

  /// No description provided for @listsLoadFailedHintBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'Absorb couldn\'t reach your server for collections and Smart Scopes.'**
  String get listsLoadFailedHintBookOrbit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @enable.
  ///
  /// In en, this message translates to:
  /// **'Enable'**
  String get enable;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @off.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get off;

  /// No description provided for @disabled.
  ///
  /// In en, this message translates to:
  /// **'Disabled'**
  String get disabled;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @whatsNewTitle.
  ///
  /// In en, this message translates to:
  /// **'Absorb was updated'**
  String get whatsNewTitle;

  /// No description provided for @whatsNewContent.
  ///
  /// In en, this message translates to:
  /// **'You\'re now on {version}.'**
  String whatsNewContent(String version);

  /// No description provided for @whatsNewButton.
  ///
  /// In en, this message translates to:
  /// **'See what\'s new'**
  String get whatsNewButton;

  /// No description provided for @whatsNewKeepShowing.
  ///
  /// In en, this message translates to:
  /// **'Show this after every update'**
  String get whatsNewKeepShowing;

  /// No description provided for @whatsNewKeepShowingHint.
  ///
  /// In en, this message translates to:
  /// **'You can turn it back on in Settings'**
  String get whatsNewKeepShowingHint;

  /// No description provided for @settingsWhatsNew.
  ///
  /// In en, this message translates to:
  /// **'Show what\'s new after updates'**
  String get settingsWhatsNew;

  /// No description provided for @settingsWhatsNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'After Absorb updates, a popup links to the release notes'**
  String get settingsWhatsNewSubtitle;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @betaLoggingTitle.
  ///
  /// In en, this message translates to:
  /// **'Logs are on'**
  String get betaLoggingTitle;

  /// No description provided for @betaLoggingContent.
  ///
  /// In en, this message translates to:
  /// **'Since this is a beta, Absorb now keeps logs to help track down problems. They stay on this device unless you share them.\n\nYou can send them or turn them off in Settings, under Issues & Support. If you turn them off, later betas leave them off.'**
  String get betaLoggingContent;

  /// No description provided for @preview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get preview;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @file.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get file;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @untitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get untitled;

  /// No description provided for @noThanks.
  ///
  /// In en, this message translates to:
  /// **'No Thanks'**
  String get noThanks;

  /// No description provided for @stay.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get stay;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @continueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue Listening'**
  String get continueListening;

  /// No description provided for @continueReading.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading'**
  String get continueReading;

  /// No description provided for @continueSeries.
  ///
  /// In en, this message translates to:
  /// **'Continue Series'**
  String get continueSeries;

  /// No description provided for @recentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get recentlyAdded;

  /// No description provided for @listenAgain.
  ///
  /// In en, this message translates to:
  /// **'Listen Again'**
  String get listenAgain;

  /// No description provided for @discover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get discover;

  /// No description provided for @newEpisodes.
  ///
  /// In en, this message translates to:
  /// **'New Episodes'**
  String get newEpisodes;

  /// No description provided for @downloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloads;

  /// No description provided for @noDownloadedBooks.
  ///
  /// In en, this message translates to:
  /// **'No downloaded books'**
  String get noDownloadedBooks;

  /// No description provided for @yourLibraryIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your library is empty'**
  String get yourLibraryIsEmpty;

  /// No description provided for @downloadBooksWhileOnline.
  ///
  /// In en, this message translates to:
  /// **'Download books while online to listen offline'**
  String get downloadBooksWhileOnline;

  /// No description provided for @customizeHome.
  ///
  /// In en, this message translates to:
  /// **'Customize Home'**
  String get customizeHome;

  /// No description provided for @dragToReorderTapEye.
  ///
  /// In en, this message translates to:
  /// **'Drag to reorder, tap eye to show/hide'**
  String get dragToReorderTapEye;

  /// No description provided for @loginTagline.
  ///
  /// In en, this message translates to:
  /// **'Start Absorbing'**
  String get loginTagline;

  /// No description provided for @loginConnectToServer.
  ///
  /// In en, this message translates to:
  /// **'Connect to your server'**
  String get loginConnectToServer;

  /// No description provided for @loginServerAddress.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get loginServerAddress;

  /// No description provided for @loginServerHint.
  ///
  /// In en, this message translates to:
  /// **'my.server.com'**
  String get loginServerHint;

  /// No description provided for @loginServerHelper.
  ///
  /// In en, this message translates to:
  /// **'IP:port works too (e.g. 192.168.1.5:13378)'**
  String get loginServerHelper;

  /// No description provided for @loginCouldNotReachServer.
  ///
  /// In en, this message translates to:
  /// **'Could not reach server'**
  String get loginCouldNotReachServer;

  /// No description provided for @loginAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get loginAdvanced;

  /// No description provided for @loginCustomHttpHeaders.
  ///
  /// In en, this message translates to:
  /// **'Custom HTTP Headers'**
  String get loginCustomHttpHeaders;

  /// No description provided for @loginCustomHeadersDescription.
  ///
  /// In en, this message translates to:
  /// **'For Cloudflare tunnels or reverse proxies that require extra headers. Add headers before entering your server URL.'**
  String get loginCustomHeadersDescription;

  /// No description provided for @loginHeaderName.
  ///
  /// In en, this message translates to:
  /// **'Header name'**
  String get loginHeaderName;

  /// No description provided for @loginHeaderValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get loginHeaderValue;

  /// No description provided for @loginAddHeader.
  ///
  /// In en, this message translates to:
  /// **'Add Header'**
  String get loginAddHeader;

  /// No description provided for @loginSelfSignedCertificates.
  ///
  /// In en, this message translates to:
  /// **'Self-signed Certificates'**
  String get loginSelfSignedCertificates;

  /// No description provided for @loginTrustAllCertificates.
  ///
  /// In en, this message translates to:
  /// **'Trust all certificates (for self-signed / custom CA setups)'**
  String get loginTrustAllCertificates;

  /// No description provided for @loginApiKey.
  ///
  /// In en, this message translates to:
  /// **'API Key'**
  String get loginApiKey;

  /// No description provided for @loginApiKeyDescription.
  ///
  /// In en, this message translates to:
  /// **'Use an admin-generated API key instead of username/password. Useful when token refresh fails for your account.'**
  String get loginApiKeyDescription;

  /// No description provided for @loginWaitingForSso.
  ///
  /// In en, this message translates to:
  /// **'Waiting for SSO...'**
  String get loginWaitingForSso;

  /// No description provided for @loginRedirectUri.
  ///
  /// In en, this message translates to:
  /// **'Redirect URI: absorb://oauth'**
  String get loginRedirectUri;

  /// No description provided for @loginOrSignInManually.
  ///
  /// In en, this message translates to:
  /// **'or sign in manually'**
  String get loginOrSignInManually;

  /// No description provided for @loginUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get loginUsername;

  /// No description provided for @loginUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your username'**
  String get loginUsernameRequired;

  /// No description provided for @loginPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get loginPassword;

  /// No description provided for @loginSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get loginSignIn;

  /// No description provided for @loginSignInAs.
  ///
  /// In en, this message translates to:
  /// **'Sign in as {username}?'**
  String loginSignInAs(String username);

  /// No description provided for @loginSignInToServer.
  ///
  /// In en, this message translates to:
  /// **'Sign in to this server?'**
  String get loginSignInToServer;

  /// No description provided for @loginSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in as {username}'**
  String loginSignedInAs(String username);

  /// No description provided for @adminCreateSetupFile.
  ///
  /// In en, this message translates to:
  /// **'Share sign-in'**
  String get adminCreateSetupFile;

  /// No description provided for @adminSetupFileDescription.
  ///
  /// In en, this message translates to:
  /// **'Creates a private sign-in link for {username} that only works in the Absorb app.'**
  String adminSetupFileDescription(String username);

  /// No description provided for @adminSetupFileServerUrl.
  ///
  /// In en, this message translates to:
  /// **'Server URL the new user will use'**
  String get adminSetupFileServerUrl;

  /// No description provided for @adminSetupFileNoteWithHeaders.
  ///
  /// In en, this message translates to:
  /// **'A dedicated API key and your custom headers will be included so they can reach the server. Treat the link like a password.'**
  String get adminSetupFileNoteWithHeaders;

  /// No description provided for @adminSetupFileNote.
  ///
  /// In en, this message translates to:
  /// **'A dedicated API key will be included. Treat the link like a password.'**
  String get adminSetupFileNote;

  /// No description provided for @adminSetupFileCreate.
  ///
  /// In en, this message translates to:
  /// **'Create link'**
  String get adminSetupFileCreate;

  /// No description provided for @adminSetupFileSaveTitle.
  ///
  /// In en, this message translates to:
  /// **'Save setup file'**
  String get adminSetupFileSaveTitle;

  /// No description provided for @adminSetupFileKeyError.
  ///
  /// In en, this message translates to:
  /// **'Could not create an API key for this user'**
  String get adminSetupFileKeyError;

  /// No description provided for @adminSetupFileSaved.
  ///
  /// In en, this message translates to:
  /// **'Setup file for {username} saved'**
  String adminSetupFileSaved(String username);

  /// No description provided for @adminSetupFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to create sign-in: {error}'**
  String adminSetupFileFailed(String error);

  /// No description provided for @setupLinkShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share sign-in'**
  String get setupLinkShareTitle;

  /// No description provided for @setupLinkShareDescription.
  ///
  /// In en, this message translates to:
  /// **'Send this private link or have them scan the QR code to sign in as {username}.'**
  String setupLinkShareDescription(String username);

  /// No description provided for @setupLinkPrivateWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this link can sign in as {username}. Treat it like a password.'**
  String setupLinkPrivateWarning(String username);

  /// No description provided for @setupLinkShare.
  ///
  /// In en, this message translates to:
  /// **'Share link'**
  String get setupLinkShare;

  /// No description provided for @setupLinkCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get setupLinkCopy;

  /// No description provided for @setupLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Sign-in link copied'**
  String get setupLinkCopied;

  /// No description provided for @setupLinkSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Save setup file'**
  String get setupLinkSaveFile;

  /// No description provided for @setupLinkQrError.
  ///
  /// In en, this message translates to:
  /// **'This setup link is too large for a QR code. Share the link instead.'**
  String get setupLinkQrError;

  /// No description provided for @setupLinkShareSubject.
  ///
  /// In en, this message translates to:
  /// **'Absorb sign-in for {username}'**
  String setupLinkShareSubject(String username);

  /// No description provided for @setupLinkConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in with this link?'**
  String get setupLinkConfirmTitle;

  /// No description provided for @setupLinkConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Sign in to {server} as {username}? Only continue if you trust who sent this link.'**
  String setupLinkConfirmBody(String server, String username);

  /// No description provided for @setupLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'This sign-in link is invalid or incomplete'**
  String get setupLinkInvalid;

  /// No description provided for @setupLinkSigningIn.
  ///
  /// In en, this message translates to:
  /// **'Checking sign-in link...'**
  String get setupLinkSigningIn;

  /// No description provided for @loginPlayDownloads.
  ///
  /// In en, this message translates to:
  /// **'Play your downloads'**
  String get loginPlayDownloads;

  /// No description provided for @signedOutDownloadsNote.
  ///
  /// In en, this message translates to:
  /// **'You\'re signed out. Anything you listen to here syncs to {username} when you sign back in.'**
  String signedOutDownloadsNote(String username);

  /// No description provided for @loginPasteLink.
  ///
  /// In en, this message translates to:
  /// **'Paste login link'**
  String get loginPasteLink;

  /// No description provided for @loginPasteLinkHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste the complete sign-in link you received. Treat it like a password.'**
  String get loginPasteLinkHelp;

  /// No description provided for @loginFailed.
  ///
  /// In en, this message translates to:
  /// **'Login failed'**
  String get loginFailed;

  /// No description provided for @loginSsoFailed.
  ///
  /// In en, this message translates to:
  /// **'SSO login failed or was cancelled'**
  String get loginSsoFailed;

  /// No description provided for @loginSsoAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'SSO authentication failed. Please try again.'**
  String get loginSsoAuthFailed;

  /// No description provided for @loginRestoreFromBackup.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get loginRestoreFromBackup;

  /// No description provided for @loginInvalidBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup file'**
  String get loginInvalidBackupFile;

  /// No description provided for @loginRestoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get loginRestoreBackupTitle;

  /// No description provided for @loginRestoreBackupWithAccounts.
  ///
  /// In en, this message translates to:
  /// **'This will restore all settings and {count} saved account(s). You\'ll be signed in automatically.'**
  String loginRestoreBackupWithAccounts(int count);

  /// No description provided for @loginRestoreBackupNoAccounts.
  ///
  /// In en, this message translates to:
  /// **'This will restore all settings. No accounts were included in this backup.'**
  String get loginRestoreBackupNoAccounts;

  /// No description provided for @loginRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get loginRestore;

  /// No description provided for @loginRestoredAndSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Restored settings and signed in as {username}'**
  String loginRestoredAndSignedIn(String username);

  /// No description provided for @loginSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Settings restored. Session expired - sign in to continue.'**
  String get loginSessionExpired;

  /// No description provided for @loginSettingsRestored.
  ///
  /// In en, this message translates to:
  /// **'Settings restored'**
  String get loginSettingsRestored;

  /// No description provided for @loginRestoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String loginRestoreFailed(String error);

  /// No description provided for @loginSavedAccounts.
  ///
  /// In en, this message translates to:
  /// **'saved accounts'**
  String get loginSavedAccounts;

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTitle;

  /// No description provided for @librarySearchBooksHint.
  ///
  /// In en, this message translates to:
  /// **'Search books, series, authors, narrators...'**
  String get librarySearchBooksHint;

  /// No description provided for @librarySearchShowsHint.
  ///
  /// In en, this message translates to:
  /// **'Search shows and episodes...'**
  String get librarySearchShowsHint;

  /// No description provided for @libraryTabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTabLibrary;

  /// No description provided for @libraryTabSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get libraryTabSeries;

  /// No description provided for @libraryTabAuthors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get libraryTabAuthors;

  /// No description provided for @libraryTabNarrators.
  ///
  /// In en, this message translates to:
  /// **'Narrators'**
  String get libraryTabNarrators;

  /// No description provided for @libraryNoBooks.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get libraryNoBooks;

  /// No description provided for @libraryNoUnfinishedBooks.
  ///
  /// In en, this message translates to:
  /// **'No unfinished books'**
  String get libraryNoUnfinishedBooks;

  /// No description provided for @libraryNoBooksInProgress.
  ///
  /// In en, this message translates to:
  /// **'No books in progress'**
  String get libraryNoBooksInProgress;

  /// No description provided for @libraryNoFinishedBooks.
  ///
  /// In en, this message translates to:
  /// **'No finished books'**
  String get libraryNoFinishedBooks;

  /// No description provided for @libraryAllBooksStarted.
  ///
  /// In en, this message translates to:
  /// **'All books have been started'**
  String get libraryAllBooksStarted;

  /// No description provided for @libraryNoDownloadedBooks.
  ///
  /// In en, this message translates to:
  /// **'No downloaded books'**
  String get libraryNoDownloadedBooks;

  /// No description provided for @libraryNoSeriesFound.
  ///
  /// In en, this message translates to:
  /// **'No series found'**
  String get libraryNoSeriesFound;

  /// No description provided for @libraryNoBooksWithEbooks.
  ///
  /// In en, this message translates to:
  /// **'No books with eBooks'**
  String get libraryNoBooksWithEbooks;

  /// No description provided for @libraryNoBooksMissingMetadata.
  ///
  /// In en, this message translates to:
  /// **'No books are missing this metadata'**
  String get libraryNoBooksMissingMetadata;

  /// No description provided for @libraryNoItemsMatchingFilter.
  ///
  /// In en, this message translates to:
  /// **'No items match this filter'**
  String get libraryNoItemsMatchingFilter;

  /// No description provided for @libraryNoBooksInGenre.
  ///
  /// In en, this message translates to:
  /// **'No books in \"{genre}\"'**
  String libraryNoBooksInGenre(String genre);

  /// No description provided for @libraryNoBooksWithTag.
  ///
  /// In en, this message translates to:
  /// **'No books tagged \"{tag}\"'**
  String libraryNoBooksWithTag(String tag);

  /// No description provided for @libraryClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear filter'**
  String get libraryClearFilter;

  /// No description provided for @libraryNoAuthorsFound.
  ///
  /// In en, this message translates to:
  /// **'No authors found'**
  String get libraryNoAuthorsFound;

  /// No description provided for @libraryNoNarratorsFound.
  ///
  /// In en, this message translates to:
  /// **'No narrators found'**
  String get libraryNoNarratorsFound;

  /// No description provided for @libraryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results found'**
  String get libraryNoResults;

  /// No description provided for @librarySearchBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get librarySearchBooks;

  /// No description provided for @librarySearchShows.
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get librarySearchShows;

  /// No description provided for @librarySearchEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get librarySearchEpisodes;

  /// No description provided for @librarySearchSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get librarySearchSeries;

  /// No description provided for @librarySearchAuthors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get librarySearchAuthors;

  /// No description provided for @librarySearchTags.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get librarySearchTags;

  /// No description provided for @librarySearchGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get librarySearchGenres;

  /// No description provided for @librarySeriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} series'**
  String librarySeriesCount(int count);

  /// No description provided for @libraryAuthorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} authors'**
  String libraryAuthorsCount(int count);

  /// No description provided for @libraryNarratorsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} narrators'**
  String libraryNarratorsCount(int count);

  /// No description provided for @libraryBooksCount.
  ///
  /// In en, this message translates to:
  /// **'{loaded}/{total} books'**
  String libraryBooksCount(int loaded, int total);

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @libraryViewGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get libraryViewGrid;

  /// No description provided for @libraryViewList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get libraryViewList;

  /// No description provided for @filterActive.
  ///
  /// In en, this message translates to:
  /// **'Filter ●'**
  String get filterActive;

  /// No description provided for @name.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get name;

  /// No description provided for @title.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get title;

  /// No description provided for @author.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get author;

  /// No description provided for @dateAdded.
  ///
  /// In en, this message translates to:
  /// **'Date Added'**
  String get dateAdded;

  /// No description provided for @numberOfBooks.
  ///
  /// In en, this message translates to:
  /// **'Number of Books'**
  String get numberOfBooks;

  /// No description provided for @sortTotalDuration.
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get sortTotalDuration;

  /// No description provided for @sortLastBookAdded.
  ///
  /// In en, this message translates to:
  /// **'Last book added'**
  String get sortLastBookAdded;

  /// No description provided for @sortLastBookUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last book updated'**
  String get sortLastBookUpdated;

  /// No description provided for @publishedYear.
  ///
  /// In en, this message translates to:
  /// **'Published Year'**
  String get publishedYear;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get duration;

  /// No description provided for @random.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get random;

  /// No description provided for @collapseSeries.
  ///
  /// In en, this message translates to:
  /// **'Collapse Series'**
  String get collapseSeries;

  /// No description provided for @notFinished.
  ///
  /// In en, this message translates to:
  /// **'Not Finished'**
  String get notFinished;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In Progress'**
  String get inProgress;

  /// No description provided for @filterFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get filterFinished;

  /// No description provided for @notStarted.
  ///
  /// In en, this message translates to:
  /// **'Not Started'**
  String get notStarted;

  /// No description provided for @downloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get downloaded;

  /// No description provided for @hasEbook.
  ///
  /// In en, this message translates to:
  /// **'Has eBook'**
  String get hasEbook;

  /// No description provided for @noEbook.
  ///
  /// In en, this message translates to:
  /// **'No eBook'**
  String get noEbook;

  /// No description provided for @hasSupplementaryEbook.
  ///
  /// In en, this message translates to:
  /// **'Has Supplementary eBook'**
  String get hasSupplementaryEbook;

  /// No description provided for @noSupplementaryEbook.
  ///
  /// In en, this message translates to:
  /// **'No Supplementary eBook'**
  String get noSupplementaryEbook;

  /// No description provided for @noSeries.
  ///
  /// In en, this message translates to:
  /// **'No Series'**
  String get noSeries;

  /// No description provided for @publishedDecade.
  ///
  /// In en, this message translates to:
  /// **'Published Decade'**
  String get publishedDecade;

  /// No description provided for @tracks.
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get tracks;

  /// No description provided for @noTracks.
  ///
  /// In en, this message translates to:
  /// **'No Tracks'**
  String get noTracks;

  /// No description provided for @singleTrack.
  ///
  /// In en, this message translates to:
  /// **'Single Track'**
  String get singleTrack;

  /// No description provided for @multipleTracks.
  ///
  /// In en, this message translates to:
  /// **'Multiple Tracks'**
  String get multipleTracks;

  /// No description provided for @abridged.
  ///
  /// In en, this message translates to:
  /// **'Abridged'**
  String get abridged;

  /// No description provided for @issues.
  ///
  /// In en, this message translates to:
  /// **'Issues'**
  String get issues;

  /// No description provided for @rssFeedOpen.
  ///
  /// In en, this message translates to:
  /// **'RSS Feed Open'**
  String get rssFeedOpen;

  /// No description provided for @explicitContent.
  ///
  /// In en, this message translates to:
  /// **'Explicit'**
  String get explicitContent;

  /// No description provided for @missingMetadata.
  ///
  /// In en, this message translates to:
  /// **'Missing Metadata'**
  String get missingMetadata;

  /// No description provided for @genre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get genre;

  /// No description provided for @tag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get tag;

  /// No description provided for @clearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear Filter'**
  String get clearFilter;

  /// No description provided for @noGenresFound.
  ///
  /// In en, this message translates to:
  /// **'No genres found'**
  String get noGenresFound;

  /// No description provided for @noTagsFound.
  ///
  /// In en, this message translates to:
  /// **'No tags found'**
  String get noTagsFound;

  /// No description provided for @asc.
  ///
  /// In en, this message translates to:
  /// **'ASC'**
  String get asc;

  /// No description provided for @desc.
  ///
  /// In en, this message translates to:
  /// **'DESC'**
  String get desc;

  /// No description provided for @fileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get fileSize;

  /// No description provided for @lastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last Updated'**
  String get lastUpdated;

  /// No description provided for @fileCreated.
  ///
  /// In en, this message translates to:
  /// **'File Created'**
  String get fileCreated;

  /// No description provided for @lastModified.
  ///
  /// In en, this message translates to:
  /// **'Last Modified'**
  String get lastModified;

  /// No description provided for @authorFirstLast.
  ///
  /// In en, this message translates to:
  /// **'Author (First Last)'**
  String get authorFirstLast;

  /// No description provided for @authorLastFirst.
  ///
  /// In en, this message translates to:
  /// **'Author (Last, First)'**
  String get authorLastFirst;

  /// No description provided for @progressSort.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get progressSort;

  /// No description provided for @dateStarted.
  ///
  /// In en, this message translates to:
  /// **'Date Started'**
  String get dateStarted;

  /// No description provided for @dateFinished.
  ///
  /// In en, this message translates to:
  /// **'Date Finished'**
  String get dateFinished;

  /// No description provided for @episodeCount.
  ///
  /// In en, this message translates to:
  /// **'Episode Count'**
  String get episodeCount;

  /// No description provided for @sequence.
  ///
  /// In en, this message translates to:
  /// **'Series Sequence'**
  String get sequence;

  /// No description provided for @absorbingTitle.
  ///
  /// In en, this message translates to:
  /// **'Absorbing'**
  String get absorbingTitle;

  /// No description provided for @absorbingStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get absorbingStop;

  /// No description provided for @absorbingManageQueue.
  ///
  /// In en, this message translates to:
  /// **'Manage Queue'**
  String get absorbingManageQueue;

  /// No description provided for @absorbingPanelPin.
  ///
  /// In en, this message translates to:
  /// **'Keep open beside the player'**
  String get absorbingPanelPin;

  /// No description provided for @absorbingPanelUnpin.
  ///
  /// In en, this message translates to:
  /// **'Float over the player'**
  String get absorbingPanelUnpin;

  /// No description provided for @miniPlayer.
  ///
  /// In en, this message translates to:
  /// **'Mini player'**
  String get miniPlayer;

  /// No description provided for @fullScreenWindow.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get fullScreenWindow;

  /// No description provided for @fullScreenLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave full screen'**
  String get fullScreenLeave;

  /// No description provided for @miniPlayerBack.
  ///
  /// In en, this message translates to:
  /// **'Back to Absorb'**
  String get miniPlayerBack;

  /// No description provided for @desktopAbsorbingQueueHint.
  ///
  /// In en, this message translates to:
  /// **'Use Add to Absorbing on a book or episode to put it here. Items play in this order.'**
  String get desktopAbsorbingQueueHint;

  /// No description provided for @desktopUnknownAuthor.
  ///
  /// In en, this message translates to:
  /// **'Unknown author'**
  String get desktopUnknownAuthor;

  /// No description provided for @desktopMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get desktopMute;

  /// No description provided for @desktopUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get desktopUnmute;

  /// No description provided for @desktopVolumePercent.
  ///
  /// In en, this message translates to:
  /// **'Volume {percent} percent'**
  String desktopVolumePercent(int percent);

  /// No description provided for @desktopReplaceCovers.
  ///
  /// In en, this message translates to:
  /// **'Replace covers'**
  String get desktopReplaceCovers;

  /// No description provided for @desktopReplaceDetails.
  ///
  /// In en, this message translates to:
  /// **'Replace details'**
  String get desktopReplaceDetails;

  /// No description provided for @workspaceAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get workspaceAccount;

  /// No description provided for @workspaceDeselect.
  ///
  /// In en, this message translates to:
  /// **'Deselect'**
  String get workspaceDeselect;

  /// No description provided for @workspaceSmallerCovers.
  ///
  /// In en, this message translates to:
  /// **'Smaller covers'**
  String get workspaceSmallerCovers;

  /// No description provided for @workspaceBiggerCovers.
  ///
  /// In en, this message translates to:
  /// **'Bigger covers'**
  String get workspaceBiggerCovers;

  /// No description provided for @workspaceKeepSidebarOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep sidebar expanded'**
  String get workspaceKeepSidebarOpen;

  /// No description provided for @workspaceUnpinSidebar.
  ///
  /// In en, this message translates to:
  /// **'Unpin sidebar'**
  String get workspaceUnpinSidebar;

  /// No description provided for @workspaceSmartScope.
  ///
  /// In en, this message translates to:
  /// **'Smart Scope'**
  String get workspaceSmartScope;

  /// No description provided for @absorbingDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get absorbingDone;

  /// No description provided for @absorbingNoDownloadedEpisodes.
  ///
  /// In en, this message translates to:
  /// **'No downloaded episodes'**
  String get absorbingNoDownloadedEpisodes;

  /// No description provided for @absorbingNoDownloadedBooks.
  ///
  /// In en, this message translates to:
  /// **'No downloaded books'**
  String get absorbingNoDownloadedBooks;

  /// No description provided for @absorbingNothingPlayingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing playing yet'**
  String get absorbingNothingPlayingYet;

  /// No description provided for @absorbingNothingAbsorbingYet.
  ///
  /// In en, this message translates to:
  /// **'Nothing absorbing yet'**
  String get absorbingNothingAbsorbingYet;

  /// No description provided for @absorbingDownloadEpisodesToListen.
  ///
  /// In en, this message translates to:
  /// **'Download episodes to listen offline'**
  String get absorbingDownloadEpisodesToListen;

  /// No description provided for @absorbingDownloadBooksToListen.
  ///
  /// In en, this message translates to:
  /// **'Download books to listen offline'**
  String get absorbingDownloadBooksToListen;

  /// No description provided for @absorbingStartEpisodeFromShows.
  ///
  /// In en, this message translates to:
  /// **'Start an episode from the Shows tab'**
  String get absorbingStartEpisodeFromShows;

  /// No description provided for @absorbingStartBookFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Start a book from the Library tab'**
  String get absorbingStartBookFromLibrary;

  /// No description provided for @carModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Car Mode'**
  String get carModeTitle;

  /// No description provided for @carModeNoBookLoaded.
  ///
  /// In en, this message translates to:
  /// **'No book loaded'**
  String get carModeNoBookLoaded;

  /// No description provided for @carModeBookLabel.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get carModeBookLabel;

  /// No description provided for @carModeChapterLabel.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get carModeChapterLabel;

  /// No description provided for @carModeBookmarkDefault.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get carModeBookmarkDefault;

  /// No description provided for @carModeBookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Bookmark added'**
  String get carModeBookmarkAdded;

  /// No description provided for @downloadsTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get downloadsTitle;

  /// No description provided for @downloadsCancelSelection.
  ///
  /// In en, this message translates to:
  /// **'Cancel selection'**
  String get downloadsCancelSelection;

  /// No description provided for @downloadsSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get downloadsSelect;

  /// No description provided for @downloadsNoDownloads.
  ///
  /// In en, this message translates to:
  /// **'No downloads'**
  String get downloadsNoDownloads;

  /// No description provided for @downloadsDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get downloadsDownloading;

  /// No description provided for @downloadsQueued.
  ///
  /// In en, this message translates to:
  /// **'Queued'**
  String get downloadsQueued;

  /// No description provided for @downloadsCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get downloadsCompleted;

  /// No description provided for @downloadsEbooks.
  ///
  /// In en, this message translates to:
  /// **'Ebooks'**
  String get downloadsEbooks;

  /// No description provided for @downloadsWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting...'**
  String get downloadsWaiting;

  /// No description provided for @downloadsCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get downloadsCancel;

  /// No description provided for @downloadsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get downloadsDelete;

  /// No description provided for @downloadsDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} download(s)?'**
  String downloadsDeleteCount(int count);

  /// No description provided for @downloadsFreeUpSpace.
  ///
  /// In en, this message translates to:
  /// **'Free up space'**
  String get downloadsFreeUpSpace;

  /// No description provided for @downloadsPickFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get downloadsPickFinished;

  /// No description provided for @downloadsPickUnopened.
  ///
  /// In en, this message translates to:
  /// **'Not opened in a month'**
  String get downloadsPickUnopened;

  /// No description provided for @downloadsPickLarge.
  ///
  /// In en, this message translates to:
  /// **'Over 500 MB'**
  String get downloadsPickLarge;

  /// No description provided for @downloadsDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'Downloaded files will be removed from this device.'**
  String get downloadsDeleteContent;

  /// No description provided for @downloadsDeletedCount.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} download(s)'**
  String downloadsDeletedCount(int count);

  /// No description provided for @downloadsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove download?'**
  String get downloadsRemoveTitle;

  /// No description provided for @downloadsRemoveContent.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\" from this device?'**
  String downloadsRemoveContent(String title);

  /// No description provided for @downloadsRemovedTitle.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" removed'**
  String downloadsRemovedTitle(String title);

  /// No description provided for @downloadFailedMissingFile.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download \"{title}\" - one of its files isn\'t on the server. A library scan may fix it.'**
  String downloadFailedMissingFile(String title);

  /// No description provided for @downloadFailedNoSpace.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download \"{title}\" - not enough storage space'**
  String downloadFailedNoSpace(String title);

  /// No description provided for @downloadFailedPermission.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download \"{title}\" - check the download location in Settings'**
  String downloadFailedPermission(String title);

  /// No description provided for @downloadFailedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download \"{title}\"'**
  String downloadFailedGeneric(String title);

  /// No description provided for @downloadsSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String downloadsSelectedCount(int count);

  /// No description provided for @bookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'All Bookmarks'**
  String get bookmarksTitle;

  /// No description provided for @bookmarksTabBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarksTabBookmarks;

  /// No description provided for @bookmarksTabHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get bookmarksTabHighlights;

  /// No description provided for @highlightOpenInBook.
  ///
  /// In en, this message translates to:
  /// **'Open in book'**
  String get highlightOpenInBook;

  /// No description provided for @bookmarksTabWords.
  ///
  /// In en, this message translates to:
  /// **'Words'**
  String get bookmarksTabWords;

  /// No description provided for @wordsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Words you look up while reading are kept here.'**
  String get wordsEmpty;

  /// No description provided for @wordsReviewDue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Review 1 word} other{Review {count} words}}'**
  String wordsReviewDue(int count);

  /// No description provided for @wordsReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review words'**
  String get wordsReviewTitle;

  /// No description provided for @wordsReviewLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 word left} other{{count} words left}}'**
  String wordsReviewLeft(int count);

  /// No description provided for @wordsReviewDone.
  ///
  /// In en, this message translates to:
  /// **'All caught up'**
  String get wordsReviewDone;

  /// No description provided for @wordsShowMeaning.
  ///
  /// In en, this message translates to:
  /// **'Show meaning'**
  String get wordsShowMeaning;

  /// No description provided for @wordsForgot.
  ///
  /// In en, this message translates to:
  /// **'Forgot'**
  String get wordsForgot;

  /// No description provided for @wordsGotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get wordsGotIt;

  /// No description provided for @wordsSave.
  ///
  /// In en, this message translates to:
  /// **'Save word'**
  String get wordsSave;

  /// No description provided for @wordsRemoveFromSaved.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved words'**
  String get wordsRemoveFromSaved;

  /// No description provided for @wordsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{word}\"'**
  String wordsRemoved(String word);

  /// No description provided for @highlightDeleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete highlight'**
  String get highlightDeleteAction;

  /// No description provided for @highlightDeleted.
  ///
  /// In en, this message translates to:
  /// **'Highlight deleted'**
  String get highlightDeleted;

  /// No description provided for @highlightsDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} highlight(s)?'**
  String highlightsDeleteCount(int count);

  /// No description provided for @highlightsDeletedCount.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} highlight(s)'**
  String highlightsDeletedCount(int count);

  /// No description provided for @quoteShareTitle.
  ///
  /// In en, this message translates to:
  /// **'Share quote'**
  String get quoteShareTitle;

  /// No description provided for @quoteShareAction.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get quoteShareAction;

  /// No description provided for @quoteShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make the quote image'**
  String get quoteShareFailed;

  /// No description provided for @quoteShapePortrait.
  ///
  /// In en, this message translates to:
  /// **'Portrait'**
  String get quoteShapePortrait;

  /// No description provided for @quoteShapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get quoteShapeSquare;

  /// No description provided for @quoteShapeStory.
  ///
  /// In en, this message translates to:
  /// **'Story'**
  String get quoteShapeStory;

  /// No description provided for @quoteStyleBlur.
  ///
  /// In en, this message translates to:
  /// **'Blurred'**
  String get quoteStyleBlur;

  /// No description provided for @quoteStyleDim.
  ///
  /// In en, this message translates to:
  /// **'Dimmed'**
  String get quoteStyleDim;

  /// No description provided for @quoteStyleNone.
  ///
  /// In en, this message translates to:
  /// **'Plain cover'**
  String get quoteStyleNone;

  /// No description provided for @quoteTextLight.
  ///
  /// In en, this message translates to:
  /// **'Light text'**
  String get quoteTextLight;

  /// No description provided for @quoteTextDark.
  ///
  /// In en, this message translates to:
  /// **'Dark text'**
  String get quoteTextDark;

  /// No description provided for @quoteFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get quoteFieldTitle;

  /// No description provided for @quoteFieldDetail.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get quoteFieldDetail;

  /// No description provided for @quoteFieldDetailHint.
  ///
  /// In en, this message translates to:
  /// **'Author, chapter, page, who said it'**
  String get quoteFieldDetailHint;

  /// No description provided for @highlightsMeta.
  ///
  /// In en, this message translates to:
  /// **'{chapter} · {date}'**
  String highlightsMeta(String chapter, String date);

  /// No description provided for @bookmarksCancelSelection.
  ///
  /// In en, this message translates to:
  /// **'Cancel selection'**
  String get bookmarksCancelSelection;

  /// No description provided for @bookmarksSortedByNewest.
  ///
  /// In en, this message translates to:
  /// **'Sorted by newest'**
  String get bookmarksSortedByNewest;

  /// No description provided for @bookmarksSortedByPosition.
  ///
  /// In en, this message translates to:
  /// **'Sorted by position'**
  String get bookmarksSortedByPosition;

  /// No description provided for @bookmarksSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get bookmarksSelect;

  /// No description provided for @bookmarksNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get bookmarksNoBookmarks;

  /// No description provided for @bookmarksSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search bookmarks'**
  String get bookmarksSearchHint;

  /// No description provided for @bookmarksNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks match your search'**
  String get bookmarksNoMatches;

  /// No description provided for @batchDownloadQueued.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Downloading 1 book} other{Downloading {count} books}}'**
  String batchDownloadQueued(int count);

  /// No description provided for @batchDownloadNothingNew.
  ///
  /// In en, this message translates to:
  /// **'Already downloaded'**
  String get batchDownloadNothingNew;

  /// No description provided for @bookmarksDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} bookmark(s)?'**
  String bookmarksDeleteCount(int count);

  /// No description provided for @bookmarksDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'This cannot be undone.'**
  String get bookmarksDeleteContent;

  /// No description provided for @bookmarksDeletedCount.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} bookmark(s)'**
  String bookmarksDeletedCount(int count);

  /// No description provided for @bookmarksJumpTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump to bookmark?'**
  String get bookmarksJumpTitle;

  /// No description provided for @bookmarksJumpContent.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" at {position}\nin {bookTitle}'**
  String bookmarksJumpContent(String title, String position, String bookTitle);

  /// No description provided for @bookmarksJump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get bookmarksJump;

  /// No description provided for @bookmarksNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected to server'**
  String get bookmarksNotConnected;

  /// No description provided for @bookmarksCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Could not load book'**
  String get bookmarksCouldNotLoad;

  /// No description provided for @bookmarksSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String bookmarksSelectedCount(int count);

  /// No description provided for @statsTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Stats'**
  String get statsTitle;

  /// No description provided for @statsCouldNotLoad.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load stats'**
  String get statsCouldNotLoad;

  /// No description provided for @statsTotalListeningTime.
  ///
  /// In en, this message translates to:
  /// **'TOTAL LISTENING TIME'**
  String get statsTotalListeningTime;

  /// No description provided for @statsHoursUnit.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get statsHoursUnit;

  /// No description provided for @statsMinutesUnit.
  ///
  /// In en, this message translates to:
  /// **'m'**
  String get statsMinutesUnit;

  /// No description provided for @statsSecondsUnit.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get statsSecondsUnit;

  /// No description provided for @statsDaysOfAudio.
  ///
  /// In en, this message translates to:
  /// **'That\'s {days} days of audio'**
  String statsDaysOfAudio(String days);

  /// No description provided for @statsHoursOfAudio.
  ///
  /// In en, this message translates to:
  /// **'That\'s {hours} hours of audio'**
  String statsHoursOfAudio(String hours);

  /// No description provided for @statsToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get statsToday;

  /// No description provided for @statsThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This Week'**
  String get statsThisWeek;

  /// No description provided for @statsThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get statsThisMonth;

  /// No description provided for @statsActivity.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get statsActivity;

  /// No description provided for @statsCurrentStreak.
  ///
  /// In en, this message translates to:
  /// **'Current Streak'**
  String get statsCurrentStreak;

  /// No description provided for @statsBestStreak.
  ///
  /// In en, this message translates to:
  /// **'Best Streak'**
  String get statsBestStreak;

  /// No description provided for @statsFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get statsFinished;

  /// No description provided for @statsBooksFinished.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get statsBooksFinished;

  /// No description provided for @statsEpisodesFinished.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get statsEpisodesFinished;

  /// No description provided for @statsBooksThisYear.
  ///
  /// In en, this message translates to:
  /// **'Books this year'**
  String get statsBooksThisYear;

  /// No description provided for @statsEpisodesThisYear.
  ///
  /// In en, this message translates to:
  /// **'Episodes this year'**
  String get statsEpisodesThisYear;

  /// No description provided for @statsRemoveFromYearTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from this year'**
  String get statsRemoveFromYearTitle;

  /// No description provided for @statsRemoveFromYearWithDate.
  ///
  /// In en, this message translates to:
  /// **'The finished date will still be {date} on the server. This only removes \"{title}\" from your Absorb books-this-year list.'**
  String statsRemoveFromYearWithDate(String date, String title);

  /// No description provided for @statsRemoveFromYearNoDate.
  ///
  /// In en, this message translates to:
  /// **'The finished date stays on the server. This only removes \"{title}\" from your Absorb books-this-year list.'**
  String statsRemoveFromYearNoDate(String title);

  /// No description provided for @statsRemovedFromYear.
  ///
  /// In en, this message translates to:
  /// **'Removed from this year'**
  String get statsRemovedFromYear;

  /// No description provided for @statsAddBackToYearTitle.
  ///
  /// In en, this message translates to:
  /// **'Add back to this year'**
  String get statsAddBackToYearTitle;

  /// No description provided for @statsAddBackToYearBody.
  ///
  /// In en, this message translates to:
  /// **'Add \"{title}\" back to your Absorb books-this-year list?'**
  String statsAddBackToYearBody(String title);

  /// No description provided for @statsAddBack.
  ///
  /// In en, this message translates to:
  /// **'Add back'**
  String get statsAddBack;

  /// No description provided for @statsAddedBackToYear.
  ///
  /// In en, this message translates to:
  /// **'Added back to this year'**
  String get statsAddedBackToYear;

  /// No description provided for @statsHiddenFromYear.
  ///
  /// In en, this message translates to:
  /// **'Hidden from this year'**
  String get statsHiddenFromYear;

  /// No description provided for @statsNothingHidden.
  ///
  /// In en, this message translates to:
  /// **'Nothing hidden'**
  String get statsNothingHidden;

  /// No description provided for @settingsCustomizeStats.
  ///
  /// In en, this message translates to:
  /// **'Customize stats'**
  String get settingsCustomizeStats;

  /// No description provided for @statsGoalTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening goal'**
  String get statsGoalTitle;

  /// No description provided for @statsGoalOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get statsGoalOff;

  /// No description provided for @statsGoalDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get statsGoalDaily;

  /// No description provided for @statsGoalWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get statsGoalWeekly;

  /// No description provided for @statsGoalMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get statsGoalMonthly;

  /// No description provided for @statsGoalTarget.
  ///
  /// In en, this message translates to:
  /// **'Target'**
  String get statsGoalTarget;

  /// No description provided for @statsGoalEnterTitle.
  ///
  /// In en, this message translates to:
  /// **'Set target'**
  String get statsGoalEnterTitle;

  /// No description provided for @statsGoalEnterTimeHint.
  ///
  /// In en, this message translates to:
  /// **'Minutes or h:mm'**
  String get statsGoalEnterTimeHint;

  /// No description provided for @statsBooksShort.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String statsBooksShort(int count);

  /// No description provided for @statsBookChallengeTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading challenge'**
  String get statsBookChallengeTitle;

  /// No description provided for @statsBookChallengeDesc.
  ///
  /// In en, this message translates to:
  /// **'Books to finish this year'**
  String get statsBookChallengeDesc;

  /// No description provided for @statsBookChallengeOnServer.
  ///
  /// In en, this message translates to:
  /// **'Saved on your server'**
  String get statsBookChallengeOnServer;

  /// No description provided for @statsServerBookGoalRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a number from 1 to {max}'**
  String statsServerBookGoalRange(int max);

  /// No description provided for @statsServerBookGoalLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the goal'**
  String get statsServerBookGoalLoadFailed;

  /// No description provided for @statsServerBookGoalOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server, so the goal wasn\'t saved'**
  String get statsServerBookGoalOffline;

  /// No description provided for @statsServerBookGoalTimeout.
  ///
  /// In en, this message translates to:
  /// **'The server took too long, so the goal wasn\'t saved'**
  String get statsServerBookGoalTimeout;

  /// No description provided for @statsServerBookGoalServerError.
  ///
  /// In en, this message translates to:
  /// **'The server had a problem, so the goal wasn\'t saved'**
  String get statsServerBookGoalServerError;

  /// No description provided for @statsServerBookGoalNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The goal wasn\'t saved'**
  String get statsServerBookGoalNotSaved;

  /// No description provided for @titleOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'Title order'**
  String get titleOrderTitle;

  /// No description provided for @titleOrderSkipArticles.
  ///
  /// In en, this message translates to:
  /// **'Skip A, An and The'**
  String get titleOrderSkipArticles;

  /// No description provided for @titleOrderAsWritten.
  ///
  /// In en, this message translates to:
  /// **'As written'**
  String get titleOrderAsWritten;

  /// No description provided for @titleOrderLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the title order'**
  String get titleOrderLoadFailed;

  /// No description provided for @titleOrderOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server, so the title order wasn\'t saved'**
  String get titleOrderOffline;

  /// No description provided for @titleOrderNotSaved.
  ///
  /// In en, this message translates to:
  /// **'The title order wasn\'t saved'**
  String get titleOrderNotSaved;

  /// No description provided for @statsServerBookGoalRefused.
  ///
  /// In en, this message translates to:
  /// **'The goal wasn\'t saved: {reason}'**
  String statsServerBookGoalRefused(String reason);

  /// No description provided for @statsDailyGoal.
  ///
  /// In en, this message translates to:
  /// **'Daily goal'**
  String get statsDailyGoal;

  /// No description provided for @statsWeeklyGoal.
  ///
  /// In en, this message translates to:
  /// **'Weekly goal'**
  String get statsWeeklyGoal;

  /// No description provided for @statsMonthlyGoal.
  ///
  /// In en, this message translates to:
  /// **'Monthly goal'**
  String get statsMonthlyGoal;

  /// No description provided for @statsGoalProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} / {target}'**
  String statsGoalProgress(String done, String target);

  /// No description provided for @statsBookChallengeProgress.
  ///
  /// In en, this message translates to:
  /// **'{done} of {target} books'**
  String statsBookChallengeProgress(int done, int target);

  /// No description provided for @statsGoalReached.
  ///
  /// In en, this message translates to:
  /// **'Goal reached'**
  String get statsGoalReached;

  /// No description provided for @widgetTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String widgetTimeLeft(String time);

  /// No description provided for @widgetChapterTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left in chapter'**
  String widgetChapterTimeLeft(String time);

  /// No description provided for @widgetNothingToContinue.
  ///
  /// In en, this message translates to:
  /// **'Nothing to continue'**
  String get widgetNothingToContinue;

  /// No description provided for @widgetDayStreak.
  ///
  /// In en, this message translates to:
  /// **'Day streak'**
  String get widgetDayStreak;

  /// No description provided for @widgetChangeOnLastWeek.
  ///
  /// In en, this message translates to:
  /// **'{percent} on last week'**
  String widgetChangeOnLastWeek(String percent);

  /// No description provided for @statsChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening chart'**
  String get statsChartTitle;

  /// No description provided for @statsChartBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get statsChartBar;

  /// No description provided for @statsChartLine.
  ///
  /// In en, this message translates to:
  /// **'Line'**
  String get statsChartLine;

  /// No description provided for @statsChartHeatmap.
  ///
  /// In en, this message translates to:
  /// **'Heatmap'**
  String get statsChartHeatmap;

  /// No description provided for @statsChartDays7.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get statsChartDays7;

  /// No description provided for @statsChartDays30.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get statsChartDays30;

  /// No description provided for @statsLast30Days.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get statsLast30Days;

  /// No description provided for @statsThisYearTitle.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get statsThisYearTitle;

  /// No description provided for @statsSectionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Sections'**
  String get statsSectionsTitle;

  /// No description provided for @statsSectionTimePeriods.
  ///
  /// In en, this message translates to:
  /// **'Time periods'**
  String get statsSectionTimePeriods;

  /// No description provided for @statsHeatmapLess.
  ///
  /// In en, this message translates to:
  /// **'Less'**
  String get statsHeatmapLess;

  /// No description provided for @statsHeatmapMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get statsHeatmapMore;

  /// No description provided for @statsDayOfWeek.
  ///
  /// In en, this message translates to:
  /// **'Average by day of week'**
  String get statsDayOfWeek;

  /// No description provided for @statsTimeSavedLabel.
  ///
  /// In en, this message translates to:
  /// **'Saved by speed'**
  String get statsTimeSavedLabel;

  /// No description provided for @statsTimeSavedSince.
  ///
  /// In en, this message translates to:
  /// **'since {date}'**
  String statsTimeSavedSince(String date);

  /// No description provided for @statsTimeSavedReset.
  ///
  /// In en, this message translates to:
  /// **'Reset time saved'**
  String get statsTimeSavedReset;

  /// No description provided for @statsTimeSavedResetConfirm.
  ///
  /// In en, this message translates to:
  /// **'Time saved will start counting again from today.'**
  String get statsTimeSavedResetConfirm;

  /// No description provided for @statsTimeSavedResetDone.
  ///
  /// In en, this message translates to:
  /// **'Time saved reset'**
  String get statsTimeSavedResetDone;

  /// No description provided for @statsOnPaceFor.
  ///
  /// In en, this message translates to:
  /// **'On pace for {count} books'**
  String statsOnPaceFor(int count);

  /// No description provided for @statsDaysActive.
  ///
  /// In en, this message translates to:
  /// **'Days Active'**
  String get statsDaysActive;

  /// No description provided for @statsDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily Average'**
  String get statsDailyAverage;

  /// No description provided for @statsLast7Days.
  ///
  /// In en, this message translates to:
  /// **'Last 7 Days'**
  String get statsLast7Days;

  /// No description provided for @statsMostListened.
  ///
  /// In en, this message translates to:
  /// **'Most Listened'**
  String get statsMostListened;

  /// No description provided for @statsRecentSessions.
  ///
  /// In en, this message translates to:
  /// **'Recent Sessions'**
  String get statsRecentSessions;

  /// No description provided for @appShellHomeTab.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get appShellHomeTab;

  /// No description provided for @appShellLibraryTab.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get appShellLibraryTab;

  /// No description provided for @appShellDockTab.
  ///
  /// In en, this message translates to:
  /// **'Dock'**
  String get appShellDockTab;

  /// No description provided for @lpFinishedOnAnotherDevice.
  ///
  /// In en, this message translates to:
  /// **'Finished on another device'**
  String get lpFinishedOnAnotherDevice;

  /// No description provided for @appShellAbsorbingTab.
  ///
  /// In en, this message translates to:
  /// **'Absorbing'**
  String get appShellAbsorbingTab;

  /// No description provided for @appShellStatsTab.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get appShellStatsTab;

  /// No description provided for @appShellSettingsTab.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get appShellSettingsTab;

  /// No description provided for @appShellDiscoverTab.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get appShellDiscoverTab;

  /// No description provided for @appShellShowsTab.
  ///
  /// In en, this message translates to:
  /// **'Shows'**
  String get appShellShowsTab;

  /// No description provided for @appShellPodcastsTab.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get appShellPodcastsTab;

  /// No description provided for @libraryTabEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get libraryTabEpisodes;

  /// No description provided for @filterAllEpisodes.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get filterAllEpisodes;

  /// No description provided for @filterUnplayed.
  ///
  /// In en, this message translates to:
  /// **'Unplayed'**
  String get filterUnplayed;

  /// No description provided for @episodeFeedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No episodes match this filter'**
  String get episodeFeedEmpty;

  /// No description provided for @podcastFilterUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up Next'**
  String get podcastFilterUpNext;

  /// No description provided for @podcastFilterNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get podcastFilterNew;

  /// No description provided for @settingsPodcastTab.
  ///
  /// In en, this message translates to:
  /// **'Podcasts tab'**
  String get settingsPodcastTab;

  /// No description provided for @settingsPodcastTabDesc.
  ///
  /// In en, this message translates to:
  /// **'Give one podcast library its own tab in the bottom bar'**
  String get settingsPodcastTabDesc;

  /// No description provided for @settingsPodcastTabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Podcasts tab library'**
  String get settingsPodcastTabLibrary;

  /// No description provided for @settingsStatsTab.
  ///
  /// In en, this message translates to:
  /// **'Stats tab'**
  String get settingsStatsTab;

  /// No description provided for @settingsStatsTabDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep Stats in the bottom bar. Turn it off for more room on a small screen'**
  String get settingsStatsTabDesc;

  /// No description provided for @settingsOpenStats.
  ///
  /// In en, this message translates to:
  /// **'Open Stats'**
  String get settingsOpenStats;

  /// No description provided for @liquidGlassNavLabel.
  ///
  /// In en, this message translates to:
  /// **'Liquid Glass'**
  String get liquidGlassNavLabel;

  /// No description provided for @liquidGlassNavSubtitle.
  ///
  /// In en, this message translates to:
  /// **'iOS glass for the tab bar, library pills and toasts'**
  String get liquidGlassNavSubtitle;

  /// No description provided for @materialExpressiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Material 3 Expressive'**
  String get materialExpressiveLabel;

  /// No description provided for @materialExpressiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Playful shapes in the tab bar, play button and switches'**
  String get materialExpressiveSubtitle;

  /// No description provided for @settingsMergeImpliedByPodcastTab.
  ///
  /// In en, this message translates to:
  /// **'Always on while the Podcasts tab is enabled'**
  String get settingsMergeImpliedByPodcastTab;

  /// No description provided for @settingsEpisodeNotifs.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get settingsEpisodeNotifs;

  /// No description provided for @settingsEpisodeNotifsDesc.
  ///
  /// In en, this message translates to:
  /// **'New podcast episodes, upcoming book releases and BookOrbit notifications, checked in the background'**
  String get settingsEpisodeNotifsDesc;

  /// No description provided for @notifIntervalOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get notifIntervalOff;

  /// No description provided for @notifIntervalMinutes.
  ///
  /// In en, this message translates to:
  /// **'Every {n} minutes'**
  String notifIntervalMinutes(int n);

  /// No description provided for @notifIntervalHour.
  ///
  /// In en, this message translates to:
  /// **'Every hour'**
  String get notifIntervalHour;

  /// No description provided for @notifIntervalHours.
  ///
  /// In en, this message translates to:
  /// **'Every {n} hours'**
  String notifIntervalHours(int n);

  /// No description provided for @settingsBatteryUnrestricted.
  ///
  /// In en, this message translates to:
  /// **'Allow unrestricted battery use'**
  String get settingsBatteryUnrestricted;

  /// No description provided for @settingsBatteryUnrestrictedDesc.
  ///
  /// In en, this message translates to:
  /// **'Keeps the system from pausing background checks on some phones'**
  String get settingsBatteryUnrestrictedDesc;

  /// No description provided for @appShellPressBackToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get appShellPressBackToExit;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @sectionAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get sectionAppearance;

  /// No description provided for @appIconLabel.
  ///
  /// In en, this message translates to:
  /// **'App icon'**
  String get appIconLabel;

  /// No description provided for @appIconClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get appIconClassic;

  /// No description provided for @appIconAurora.
  ///
  /// In en, this message translates to:
  /// **'Aurora'**
  String get appIconAurora;

  /// No description provided for @appIconLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get appIconLight;

  /// No description provided for @appIconTeal.
  ///
  /// In en, this message translates to:
  /// **'Teal'**
  String get appIconTeal;

  /// No description provided for @appIconBlue.
  ///
  /// In en, this message translates to:
  /// **'Blue'**
  String get appIconBlue;

  /// No description provided for @appIconSky.
  ///
  /// In en, this message translates to:
  /// **'Sky'**
  String get appIconSky;

  /// No description provided for @appIconPurple.
  ///
  /// In en, this message translates to:
  /// **'Purple'**
  String get appIconPurple;

  /// No description provided for @appIconPink.
  ///
  /// In en, this message translates to:
  /// **'Pink'**
  String get appIconPink;

  /// No description provided for @appIconRed.
  ///
  /// In en, this message translates to:
  /// **'Red'**
  String get appIconRed;

  /// No description provided for @appIconOrange.
  ///
  /// In en, this message translates to:
  /// **'Orange'**
  String get appIconOrange;

  /// No description provided for @appIconYellow.
  ///
  /// In en, this message translates to:
  /// **'Yellow'**
  String get appIconYellow;

  /// No description provided for @appIconGreen.
  ///
  /// In en, this message translates to:
  /// **'Green'**
  String get appIconGreen;

  /// No description provided for @appIconFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the app icon'**
  String get appIconFailed;

  /// No description provided for @appIconAndroidNote.
  ///
  /// In en, this message translates to:
  /// **'Your launcher can take a moment to show the new icon, and an Absorb shortcut on the home screen may need adding back.'**
  String get appIconAndroidNote;

  /// No description provided for @languageLabel.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageLabel;

  /// No description provided for @languageSystemDefault.
  ///
  /// In en, this message translates to:
  /// **'System default'**
  String get languageSystemDefault;

  /// No description provided for @languageHelpTranslateInvite.
  ///
  /// In en, this message translates to:
  /// **'Want to help translate Absorb into your language?'**
  String get languageHelpTranslateInvite;

  /// No description provided for @themeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get themeLabel;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeOled.
  ///
  /// In en, this message translates to:
  /// **'OLED'**
  String get themeOled;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get themeAuto;

  /// No description provided for @colorSourceLabel.
  ///
  /// In en, this message translates to:
  /// **'Color source'**
  String get colorSourceLabel;

  /// No description provided for @colorSourceCoverDescription.
  ///
  /// In en, this message translates to:
  /// **'App colors follow the currently playing book cover'**
  String get colorSourceCoverDescription;

  /// No description provided for @colorSourceWallpaperDescription.
  ///
  /// In en, this message translates to:
  /// **'App colors follow your system wallpaper'**
  String get colorSourceWallpaperDescription;

  /// No description provided for @colorSourceWallpaper.
  ///
  /// In en, this message translates to:
  /// **'Wallpaper'**
  String get colorSourceWallpaper;

  /// No description provided for @colorSourceNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get colorSourceNowPlaying;

  /// No description provided for @colorSourceDynamic.
  ///
  /// In en, this message translates to:
  /// **'Dynamic'**
  String get colorSourceDynamic;

  /// No description provided for @colorSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get colorSourceManual;

  /// No description provided for @colorSourceManualDescription.
  ///
  /// In en, this message translates to:
  /// **'Use a fixed app color you choose below'**
  String get colorSourceManualDescription;

  /// No description provided for @colorSourceCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get colorSourceCustom;

  /// No description provided for @useColorEverywhereLabel.
  ///
  /// In en, this message translates to:
  /// **'Use this color everywhere'**
  String get useColorEverywhereLabel;

  /// No description provided for @useColorEverywhereSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Also color book detail pages and the player card with your set color instead of each book\'s cover'**
  String get useColorEverywhereSubtitle;

  /// No description provided for @flatBackgroundLabel.
  ///
  /// In en, this message translates to:
  /// **'Flat background'**
  String get flatBackgroundLabel;

  /// No description provided for @flatBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No glow behind the pages. Pure black in dark mode for OLED screens.'**
  String get flatBackgroundSubtitle;

  /// No description provided for @appStyleLabel.
  ///
  /// In en, this message translates to:
  /// **'App pages'**
  String get appStyleLabel;

  /// No description provided for @appStyleGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get appStyleGlow;

  /// No description provided for @appStyleTonal.
  ///
  /// In en, this message translates to:
  /// **'Tonal'**
  String get appStyleTonal;

  /// No description provided for @appStyleFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get appStyleFlat;

  /// No description provided for @appStyleGlowDescription.
  ///
  /// In en, this message translates to:
  /// **'Gray pages with a soft glow of color at the top'**
  String get appStyleGlowDescription;

  /// No description provided for @appStyleTonalDescription.
  ///
  /// In en, this message translates to:
  /// **'Pages, bars and sheets all take the color'**
  String get appStyleTonalDescription;

  /// No description provided for @tonalStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Tonal strength'**
  String get tonalStrengthLabel;

  /// No description provided for @windowBackground.
  ///
  /// In en, this message translates to:
  /// **'Window background'**
  String get windowBackground;

  /// No description provided for @windowBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What shows behind the sidebar, the title bar and the playing bar'**
  String get windowBackgroundSubtitle;

  /// No description provided for @windowBackgroundSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get windowBackgroundSolid;

  /// No description provided for @windowBackgroundMica.
  ///
  /// In en, this message translates to:
  /// **'Mica'**
  String get windowBackgroundMica;

  /// No description provided for @windowBackgroundFrosted.
  ///
  /// In en, this message translates to:
  /// **'Frosted'**
  String get windowBackgroundFrosted;

  /// No description provided for @popupLook.
  ///
  /// In en, this message translates to:
  /// **'Pop-ups and panels'**
  String get popupLook;

  /// No description provided for @popupLookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Frosted blurs what is behind pop-ups, the sidebar and the library header'**
  String get popupLookSubtitle;

  /// No description provided for @einkModeLabel.
  ///
  /// In en, this message translates to:
  /// **'E-ink mode'**
  String get einkModeLabel;

  /// No description provided for @einkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'High-contrast black and white with no animations, made for e-ink screens'**
  String get einkModeSubtitle;

  /// No description provided for @einkModeIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Made for e-ink screens. The app switches to a flat black-and-white look with high contrast, animations are turned off, the playing card loses its background, and the live server connection stays off to save battery. Playback and progress still sync normally. Your appearance settings are kept and come back when you turn this off.'**
  String get einkModeIntroBody;

  /// No description provided for @einkModeIntroConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get einkModeIntroConfirm;

  /// No description provided for @backgroundIntensityLabel.
  ///
  /// In en, this message translates to:
  /// **'Background intensity'**
  String get backgroundIntensityLabel;

  /// No description provided for @startScreenLabel.
  ///
  /// In en, this message translates to:
  /// **'Start screen'**
  String get startScreenLabel;

  /// No description provided for @startScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Which tab to open when the app launches'**
  String get startScreenSubtitle;

  /// No description provided for @startScreenHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get startScreenHome;

  /// No description provided for @startScreenLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get startScreenLibrary;

  /// No description provided for @startScreenAbsorb.
  ///
  /// In en, this message translates to:
  /// **'Absorb'**
  String get startScreenAbsorb;

  /// No description provided for @startScreenStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get startScreenStats;

  /// No description provided for @animationsLabel.
  ///
  /// In en, this message translates to:
  /// **'Animations'**
  String get animationsLabel;

  /// No description provided for @animationsDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get animationsDefault;

  /// No description provided for @animationsFaster.
  ///
  /// In en, this message translates to:
  /// **'Faster'**
  String get animationsFaster;

  /// No description provided for @animationsOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get animationsOff;

  /// No description provided for @animationsDefaultSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pages slide and cards grow and flip'**
  String get animationsDefaultSubtitle;

  /// No description provided for @animationsFasterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The same moves in about half the time'**
  String get animationsFasterSubtitle;

  /// No description provided for @animationsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything opens and switches instantly'**
  String get animationsOffSubtitle;

  /// No description provided for @hapticFeedback.
  ///
  /// In en, this message translates to:
  /// **'Haptic feedback'**
  String get hapticFeedback;

  /// No description provided for @hapticFeedbackOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A light tap back when you press or drag'**
  String get hapticFeedbackOnSubtitle;

  /// No description provided for @hapticFeedbackOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No vibration when you press or drag'**
  String get hapticFeedbackOffSubtitle;

  /// No description provided for @rectangleBookCovers.
  ///
  /// In en, this message translates to:
  /// **'Rectangle book covers'**
  String get rectangleBookCovers;

  /// No description provided for @progressTextSize.
  ///
  /// In en, this message translates to:
  /// **'Progress text size'**
  String get progressTextSize;

  /// No description provided for @rectangleBookCoversOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Covers display in 2:3 book proportion'**
  String get rectangleBookCoversOnSubtitle;

  /// No description provided for @rectangleBookCoversOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Covers are square'**
  String get rectangleBookCoversOffSubtitle;

  /// No description provided for @coverSize.
  ///
  /// In en, this message translates to:
  /// **'Cover size'**
  String get coverSize;

  /// No description provided for @coverSizeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How many covers fit across the library grid'**
  String get coverSizeSubtitle;

  /// No description provided for @coverSizeSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get coverSizeSmall;

  /// No description provided for @coverSizeMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get coverSizeMedium;

  /// No description provided for @coverSizeLarge.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get coverSizeLarge;

  /// No description provided for @sectionAbsorbingCards.
  ///
  /// In en, this message translates to:
  /// **'Absorbing Cards'**
  String get sectionAbsorbingCards;

  /// No description provided for @fullScreenPlayer.
  ///
  /// In en, this message translates to:
  /// **'Full screen player'**
  String get fullScreenPlayer;

  /// No description provided for @fullScreenPlayerOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - books open in full screen when played'**
  String get fullScreenPlayerOnSubtitle;

  /// No description provided for @fullScreenPlayerOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - play within card view'**
  String get fullScreenPlayerOffSubtitle;

  /// No description provided for @fullBookScrubber.
  ///
  /// In en, this message translates to:
  /// **'Full book scrubber'**
  String get fullBookScrubber;

  /// No description provided for @fullBookScrubberOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - seekable slider across entire book'**
  String get fullBookScrubberOnSubtitle;

  /// No description provided for @fullBookScrubberOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - progress bar only'**
  String get fullBookScrubberOffSubtitle;

  /// No description provided for @cardScrubbers.
  ///
  /// In en, this message translates to:
  /// **'Progress bars'**
  String get cardScrubbers;

  /// No description provided for @cardScrubbersBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get cardScrubbersBoth;

  /// No description provided for @cardScrubbersChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get cardScrubbersChapter;

  /// No description provided for @cardScrubbersLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get cardScrubbersLocked;

  /// No description provided for @cardScrubbersBothSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full book and chapter bars can seek'**
  String get cardScrubbersBothSubtitle;

  /// No description provided for @cardScrubbersChapterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Only the chapter bar can seek'**
  String get cardScrubbersChapterSubtitle;

  /// No description provided for @cardScrubbersLockedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Progress is shown without seeking'**
  String get cardScrubbersLockedSubtitle;

  /// No description provided for @bookBarChapterMarks.
  ///
  /// In en, this message translates to:
  /// **'Chapter marks'**
  String get bookBarChapterMarks;

  /// No description provided for @bookBarChapterMarksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show where each chapter ends on the book progress bar'**
  String get bookBarChapterMarksSubtitle;

  /// No description provided for @cardControlShapes.
  ///
  /// In en, this message translates to:
  /// **'Shapes around the controls'**
  String get cardControlShapes;

  /// No description provided for @cardControlShapesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Put a shape behind the skip and chapter buttons on the card'**
  String get cardControlShapesSubtitle;

  /// No description provided for @cardTitleUnderCover.
  ///
  /// In en, this message translates to:
  /// **'Title under the cover'**
  String get cardTitleUnderCover;

  /// No description provided for @cardTitleUnderCoverSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show the title and author on the card, below the cover'**
  String get cardTitleUnderCoverSubtitle;

  /// No description provided for @chapterButtonsOnBar.
  ///
  /// In en, this message translates to:
  /// **'Chapter buttons on the chapter bar'**
  String get chapterButtonsOnBar;

  /// No description provided for @chapterButtonsOnBarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Put previous and next chapter at the ends of the chapter bar'**
  String get chapterButtonsOnBarSubtitle;

  /// No description provided for @chapterButtonsOnBarHint.
  ///
  /// In en, this message translates to:
  /// **'Make room for the skip buttons'**
  String get chapterButtonsOnBarHint;

  /// No description provided for @chapterButtonsOnBarHintSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The chapter buttons can sit at the ends of the chapter bar instead'**
  String get chapterButtonsOnBarHintSubtitle;

  /// No description provided for @chapterButtonsOnBarHintAction.
  ///
  /// In en, this message translates to:
  /// **'Move them'**
  String get chapterButtonsOnBarHintAction;

  /// No description provided for @speedAdjustedTime.
  ///
  /// In en, this message translates to:
  /// **'Speed-adjusted time'**
  String get speedAdjustedTime;

  /// No description provided for @speedAdjustedTimeOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - all times reflect your playback speed'**
  String get speedAdjustedTimeOnSubtitle;

  /// No description provided for @speedAdjustedTimeOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - showing raw audio duration'**
  String get speedAdjustedTimeOffSubtitle;

  /// No description provided for @buttonLayout.
  ///
  /// In en, this message translates to:
  /// **'Button layout'**
  String get buttonLayout;

  /// No description provided for @buttonLayoutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How action buttons are arranged on the card'**
  String get buttonLayoutSubtitle;

  /// No description provided for @whenAbsorbed.
  ///
  /// In en, this message translates to:
  /// **'When absorbed'**
  String get whenAbsorbed;

  /// No description provided for @whenAbsorbedInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'When Absorbed'**
  String get whenAbsorbedInfoTitle;

  /// No description provided for @whenAbsorbedInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Controls what happens to an absorbing card when you finish a book or episode.\n\nFinished cards are automatically removed from your Absorbing screen.'**
  String get whenAbsorbedInfoContent;

  /// No description provided for @whenAbsorbedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What happens to the absorbing card when a book or episode finishes'**
  String get whenAbsorbedSubtitle;

  /// No description provided for @whenAbsorbedShowOverlay.
  ///
  /// In en, this message translates to:
  /// **'Show Overlay'**
  String get whenAbsorbedShowOverlay;

  /// No description provided for @whenAbsorbedAutoRelease.
  ///
  /// In en, this message translates to:
  /// **'Auto-release'**
  String get whenAbsorbedAutoRelease;

  /// No description provided for @mergeLibraries.
  ///
  /// In en, this message translates to:
  /// **'Unified Absorbing'**
  String get mergeLibraries;

  /// No description provided for @mergeLibrariesInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Unified Absorbing'**
  String get mergeLibrariesInfoTitle;

  /// No description provided for @mergeLibrariesInfoContent.
  ///
  /// In en, this message translates to:
  /// **'When enabled, Absorbing shows and queues books and podcast episodes from every library together. When disabled, the page and Manual queue stay within the current library or media type.'**
  String get mergeLibrariesInfoContent;

  /// No description provided for @mergeLibrariesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show and queue items from all libraries together'**
  String get mergeLibrariesOnSubtitle;

  /// No description provided for @mergeLibrariesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep the page and Manual queue in the current library'**
  String get mergeLibrariesOffSubtitle;

  /// No description provided for @queueMode.
  ///
  /// In en, this message translates to:
  /// **'Queue mode'**
  String get queueMode;

  /// No description provided for @queueModeInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Queue Mode'**
  String get queueModeInfoTitle;

  /// No description provided for @queueModeInfoOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get queueModeInfoOff;

  /// No description provided for @queueModeInfoOffDesc.
  ///
  /// In en, this message translates to:
  /// **'Playback stops when the current book or episode finishes.'**
  String get queueModeInfoOffDesc;

  /// No description provided for @queueModeInfoManual.
  ///
  /// In en, this message translates to:
  /// **'Manual Queue'**
  String get queueModeInfoManual;

  /// No description provided for @queueModeInfoManualDesc.
  ///
  /// In en, this message translates to:
  /// **'Items in Absorbing are your manual queue. When one finishes, the next unfinished item plays. Use Add to Absorbing on a book or episode, then reorder it in the Queue panel.'**
  String get queueModeInfoManualDesc;

  /// No description provided for @queueModeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get queueModeOff;

  /// No description provided for @queueModeManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get queueModeManual;

  /// No description provided for @queueModeAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get queueModeAuto;

  /// No description provided for @queueModePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get queueModePlaylist;

  /// No description provided for @queueModeCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get queueModeCollection;

  /// No description provided for @queueModeInfoPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Playlist Queue'**
  String get queueModeInfoPlaylist;

  /// No description provided for @queueModeInfoPlaylistDesc.
  ///
  /// In en, this message translates to:
  /// **'Plays items in order from a chosen playlist, skipping anything already finished. Stops at the end of the list.'**
  String get queueModeInfoPlaylistDesc;

  /// No description provided for @queuePlaylistPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a playlist'**
  String get queuePlaylistPickerTitle;

  /// No description provided for @queuePlaylistNone.
  ///
  /// In en, this message translates to:
  /// **'No playlist selected'**
  String get queuePlaylistNone;

  /// No description provided for @queuePlaylistActiveLabel.
  ///
  /// In en, this message translates to:
  /// **'Playlist: {name}'**
  String queuePlaylistActiveLabel(String name);

  /// No description provided for @queueModePlaylistHint.
  ///
  /// In en, this message translates to:
  /// **'Start a playlist queue by opening a playlist on the home page.'**
  String get queueModePlaylistHint;

  /// No description provided for @exit.
  ///
  /// In en, this message translates to:
  /// **'Exit'**
  String get exit;

  /// No description provided for @upNext.
  ///
  /// In en, this message translates to:
  /// **'Up next: {label}'**
  String upNext(String label);

  /// No description provided for @nothingUpNext.
  ///
  /// In en, this message translates to:
  /// **'Nothing up next'**
  String get nothingUpNext;

  /// No description provided for @showUpNextLabel.
  ///
  /// In en, this message translates to:
  /// **'Show Up next on the absorbing page'**
  String get showUpNextLabel;

  /// No description provided for @openSeries.
  ///
  /// In en, this message translates to:
  /// **'Open series'**
  String get openSeries;

  /// No description provided for @openPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Open playlist'**
  String get openPlaylist;

  /// No description provided for @openCollection.
  ///
  /// In en, this message translates to:
  /// **'Open collection'**
  String get openCollection;

  /// No description provided for @playlistPlayAction.
  ///
  /// In en, this message translates to:
  /// **'Play playlist'**
  String get playlistPlayAction;

  /// No description provided for @playlistAllFinished.
  ///
  /// In en, this message translates to:
  /// **'All finished'**
  String get playlistAllFinished;

  /// No description provided for @queueModeBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get queueModeBooks;

  /// No description provided for @queueModePodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get queueModePodcasts;

  /// No description provided for @autoDownloadQueue.
  ///
  /// In en, this message translates to:
  /// **'Auto-download queue'**
  String get autoDownloadQueue;

  /// No description provided for @autoDownloadThisSeriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-download this series'**
  String get autoDownloadThisSeriesLabel;

  /// No description provided for @autoDownloadThisShowLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-download this podcast'**
  String get autoDownloadThisShowLabel;

  /// No description provided for @autoDownloadThisPlaylistLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-download this playlist'**
  String get autoDownloadThisPlaylistLabel;

  /// No description provided for @autoDownloadThisCollectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Auto-download this collection'**
  String get autoDownloadThisCollectionLabel;

  /// No description provided for @autoDownloadQueueOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep next {count} items downloaded'**
  String autoDownloadQueueOnSubtitle(int count);

  /// No description provided for @autoDownloadQueueOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - manual downloads only'**
  String get autoDownloadQueueOffSubtitle;

  /// No description provided for @sectionPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get sectionPlayback;

  /// No description provided for @sectionMediaControls.
  ///
  /// In en, this message translates to:
  /// **'Media Controls'**
  String get sectionMediaControls;

  /// No description provided for @defaultSpeed.
  ///
  /// In en, this message translates to:
  /// **'Default speed'**
  String get defaultSpeed;

  /// No description provided for @defaultSpeedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New books start at this speed - each book remembers its own'**
  String get defaultSpeedSubtitle;

  /// No description provided for @skipBack.
  ///
  /// In en, this message translates to:
  /// **'Skip back'**
  String get skipBack;

  /// No description provided for @skipForward.
  ///
  /// In en, this message translates to:
  /// **'Skip forward'**
  String get skipForward;

  /// No description provided for @iosLockScreenSkipHint.
  ///
  /// In en, this message translates to:
  /// **'The lock screen only draws the numbers iOS has icons for (5, 10, 15, 30, 45, 60, 75, 90). Other amounts show + on the button but still skip by your setting.'**
  String get iosLockScreenSkipHint;

  /// No description provided for @longSkipButtons.
  ///
  /// In en, this message translates to:
  /// **'Long skip buttons'**
  String get longSkipButtons;

  /// No description provided for @longSkipButtonsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - the player shows a second, bigger skip pair'**
  String get longSkipButtonsOnSubtitle;

  /// No description provided for @longSkipButtonsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - just the regular skip buttons'**
  String get longSkipButtonsOffSubtitle;

  /// No description provided for @longSkipBack.
  ///
  /// In en, this message translates to:
  /// **'Long skip back'**
  String get longSkipBack;

  /// No description provided for @longSkipForward.
  ///
  /// In en, this message translates to:
  /// **'Long skip forward'**
  String get longSkipForward;

  /// No description provided for @coverShapeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get coverShapeDefault;

  /// No description provided for @coverShapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get coverShapeSquare;

  /// No description provided for @coverShapeRectangle.
  ///
  /// In en, this message translates to:
  /// **'Rectangle'**
  String get coverShapeRectangle;

  /// No description provided for @coverShapeLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover shape'**
  String get coverShapeLabel;

  /// No description provided for @showSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Show subtitles'**
  String get showSubtitles;

  /// No description provided for @showSubtitlesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitles show under book titles in the library and on home'**
  String get showSubtitlesOnSubtitle;

  /// No description provided for @showSubtitlesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - subtitles only on the book details sheet'**
  String get showSubtitlesOffSubtitle;

  /// No description provided for @subtitleVisibilityLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtitles'**
  String get subtitleVisibilityLabel;

  /// No description provided for @subtitleVisibilityDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get subtitleVisibilityDefault;

  /// No description provided for @subtitleVisibilityShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get subtitleVisibilityShow;

  /// No description provided for @subtitleVisibilityHide.
  ///
  /// In en, this message translates to:
  /// **'Hide'**
  String get subtitleVisibilityHide;

  /// No description provided for @currentLibrarySettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Current library: {name}'**
  String currentLibrarySettingsTitle(String name);

  /// No description provided for @currentLibrarySkipOverride.
  ///
  /// In en, this message translates to:
  /// **'Custom skip amounts'**
  String get currentLibrarySkipOverride;

  /// No description provided for @currentLibrarySkipOverrideOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - this library uses its own skip amounts'**
  String get currentLibrarySkipOverrideOnSubtitle;

  /// No description provided for @currentLibrarySkipOverrideOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - this library uses the global skip amounts'**
  String get currentLibrarySkipOverrideOffSubtitle;

  /// No description provided for @currentLibrarySpeedOverride.
  ///
  /// In en, this message translates to:
  /// **'Custom default speed'**
  String get currentLibrarySpeedOverride;

  /// No description provided for @currentLibrarySpeedOverrideOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - new items in this library start at their own speed'**
  String get currentLibrarySpeedOverrideOnSubtitle;

  /// No description provided for @currentLibrarySpeedOverrideOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - new items in this library start at the global default speed'**
  String get currentLibrarySpeedOverrideOffSubtitle;

  /// No description provided for @currentLibrarySpeed.
  ///
  /// In en, this message translates to:
  /// **'Default speed'**
  String get currentLibrarySpeed;

  /// No description provided for @currentLibrarySkipBack.
  ///
  /// In en, this message translates to:
  /// **'Skip back'**
  String get currentLibrarySkipBack;

  /// No description provided for @currentLibrarySkipForward.
  ///
  /// In en, this message translates to:
  /// **'Skip forward'**
  String get currentLibrarySkipForward;

  /// No description provided for @chapterProgressInNotification.
  ///
  /// In en, this message translates to:
  /// **'Chapter progress in notification & Android Auto'**
  String get chapterProgressInNotification;

  /// No description provided for @chapterProgressOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - notification & Android Auto show chapter progress'**
  String get chapterProgressOnSubtitle;

  /// No description provided for @chapterProgressOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - they show full book progress'**
  String get chapterProgressOffSubtitle;

  /// No description provided for @chapterProgressInNotificationIos.
  ///
  /// In en, this message translates to:
  /// **'Chapter progress on lock screen & CarPlay'**
  String get chapterProgressInNotificationIos;

  /// No description provided for @chapterProgressOnSubtitleIos.
  ///
  /// In en, this message translates to:
  /// **'On - lock screen & CarPlay show chapter progress'**
  String get chapterProgressOnSubtitleIos;

  /// No description provided for @chapterProgressInNowPlayingBar.
  ///
  /// In en, this message translates to:
  /// **'Chapter progress in now playing bar'**
  String get chapterProgressInNowPlayingBar;

  /// No description provided for @chapterProgressInNowPlayingBarOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - the bottom player shows current chapter progress'**
  String get chapterProgressInNowPlayingBarOnSubtitle;

  /// No description provided for @chapterProgressInNowPlayingBarOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - the bottom player shows full book progress'**
  String get chapterProgressInNowPlayingBarOffSubtitle;

  /// No description provided for @nowPlayingText.
  ///
  /// In en, this message translates to:
  /// **'Now playing text'**
  String get nowPlayingText;

  /// No description provided for @nowPlayingTextSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what the media controls show on each line'**
  String get nowPlayingTextSubtitle;

  /// No description provided for @nowPlayingTopLine.
  ///
  /// In en, this message translates to:
  /// **'Top line'**
  String get nowPlayingTopLine;

  /// No description provided for @nowPlayingSecondLine.
  ///
  /// In en, this message translates to:
  /// **'Second line'**
  String get nowPlayingSecondLine;

  /// No description provided for @nowPlayingNotShown.
  ///
  /// In en, this message translates to:
  /// **'Not shown'**
  String get nowPlayingNotShown;

  /// No description provided for @nowPlayingTopLineRequired.
  ///
  /// In en, this message translates to:
  /// **'The top line needs at least one item'**
  String get nowPlayingTopLineRequired;

  /// No description provided for @nowPlayingPieceChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get nowPlayingPieceChapter;

  /// No description provided for @nowPlayingPieceTitle.
  ///
  /// In en, this message translates to:
  /// **'Book title'**
  String get nowPlayingPieceTitle;

  /// No description provided for @nowPlayingPieceNarrator.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get nowPlayingPieceNarrator;

  /// No description provided for @nowPlayingPieceSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get nowPlayingPieceSeries;

  /// No description provided for @nowPlayingPiecePercent.
  ///
  /// In en, this message translates to:
  /// **'Book percentage'**
  String get nowPlayingPiecePercent;

  /// No description provided for @nowPlayingPieceChapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter number'**
  String get nowPlayingPieceChapterNumber;

  /// No description provided for @nowPlayingPieceTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left'**
  String get nowPlayingPieceTimeLeft;

  /// No description provided for @nowPlayingChapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Ch. {number}/{total}'**
  String nowPlayingChapterNumber(int number, int total);

  /// No description provided for @nowPlayingTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String nowPlayingTimeLeft(String time);

  /// No description provided for @bookDockBadgePending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get bookDockBadgePending;

  /// No description provided for @bookDockBadgeExtracting.
  ///
  /// In en, this message translates to:
  /// **'Reading file'**
  String get bookDockBadgeExtracting;

  /// No description provided for @bookDockBadgeFetching.
  ///
  /// In en, this message translates to:
  /// **'Looking up'**
  String get bookDockBadgeFetching;

  /// No description provided for @bookDockBadgeError.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get bookDockBadgeError;

  /// No description provided for @bookDockNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get bookDockNeedsReview;

  /// No description provided for @bookDockNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No match'**
  String get bookDockNoMatch;

  /// No description provided for @bookDockApplied.
  ///
  /// In en, this message translates to:
  /// **'Applied'**
  String get bookDockApplied;

  /// No description provided for @bookDockNotApplied.
  ///
  /// In en, this message translates to:
  /// **'Found details not used'**
  String get bookDockNotApplied;

  /// No description provided for @bookDockNoDestination.
  ///
  /// In en, this message translates to:
  /// **'No destination set'**
  String get bookDockNoDestination;

  /// No description provided for @bookDockNoAuthor.
  ///
  /// In en, this message translates to:
  /// **'No author yet'**
  String get bookDockNoAuthor;

  /// No description provided for @bookDockLookUpAgain.
  ///
  /// In en, this message translates to:
  /// **'Look up again'**
  String get bookDockLookUpAgain;

  /// No description provided for @bookDockLookingUp.
  ///
  /// In en, this message translates to:
  /// **'Looking up details again'**
  String get bookDockLookingUp;

  /// No description provided for @bookDockLookUpFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t look up details'**
  String get bookDockLookUpFailed;

  /// No description provided for @bookDockProposedChanges.
  ///
  /// In en, this message translates to:
  /// **'Proposed changes'**
  String get bookDockProposedChanges;

  /// No description provided for @bookDockNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No details found online yet'**
  String get bookDockNoChanges;

  /// No description provided for @bookDockStillReading.
  ///
  /// In en, this message translates to:
  /// **'The server is still reading this file'**
  String get bookDockStillReading;

  /// No description provided for @bookDockRoleBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get bookDockRoleBook;

  /// No description provided for @bookDockRoleCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get bookDockRoleCover;

  /// No description provided for @bookDockRoleMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get bookDockRoleMetadata;

  /// No description provided for @bookDockRoleExtra.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get bookDockRoleExtra;

  /// No description provided for @bookDockFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get bookDockFieldTitle;

  /// No description provided for @bookDockFieldSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get bookDockFieldSubtitle;

  /// No description provided for @bookDockFieldAuthors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get bookDockFieldAuthors;

  /// No description provided for @bookDockFieldSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get bookDockFieldSeries;

  /// No description provided for @bookDockFieldPublisher.
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get bookDockFieldPublisher;

  /// No description provided for @bookDockFieldYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get bookDockFieldYear;

  /// No description provided for @bookDockFieldLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get bookDockFieldLanguage;

  /// No description provided for @bookDockFieldIsbn.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get bookDockFieldIsbn;

  /// No description provided for @bookDockMatch.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String bookDockMatch(int percent);

  /// No description provided for @bookDockFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String bookDockFileCount(int count);

  /// No description provided for @bookDockGoesTo.
  ///
  /// In en, this message translates to:
  /// **'Goes to {library}'**
  String bookDockGoesTo(String library);

  /// No description provided for @bookDockChangedFields.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 field} other{{count} fields}}'**
  String bookDockChangedFields(int count);

  /// No description provided for @bookDockFilesInEntry.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{File in this entry} other{{count} files in this entry}}'**
  String bookDockFilesInEntry(int count);

  /// No description provided for @bookDockAdded.
  ///
  /// In en, this message translates to:
  /// **'Added {date}'**
  String bookDockAdded(String date);

  /// No description provided for @bookDockAddToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to library'**
  String get bookDockAddToLibrary;

  /// No description provided for @bookDockBulkFiled.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Added 1 file to {library}} other{Added {count} files to {library}}}'**
  String bookDockBulkFiled(int count, String library);

  /// No description provided for @bookDockBulkFiledSome.
  ///
  /// In en, this message translates to:
  /// **'Added {added} of {total} to {library}'**
  String bookDockBulkFiledSome(int added, int total, String library);

  /// No description provided for @bookDockBulkUsedFound.
  ///
  /// In en, this message translates to:
  /// **'Used the found details on {used} of {total}'**
  String bookDockBulkUsedFound(int used, int total);

  /// No description provided for @bookDockBulkLookingUp.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Looking up details for 1 file} other{Looking up details for {count} files}}'**
  String bookDockBulkLookingUp(int count);

  /// No description provided for @bookDockBulkRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This deletes 1 file from the server.} other{This deletes {count} files from the server.}}'**
  String bookDockBulkRemoveBody(int count);

  /// No description provided for @bookDockBulkRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Removed 1 file from Book Dock} other{Removed {count} files from Book Dock}}'**
  String bookDockBulkRemoved(int count);

  /// No description provided for @bookDockBulkRemovedSome.
  ///
  /// In en, this message translates to:
  /// **'Removed {removed} of {total} from Book Dock'**
  String bookDockBulkRemovedSome(int removed, int total);

  /// No description provided for @bookDockUseFound.
  ///
  /// In en, this message translates to:
  /// **'Use found details'**
  String get bookDockUseFound;

  /// No description provided for @bookDockRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove from Book Dock?'**
  String get bookDockRemoveTitle;

  /// No description provided for @bookDockRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove this file'**
  String get bookDockRemoveFailed;

  /// No description provided for @bookDockPickLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to which library?'**
  String get bookDockPickLibrary;

  /// No description provided for @bookDockNoLibraries.
  ///
  /// In en, this message translates to:
  /// **'Your account can\'t add books to a library'**
  String get bookDockNoLibraries;

  /// No description provided for @bookDockFileFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this file to the library'**
  String get bookDockFileFailed;

  /// No description provided for @bookDockDuplicateBody.
  ///
  /// In en, this message translates to:
  /// **'A file with this name is already in that library. Remove it from Book Dock?'**
  String get bookDockDuplicateBody;

  /// No description provided for @bookDockDetailsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Details updated'**
  String get bookDockDetailsUpdated;

  /// No description provided for @bookDockUseFoundFailed.
  ///
  /// In en, this message translates to:
  /// **'No found details to use'**
  String get bookDockUseFoundFailed;

  /// No description provided for @bookDockRemoveBody.
  ///
  /// In en, this message translates to:
  /// **'This deletes {title} from the server.'**
  String bookDockRemoveBody(String title);

  /// No description provided for @bookDockRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed {title} from Book Dock'**
  String bookDockRemoved(String title);

  /// No description provided for @bookDockFiled.
  ///
  /// In en, this message translates to:
  /// **'Added {title} to {library}'**
  String bookDockFiled(String title, String library);

  /// No description provided for @bookDockFileFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t add this file: {reason}'**
  String bookDockFileFailedReason(String reason);

  /// No description provided for @bookDockDuplicateTitle.
  ///
  /// In en, this message translates to:
  /// **'Already in {library}'**
  String bookDockDuplicateTitle(String library);

  /// No description provided for @bomatchSearchAll.
  ///
  /// In en, this message translates to:
  /// **'Search all sources'**
  String get bomatchSearchAll;

  /// No description provided for @bomatchSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get bomatchSearching;

  /// No description provided for @bomatchSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for matches. Check your connection and try again.'**
  String get bomatchSearchFailed;

  /// No description provided for @bomatchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matches found'**
  String get bomatchNoResults;

  /// No description provided for @bomatchStrong.
  ///
  /// In en, this message translates to:
  /// **'Strong matches'**
  String get bomatchStrong;

  /// No description provided for @bomatchPossible.
  ///
  /// In en, this message translates to:
  /// **'Possible matches'**
  String get bomatchPossible;

  /// No description provided for @bomatchSourceTimeout.
  ///
  /// In en, this message translates to:
  /// **'timed out'**
  String get bomatchSourceTimeout;

  /// No description provided for @bomatchSourceBusy.
  ///
  /// In en, this message translates to:
  /// **'busy'**
  String get bomatchSourceBusy;

  /// No description provided for @bomatchSourceFailed.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get bomatchSourceFailed;

  /// No description provided for @bomatchLinked.
  ///
  /// In en, this message translates to:
  /// **'Linked'**
  String get bomatchLinked;

  /// No description provided for @bomatchSameIsbn.
  ///
  /// In en, this message translates to:
  /// **'Same ISBN'**
  String get bomatchSameIsbn;

  /// No description provided for @bomatchFewDetails.
  ///
  /// In en, this message translates to:
  /// **'Few details'**
  String get bomatchFewDetails;

  /// No description provided for @bomatchBack.
  ///
  /// In en, this message translates to:
  /// **'All results'**
  String get bomatchBack;

  /// No description provided for @bomatchFillEmpty.
  ///
  /// In en, this message translates to:
  /// **'Fill empty'**
  String get bomatchFillEmpty;

  /// No description provided for @bomatchTakeAll.
  ///
  /// In en, this message translates to:
  /// **'Take all'**
  String get bomatchTakeAll;

  /// No description provided for @bomatchOnlyDifferences.
  ///
  /// In en, this message translates to:
  /// **'Only differences'**
  String get bomatchOnlyDifferences;

  /// No description provided for @bomatchNow.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get bomatchNow;

  /// No description provided for @bomatchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Empty'**
  String get bomatchEmpty;

  /// No description provided for @bomatchKindNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get bomatchKindNew;

  /// No description provided for @bomatchKindChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get bomatchKindChange;

  /// No description provided for @bomatchKindSmall.
  ///
  /// In en, this message translates to:
  /// **'Small change'**
  String get bomatchKindSmall;

  /// No description provided for @bomatchKindSame.
  ///
  /// In en, this message translates to:
  /// **'Same'**
  String get bomatchKindSame;

  /// No description provided for @bomatchKindNone.
  ///
  /// In en, this message translates to:
  /// **'Not in result'**
  String get bomatchKindNone;

  /// No description provided for @bomatchKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get bomatchKeep;

  /// No description provided for @bomatchUse.
  ///
  /// In en, this message translates to:
  /// **'Use'**
  String get bomatchUse;

  /// No description provided for @bomatchMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get bomatchMerge;

  /// No description provided for @bomatchReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get bomatchReplace;

  /// No description provided for @bomatchUseThis.
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get bomatchUseThis;

  /// No description provided for @bomatchChosen.
  ///
  /// In en, this message translates to:
  /// **'Chosen'**
  String get bomatchChosen;

  /// No description provided for @bomatchOther.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other book} other{{count} other books}}'**
  String bomatchOther(int count);

  /// No description provided for @bomatchChanged.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 change} other{{count} changes}}'**
  String bomatchChanged(int count);

  /// No description provided for @bomatchNew.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new} other{{count} new}}'**
  String bomatchNew(int count);

  /// No description provided for @bomatchApply.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Apply} =1{Apply 1 change} other{Apply {count} changes}}'**
  String bomatchApply(int count);

  /// No description provided for @bomatchOtherSources.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other source} other{{count} other sources}}'**
  String bomatchOtherSources(int count);

  /// No description provided for @bomatchFrom.
  ///
  /// In en, this message translates to:
  /// **'From {source}'**
  String bomatchFrom(String source);

  /// No description provided for @breqTitle.
  ///
  /// In en, this message translates to:
  /// **'Book requests'**
  String get breqTitle;

  /// No description provided for @breqTabRequest.
  ///
  /// In en, this message translates to:
  /// **'Request a book'**
  String get breqTabRequest;

  /// No description provided for @breqTabMine.
  ///
  /// In en, this message translates to:
  /// **'My requests'**
  String get breqTabMine;

  /// No description provided for @breqTabAll.
  ///
  /// In en, this message translates to:
  /// **'All requests'**
  String get breqTabAll;

  /// No description provided for @breqNoAccess.
  ///
  /// In en, this message translates to:
  /// **'Your account can\'t request books on this server.'**
  String get breqNoAccess;

  /// No description provided for @breqTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Book title'**
  String get breqTitleHint;

  /// No description provided for @breqAuthorHint.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get breqAuthorHint;

  /// No description provided for @breqKindAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Audiobook'**
  String get breqKindAudiobook;

  /// No description provided for @breqKindEbook.
  ///
  /// In en, this message translates to:
  /// **'E-book'**
  String get breqKindEbook;

  /// No description provided for @breqKindComic.
  ///
  /// In en, this message translates to:
  /// **'Comic'**
  String get breqKindComic;

  /// No description provided for @breqSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get breqSearch;

  /// No description provided for @breqSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching...'**
  String get breqSearching;

  /// No description provided for @breqSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search. Check your connection and try again.'**
  String get breqSearchFailed;

  /// No description provided for @breqSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Search for a book the library does not have yet to request it.'**
  String get breqSearchPrompt;

  /// No description provided for @breqNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching books found'**
  String get breqNoResults;

  /// No description provided for @breqInLibrary.
  ///
  /// In en, this message translates to:
  /// **'In your library'**
  String get breqInLibrary;

  /// No description provided for @breqYouAsked.
  ///
  /// In en, this message translates to:
  /// **'You requested this'**
  String get breqYouAsked;

  /// No description provided for @breqSomeoneAsked.
  ///
  /// In en, this message translates to:
  /// **'Already requested by someone else'**
  String get breqSomeoneAsked;

  /// No description provided for @breqView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get breqView;

  /// No description provided for @breqRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get breqRequest;

  /// No description provided for @breqRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested'**
  String get breqRequested;

  /// No description provided for @breqAddMeToo.
  ///
  /// In en, this message translates to:
  /// **'Add me too'**
  String get breqAddMeToo;

  /// No description provided for @breqLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get breqLibrary;

  /// No description provided for @breqLibraryApprover.
  ///
  /// In en, this message translates to:
  /// **'Let the approver decide'**
  String get breqLibraryApprover;

  /// No description provided for @breqLibraryChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a library'**
  String get breqLibraryChoose;

  /// No description provided for @breqNote.
  ///
  /// In en, this message translates to:
  /// **'Note for the approver'**
  String get breqNote;

  /// No description provided for @breqNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Anything worth knowing about this request'**
  String get breqNoteHint;

  /// No description provided for @breqAutoApproved.
  ///
  /// In en, this message translates to:
  /// **'Your requests are approved right away.'**
  String get breqAutoApproved;

  /// No description provided for @breqSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Request submitted'**
  String get breqSubmitted;

  /// No description provided for @breqJoined.
  ///
  /// In en, this message translates to:
  /// **'Added you to the existing request'**
  String get breqJoined;

  /// No description provided for @breqFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the request'**
  String get breqFailed;

  /// No description provided for @breqStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get breqStatusPending;

  /// No description provided for @breqStatusApproved.
  ///
  /// In en, this message translates to:
  /// **'Approved'**
  String get breqStatusApproved;

  /// No description provided for @breqStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get breqStatusRejected;

  /// No description provided for @breqStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get breqStatusCancelled;

  /// No description provided for @breqStatusSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching'**
  String get breqStatusSearching;

  /// No description provided for @breqStatusGrabbed.
  ///
  /// In en, this message translates to:
  /// **'Release found'**
  String get breqStatusGrabbed;

  /// No description provided for @breqStatusDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get breqStatusDownloading;

  /// No description provided for @breqStatusImporting.
  ///
  /// In en, this message translates to:
  /// **'Importing'**
  String get breqStatusImporting;

  /// No description provided for @breqStatusNeedsReview.
  ///
  /// In en, this message translates to:
  /// **'Needs review'**
  String get breqStatusNeedsReview;

  /// No description provided for @breqStatusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get breqStatusAvailable;

  /// No description provided for @breqStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get breqStatusFailed;

  /// No description provided for @breqWaitingApproval.
  ///
  /// In en, this message translates to:
  /// **'Waiting for approval'**
  String get breqWaitingApproval;

  /// No description provided for @breqWaitingRelease.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a release to be picked'**
  String get breqWaitingRelease;

  /// No description provided for @breqLookingForRelease.
  ///
  /// In en, this message translates to:
  /// **'Looking for a release'**
  String get breqLookingForRelease;

  /// No description provided for @breqStartingDownload.
  ///
  /// In en, this message translates to:
  /// **'Starting the download'**
  String get breqStartingDownload;

  /// No description provided for @breqAddingToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Adding to the library'**
  String get breqAddingToLibrary;

  /// No description provided for @breqWaitingCheck.
  ///
  /// In en, this message translates to:
  /// **'Waiting for a manual check'**
  String get breqWaitingCheck;

  /// No description provided for @breqReady.
  ///
  /// In en, this message translates to:
  /// **'Ready in your library'**
  String get breqReady;

  /// No description provided for @breqSomethingWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get breqSomethingWrong;

  /// No description provided for @breqShowHidden.
  ///
  /// In en, this message translates to:
  /// **'Show hidden'**
  String get breqShowHidden;

  /// No description provided for @yirShareWeek.
  ///
  /// In en, this message translates to:
  /// **'Share your week'**
  String get yirShareWeek;

  /// No description provided for @yirShareMonth.
  ///
  /// In en, this message translates to:
  /// **'Share your month'**
  String get yirShareMonth;

  /// No description provided for @yirShareYear.
  ///
  /// In en, this message translates to:
  /// **'Share your year'**
  String get yirShareYear;

  /// No description provided for @yirTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get yirTotalTime;

  /// No description provided for @yirDailyAverage.
  ///
  /// In en, this message translates to:
  /// **'Daily average'**
  String get yirDailyAverage;

  /// No description provided for @yirSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get yirSessions;

  /// No description provided for @yirParts.
  ///
  /// In en, this message translates to:
  /// **'What\'s on it'**
  String get yirParts;

  /// No description provided for @yirPartsHint.
  ///
  /// In en, this message translates to:
  /// **'Drag to change the order'**
  String get yirPartsHint;

  /// No description provided for @yirNumbers.
  ///
  /// In en, this message translates to:
  /// **'Numbers'**
  String get yirNumbers;

  /// No description provided for @yirChart.
  ///
  /// In en, this message translates to:
  /// **'Chart'**
  String get yirChart;

  /// No description provided for @yirHowManyBooks.
  ///
  /// In en, this message translates to:
  /// **'How many books'**
  String get yirHowManyBooks;

  /// No description provided for @yirBackground.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get yirBackground;

  /// No description provided for @yirBackgroundColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get yirBackgroundColor;

  /// No description provided for @yirBackgroundCover.
  ///
  /// In en, this message translates to:
  /// **'Book cover'**
  String get yirBackgroundCover;

  /// No description provided for @yirBackgroundPlain.
  ///
  /// In en, this message translates to:
  /// **'Plain'**
  String get yirBackgroundPlain;

  /// No description provided for @yirOwnTitle.
  ///
  /// In en, this message translates to:
  /// **'Your own title'**
  String get yirOwnTitle;

  /// No description provided for @yirBookOrder.
  ///
  /// In en, this message translates to:
  /// **'Book order'**
  String get yirBookOrder;

  /// No description provided for @yirOrderTime.
  ///
  /// In en, this message translates to:
  /// **'Most time'**
  String get yirOrderTime;

  /// No description provided for @yirOrderRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get yirOrderRating;

  /// No description provided for @yirOrderMine.
  ///
  /// In en, this message translates to:
  /// **'My order'**
  String get yirOrderMine;

  /// No description provided for @yirArrangeBooks.
  ///
  /// In en, this message translates to:
  /// **'Arrange books'**
  String get yirArrangeBooks;

  /// No description provided for @yirArrangeHint.
  ///
  /// In en, this message translates to:
  /// **'Drag your favorites to the top'**
  String get yirArrangeHint;

  /// No description provided for @yirMoveToTop.
  ///
  /// In en, this message translates to:
  /// **'Move to top'**
  String get yirMoveToTop;

  /// No description provided for @yirShareStats.
  ///
  /// In en, this message translates to:
  /// **'Share your stats'**
  String get yirShareStats;

  /// No description provided for @yirWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get yirWeek;

  /// No description provided for @yirMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get yirMonth;

  /// No description provided for @yirYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get yirYear;

  /// No description provided for @yirPastWeek.
  ///
  /// In en, this message translates to:
  /// **'Past 7 days'**
  String get yirPastWeek;

  /// No description provided for @yirPastMonth.
  ///
  /// In en, this message translates to:
  /// **'Past 30 days'**
  String get yirPastMonth;

  /// No description provided for @yirPastYear.
  ///
  /// In en, this message translates to:
  /// **'Past 12 months'**
  String get yirPastYear;

  /// No description provided for @yirWeekInReview.
  ///
  /// In en, this message translates to:
  /// **'Week in Review'**
  String get yirWeekInReview;

  /// No description provided for @yirMonthInReview.
  ///
  /// In en, this message translates to:
  /// **'Month in Review'**
  String get yirMonthInReview;

  /// No description provided for @yirLayoutDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get yirLayoutDays;

  /// No description provided for @yirTopDay.
  ///
  /// In en, this message translates to:
  /// **'Busiest day'**
  String get yirTopDay;

  /// No description provided for @yirBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get yirBooks;

  /// No description provided for @yirLoadFailedHere.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load your stats'**
  String get yirLoadFailedHere;

  /// No description provided for @yirNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing in these dates yet'**
  String get yirNothingHere;

  /// No description provided for @yirBooksCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 book} other{{n} books}}'**
  String yirBooksCount(int n);

  /// No description provided for @yirMinutesListened.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{minute listened} other{minutes listened}}'**
  String yirMinutesListened(int n);

  /// No description provided for @yirMinutesRead.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{minute read} other{minutes read}}'**
  String yirMinutesRead(int n);

  /// No description provided for @yirMinutesBoth.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{minute listening and reading} other{minutes listening and reading}}'**
  String yirMinutesBoth(int n);

  /// No description provided for @yirLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get yirLayout;

  /// No description provided for @yirLayoutHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights'**
  String get yirLayoutHighlights;

  /// No description provided for @yirLayoutCovers.
  ///
  /// In en, this message translates to:
  /// **'Covers'**
  String get yirLayoutCovers;

  /// No description provided for @yirLayoutTopBooks.
  ///
  /// In en, this message translates to:
  /// **'Top books'**
  String get yirLayoutTopBooks;

  /// No description provided for @yirLayoutMonths.
  ///
  /// In en, this message translates to:
  /// **'Months'**
  String get yirLayoutMonths;

  /// No description provided for @yirShape.
  ///
  /// In en, this message translates to:
  /// **'Shape'**
  String get yirShape;

  /// No description provided for @yirShapeSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get yirShapeSquare;

  /// No description provided for @yirShapeTall.
  ///
  /// In en, this message translates to:
  /// **'Tall'**
  String get yirShapeTall;

  /// No description provided for @yirColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get yirColor;

  /// No description provided for @yirColorApp.
  ///
  /// In en, this message translates to:
  /// **'App color'**
  String get yirColorApp;

  /// No description provided for @yirLightBackground.
  ///
  /// In en, this message translates to:
  /// **'Light background'**
  String get yirLightBackground;

  /// No description provided for @yirShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get yirShow;

  /// No description provided for @yirShowSplit.
  ///
  /// In en, this message translates to:
  /// **'Listening and reading split'**
  String get yirShowSplit;

  /// No description provided for @yirShowMark.
  ///
  /// In en, this message translates to:
  /// **'Absorb name'**
  String get yirShowMark;

  /// No description provided for @yirCount.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get yirCount;

  /// No description provided for @yirCountAll.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get yirCountAll;

  /// No description provided for @yirCountListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get yirCountListening;

  /// No description provided for @yirCountReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get yirCountReading;

  /// No description provided for @yirCountPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Count podcasts'**
  String get yirCountPodcasts;

  /// No description provided for @yirShortBooks.
  ///
  /// In en, this message translates to:
  /// **'Leave out short books'**
  String get yirShortBooks;

  /// No description provided for @yirShortBooksHelp.
  ///
  /// In en, this message translates to:
  /// **'Books with less time than this are left out.'**
  String get yirShortBooksHelp;

  /// No description provided for @yirShortOff.
  ///
  /// In en, this message translates to:
  /// **'Keep all'**
  String get yirShortOff;

  /// No description provided for @yirHoursListened.
  ///
  /// In en, this message translates to:
  /// **'hours listened'**
  String get yirHoursListened;

  /// No description provided for @yirHoursRead.
  ///
  /// In en, this message translates to:
  /// **'hours read'**
  String get yirHoursRead;

  /// No description provided for @yirHoursBoth.
  ///
  /// In en, this message translates to:
  /// **'hours listening and reading'**
  String get yirHoursBoth;

  /// No description provided for @yirBooksFinished.
  ///
  /// In en, this message translates to:
  /// **'Books finished'**
  String get yirBooksFinished;

  /// No description provided for @yirDaysActive.
  ///
  /// In en, this message translates to:
  /// **'Days active'**
  String get yirDaysActive;

  /// No description provided for @yirLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get yirLongestStreak;

  /// No description provided for @yirTopMonth.
  ///
  /// In en, this message translates to:
  /// **'Top month'**
  String get yirTopMonth;

  /// No description provided for @yirListened.
  ///
  /// In en, this message translates to:
  /// **'Listened'**
  String get yirListened;

  /// No description provided for @yirTopAuthors.
  ///
  /// In en, this message translates to:
  /// **'Top authors'**
  String get yirTopAuthors;

  /// No description provided for @yirTopBook.
  ///
  /// In en, this message translates to:
  /// **'Top book'**
  String get yirTopBook;

  /// No description provided for @yirBooksListened.
  ///
  /// In en, this message translates to:
  /// **'Books listened'**
  String get yirBooksListened;

  /// No description provided for @yirTopNarrator.
  ///
  /// In en, this message translates to:
  /// **'Top narrator'**
  String get yirTopNarrator;

  /// No description provided for @yirLongestFinished.
  ///
  /// In en, this message translates to:
  /// **'Longest finished'**
  String get yirLongestFinished;

  /// No description provided for @yirShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get yirShare;

  /// No description provided for @yirSavePicture.
  ///
  /// In en, this message translates to:
  /// **'Save picture'**
  String get yirSavePicture;

  /// No description provided for @yirSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved to Downloads'**
  String get yirSaved;

  /// No description provided for @yirPictureFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make the picture'**
  String get yirPictureFailed;

  /// No description provided for @yirMissingWeeks.
  ///
  /// In en, this message translates to:
  /// **'Some weeks didn\'t load, so the times may be short.'**
  String get yirMissingWeeks;

  /// No description provided for @yirUnderMinutes.
  ///
  /// In en, this message translates to:
  /// **'Under {n} min'**
  String yirUnderMinutes(int n);

  /// No description provided for @yirUnderHours.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{Under 1 hour} other{Under {n} hours}}'**
  String yirUnderHours(int n);

  /// No description provided for @yirDays.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 day} other{{n} days}}'**
  String yirDays(int n);

  /// No description provided for @yirBooksFinishedCount.
  ///
  /// In en, this message translates to:
  /// **'{n, plural, =1{1 book finished} other{{n} books finished}}'**
  String yirBooksFinishedCount(int n);

  /// No description provided for @yirDurH.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String yirDurH(int h);

  /// No description provided for @yirDurHM.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String yirDurHM(int h, int m);

  /// No description provided for @yirDurM.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String yirDurM(int m);

  /// No description provided for @breqSort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get breqSort;

  /// No description provided for @breqSortStatus.
  ///
  /// In en, this message translates to:
  /// **'By status'**
  String get breqSortStatus;

  /// No description provided for @breqSortDate.
  ///
  /// In en, this message translates to:
  /// **'By date'**
  String get breqSortDate;

  /// No description provided for @breqHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get breqHidden;

  /// No description provided for @breqMineEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t requested any books yet.'**
  String get breqMineEmpty;

  /// No description provided for @breqAllEmpty.
  ///
  /// In en, this message translates to:
  /// **'No requests yet.'**
  String get breqAllEmpty;

  /// No description provided for @breqLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load requests.'**
  String get breqLoadFailed;

  /// No description provided for @breqLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get breqLoadMore;

  /// No description provided for @breqApprove.
  ///
  /// In en, this message translates to:
  /// **'Approve'**
  String get breqApprove;

  /// No description provided for @breqReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get breqReject;

  /// No description provided for @breqCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get breqCancel;

  /// No description provided for @breqHide.
  ///
  /// In en, this message translates to:
  /// **'Hide from my list'**
  String get breqHide;

  /// No description provided for @breqUnhide.
  ///
  /// In en, this message translates to:
  /// **'Show in my list'**
  String get breqUnhide;

  /// No description provided for @breqLeave.
  ///
  /// In en, this message translates to:
  /// **'Leave request'**
  String get breqLeave;

  /// No description provided for @breqDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete request'**
  String get breqDelete;

  /// No description provided for @breqOpenBook.
  ///
  /// In en, this message translates to:
  /// **'Open book'**
  String get breqOpenBook;

  /// No description provided for @breqInLibraryAction.
  ///
  /// In en, this message translates to:
  /// **'Already in the library'**
  String get breqInLibraryAction;

  /// No description provided for @breqInLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Already in the library'**
  String get breqInLibraryTitle;

  /// No description provided for @breqInLibraryBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the book that fills this request. The request is closed and any download for it is stopped.'**
  String get breqInLibraryBody;

  /// No description provided for @breqInLibraryNothing.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get breqInLibraryNothing;

  /// No description provided for @breqInLibraryConfirm.
  ///
  /// In en, this message translates to:
  /// **'Close request'**
  String get breqInLibraryConfirm;

  /// No description provided for @breqInLibraryToast.
  ///
  /// In en, this message translates to:
  /// **'Request closed'**
  String get breqInLibraryToast;

  /// No description provided for @breqCancelConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel this request? A download in progress stops too.'**
  String get breqCancelConfirm;

  /// No description provided for @breqDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this request? This can\'t be undone.'**
  String get breqDeleteConfirm;

  /// No description provided for @breqRejectTitle.
  ///
  /// In en, this message translates to:
  /// **'Reject request'**
  String get breqRejectTitle;

  /// No description provided for @breqRejectReason.
  ///
  /// In en, this message translates to:
  /// **'Reason (optional)'**
  String get breqRejectReason;

  /// No description provided for @breqApproveTitle.
  ///
  /// In en, this message translates to:
  /// **'Approve request'**
  String get breqApproveTitle;

  /// No description provided for @breqApproveLibraryNeeded.
  ///
  /// In en, this message translates to:
  /// **'Choose the library this book goes into.'**
  String get breqApproveLibraryNeeded;

  /// No description provided for @breqApprovedToast.
  ///
  /// In en, this message translates to:
  /// **'Request approved'**
  String get breqApprovedToast;

  /// No description provided for @breqRejectedToast.
  ///
  /// In en, this message translates to:
  /// **'Request rejected'**
  String get breqRejectedToast;

  /// No description provided for @breqCancelledToast.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get breqCancelledToast;

  /// No description provided for @breqHiddenToast.
  ///
  /// In en, this message translates to:
  /// **'Hidden from your list'**
  String get breqHiddenToast;

  /// No description provided for @breqRestoredToast.
  ///
  /// In en, this message translates to:
  /// **'Back on your list'**
  String get breqRestoredToast;

  /// No description provided for @breqDeletedToast.
  ///
  /// In en, this message translates to:
  /// **'Request deleted'**
  String get breqDeletedToast;

  /// No description provided for @breqLeftToast.
  ///
  /// In en, this message translates to:
  /// **'You left this request'**
  String get breqLeftToast;

  /// No description provided for @breqActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the request'**
  String get breqActionFailed;

  /// No description provided for @breqFactRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by'**
  String get breqFactRequestedBy;

  /// No description provided for @breqFactRequestedOn.
  ///
  /// In en, this message translates to:
  /// **'Requested on'**
  String get breqFactRequestedOn;

  /// No description provided for @breqFactLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get breqFactLibrary;

  /// No description provided for @breqFactDecidedBy.
  ///
  /// In en, this message translates to:
  /// **'Decided by'**
  String get breqFactDecidedBy;

  /// No description provided for @breqFactNote.
  ///
  /// In en, this message translates to:
  /// **'Note from the requester'**
  String get breqFactNote;

  /// No description provided for @breqFactDecisionNote.
  ///
  /// In en, this message translates to:
  /// **'Decision note'**
  String get breqFactDecisionNote;

  /// No description provided for @breqFactAlsoWanted.
  ///
  /// In en, this message translates to:
  /// **'Also wanted by'**
  String get breqFactAlsoWanted;

  /// No description provided for @breqLibraryCta.
  ///
  /// In en, this message translates to:
  /// **'Request a book'**
  String get breqLibraryCta;

  /// No description provided for @breqSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ask for books the library does not have yet'**
  String get breqSettingsSubtitle;

  /// No description provided for @navHoldBookRequests.
  ///
  /// In en, this message translates to:
  /// **'Book requests'**
  String get navHoldBookRequests;

  /// No description provided for @breqLibraryDefault.
  ///
  /// In en, this message translates to:
  /// **'Default ({library})'**
  String breqLibraryDefault(String library);

  /// No description provided for @breqFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the request: {reason}'**
  String breqFailedReason(String reason);

  /// No description provided for @breqBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String breqBookCount(int count);

  /// No description provided for @breqDownloadingPercent.
  ///
  /// In en, this message translates to:
  /// **'Downloading, {percent}%'**
  String breqDownloadingPercent(int percent);

  /// No description provided for @breqAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Added to {library}'**
  String breqAddedTo(String library);

  /// No description provided for @breqRejectedWithNote.
  ///
  /// In en, this message translates to:
  /// **'Rejected: {note}'**
  String breqRejectedWithNote(String note);

  /// No description provided for @breqFailedWithReason.
  ///
  /// In en, this message translates to:
  /// **'Failed: {reason}'**
  String breqFailedWithReason(String reason);

  /// No description provided for @breqRequestedBy.
  ///
  /// In en, this message translates to:
  /// **'Requested by {name}'**
  String breqRequestedBy(String name);

  /// No description provided for @breqActionFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update the request: {reason}'**
  String breqActionFailedReason(String reason);

  /// No description provided for @breqFooterCta.
  ///
  /// In en, this message translates to:
  /// **'Request \"{query}\"'**
  String breqFooterCta(String query);

  /// No description provided for @breqCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No requests} =1{1 request} other{{count} requests}}'**
  String breqCount(int count);

  /// No description provided for @breqFindRelease.
  ///
  /// In en, this message translates to:
  /// **'Find a release'**
  String get breqFindRelease;

  /// No description provided for @breqTryAnotherRelease.
  ///
  /// In en, this message translates to:
  /// **'Try another release'**
  String get breqTryAnotherRelease;

  /// No description provided for @breqApproveAndFind.
  ///
  /// In en, this message translates to:
  /// **'Approve and find a release'**
  String get breqApproveAndFind;

  /// No description provided for @breqReviewButton.
  ///
  /// In en, this message translates to:
  /// **'Review download'**
  String get breqReviewButton;

  /// No description provided for @breqStopDownload.
  ///
  /// In en, this message translates to:
  /// **'Stop download'**
  String get breqStopDownload;

  /// No description provided for @breqStopDownloadConfirm.
  ///
  /// In en, this message translates to:
  /// **'Stop this download? The request goes back to approved so another release can be picked.'**
  String get breqStopDownloadConfirm;

  /// No description provided for @breqDiscardImport.
  ///
  /// In en, this message translates to:
  /// **'Discard download'**
  String get breqDiscardImport;

  /// No description provided for @breqDiscardConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard this download? The request is marked failed and can be tried again with another release.'**
  String get breqDiscardConfirm;

  /// No description provided for @breqFileAnyway.
  ///
  /// In en, this message translates to:
  /// **'Add to library'**
  String get breqFileAnyway;

  /// No description provided for @breqFiledToast.
  ///
  /// In en, this message translates to:
  /// **'Added to the library'**
  String get breqFiledToast;

  /// No description provided for @breqDiscardedToast.
  ///
  /// In en, this message translates to:
  /// **'Download discarded'**
  String get breqDiscardedToast;

  /// No description provided for @breqStoppedToast.
  ///
  /// In en, this message translates to:
  /// **'Download stopped'**
  String get breqStoppedToast;

  /// No description provided for @breqGrabTitle.
  ///
  /// In en, this message translates to:
  /// **'Download this release?'**
  String get breqGrabTitle;

  /// No description provided for @breqGrab.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get breqGrab;

  /// No description provided for @breqGrabbed.
  ///
  /// In en, this message translates to:
  /// **'Download started'**
  String get breqGrabbed;

  /// No description provided for @breqGrabFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start that download'**
  String get breqGrabFailed;

  /// No description provided for @breqReleaseVipWarning.
  ///
  /// In en, this message translates to:
  /// **'This tracker only lets VIP accounts download it.'**
  String get breqReleaseVipWarning;

  /// No description provided for @breqReleaseNoBookFile.
  ///
  /// In en, this message translates to:
  /// **'This release has no book file BookOrbit can add to a library.'**
  String get breqReleaseNoBookFile;

  /// No description provided for @breqReleaseCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check what\'s in this release. Try again or pick another one.'**
  String get breqReleaseCheckFailed;

  /// No description provided for @breqCheckingRelease.
  ///
  /// In en, this message translates to:
  /// **'Checking the files...'**
  String get breqCheckingRelease;

  /// No description provided for @breqSearchAgain.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get breqSearchAgain;

  /// No description provided for @breqSearchTerms.
  ///
  /// In en, this message translates to:
  /// **'Search terms'**
  String get breqSearchTerms;

  /// No description provided for @breqIsbnHint.
  ///
  /// In en, this message translates to:
  /// **'Leave empty to search by title and author'**
  String get breqIsbnHint;

  /// No description provided for @breqSearchingIndexers.
  ///
  /// In en, this message translates to:
  /// **'Searching your indexers. This can take up to a minute.'**
  String get breqSearchingIndexers;

  /// No description provided for @breqReleasesFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for releases.'**
  String get breqReleasesFailed;

  /// No description provided for @breqNoSourcesSetUp.
  ///
  /// In en, this message translates to:
  /// **'No search sources are set up in BookOrbit.'**
  String get breqNoSourcesSetUp;

  /// No description provided for @breqNoSourcesOn.
  ///
  /// In en, this message translates to:
  /// **'Every search source is switched off in BookOrbit.'**
  String get breqNoSourcesOn;

  /// No description provided for @breqNoSourceCarries.
  ///
  /// In en, this message translates to:
  /// **'None of your search sources carry this kind of book.'**
  String get breqNoSourceCarries;

  /// No description provided for @breqNoReleases.
  ///
  /// In en, this message translates to:
  /// **'No releases found. Try different search terms.'**
  String get breqNoReleases;

  /// No description provided for @breqFromCache.
  ///
  /// In en, this message translates to:
  /// **'from a recent search'**
  String get breqFromCache;

  /// No description provided for @breqIndexerUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'sign-in failed'**
  String get breqIndexerUnauthorized;

  /// No description provided for @breqIndexerThrottled.
  ///
  /// In en, this message translates to:
  /// **'busy'**
  String get breqIndexerThrottled;

  /// No description provided for @breqIndexerTimeout.
  ///
  /// In en, this message translates to:
  /// **'timed out'**
  String get breqIndexerTimeout;

  /// No description provided for @breqIndexerUnreachable.
  ///
  /// In en, this message translates to:
  /// **'unreachable'**
  String get breqIndexerUnreachable;

  /// No description provided for @breqIndexerNoMedium.
  ///
  /// In en, this message translates to:
  /// **'does not carry this'**
  String get breqIndexerNoMedium;

  /// No description provided for @breqIndexerError.
  ///
  /// In en, this message translates to:
  /// **'failed'**
  String get breqIndexerError;

  /// No description provided for @breqSortBest.
  ///
  /// In en, this message translates to:
  /// **'Best match'**
  String get breqSortBest;

  /// No description provided for @breqSortSeeders.
  ///
  /// In en, this message translates to:
  /// **'Seeders'**
  String get breqSortSeeders;

  /// No description provided for @breqSortSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get breqSortSize;

  /// No description provided for @breqSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get breqSortNewest;

  /// No description provided for @breqFreeleech.
  ///
  /// In en, this message translates to:
  /// **'Freeleech'**
  String get breqFreeleech;

  /// No description provided for @breqVipOnly.
  ///
  /// In en, this message translates to:
  /// **'VIP only'**
  String get breqVipOnly;

  /// No description provided for @breqAlreadyGrabbed.
  ///
  /// In en, this message translates to:
  /// **'Downloaded before'**
  String get breqAlreadyGrabbed;

  /// No description provided for @breqReasonIsbn.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get breqReasonIsbn;

  /// No description provided for @breqReasonTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get breqReasonTitle;

  /// No description provided for @breqReasonAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get breqReasonAuthor;

  /// No description provided for @breqReasonUnknownFormat.
  ///
  /// In en, this message translates to:
  /// **'Unknown format'**
  String get breqReasonUnknownFormat;

  /// No description provided for @breqReasonExpectedSize.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get breqReasonExpectedSize;

  /// No description provided for @breqReasonSuspiciousSize.
  ///
  /// In en, this message translates to:
  /// **'Unusual size'**
  String get breqReasonSuspiciousSize;

  /// No description provided for @breqReasonFreeleech.
  ///
  /// In en, this message translates to:
  /// **'Freeleech'**
  String get breqReasonFreeleech;

  /// No description provided for @breqReasonSeveralBooks.
  ///
  /// In en, this message translates to:
  /// **'Several books'**
  String get breqReasonSeveralBooks;

  /// No description provided for @breqReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Download waiting for a check'**
  String get breqReviewTitle;

  /// No description provided for @breqReviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the download details.'**
  String get breqReviewFailed;

  /// No description provided for @breqReviewDockGone.
  ///
  /// In en, this message translates to:
  /// **'The downloaded files are no longer in the Book Dock.'**
  String get breqReviewDockGone;

  /// No description provided for @breqReviewNoLibrary.
  ///
  /// In en, this message translates to:
  /// **'This request has no library to add the book to.'**
  String get breqReviewNoLibrary;

  /// No description provided for @breqGrabFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start that download: {reason}'**
  String breqGrabFailedReason(String reason);

  /// No description provided for @breqReleaseCheckFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check what\'s in this release: {reason}'**
  String breqReleaseCheckFailedReason(String reason);

  /// No description provided for @breqReleasesFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for releases: {reason}'**
  String breqReleasesFailedReason(String reason);

  /// No description provided for @breqReviewFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the download details: {reason}'**
  String breqReviewFailedReason(String reason);

  /// No description provided for @breqReleaseCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No releases} =1{1 release} other{{count} releases}}'**
  String breqReleaseCount(int count);

  /// No description provided for @breqFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String breqFileCount(int count);

  /// No description provided for @breqReviewFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String breqReviewFiles(int count);

  /// No description provided for @breqSeeders.
  ///
  /// In en, this message translates to:
  /// **'{seeders} seeders, {leechers} leechers'**
  String breqSeeders(int seeders, int leechers);

  /// No description provided for @breqScore.
  ///
  /// In en, this message translates to:
  /// **'Score {score}'**
  String breqScore(int score);

  /// No description provided for @breqReasonPreferredFormat.
  ///
  /// In en, this message translates to:
  /// **'Preferred {format}'**
  String breqReasonPreferredFormat(String format);

  /// No description provided for @breqReasonFormat.
  ///
  /// In en, this message translates to:
  /// **'{format}'**
  String breqReasonFormat(String format);

  /// No description provided for @breqReasonSeeders.
  ///
  /// In en, this message translates to:
  /// **'{count} seeders'**
  String breqReasonSeeders(String count);

  /// No description provided for @breqReviewScore.
  ///
  /// In en, this message translates to:
  /// **'Match score {score}. Downloads scoring {threshold} or more are added on their own.'**
  String breqReviewScore(int score, int threshold);

  /// No description provided for @breqReviewRequested.
  ///
  /// In en, this message translates to:
  /// **'Requested: {value}'**
  String breqReviewRequested(String value);

  /// No description provided for @breqReviewImported.
  ///
  /// In en, this message translates to:
  /// **'Downloaded: {value}'**
  String breqReviewImported(String value);

  /// No description provided for @breqKindBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get breqKindBoth;

  /// No description provided for @breqEbookLibrary.
  ///
  /// In en, this message translates to:
  /// **'E-book library'**
  String get breqEbookLibrary;

  /// No description provided for @breqAudiobookLibrary.
  ///
  /// In en, this message translates to:
  /// **'Audiobook library'**
  String get breqAudiobookLibrary;

  /// No description provided for @breqRequestBoth.
  ///
  /// In en, this message translates to:
  /// **'Request both'**
  String get breqRequestBoth;

  /// No description provided for @breqAddMeToBoth.
  ///
  /// In en, this message translates to:
  /// **'Add me to both'**
  String get breqAddMeToBoth;

  /// No description provided for @breqRequestEbook.
  ///
  /// In en, this message translates to:
  /// **'Request e-book'**
  String get breqRequestEbook;

  /// No description provided for @breqRequestAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Request audiobook'**
  String get breqRequestAudiobook;

  /// No description provided for @breqAddMeEbook.
  ///
  /// In en, this message translates to:
  /// **'Add me to the e-book request'**
  String get breqAddMeEbook;

  /// No description provided for @breqAddMeAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Add me to the audiobook request'**
  String get breqAddMeAudiobook;

  /// No description provided for @breqPairSubmitted.
  ///
  /// In en, this message translates to:
  /// **'Requested the e-book and the audiobook'**
  String get breqPairSubmitted;

  /// No description provided for @breqPairOneJoined.
  ///
  /// In en, this message translates to:
  /// **'Requested both. One was already on its way, so you were added to that request'**
  String get breqPairOneJoined;

  /// No description provided for @breqJoinedBoth.
  ///
  /// In en, this message translates to:
  /// **'Added you to both requests'**
  String get breqJoinedBoth;

  /// No description provided for @breqJoinsOwned.
  ///
  /// In en, this message translates to:
  /// **'Requested. It will join the copy already in your library'**
  String get breqJoinsOwned;

  /// No description provided for @speedBookmarkInControls.
  ///
  /// In en, this message translates to:
  /// **'Speed & bookmark in media controls'**
  String get speedBookmarkInControls;

  /// No description provided for @speedBookmarkOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - notification shows speed & bookmark; chapter skip stays in Android Auto'**
  String get speedBookmarkOnSubtitle;

  /// No description provided for @speedBookmarkOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - notification shows chapter skip; speed & bookmark stay in Android Auto'**
  String get speedBookmarkOffSubtitle;

  /// No description provided for @lockSeekBar.
  ///
  /// In en, this message translates to:
  /// **'Lock the seek bar'**
  String get lockSeekBar;

  /// No description provided for @lockSeekBarOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - the scrubber in the notification, lockscreen and car shows progress but can\'t be dragged'**
  String get lockSeekBarOnSubtitle;

  /// No description provided for @lockSeekBarOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - drag the scrubber in the notification, lockscreen and car to jump around'**
  String get lockSeekBarOffSubtitle;

  /// No description provided for @autoRewindOnResume.
  ///
  /// In en, this message translates to:
  /// **'Auto-rewind on resume'**
  String get autoRewindOnResume;

  /// No description provided for @autoRewindOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - {min}s to {max}s based on pause length'**
  String autoRewindOnSubtitle(String min, String max);

  /// No description provided for @autoRewindOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoRewindOffSubtitle;

  /// No description provided for @rewindRange.
  ///
  /// In en, this message translates to:
  /// **'Rewind range'**
  String get rewindRange;

  /// No description provided for @rewindAfterPausedFor.
  ///
  /// In en, this message translates to:
  /// **'Rewind after paused for'**
  String get rewindAfterPausedFor;

  /// No description provided for @rewindAnyPause.
  ///
  /// In en, this message translates to:
  /// **'Any pause'**
  String get rewindAnyPause;

  /// No description provided for @rewindAlwaysLabel.
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get rewindAlwaysLabel;

  /// No description provided for @rewindAlwaysDescription.
  ///
  /// In en, this message translates to:
  /// **'Rewinds every time you resume, even after quick interruptions'**
  String get rewindAlwaysDescription;

  /// No description provided for @rewindAfterDescription.
  ///
  /// In en, this message translates to:
  /// **'Only rewinds if paused for {seconds}+ seconds'**
  String rewindAfterDescription(String seconds);

  /// No description provided for @chapterBarrier.
  ///
  /// In en, this message translates to:
  /// **'Chapter barrier'**
  String get chapterBarrier;

  /// No description provided for @chapterBarrierSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Don\'t auto-rewind past the start of the current chapter'**
  String get chapterBarrierSubtitle;

  /// No description provided for @rewindInstant.
  ///
  /// In en, this message translates to:
  /// **'Instant'**
  String get rewindInstant;

  /// No description provided for @rewindPause.
  ///
  /// In en, this message translates to:
  /// **'{duration} pause'**
  String rewindPause(String duration);

  /// No description provided for @rewindNoRewind.
  ///
  /// In en, this message translates to:
  /// **'no rewind'**
  String get rewindNoRewind;

  /// No description provided for @rewindSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s rewind'**
  String rewindSeconds(String seconds);

  /// No description provided for @sectionSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sectionSleepTimer;

  /// No description provided for @sleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get sleep;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Sleep Timer'**
  String get sleepTimer;

  /// No description provided for @shakeDuringSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Shake during sleep timer'**
  String get shakeDuringSleepTimer;

  /// No description provided for @shakeOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get shakeOff;

  /// No description provided for @shakeAddTime.
  ///
  /// In en, this message translates to:
  /// **'Add Time'**
  String get shakeAddTime;

  /// No description provided for @shakeReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get shakeReset;

  /// No description provided for @shakeAdds.
  ///
  /// In en, this message translates to:
  /// **'Shake adds'**
  String get shakeAdds;

  /// No description provided for @sleepAddAmount.
  ///
  /// In en, this message translates to:
  /// **'Add time amount'**
  String get sleepAddAmount;

  /// No description provided for @shakeAddsValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String shakeAddsValue(int minutes);

  /// No description provided for @shakeSensitivity.
  ///
  /// In en, this message translates to:
  /// **'Shake sensitivity'**
  String get shakeSensitivity;

  /// No description provided for @shakeSensitivityVeryLow.
  ///
  /// In en, this message translates to:
  /// **'Very low'**
  String get shakeSensitivityVeryLow;

  /// No description provided for @shakeSensitivityLow.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get shakeSensitivityLow;

  /// No description provided for @shakeSensitivityMedium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get shakeSensitivityMedium;

  /// No description provided for @shakeSensitivityHigh.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get shakeSensitivityHigh;

  /// No description provided for @shakeSensitivityVeryHigh.
  ///
  /// In en, this message translates to:
  /// **'Very high'**
  String get shakeSensitivityVeryHigh;

  /// No description provided for @buttonDuringSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Headphone button during wind-down'**
  String get buttonDuringSleepTimer;

  /// No description provided for @buttonDuringSleepTimerHint.
  ///
  /// In en, this message translates to:
  /// **'In the final wind-down moments, one press resets the timer instead of pausing. Double press still skips.'**
  String get buttonDuringSleepTimerHint;

  /// No description provided for @resetTimerOnPause.
  ///
  /// In en, this message translates to:
  /// **'Reset timer on pause'**
  String get resetTimerOnPause;

  /// No description provided for @resetTimerOnPauseOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Timer restarts from full duration when you resume'**
  String get resetTimerOnPauseOnSubtitle;

  /// No description provided for @resetTimerOnPauseOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Timer continues from where it left off'**
  String get resetTimerOnPauseOffSubtitle;

  /// No description provided for @fadeVolumeBeforeSleep.
  ///
  /// In en, this message translates to:
  /// **'Fade volume before sleep'**
  String get fadeVolumeBeforeSleep;

  /// No description provided for @fadeVolumeOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Gradually lowers volume during the last 30 seconds'**
  String get fadeVolumeOnSubtitle;

  /// No description provided for @fadeVolumeOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Playback stops immediately when timer ends'**
  String get fadeVolumeOffSubtitle;

  /// No description provided for @autoSleepTimer.
  ///
  /// In en, this message translates to:
  /// **'Auto sleep timer'**
  String get autoSleepTimer;

  /// No description provided for @autoSleepTimerOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{start} - {end} - {duration} min'**
  String autoSleepTimerOnSubtitle(String start, String end, int duration);

  /// No description provided for @autoSleepTimerOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Automatically start a sleep timer during a time window'**
  String get autoSleepTimerOffSubtitle;

  /// No description provided for @windowStart.
  ///
  /// In en, this message translates to:
  /// **'Window start'**
  String get windowStart;

  /// No description provided for @windowEnd.
  ///
  /// In en, this message translates to:
  /// **'Window end'**
  String get windowEnd;

  /// No description provided for @timerDuration.
  ///
  /// In en, this message translates to:
  /// **'Timer duration'**
  String get timerDuration;

  /// No description provided for @timer.
  ///
  /// In en, this message translates to:
  /// **'Timer'**
  String get timer;

  /// No description provided for @endOfChapter.
  ///
  /// In en, this message translates to:
  /// **'End of Chapter'**
  String get endOfChapter;

  /// No description provided for @startMinTimer.
  ///
  /// In en, this message translates to:
  /// **'Start {minutes} min timer'**
  String startMinTimer(int minutes);

  /// No description provided for @sleepAfterChapters.
  ///
  /// In en, this message translates to:
  /// **'Sleep after {count} {label}'**
  String sleepAfterChapters(int count, String label);

  /// No description provided for @addMoreTime.
  ///
  /// In en, this message translates to:
  /// **'Add more time'**
  String get addMoreTime;

  /// No description provided for @cancelTimer.
  ///
  /// In en, this message translates to:
  /// **'Cancel timer'**
  String get cancelTimer;

  /// No description provided for @chaptersLeftCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ch left'**
  String chaptersLeftCount(int count);

  /// No description provided for @chaptersShortCount.
  ///
  /// In en, this message translates to:
  /// **'{count} ch'**
  String chaptersShortCount(int count);

  /// No description provided for @sectionDownloadsAndStorage.
  ///
  /// In en, this message translates to:
  /// **'Downloads & Storage'**
  String get sectionDownloadsAndStorage;

  /// No description provided for @downloadOverWifiOnly.
  ///
  /// In en, this message translates to:
  /// **'Download network'**
  String get downloadOverWifiOnly;

  /// No description provided for @downloadOverWifiOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wi-Fi only'**
  String get downloadOverWifiOnSubtitle;

  /// No description provided for @downloadOverWifiOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Any connection'**
  String get downloadOverWifiOffSubtitle;

  /// No description provided for @autoDownloadOnWifi.
  ///
  /// In en, this message translates to:
  /// **'Auto-download books you start'**
  String get autoDownloadOnWifi;

  /// No description provided for @autoDownloadOnWifiInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Download Books You Start'**
  String get autoDownloadOnWifiInfoTitle;

  /// No description provided for @autoDownloadOnWifiInfoContent.
  ///
  /// In en, this message translates to:
  /// **'When you start streaming a book, the full book downloads in the background so you\'ll have it offline without starting the download yourself. These downloads follow your Download network setting above, so set it to Any connection if you want them to run on mobile data too.'**
  String get autoDownloadOnWifiInfoContent;

  /// No description provided for @autoDownloadOnWifiOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Streamed books download in the background automatically'**
  String get autoDownloadOnWifiOnSubtitle;

  /// No description provided for @autoDownloadOnWifiOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get autoDownloadOnWifiOffSubtitle;

  /// No description provided for @concurrentDownloads.
  ///
  /// In en, this message translates to:
  /// **'Concurrent downloads'**
  String get concurrentDownloads;

  /// No description provided for @autoDownload.
  ///
  /// In en, this message translates to:
  /// **'Auto-download'**
  String get autoDownload;

  /// No description provided for @autoDownloadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enable per series, podcast, playlist or collection from their detail pages'**
  String get autoDownloadSubtitle;

  /// No description provided for @autoDownloadEnabledFor.
  ///
  /// In en, this message translates to:
  /// **'Turned on for'**
  String get autoDownloadEnabledFor;

  /// No description provided for @autoDownloadEnabledForNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing yet'**
  String get autoDownloadEnabledForNone;

  /// No description provided for @autoDownloadSourceUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Not loaded yet'**
  String get autoDownloadSourceUnnamed;

  /// No description provided for @keepNext.
  ///
  /// In en, this message translates to:
  /// **'Keep next'**
  String get keepNext;

  /// No description provided for @keepNextInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep Next'**
  String get keepNextInfoTitle;

  /// No description provided for @keepNextInfoContent.
  ///
  /// In en, this message translates to:
  /// **'The number of items to keep downloaded, including the one you\'re currently listening to. For example, \"Keep next 3\" means the current book plus the next 2 in that series, podcast, playlist or collection will stay downloaded. This applies to every auto-download you turn on.'**
  String get keepNextInfoContent;

  /// No description provided for @deleteAbsorbedDownloads.
  ///
  /// In en, this message translates to:
  /// **'Delete absorbed downloads'**
  String get deleteAbsorbedDownloads;

  /// No description provided for @deleteAbsorbedDownloadsInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Absorbed Downloads'**
  String get deleteAbsorbedDownloadsInfoTitle;

  /// No description provided for @deleteAbsorbedDownloadsInfoContent.
  ///
  /// In en, this message translates to:
  /// **'When enabled, downloaded books or episodes are automatically deleted from this device after you finish them in Absorb. Finishing an item on the web or another device won’t delete its download here, unless Also when finished elsewhere is turned on.'**
  String get deleteAbsorbedDownloadsInfoContent;

  /// No description provided for @deleteAbsorbedOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Finished items are removed to save space'**
  String get deleteAbsorbedOnSubtitle;

  /// No description provided for @deleteAbsorbedOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - finished downloads kept'**
  String get deleteAbsorbedOffSubtitle;

  /// No description provided for @downloadLocation.
  ///
  /// In en, this message translates to:
  /// **'Download location'**
  String get downloadLocation;

  /// No description provided for @storageUsed.
  ///
  /// In en, this message translates to:
  /// **'Storage used'**
  String get storageUsed;

  /// No description provided for @storageUsedByDownloads.
  ///
  /// In en, this message translates to:
  /// **'{size} used by downloads'**
  String storageUsedByDownloads(String size);

  /// No description provided for @storageFreeOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{free} free of {total}'**
  String storageFreeOfTotal(String free, String total);

  /// No description provided for @manageDownloads.
  ///
  /// In en, this message translates to:
  /// **'Manage downloads'**
  String get manageDownloads;

  /// No description provided for @streamingCache.
  ///
  /// In en, this message translates to:
  /// **'Streaming cache'**
  String get streamingCache;

  /// No description provided for @streamingCacheInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Streaming Cache'**
  String get streamingCacheInfoTitle;

  /// No description provided for @streamingCacheInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Caches streamed audio to disk so it doesn\'t need to be re-downloaded if you seek back or re-listen to sections. The cache is automatically managed - oldest files are removed when the size limit is reached. This is separate from fully downloaded books.'**
  String get streamingCacheInfoContent;

  /// No description provided for @streamingCacheOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get streamingCacheOff;

  /// No description provided for @streamingCacheOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - audio is streamed without caching'**
  String get streamingCacheOffSubtitle;

  /// No description provided for @streamingCacheOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{size} MB - recently streamed audio is cached to disk'**
  String streamingCacheOnSubtitle(int size);

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear cache'**
  String get clearCache;

  /// No description provided for @streamingCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Streaming cache cleared'**
  String get streamingCacheCleared;

  /// No description provided for @sectionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get sectionLibrary;

  /// No description provided for @hideEbookOnlyTitles.
  ///
  /// In en, this message translates to:
  /// **'Hide eBook-only titles'**
  String get hideEbookOnlyTitles;

  /// No description provided for @hideEbookOnlyOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Books with no audio files are hidden'**
  String get hideEbookOnlyOnSubtitle;

  /// No description provided for @hideEbookOnlyOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - all library items shown'**
  String get hideEbookOnlyOffSubtitle;

  /// No description provided for @audibleRatings.
  ///
  /// In en, this message translates to:
  /// **'Audible ratings'**
  String get audibleRatings;

  /// No description provided for @audibleRatingsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - book details show the Audible rating'**
  String get audibleRatingsOnSubtitle;

  /// No description provided for @audibleRatingsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - no Audible lookup or stars'**
  String get audibleRatingsOffSubtitle;

  /// No description provided for @homeCardsOpenDetails.
  ///
  /// In en, this message translates to:
  /// **'Open details from Home'**
  String get homeCardsOpenDetails;

  /// No description provided for @homeCardsOpenDetailsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tapping a Continue Listening or Continue Reading card opens its details'**
  String get homeCardsOpenDetailsOnSubtitle;

  /// No description provided for @homeCardsOpenDetailsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tapping a Continue Listening or Continue Reading card picks up where you left off'**
  String get homeCardsOpenDetailsOffSubtitle;

  /// No description provided for @showGoodreadsButton.
  ///
  /// In en, this message translates to:
  /// **'Show Goodreads button'**
  String get showGoodreadsButton;

  /// No description provided for @showGoodreadsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Book detail sheet shows a link to Goodreads'**
  String get showGoodreadsOnSubtitle;

  /// No description provided for @showGoodreadsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - Goodreads button hidden'**
  String get showGoodreadsOffSubtitle;

  /// No description provided for @sectionPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get sectionPermissions;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @notificationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For download progress and playback controls'**
  String get notificationsSubtitle;

  /// No description provided for @notificationsAlreadyEnabled.
  ///
  /// In en, this message translates to:
  /// **'Notifications already enabled'**
  String get notificationsAlreadyEnabled;

  /// No description provided for @unrestrictedBattery.
  ///
  /// In en, this message translates to:
  /// **'Unrestricted battery'**
  String get unrestrictedBattery;

  /// No description provided for @unrestrictedBatterySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Prevents Android from killing background playback'**
  String get unrestrictedBatterySubtitle;

  /// No description provided for @batteryAlreadyUnrestricted.
  ///
  /// In en, this message translates to:
  /// **'Battery already unrestricted'**
  String get batteryAlreadyUnrestricted;

  /// No description provided for @sectionIssuesAndSupport.
  ///
  /// In en, this message translates to:
  /// **'Issues & Support'**
  String get sectionIssuesAndSupport;

  /// No description provided for @bugsAndFeatureRequests.
  ///
  /// In en, this message translates to:
  /// **'Bugs & Feature Requests'**
  String get bugsAndFeatureRequests;

  /// No description provided for @bugsAndFeatureRequestsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open an issue on GitHub'**
  String get bugsAndFeatureRequestsSubtitle;

  /// No description provided for @joinDiscord.
  ///
  /// In en, this message translates to:
  /// **'Join Discord'**
  String get joinDiscord;

  /// No description provided for @joinDiscordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Community, support, and updates'**
  String get joinDiscordSubtitle;

  /// No description provided for @contact.
  ///
  /// In en, this message translates to:
  /// **'Contact'**
  String get contact;

  /// No description provided for @contactSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send device info via email'**
  String get contactSubtitle;

  /// No description provided for @enableLogging.
  ///
  /// In en, this message translates to:
  /// **'Enable logging'**
  String get enableLogging;

  /// No description provided for @enableLoggingOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - logs are being captured (restart to apply)'**
  String get enableLoggingOnSubtitle;

  /// No description provided for @enableLoggingOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - no logs captured'**
  String get enableLoggingOffSubtitle;

  /// No description provided for @loggingEnabledSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Logging enabled - restart app to start capturing'**
  String get loggingEnabledSnackbar;

  /// No description provided for @loggingDisabledSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Logging disabled - restart app to stop capturing'**
  String get loggingDisabledSnackbar;

  /// No description provided for @sendLogs.
  ///
  /// In en, this message translates to:
  /// **'Export logs'**
  String get sendLogs;

  /// No description provided for @sendLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Download or share the .txt log file'**
  String get sendLogsSubtitle;

  /// No description provided for @failedToShare.
  ///
  /// In en, this message translates to:
  /// **'Failed to export: {error}'**
  String failedToShare(String error);

  /// No description provided for @clearLogs.
  ///
  /// In en, this message translates to:
  /// **'Clear logs'**
  String get clearLogs;

  /// No description provided for @logsCleared.
  ///
  /// In en, this message translates to:
  /// **'Logs cleared'**
  String get logsCleared;

  /// No description provided for @clearLogsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Clear logs?'**
  String get clearLogsQuestion;

  /// No description provided for @clearLogsContent.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone. Send them first if you might want them.'**
  String get clearLogsContent;

  /// No description provided for @appLogsView.
  ///
  /// In en, this message translates to:
  /// **'View log'**
  String get appLogsView;

  /// No description provided for @appLogsViewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Watch what the app is doing as it happens'**
  String get appLogsViewSubtitle;

  /// No description provided for @appLogsTitle.
  ///
  /// In en, this message translates to:
  /// **'App log'**
  String get appLogsTitle;

  /// No description provided for @appLogsOffNote.
  ///
  /// In en, this message translates to:
  /// **'Lines are only kept while the app is open. Turn on logging to also save them to a file.'**
  String get appLogsOffNote;

  /// No description provided for @appLogsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get appLogsEmpty;

  /// No description provided for @appLogsSave.
  ///
  /// In en, this message translates to:
  /// **'Save to file'**
  String get appLogsSave;

  /// No description provided for @logsNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No lines match'**
  String get logsNoMatch;

  /// No description provided for @logsBackToNewest.
  ///
  /// In en, this message translates to:
  /// **'Back to newest'**
  String get logsBackToNewest;

  /// No description provided for @sectionAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get sectionAdvanced;

  /// No description provided for @localServer.
  ///
  /// In en, this message translates to:
  /// **'Local server'**
  String get localServer;

  /// No description provided for @localServerInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Local Server'**
  String get localServerInfoTitle;

  /// No description provided for @localServerInfoContent.
  ///
  /// In en, this message translates to:
  /// **'If you run your Audiobookshelf server at home, you can set a local/LAN URL here. Absorb will automatically switch to the faster local connection when it detects you\'re on your home network, and fall back to your remote URL when you\'re away.'**
  String get localServerInfoContent;

  /// No description provided for @localServerOnConnectedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Connected via local server'**
  String get localServerOnConnectedSubtitle;

  /// No description provided for @localServerOnRemoteSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enabled - using remote server'**
  String get localServerOnRemoteSubtitle;

  /// No description provided for @localServerOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-switch to a LAN server on your home WiFi'**
  String get localServerOffSubtitle;

  /// No description provided for @localServerUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Local server URL'**
  String get localServerUrlLabel;

  /// No description provided for @localServerUrlHint.
  ///
  /// In en, this message translates to:
  /// **'http://192.168.1.100:13378'**
  String get localServerUrlHint;

  /// No description provided for @localServerUrlSetSnackbar.
  ///
  /// In en, this message translates to:
  /// **'Local server URL set - will connect automatically when on your home network'**
  String get localServerUrlSetSnackbar;

  /// No description provided for @disableAudioFocus.
  ///
  /// In en, this message translates to:
  /// **'Disable audio focus'**
  String get disableAudioFocus;

  /// No description provided for @disableAudioFocusInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Audio Focus'**
  String get disableAudioFocusInfoTitle;

  /// No description provided for @disableAudioFocusInfoContent.
  ///
  /// In en, this message translates to:
  /// **'By default, Android gives audio \"focus\" to one app at a time - when Absorb plays, other audio (music, videos) will pause. Disabling audio focus lets Absorb play alongside other apps. Phone calls will still pause playback regardless of this setting.'**
  String get disableAudioFocusInfoContent;

  /// No description provided for @disableAudioFocusOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - plays alongside other audio (still pauses for calls)'**
  String get disableAudioFocusOnSubtitle;

  /// No description provided for @disableAudioFocusOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - other audio pauses when Absorb plays'**
  String get disableAudioFocusOffSubtitle;

  /// No description provided for @restartRequired.
  ///
  /// In en, this message translates to:
  /// **'Restart Required'**
  String get restartRequired;

  /// No description provided for @restartRequiredContent.
  ///
  /// In en, this message translates to:
  /// **'Audio focus change requires a full restart to take effect. Close the app now?'**
  String get restartRequiredContent;

  /// No description provided for @closeApp.
  ///
  /// In en, this message translates to:
  /// **'Close App'**
  String get closeApp;

  /// No description provided for @trustAllCertificates.
  ///
  /// In en, this message translates to:
  /// **'Trust all certificates'**
  String get trustAllCertificates;

  /// No description provided for @trustAllCertificatesInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Self-signed Certificates'**
  String get trustAllCertificatesInfoTitle;

  /// No description provided for @mp3IndexSeeking.
  ///
  /// In en, this message translates to:
  /// **'MP3 index seeking'**
  String get mp3IndexSeeking;

  /// No description provided for @mp3IndexSeekingInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'MP3 Index Seeking'**
  String get mp3IndexSeekingInfoTitle;

  /// No description provided for @mp3IndexSeekingInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Only enable this if you have MP3 files that don\'t seek to the right position. Inaccurate seeking usually comes from variable bitrate (VBR) MP3s. Index seeking builds an exact time map as the file is read, so jumping near the end of a large MP3 can take a moment - especially when streaming, since the file has to be read up to that point. Takes effect the next time a book or podcast episode starts.'**
  String get mp3IndexSeekingInfoContent;

  /// No description provided for @mp3IndexSeekingOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - exact seeking for VBR MP3 files'**
  String get mp3IndexSeekingOnSubtitle;

  /// No description provided for @mp3IndexSeekingOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - normal seeking'**
  String get mp3IndexSeekingOffSubtitle;

  /// No description provided for @trustAllCertificatesInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Enable this if your Audiobookshelf server uses a self-signed certificate or a custom root CA. When enabled, Absorb will skip TLS certificate verification for all connections. Only enable this if you trust your network.'**
  String get trustAllCertificatesInfoContent;

  /// No description provided for @trustAllCertificatesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - accepting all certificates'**
  String get trustAllCertificatesOnSubtitle;

  /// No description provided for @trustAllCertificatesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - only trusted certificates accepted'**
  String get trustAllCertificatesOffSubtitle;

  /// No description provided for @supportTheDev.
  ///
  /// In en, this message translates to:
  /// **'Support the Dev'**
  String get supportTheDev;

  /// No description provided for @buyMeACoffee.
  ///
  /// In en, this message translates to:
  /// **'Buy me a book'**
  String get buyMeACoffee;

  /// No description provided for @appVersionFormat.
  ///
  /// In en, this message translates to:
  /// **'Absorb v{version}'**
  String appVersionFormat(String version);

  /// Shown after the version on beta builds, e.g. 1.9.3+240 (Beta 6)
  ///
  /// In en, this message translates to:
  /// **'Beta {number}'**
  String betaLabel(int number);

  /// No description provided for @appVersionWithServerFormat.
  ///
  /// In en, this message translates to:
  /// **'Absorb v{version}  -  Server {serverVersion}'**
  String appVersionWithServerFormat(String version, String serverVersion);

  /// No description provided for @backupAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupAndRestore;

  /// No description provided for @backupAndRestoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save or restore all your settings to a file'**
  String get backupAndRestoreSubtitle;

  /// No description provided for @backUp.
  ///
  /// In en, this message translates to:
  /// **'Back up'**
  String get backUp;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @allBookmarks.
  ///
  /// In en, this message translates to:
  /// **'All Bookmarks'**
  String get allBookmarks;

  /// No description provided for @allBookmarksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View bookmarks across all books'**
  String get allBookmarksSubtitle;

  /// No description provided for @switchAccount.
  ///
  /// In en, this message translates to:
  /// **'Switch Account'**
  String get switchAccount;

  /// No description provided for @addAccount.
  ///
  /// In en, this message translates to:
  /// **'Add Account'**
  String get addAccount;

  /// No description provided for @logOut.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get logOut;

  /// No description provided for @includeLoginInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Include login info?'**
  String get includeLoginInfoTitle;

  /// No description provided for @includeLoginInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Would you like to include login credentials for all your saved accounts in the backup?\n\nThis makes it easy to restore on a new device, but the file will contain your auth tokens.'**
  String get includeLoginInfoContent;

  /// No description provided for @noSettingsOnly.
  ///
  /// In en, this message translates to:
  /// **'No, settings only'**
  String get noSettingsOnly;

  /// No description provided for @yesIncludeAccounts.
  ///
  /// In en, this message translates to:
  /// **'Yes, include accounts'**
  String get yesIncludeAccounts;

  /// No description provided for @backupSavedWithAccounts.
  ///
  /// In en, this message translates to:
  /// **'Backup saved (with accounts)'**
  String get backupSavedWithAccounts;

  /// No description provided for @backupSavedSettingsOnly.
  ///
  /// In en, this message translates to:
  /// **'Backup saved (settings only)'**
  String get backupSavedSettingsOnly;

  /// No description provided for @backupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed: {error}'**
  String backupFailed(String error);

  /// No description provided for @restoreBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Restore backup?'**
  String get restoreBackupTitle;

  /// No description provided for @restoreBackupContent.
  ///
  /// In en, this message translates to:
  /// **'This will replace all your current settings with the backup values.'**
  String get restoreBackupContent;

  /// No description provided for @fromAbsorbVersion.
  ///
  /// In en, this message translates to:
  /// **'From Absorb v{version}'**
  String fromAbsorbVersion(String version);

  /// No description provided for @restoreAccountsChip.
  ///
  /// In en, this message translates to:
  /// **'{count} account(s)'**
  String restoreAccountsChip(int count);

  /// No description provided for @restoreBookmarksChip.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks for {count} book(s)'**
  String restoreBookmarksChip(int count);

  /// No description provided for @restoreCustomHeadersChip.
  ///
  /// In en, this message translates to:
  /// **'Custom headers'**
  String get restoreCustomHeadersChip;

  /// No description provided for @invalidBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Invalid backup file'**
  String get invalidBackupFile;

  /// No description provided for @settingsRestoredSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Settings restored successfully'**
  String get settingsRestoredSuccessfully;

  /// No description provided for @restoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Restore failed: {error}'**
  String restoreFailed(String error);

  /// No description provided for @logOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out?'**
  String get logOutTitle;

  /// No description provided for @logOutContent.
  ///
  /// In en, this message translates to:
  /// **'This will sign you out. Your downloads will stay on this device.'**
  String get logOutContent;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get signOut;

  /// No description provided for @changePasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Change Password'**
  String get changePasswordTitle;

  /// No description provided for @changePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your Audiobookshelf password safely'**
  String get changePasswordSubtitle;

  /// No description provided for @currentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get newPassword;

  /// No description provided for @confirmNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm new password'**
  String get confirmNewPassword;

  /// No description provided for @passwordChangeEffect.
  ///
  /// In en, this message translates to:
  /// **'Changing your password signs out your other Audiobookshelf sessions. This device stays signed in.'**
  String get passwordChangeEffect;

  /// No description provided for @passwordFieldsRequired.
  ///
  /// In en, this message translates to:
  /// **'Fill in all password fields'**
  String get passwordFieldsRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'New passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @passwordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Other signed-in devices were disconnected.'**
  String get passwordChanged;

  /// No description provided for @passwordInvalid.
  ///
  /// In en, this message translates to:
  /// **'The current password is incorrect'**
  String get passwordInvalid;

  /// No description provided for @passwordChangeUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This server version does not support safe password changes in Absorb'**
  String get passwordChangeUnsupported;

  /// No description provided for @passwordChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change your password'**
  String get passwordChangeFailed;

  /// No description provided for @otherUserPasswordResetWarning.
  ///
  /// In en, this message translates to:
  /// **'Changing this password signs the user out on every device.'**
  String get otherUserPasswordResetWarning;

  /// No description provided for @manageSessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Signed-in Devices'**
  String get manageSessionsTitle;

  /// No description provided for @manageSessionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Review and remove Audiobookshelf sessions'**
  String get manageSessionsSubtitle;

  /// No description provided for @sessionsCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current device'**
  String get sessionsCurrent;

  /// No description provided for @sessionsUnknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get sessionsUnknownDevice;

  /// No description provided for @sessionsLastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {date}'**
  String sessionsLastActive(String date);

  /// No description provided for @sessionsNone.
  ///
  /// In en, this message translates to:
  /// **'No active sessions'**
  String get sessionsNone;

  /// No description provided for @sessionsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sessionsLoadMore;

  /// No description provided for @sessionsUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Session management requires Audiobookshelf 2.36 or newer.'**
  String get sessionsUnsupported;

  /// No description provided for @sessionsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load signed-in devices'**
  String get sessionsLoadFailed;

  /// No description provided for @sessionsLegacyNotice.
  ///
  /// In en, this message translates to:
  /// **'This login does not have a refresh session, so Absorb cannot identify this device in the list.'**
  String get sessionsLegacyNotice;

  /// No description provided for @sessionsRemove.
  ///
  /// In en, this message translates to:
  /// **'Sign out device'**
  String get sessionsRemove;

  /// No description provided for @sessionsRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out this device?'**
  String get sessionsRemoveTitle;

  /// No description provided for @sessionsRemoveContent.
  ///
  /// In en, this message translates to:
  /// **'This removes its refresh session. Its current access may keep working until that short-lived token expires.'**
  String get sessionsRemoveContent;

  /// No description provided for @sessionsRemoved.
  ///
  /// In en, this message translates to:
  /// **'Device signed out'**
  String get sessionsRemoved;

  /// No description provided for @sessionsRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not sign out that device'**
  String get sessionsRemoveFailed;

  /// No description provided for @sessionsSignOutAll.
  ///
  /// In en, this message translates to:
  /// **'Sign out all devices'**
  String get sessionsSignOutAll;

  /// No description provided for @sessionsSignOutAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out everywhere?'**
  String get sessionsSignOutAllTitle;

  /// No description provided for @sessionsSignOutAllContent.
  ///
  /// In en, this message translates to:
  /// **'This removes every refresh session, including this device. Existing access tokens may work until they expire.'**
  String get sessionsSignOutAllContent;

  /// No description provided for @podcastScheduleServerTime.
  ///
  /// In en, this message translates to:
  /// **'Schedule uses server time ({timeZone})'**
  String podcastScheduleServerTime(String timeZone);

  /// No description provided for @podcastScheduleServerTimeUnknown.
  ///
  /// In en, this message translates to:
  /// **'Schedule uses server time'**
  String get podcastScheduleServerTimeUnknown;

  /// No description provided for @editServerAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Server Address'**
  String get editServerAddressTitle;

  /// No description provided for @editServerAddressSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update the address for {username}. Use this if your server\'s address changed - it\'s still the same server, just a new URL. Your stats and downloads are kept.'**
  String editServerAddressSubtitle(String username);

  /// No description provided for @editServerAddressField.
  ///
  /// In en, this message translates to:
  /// **'Server Address'**
  String get editServerAddressField;

  /// No description provided for @editServerAddressUpdated.
  ///
  /// In en, this message translates to:
  /// **'Server address updated'**
  String get editServerAddressUpdated;

  /// No description provided for @editServerAddressFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update server address'**
  String get editServerAddressFailed;

  /// No description provided for @editServerAddressAction.
  ///
  /// In en, this message translates to:
  /// **'Edit server address'**
  String get editServerAddressAction;

  /// No description provided for @editServerConnectionTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Server Connection'**
  String get editServerConnectionTitle;

  /// No description provided for @editServerConnectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update the server address and custom headers for {username}. Your stats and downloads are kept.'**
  String editServerConnectionSubtitle(String username);

  /// No description provided for @editServerConnectionAction.
  ///
  /// In en, this message translates to:
  /// **'Edit server connection'**
  String get editServerConnectionAction;

  /// No description provided for @editServerConnectionUpdated.
  ///
  /// In en, this message translates to:
  /// **'Server connection updated'**
  String get editServerConnectionUpdated;

  /// No description provided for @editServerConnectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update server connection'**
  String get editServerConnectionFailed;

  /// No description provided for @editCustomHeadersDescription.
  ///
  /// In en, this message translates to:
  /// **'Used for Cloudflare tunnels or reverse proxies. These headers apply only to this saved account.'**
  String get editCustomHeadersDescription;

  /// No description provided for @removeAccountAction.
  ///
  /// In en, this message translates to:
  /// **'Remove account'**
  String get removeAccountAction;

  /// No description provided for @removeAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Account?'**
  String get removeAccountTitle;

  /// No description provided for @removeAccountContent.
  ///
  /// In en, this message translates to:
  /// **'Remove {username} on {server} from saved accounts?\n\nYou can always add it back later by signing in again.'**
  String removeAccountContent(String username, String server);

  /// No description provided for @switchAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Switch Account?'**
  String get switchAccountTitle;

  /// No description provided for @switchAccountContent.
  ///
  /// In en, this message translates to:
  /// **'Switch to {username} on {server}?\n\nYour current playback will be stopped and the app will reload with the other account\'s data.'**
  String switchAccountContent(String username, String server);

  /// No description provided for @switchButton.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get switchButton;

  /// No description provided for @downloadLocationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Location'**
  String get downloadLocationSheetTitle;

  /// No description provided for @downloadLocationSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose where audiobooks are saved'**
  String get downloadLocationSheetSubtitle;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @existingDownloadsWarning.
  ///
  /// In en, this message translates to:
  /// **'Existing downloads stay in their current location. Only new downloads use the new path.'**
  String get existingDownloadsWarning;

  /// No description provided for @chooseFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose folder'**
  String get chooseFolder;

  /// No description provided for @openFolder.
  ///
  /// In en, this message translates to:
  /// **'Open folder'**
  String get openFolder;

  /// No description provided for @chooseDownloadFolder.
  ///
  /// In en, this message translates to:
  /// **'Choose download folder'**
  String get chooseDownloadFolder;

  /// No description provided for @storagePermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Storage permission permanently denied - enable it in app settings'**
  String get storagePermissionDenied;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get openSettings;

  /// No description provided for @storagePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Storage permission is required for custom download locations'**
  String get storagePermissionRequired;

  /// No description provided for @cannotWriteToFolder.
  ///
  /// In en, this message translates to:
  /// **'Cannot write to that folder - choose another location or grant file access in system settings'**
  String get cannotWriteToFolder;

  /// No description provided for @downloadLocationSetTo.
  ///
  /// In en, this message translates to:
  /// **'Download location set to {label}'**
  String downloadLocationSetTo(String label);

  /// No description provided for @resetToDefault.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get resetToDefault;

  /// No description provided for @resetToDefaultStorage.
  ///
  /// In en, this message translates to:
  /// **'Reset to default storage'**
  String get resetToDefaultStorage;

  /// No description provided for @legacyDownloadsNotice.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download is in an old custom folder that can no longer be opened. Re-download it or dismiss this notice.} other{{count} downloads are in an old custom folder that can no longer be opened. Re-download them or dismiss this notice.}}'**
  String legacyDownloadsNotice(int count);

  /// No description provided for @redownload.
  ///
  /// In en, this message translates to:
  /// **'Re-download'**
  String get redownload;

  /// No description provided for @redownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Re-downloading'**
  String get redownloadStarted;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @tipsAndHiddenFeatures.
  ///
  /// In en, this message translates to:
  /// **'Tips & Hidden Features'**
  String get tipsAndHiddenFeatures;

  /// No description provided for @tipsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Get the most out of Absorb'**
  String get tipsSubtitle;

  /// No description provided for @adminTitle.
  ///
  /// In en, this message translates to:
  /// **'Server Admin'**
  String get adminTitle;

  /// No description provided for @adminTasksTitle.
  ///
  /// In en, this message translates to:
  /// **'Server activity'**
  String get adminTasksTitle;

  /// No description provided for @adminTasksRunning.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 task running} other{{count} tasks running}}'**
  String adminTasksRunning(int count);

  /// No description provided for @adminTasksRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent server activity'**
  String get adminTasksRecent;

  /// No description provided for @adminTasksEmpty.
  ///
  /// In en, this message translates to:
  /// **'No server tasks are running'**
  String get adminTasksEmpty;

  /// No description provided for @adminTaskScanSummary.
  ///
  /// In en, this message translates to:
  /// **'{added} added - {updated} updated - {missing} missing'**
  String adminTaskScanSummary(int added, int updated, int missing);

  /// No description provided for @adminServer.
  ///
  /// In en, this message translates to:
  /// **'Server'**
  String get adminServer;

  /// No description provided for @adminVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get adminVersion;

  /// No description provided for @adminUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get adminUsers;

  /// No description provided for @adminOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get adminOnline;

  /// No description provided for @adminBackup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get adminBackup;

  /// No description provided for @adminPurgeCache.
  ///
  /// In en, this message translates to:
  /// **'Purge Cache'**
  String get adminPurgeCache;

  /// No description provided for @adminManage.
  ///
  /// In en, this message translates to:
  /// **'Manage'**
  String get adminManage;

  /// No description provided for @adminUsersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{userCount} accounts - {onlineCount} online'**
  String adminUsersSubtitle(int userCount, int onlineCount);

  /// No description provided for @adminPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get adminPodcasts;

  /// No description provided for @adminPodcastsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search, add & manage shows'**
  String get adminPodcastsSubtitle;

  /// No description provided for @adminScan.
  ///
  /// In en, this message translates to:
  /// **'Scan'**
  String get adminScan;

  /// No description provided for @adminScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get adminScanning;

  /// No description provided for @adminMatchAll.
  ///
  /// In en, this message translates to:
  /// **'Match All'**
  String get adminMatchAll;

  /// No description provided for @adminMatching.
  ///
  /// In en, this message translates to:
  /// **'Matching...'**
  String get adminMatching;

  /// No description provided for @adminMatchAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Match All Items?'**
  String get adminMatchAllTitle;

  /// No description provided for @adminMatchAllContent.
  ///
  /// In en, this message translates to:
  /// **'Match metadata for all items in {name}? This can take a while.'**
  String adminMatchAllContent(String name);

  /// No description provided for @adminScanStarted.
  ///
  /// In en, this message translates to:
  /// **'Scan started for {name}'**
  String adminScanStarted(String name);

  /// No description provided for @adminBackupCreated.
  ///
  /// In en, this message translates to:
  /// **'Backup created'**
  String get adminBackupCreated;

  /// No description provided for @adminBackupFailed.
  ///
  /// In en, this message translates to:
  /// **'Backup failed'**
  String get adminBackupFailed;

  /// No description provided for @adminCachePurged.
  ///
  /// In en, this message translates to:
  /// **'Cache purged'**
  String get adminCachePurged;

  /// No description provided for @adminRmab.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook'**
  String get adminRmab;

  /// No description provided for @adminRmabSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open in app'**
  String get adminRmabSubtitle;

  /// No description provided for @adminRmabAdd.
  ///
  /// In en, this message translates to:
  /// **'Add ReadMeABook integration'**
  String get adminRmabAdd;

  /// No description provided for @adminRmabUrlTitle.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook URL'**
  String get adminRmabUrlTitle;

  /// No description provided for @adminRmabUrlHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste your URL with login token. Generate one in RMAB, Admin, Users.'**
  String get adminRmabUrlHelp;

  /// No description provided for @adminRmabUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://rmab.example.com/?token=...'**
  String get adminRmabUrlHint;

  /// No description provided for @adminRmabInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http(s) URL'**
  String get adminRmabInvalidUrl;

  /// No description provided for @adminRmabSaved.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook saved'**
  String get adminRmabSaved;

  /// No description provided for @adminRmabRemoved.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook removed'**
  String get adminRmabRemoved;

  /// No description provided for @adminRmabReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get adminRmabReload;

  /// No description provided for @adminRmabLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load ReadMeABook. Check your URL.'**
  String get adminRmabLoadFailed;

  /// No description provided for @adminRmabConnected.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get adminRmabConnected;

  /// No description provided for @adminRmabAskAdmin.
  ///
  /// In en, this message translates to:
  /// **'Get a login URL from your server admin'**
  String get adminRmabAskAdmin;

  /// No description provided for @adminRmabUrlHelpUser.
  ///
  /// In en, this message translates to:
  /// **'Get a login URL from your server admin. They generate one in RMAB > Admin > Users.'**
  String get adminRmabUrlHelpUser;

  /// No description provided for @adminRmabSettingsInfo.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook is a self-hosted service for requesting and downloading audiobooks. It must be installed and set up by your server admin.'**
  String get adminRmabSettingsInfo;

  /// No description provided for @rmabConfigTitle.
  ///
  /// In en, this message translates to:
  /// **'Connect ReadMeABook'**
  String get rmabConfigTitle;

  /// No description provided for @rmabConfigExplainerAdmin.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook is a self-hosted service for requesting audiobooks. Generate an API token in RMAB under Admin Dashboard > Settings > API, then paste the server URL and token below. Absorb doesn\'t host or download any content, it just sends requests to your server.'**
  String get rmabConfigExplainerAdmin;

  /// No description provided for @rmabConfigExplainerUser.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook is a self-hosted service for requesting audiobooks. Ask your server admin for the RMAB URL and an API token. Absorb doesn\'t host or download any content, it just sends requests to your server.'**
  String get rmabConfigExplainerUser;

  /// No description provided for @rmabConfigLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more about ReadMeABook'**
  String get rmabConfigLearnMore;

  /// No description provided for @rmabConfigBaseUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'RMAB server URL'**
  String get rmabConfigBaseUrlLabel;

  /// No description provided for @rmabConfigBaseUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://rmab.example.com'**
  String get rmabConfigBaseUrlHint;

  /// No description provided for @rmabConfigTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'API token'**
  String get rmabConfigTokenLabel;

  /// No description provided for @rmabConfigTokenHint.
  ///
  /// In en, this message translates to:
  /// **'rmab_...'**
  String get rmabConfigTokenHint;

  /// No description provided for @rmabConfigLegacyUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Web UI login URL (optional)'**
  String get rmabConfigLegacyUrlLabel;

  /// No description provided for @rmabConfigLegacyUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://rmab.example.com/?token=...'**
  String get rmabConfigLegacyUrlHint;

  /// No description provided for @rmabConfigLegacyUrlHelp.
  ///
  /// In en, this message translates to:
  /// **'Paste your auto-login URL so \'Open in browser view\' lands you signed in. Leave blank to use a regular login.'**
  String get rmabConfigLegacyUrlHelp;

  /// No description provided for @rmabConfigHeadersHelp.
  ///
  /// In en, this message translates to:
  /// **'Extra headers sent with every ReadMeABook request, for reverse proxies like Cloudflare Access.'**
  String get rmabConfigHeadersHelp;

  /// No description provided for @rmabConfigConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect'**
  String get rmabConfigConnect;

  /// No description provided for @rmabConfigDisconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get rmabConfigDisconnect;

  /// No description provided for @rmabConfigOpenWebView.
  ///
  /// In en, this message translates to:
  /// **'Open in browser view'**
  String get rmabConfigOpenWebView;

  /// No description provided for @rmabConfigConnectedAs.
  ///
  /// In en, this message translates to:
  /// **'Connected as {name}'**
  String rmabConfigConnectedAs(String name);

  /// No description provided for @rmabConfigErrorInvalidUrl.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid http(s) URL'**
  String get rmabConfigErrorInvalidUrl;

  /// No description provided for @rmabConfigErrorMissingToken.
  ///
  /// In en, this message translates to:
  /// **'Enter your API token'**
  String get rmabConfigErrorMissingToken;

  /// No description provided for @rmabConfigErrorUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Token rejected by server'**
  String get rmabConfigErrorUnauthorized;

  /// No description provided for @rmabConfigErrorForbidden.
  ///
  /// In en, this message translates to:
  /// **'This token isn\'t allowed for that action'**
  String get rmabConfigErrorForbidden;

  /// No description provided for @rmabConfigErrorNetwork.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach RMAB. Check the URL.'**
  String get rmabConfigErrorNetwork;

  /// No description provided for @rmabConfigErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t connect'**
  String get rmabConfigErrorGeneric;

  /// No description provided for @rmabConfigSavedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook connected'**
  String get rmabConfigSavedSnackbar;

  /// No description provided for @rmabConfigDisconnectedSnackbar.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook disconnected'**
  String get rmabConfigDisconnectedSnackbar;

  /// No description provided for @rmabRequestCta.
  ///
  /// In en, this message translates to:
  /// **'Request via ReadMeABook'**
  String get rmabRequestCta;

  /// No description provided for @rmabSearchHeader.
  ///
  /// In en, this message translates to:
  /// **'Request via ReadMeABook'**
  String get rmabSearchHeader;

  /// No description provided for @rmabSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search by title or author'**
  String get rmabSearchHint;

  /// No description provided for @rmabSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No matches on your ReadMeABook server'**
  String get rmabSearchEmpty;

  /// No description provided for @rmabSearchError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search ReadMeABook'**
  String get rmabSearchError;

  /// No description provided for @rmabSearchPrompt.
  ///
  /// In en, this message translates to:
  /// **'Type a title or author to search'**
  String get rmabSearchPrompt;

  /// No description provided for @rmabSearchFooterPrompt.
  ///
  /// In en, this message translates to:
  /// **'Looking for something else?'**
  String get rmabSearchFooterPrompt;

  /// No description provided for @rmabSearchFooterCta.
  ///
  /// In en, this message translates to:
  /// **'Search ReadMeABook for \"{query}\"'**
  String rmabSearchFooterCta(String query);

  /// No description provided for @rmabBookDetailExplainer.
  ///
  /// In en, this message translates to:
  /// **'This request will be sent through your ReadMeABook server. The admin will review and process it. You can track it under My Requests on the ReadMeABook tile.'**
  String get rmabBookDetailExplainer;

  /// No description provided for @rmabBookAlreadyAvailable.
  ///
  /// In en, this message translates to:
  /// **'Already in your library'**
  String get rmabBookAlreadyAvailable;

  /// No description provided for @rmabBookAlreadyRequested.
  ///
  /// In en, this message translates to:
  /// **'Already requested'**
  String get rmabBookAlreadyRequested;

  /// No description provided for @rmabRequestSubmitting.
  ///
  /// In en, this message translates to:
  /// **'Submitting…'**
  String get rmabRequestSubmitting;

  /// No description provided for @rmabRequestSent.
  ///
  /// In en, this message translates to:
  /// **'Request sent'**
  String get rmabRequestSent;

  /// No description provided for @rmabRequestErrorAlreadyAvailable.
  ///
  /// In en, this message translates to:
  /// **'Already in your library'**
  String get rmabRequestErrorAlreadyAvailable;

  /// No description provided for @rmabRequestErrorBeingProcessed.
  ///
  /// In en, this message translates to:
  /// **'Already being processed'**
  String get rmabRequestErrorBeingProcessed;

  /// No description provided for @rmabRequestErrorDuplicate.
  ///
  /// In en, this message translates to:
  /// **'You\'ve already requested this'**
  String get rmabRequestErrorDuplicate;

  /// No description provided for @rmabRequestErrorValidation.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the request'**
  String get rmabRequestErrorValidation;

  /// No description provided for @rmabRequestErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'Token user no longer exists. Reconnect ReadMeABook.'**
  String get rmabRequestErrorUserNotFound;

  /// No description provided for @rmabRequestErrorIgnored.
  ///
  /// In en, this message translates to:
  /// **'This book is on your ignore list'**
  String get rmabRequestErrorIgnored;

  /// No description provided for @rmabRequestErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the request'**
  String get rmabRequestErrorGeneric;

  /// No description provided for @rmabRequestErrorTokenRejected.
  ///
  /// In en, this message translates to:
  /// **'Token rejected by server. Reconnect ReadMeABook.'**
  String get rmabRequestErrorTokenRejected;

  /// No description provided for @rmabMyRequestsTab.
  ///
  /// In en, this message translates to:
  /// **'My Requests'**
  String get rmabMyRequestsTab;

  /// No description provided for @rmabSetupTab.
  ///
  /// In en, this message translates to:
  /// **'Setup'**
  String get rmabSetupTab;

  /// No description provided for @rmabMyRequestsEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t requested any books yet'**
  String get rmabMyRequestsEmpty;

  /// No description provided for @rmabMyRequestsError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load requests'**
  String get rmabMyRequestsError;

  /// No description provided for @rmabMyRequestsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get rmabMyRequestsRefresh;

  /// No description provided for @rmabRequestDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Request details'**
  String get rmabRequestDetailTitle;

  /// No description provided for @rmabRequestDetailStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get rmabRequestDetailStatus;

  /// No description provided for @rmabRequestDetailRequestedOn.
  ///
  /// In en, this message translates to:
  /// **'Requested on'**
  String get rmabRequestDetailRequestedOn;

  /// No description provided for @rmabRequestDetailCompletedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed on'**
  String get rmabRequestDetailCompletedOn;

  /// No description provided for @rmabRequestDetailProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get rmabRequestDetailProgress;

  /// No description provided for @rmabStatusActive.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get rmabStatusActive;

  /// No description provided for @rmabStatusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get rmabStatusWaiting;

  /// No description provided for @rmabStatusAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get rmabStatusAvailable;

  /// No description provided for @rmabStatusDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get rmabStatusDownloaded;

  /// No description provided for @rmabStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get rmabStatusFailed;

  /// No description provided for @rmabStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get rmabStatusCancelled;

  /// No description provided for @rmabStatusDenied.
  ///
  /// In en, this message translates to:
  /// **'Denied'**
  String get rmabStatusDenied;

  /// No description provided for @rmabStatusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get rmabStatusUnknown;

  /// No description provided for @narratedBy.
  ///
  /// In en, this message translates to:
  /// **'Narrated by {narrator}'**
  String narratedBy(String narrator);

  /// No description provided for @onAudible.
  ///
  /// In en, this message translates to:
  /// **'on Audible'**
  String get onAudible;

  /// No description provided for @percentComplete.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String percentComplete(String percent);

  /// No description provided for @absorbing.
  ///
  /// In en, this message translates to:
  /// **'Absorbing...'**
  String get absorbing;

  /// No description provided for @absorbAgain.
  ///
  /// In en, this message translates to:
  /// **'Absorb Again'**
  String get absorbAgain;

  /// No description provided for @absorb.
  ///
  /// In en, this message translates to:
  /// **'Absorb'**
  String get absorb;

  /// No description provided for @ebookOnlyNoAudio.
  ///
  /// In en, this message translates to:
  /// **'eBook Only - No Audio'**
  String get ebookOnlyNoAudio;

  /// No description provided for @absorbAudioNotDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Audio not downloaded'**
  String get absorbAudioNotDownloaded;

  /// No description provided for @absorbAudioNotDownloadedEbookOnly.
  ///
  /// In en, this message translates to:
  /// **'Audio not downloaded, ebook only'**
  String get absorbAudioNotDownloadedEbookOnly;

  /// No description provided for @fullyAbsorbed.
  ///
  /// In en, this message translates to:
  /// **'Fully Absorbed'**
  String get fullyAbsorbed;

  /// No description provided for @fullyAbsorbAction.
  ///
  /// In en, this message translates to:
  /// **'Fully Absorb'**
  String get fullyAbsorbAction;

  /// No description provided for @fullyAbsorbAllAction.
  ///
  /// In en, this message translates to:
  /// **'Fully Absorb All'**
  String get fullyAbsorbAllAction;

  /// No description provided for @removeFromAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Remove from Absorbing'**
  String get removeFromAbsorbing;

  /// No description provided for @addToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Add to Absorbing'**
  String get addToAbsorbing;

  /// No description provided for @absorbNext.
  ///
  /// In en, this message translates to:
  /// **'Absorb Next'**
  String get absorbNext;

  /// No description provided for @absorbNextAdded.
  ///
  /// In en, this message translates to:
  /// **'Up next in Absorbing'**
  String get absorbNextAdded;

  /// No description provided for @absorbLast.
  ///
  /// In en, this message translates to:
  /// **'Absorb Last'**
  String get absorbLast;

  /// No description provided for @absorbNextHint.
  ///
  /// In en, this message translates to:
  /// **'Right after what\'s playing now'**
  String get absorbNextHint;

  /// No description provided for @absorbLastHint.
  ///
  /// In en, this message translates to:
  /// **'At the end of the list'**
  String get absorbLastHint;

  /// No description provided for @removedFromAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Removed from Absorbing'**
  String get removedFromAbsorbing;

  /// No description provided for @addedToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Added to Absorbing'**
  String get addedToAbsorbing;

  /// No description provided for @removeFromContinueListening.
  ///
  /// In en, this message translates to:
  /// **'Remove from Continue Listening'**
  String get removeFromContinueListening;

  /// No description provided for @removedFromContinueListening.
  ///
  /// In en, this message translates to:
  /// **'Removed from Continue Listening'**
  String get removedFromContinueListening;

  /// No description provided for @removeFromContinueReading.
  ///
  /// In en, this message translates to:
  /// **'Remove from Continue Reading'**
  String get removeFromContinueReading;

  /// No description provided for @removedFromContinueReading.
  ///
  /// In en, this message translates to:
  /// **'Removed from Continue Reading'**
  String get removedFromContinueReading;

  /// No description provided for @sessionAdd.
  ///
  /// In en, this message translates to:
  /// **'Add session'**
  String get sessionAdd;

  /// No description provided for @sessionListenedFor.
  ///
  /// In en, this message translates to:
  /// **'Listened {duration}'**
  String sessionListenedFor(String duration);

  /// No description provided for @sessionReadFor.
  ///
  /// In en, this message translates to:
  /// **'Read {duration}'**
  String sessionReadFor(String duration);

  /// No description provided for @sessionStartLabel.
  ///
  /// In en, this message translates to:
  /// **'Started at'**
  String get sessionStartLabel;

  /// No description provided for @sessionAdded.
  ///
  /// In en, this message translates to:
  /// **'Session added'**
  String get sessionAdded;

  /// No description provided for @sessionAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not add the session'**
  String get sessionAddFailed;

  /// No description provided for @removeSeriesFromContinueSeries.
  ///
  /// In en, this message translates to:
  /// **'Remove from Continue Series'**
  String get removeSeriesFromContinueSeries;

  /// No description provided for @removedSeriesFromContinueSeries.
  ///
  /// In en, this message translates to:
  /// **'Removed from Continue Series'**
  String get removedSeriesFromContinueSeries;

  /// No description provided for @couldNotUpdate.
  ///
  /// In en, this message translates to:
  /// **'Could not update, try again'**
  String get couldNotUpdate;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get addToPlaylist;

  /// No description provided for @addToCollection.
  ///
  /// In en, this message translates to:
  /// **'Add to Collection'**
  String get addToCollection;

  /// No description provided for @downloadEbook.
  ///
  /// In en, this message translates to:
  /// **'Download eBook'**
  String get downloadEbook;

  /// No description provided for @downloadEbookAgain.
  ///
  /// In en, this message translates to:
  /// **'Download eBook Again'**
  String get downloadEbookAgain;

  /// No description provided for @resetProgress.
  ///
  /// In en, this message translates to:
  /// **'Reset Progress'**
  String get resetProgress;

  /// No description provided for @lookupLocalMetadata.
  ///
  /// In en, this message translates to:
  /// **'Lookup Local Metadata'**
  String get lookupLocalMetadata;

  /// No description provided for @reLookupLocalMetadata.
  ///
  /// In en, this message translates to:
  /// **'Re-Lookup Local Metadata'**
  String get reLookupLocalMetadata;

  /// No description provided for @clearLocalMetadata.
  ///
  /// In en, this message translates to:
  /// **'Clear Local Metadata'**
  String get clearLocalMetadata;

  /// No description provided for @searchOnGoodreads.
  ///
  /// In en, this message translates to:
  /// **'Search on Goodreads'**
  String get searchOnGoodreads;

  /// No description provided for @editServerDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Server Details'**
  String get editServerDetails;

  /// No description provided for @encodeTab.
  ///
  /// In en, this message translates to:
  /// **'Encode'**
  String get encodeTab;

  /// No description provided for @codec.
  ///
  /// In en, this message translates to:
  /// **'Codec'**
  String get codec;

  /// No description provided for @bitrate.
  ///
  /// In en, this message translates to:
  /// **'Bitrate'**
  String get bitrate;

  /// No description provided for @channels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get channels;

  /// No description provided for @mono.
  ///
  /// In en, this message translates to:
  /// **'Mono'**
  String get mono;

  /// No description provided for @stereo.
  ///
  /// In en, this message translates to:
  /// **'Stereo'**
  String get stereo;

  /// No description provided for @startM4bEncode.
  ///
  /// In en, this message translates to:
  /// **'Start M4B Encode'**
  String get startM4bEncode;

  /// No description provided for @encodeStarted.
  ///
  /// In en, this message translates to:
  /// **'M4B encode started'**
  String get encodeStarted;

  /// No description provided for @encodeFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to start encode'**
  String get encodeFailed;

  /// No description provided for @encodeFinished.
  ///
  /// In en, this message translates to:
  /// **'M4B encode finished'**
  String get encodeFinished;

  /// No description provided for @currentlyLabel.
  ///
  /// In en, this message translates to:
  /// **'Currently:'**
  String get currentlyLabel;

  /// No description provided for @encodeOutputPathNote.
  ///
  /// In en, this message translates to:
  /// **'Finished M4B will be put into your audiobook folder at: {path}/'**
  String encodeOutputPathNote(String path);

  /// No description provided for @encodeBackupNote.
  ///
  /// In en, this message translates to:
  /// **'A backup of your original audio files will be stored in: /metadata/cache/items/{itemId}/. Make sure to periodically purge items cache.'**
  String encodeBackupNote(String itemId);

  /// No description provided for @encodeTimeNote.
  ///
  /// In en, this message translates to:
  /// **'Encoding can take up to 30 minutes.'**
  String get encodeTimeNote;

  /// No description provided for @encodeRescanNote.
  ///
  /// In en, this message translates to:
  /// **'If you have the watcher disabled you will need to re-scan this audiobook afterwards.'**
  String get encodeRescanNote;

  /// No description provided for @aboutSection.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get aboutSection;

  /// No description provided for @chaptersCount.
  ///
  /// In en, this message translates to:
  /// **'Chapters ({count})'**
  String chaptersCount(int count);

  /// No description provided for @audioTracksCount.
  ///
  /// In en, this message translates to:
  /// **'Audio Tracks ({count})'**
  String audioTracksCount(int count);

  /// No description provided for @libraryFilesCount.
  ///
  /// In en, this message translates to:
  /// **'Library Files ({count})'**
  String libraryFilesCount(int count);

  /// No description provided for @chapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get chapters;

  /// No description provided for @noChaptersBook.
  ///
  /// In en, this message translates to:
  /// **'This book has no chapters'**
  String get noChaptersBook;

  /// No description provided for @noChaptersPodcast.
  ///
  /// In en, this message translates to:
  /// **'This podcast has no chapters'**
  String get noChaptersPodcast;

  /// No description provided for @failedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load'**
  String get failedToLoad;

  /// No description provided for @startedDate.
  ///
  /// In en, this message translates to:
  /// **'Started {date}'**
  String startedDate(String date);

  /// No description provided for @finishedDate.
  ///
  /// In en, this message translates to:
  /// **'Finished {date}'**
  String finishedDate(String date);

  /// No description provided for @andCountMore.
  ///
  /// In en, this message translates to:
  /// **'and {count} more'**
  String andCountMore(int count);

  /// No description provided for @markAsFullyAbsorbedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Mark as Fully Absorbed?'**
  String get markAsFullyAbsorbedQuestion;

  /// No description provided for @markAsFullyAbsorbedContent.
  ///
  /// In en, this message translates to:
  /// **'This will set your progress to 100% and stop playback if this book is playing.'**
  String get markAsFullyAbsorbedContent;

  /// No description provided for @markedAsFinishedNiceWork.
  ///
  /// In en, this message translates to:
  /// **'Marked as finished - nice work!'**
  String get markedAsFinishedNiceWork;

  /// No description provided for @failedToUpdateCheckConnection.
  ///
  /// In en, this message translates to:
  /// **'Failed to update - check your connection'**
  String get failedToUpdateCheckConnection;

  /// No description provided for @markedFinishedWillSync.
  ///
  /// In en, this message translates to:
  /// **'Marked as finished - will sync when you\'re back online'**
  String get markedFinishedWillSync;

  /// No description provided for @markAsNotFinishedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Mark as Not Finished?'**
  String get markAsNotFinishedQuestion;

  /// No description provided for @markAsNotFinishedContent.
  ///
  /// In en, this message translates to:
  /// **'This will clear the finished status and put your position back at the start.'**
  String get markAsNotFinishedContent;

  /// No description provided for @unmark.
  ///
  /// In en, this message translates to:
  /// **'Unmark'**
  String get unmark;

  /// No description provided for @markedAsNotFinishedBackAtIt.
  ///
  /// In en, this message translates to:
  /// **'Marked as not finished - back at it!'**
  String get markedAsNotFinishedBackAtIt;

  /// No description provided for @resetProgressQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reset Progress?'**
  String get resetProgressQuestion;

  /// No description provided for @resetProgressListeningAndReading.
  ///
  /// In en, this message translates to:
  /// **'Your listening and reading progress will both go back to 0%.'**
  String get resetProgressListeningAndReading;

  /// No description provided for @resetProgressListening.
  ///
  /// In en, this message translates to:
  /// **'Your listening progress will go back to 0%.'**
  String get resetProgressListening;

  /// No description provided for @resetProgressReading.
  ///
  /// In en, this message translates to:
  /// **'Your reading progress will go back to 0%.'**
  String get resetProgressReading;

  /// No description provided for @resetProgressMarksUnread.
  ///
  /// In en, this message translates to:
  /// **'The book will also be marked as unread.'**
  String get resetProgressMarksUnread;

  /// No description provided for @resetProgressCantUndo.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone.'**
  String get resetProgressCantUndo;

  /// No description provided for @progressResetFreshStart.
  ///
  /// In en, this message translates to:
  /// **'Progress reset - fresh start!'**
  String get progressResetFreshStart;

  /// No description provided for @clearLocalMetadataQuestion.
  ///
  /// In en, this message translates to:
  /// **'Clear Local Metadata?'**
  String get clearLocalMetadataQuestion;

  /// No description provided for @clearLocalMetadataContent.
  ///
  /// In en, this message translates to:
  /// **'This will remove the locally stored metadata and revert to whatever the server has.'**
  String get clearLocalMetadataContent;

  /// No description provided for @localMetadataCleared.
  ///
  /// In en, this message translates to:
  /// **'Local metadata cleared'**
  String get localMetadataCleared;

  /// No description provided for @saveEbook.
  ///
  /// In en, this message translates to:
  /// **'Save eBook'**
  String get saveEbook;

  /// No description provided for @noEbookFileFound.
  ///
  /// In en, this message translates to:
  /// **'No ebook file found'**
  String get noEbookFileFound;

  /// No description provided for @bookmark.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get bookmark;

  /// No description provided for @bookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks'**
  String get bookmarks;

  /// No description provided for @bookmarksWithCount.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks ({count})'**
  String bookmarksWithCount(int count);

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get playbackSpeed;

  /// No description provided for @noBookmarksYet.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get noBookmarksYet;

  /// No description provided for @longPressBookmarkHint.
  ///
  /// In en, this message translates to:
  /// **'Long-press the bookmark button to quick save'**
  String get longPressBookmarkHint;

  /// No description provided for @addBookmark.
  ///
  /// In en, this message translates to:
  /// **'Add Bookmark'**
  String get addBookmark;

  /// No description provided for @editBookmark.
  ///
  /// In en, this message translates to:
  /// **'Edit Bookmark'**
  String get editBookmark;

  /// No description provided for @titleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleLabel;

  /// No description provided for @noteOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Note (optional)'**
  String get noteOptionalLabel;

  /// No description provided for @editLayout.
  ///
  /// In en, this message translates to:
  /// **'Edit Layout'**
  String get editLayout;

  /// No description provided for @inMenu.
  ///
  /// In en, this message translates to:
  /// **'In menu'**
  String get inMenu;

  /// No description provided for @bookmarkAdded.
  ///
  /// In en, this message translates to:
  /// **'Bookmark added'**
  String get bookmarkAdded;

  /// No description provided for @startPlayingSomethingFirst.
  ///
  /// In en, this message translates to:
  /// **'Start playing something first'**
  String get startPlayingSomethingFirst;

  /// No description provided for @playbackHistory.
  ///
  /// In en, this message translates to:
  /// **'Playback History'**
  String get playbackHistory;

  /// No description provided for @historyLocalTab.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyLocalTab;

  /// No description provided for @historyServerTab.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get historyServerTab;

  /// No description provided for @historyNoServerSessions.
  ///
  /// In en, this message translates to:
  /// **'No server sessions for this item yet'**
  String get historyNoServerSessions;

  /// No description provided for @historyServerLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load server sessions'**
  String get historyServerLoadFailed;

  /// No description provided for @clearHistoryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Clear history'**
  String get clearHistoryTooltip;

  /// No description provided for @tapEventToJump.
  ///
  /// In en, this message translates to:
  /// **'Tap an event to jump to that position'**
  String get tapEventToJump;

  /// No description provided for @noHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history yet'**
  String get noHistoryYet;

  /// No description provided for @jumpedToPosition.
  ///
  /// In en, this message translates to:
  /// **'Jumped to {position}'**
  String jumpedToPosition(String position);

  /// No description provided for @jumpUndoMessage.
  ///
  /// In en, this message translates to:
  /// **'Moved your spot'**
  String get jumpUndoMessage;

  /// No description provided for @jumpUndoAction.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get jumpUndoAction;

  /// No description provided for @booksInSeriesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} books in this series'**
  String booksInSeriesCount(int count);

  /// No description provided for @bookNumber.
  ///
  /// In en, this message translates to:
  /// **'Book {number}'**
  String bookNumber(String number);

  /// No description provided for @downloadRemainingCount.
  ///
  /// In en, this message translates to:
  /// **'Download Remaining ({count})'**
  String downloadRemainingCount(int count);

  /// No description provided for @downloadAll.
  ///
  /// In en, this message translates to:
  /// **'Download All'**
  String get downloadAll;

  /// No description provided for @markAllNotFinished.
  ///
  /// In en, this message translates to:
  /// **'Mark All Not Finished'**
  String get markAllNotFinished;

  /// No description provided for @markAllFinished.
  ///
  /// In en, this message translates to:
  /// **'Mark All Finished'**
  String get markAllFinished;

  /// No description provided for @markAllNotFinishedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Mark All Not Finished?'**
  String get markAllNotFinishedQuestion;

  /// No description provided for @fullyAbsorbSeries.
  ///
  /// In en, this message translates to:
  /// **'Fully Absorb Series?'**
  String get fullyAbsorbSeries;

  /// No description provided for @turnAutoDownloadOff.
  ///
  /// In en, this message translates to:
  /// **'Turn Auto-Download Off'**
  String get turnAutoDownloadOff;

  /// No description provided for @turnAutoDownloadOn.
  ///
  /// In en, this message translates to:
  /// **'Turn Auto-Download On'**
  String get turnAutoDownloadOn;

  /// No description provided for @autoDownloadThisSeries.
  ///
  /// In en, this message translates to:
  /// **'Auto-Download This Series?'**
  String get autoDownloadThisSeries;

  /// No description provided for @autoDownloadSeriesContent.
  ///
  /// In en, this message translates to:
  /// **'Automatically download the next books as you listen.'**
  String get autoDownloadSeriesContent;

  /// No description provided for @standalone.
  ///
  /// In en, this message translates to:
  /// **'Standalone'**
  String get standalone;

  /// No description provided for @episodes.
  ///
  /// In en, this message translates to:
  /// **'Episodes'**
  String get episodes;

  /// No description provided for @noEpisodesFound.
  ///
  /// In en, this message translates to:
  /// **'No episodes found'**
  String get noEpisodesFound;

  /// No description provided for @markFinished.
  ///
  /// In en, this message translates to:
  /// **'Mark Finished'**
  String get markFinished;

  /// No description provided for @markUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Mark Unfinished'**
  String get markUnfinished;

  /// No description provided for @allEpisodes.
  ///
  /// In en, this message translates to:
  /// **'All Episodes'**
  String get allEpisodes;

  /// No description provided for @aboutThisEpisode.
  ///
  /// In en, this message translates to:
  /// **'About This Episode'**
  String get aboutThisEpisode;

  /// No description provided for @reversePlayOrder.
  ///
  /// In en, this message translates to:
  /// **'Reverse play order'**
  String get reversePlayOrder;

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} selected'**
  String selectedCount(int count);

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @autoDownloadThisPodcast.
  ///
  /// In en, this message translates to:
  /// **'Auto-Download This Podcast?'**
  String get autoDownloadThisPodcast;

  /// No description provided for @autoDownloadPodcastContent.
  ///
  /// In en, this message translates to:
  /// **'Automatically download the next episodes as you listen.'**
  String get autoDownloadPodcastContent;

  /// No description provided for @download.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get download;

  /// No description provided for @deleteDownload.
  ///
  /// In en, this message translates to:
  /// **'Delete Download'**
  String get deleteDownload;

  /// No description provided for @casting.
  ///
  /// In en, this message translates to:
  /// **'Casting'**
  String get casting;

  /// No description provided for @castingTo.
  ///
  /// In en, this message translates to:
  /// **'Casting to'**
  String get castingTo;

  /// No description provided for @editDetails.
  ///
  /// In en, this message translates to:
  /// **'Edit Details'**
  String get editDetails;

  /// No description provided for @quickMatch.
  ///
  /// In en, this message translates to:
  /// **'Quick Match'**
  String get quickMatch;

  /// No description provided for @quickMatchNoUpdates.
  ///
  /// In en, this message translates to:
  /// **'No updates necessary'**
  String get quickMatchNoUpdates;

  /// No description provided for @custom.
  ///
  /// In en, this message translates to:
  /// **'Custom'**
  String get custom;

  /// No description provided for @authorOptionalLabel.
  ///
  /// In en, this message translates to:
  /// **'Author (optional)'**
  String get authorOptionalLabel;

  /// No description provided for @noResultsFound.
  ///
  /// In en, this message translates to:
  /// **'No results found.\nTry adjusting your search or provider.'**
  String get noResultsFound;

  /// No description provided for @searchForMetadataAbove.
  ///
  /// In en, this message translates to:
  /// **'Search for metadata above'**
  String get searchForMetadataAbove;

  /// No description provided for @applyThisMatch.
  ///
  /// In en, this message translates to:
  /// **'Apply This Match?'**
  String get applyThisMatch;

  /// No description provided for @metadataUpdated.
  ///
  /// In en, this message translates to:
  /// **'Metadata updated'**
  String get metadataUpdated;

  /// No description provided for @failedToUpdateMetadata.
  ///
  /// In en, this message translates to:
  /// **'Failed to update metadata'**
  String get failedToUpdateMetadata;

  /// No description provided for @subtitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Subtitle'**
  String get subtitleLabel;

  /// No description provided for @authorLabel.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get authorLabel;

  /// No description provided for @narratorLabel.
  ///
  /// In en, this message translates to:
  /// **'Narrator'**
  String get narratorLabel;

  /// No description provided for @seriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get seriesLabel;

  /// No description provided for @addSeries.
  ///
  /// In en, this message translates to:
  /// **'Add series'**
  String get addSeries;

  /// No description provided for @removeSeries.
  ///
  /// In en, this message translates to:
  /// **'Remove series'**
  String get removeSeries;

  /// No description provided for @descriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionLabel;

  /// No description provided for @publisherLabel.
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get publisherLabel;

  /// No description provided for @yearLabel.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get yearLabel;

  /// No description provided for @genresLabel.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get genresLabel;

  /// No description provided for @tagsLabel.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagsLabel;

  /// No description provided for @commaSeparated.
  ///
  /// In en, this message translates to:
  /// **'Comma separated'**
  String get commaSeparated;

  /// No description provided for @asinLabel.
  ///
  /// In en, this message translates to:
  /// **'ASIN'**
  String get asinLabel;

  /// No description provided for @isbnLabel.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get isbnLabel;

  /// No description provided for @coverImage.
  ///
  /// In en, this message translates to:
  /// **'Cover Image'**
  String get coverImage;

  /// No description provided for @coverRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove cover'**
  String get coverRemove;

  /// No description provided for @coverRemoveConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this book\'s cover? It will show the generated title card instead.'**
  String get coverRemoveConfirm;

  /// No description provided for @coverRemoved.
  ///
  /// In en, this message translates to:
  /// **'Cover removed'**
  String get coverRemoved;

  /// No description provided for @coverRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the cover'**
  String get coverRemoveFailed;

  /// No description provided for @coverUrlLabel.
  ///
  /// In en, this message translates to:
  /// **'Cover URL'**
  String get coverUrlLabel;

  /// No description provided for @coverUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://...'**
  String get coverUrlHint;

  /// No description provided for @localMetadata.
  ///
  /// In en, this message translates to:
  /// **'Local Metadata'**
  String get localMetadata;

  /// No description provided for @overrideLocalDisplay.
  ///
  /// In en, this message translates to:
  /// **'Override local display'**
  String get overrideLocalDisplay;

  /// No description provided for @metadataSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'Metadata saved locally'**
  String get metadataSavedLocally;

  /// No description provided for @notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get notes;

  /// No description provided for @newNote.
  ///
  /// In en, this message translates to:
  /// **'New Note'**
  String get newNote;

  /// No description provided for @editNote.
  ///
  /// In en, this message translates to:
  /// **'Edit Note'**
  String get editNote;

  /// No description provided for @noNotesYet.
  ///
  /// In en, this message translates to:
  /// **'No notes yet'**
  String get noNotesYet;

  /// No description provided for @markdownIsSupported.
  ///
  /// In en, this message translates to:
  /// **'Markdown is supported'**
  String get markdownIsSupported;

  /// No description provided for @markdownMd.
  ///
  /// In en, this message translates to:
  /// **'Markdown (.md)'**
  String get markdownMd;

  /// No description provided for @keepsFormattingIntact.
  ///
  /// In en, this message translates to:
  /// **'Keeps formatting intact'**
  String get keepsFormattingIntact;

  /// No description provided for @plainTextTxt.
  ///
  /// In en, this message translates to:
  /// **'Plain Text (.txt)'**
  String get plainTextTxt;

  /// No description provided for @simpleTextNoFormatting.
  ///
  /// In en, this message translates to:
  /// **'Simple text, no formatting'**
  String get simpleTextNoFormatting;

  /// No description provided for @untitledNote.
  ///
  /// In en, this message translates to:
  /// **'Untitled note'**
  String get untitledNote;

  /// No description provided for @titleHint.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get titleHint;

  /// No description provided for @noteBodyHint.
  ///
  /// In en, this message translates to:
  /// **'Write your note... (supports markdown)'**
  String get noteBodyHint;

  /// No description provided for @nothingToPreview.
  ///
  /// In en, this message translates to:
  /// **'Nothing to preview'**
  String get nothingToPreview;

  /// No description provided for @audioEnhancements.
  ///
  /// In en, this message translates to:
  /// **'Audio Enhancements'**
  String get audioEnhancements;

  /// No description provided for @presets.
  ///
  /// In en, this message translates to:
  /// **'PRESETS'**
  String get presets;

  /// No description provided for @equalizer.
  ///
  /// In en, this message translates to:
  /// **'EQUALIZER'**
  String get equalizer;

  /// No description provided for @effects.
  ///
  /// In en, this message translates to:
  /// **'EFFECTS'**
  String get effects;

  /// No description provided for @bassBoost.
  ///
  /// In en, this message translates to:
  /// **'Bass Boost'**
  String get bassBoost;

  /// No description provided for @surround.
  ///
  /// In en, this message translates to:
  /// **'Surround'**
  String get surround;

  /// No description provided for @loudness.
  ///
  /// In en, this message translates to:
  /// **'Loudness'**
  String get loudness;

  /// No description provided for @pitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch'**
  String get pitch;

  /// No description provided for @monoAudio.
  ///
  /// In en, this message translates to:
  /// **'Mono Audio'**
  String get monoAudio;

  /// No description provided for @skipSilence.
  ///
  /// In en, this message translates to:
  /// **'Skip Silence'**
  String get skipSilence;

  /// No description provided for @resetAll.
  ///
  /// In en, this message translates to:
  /// **'Reset All'**
  String get resetAll;

  /// No description provided for @collectionNotFound.
  ///
  /// In en, this message translates to:
  /// **'Collection not found'**
  String get collectionNotFound;

  /// No description provided for @deleteCollection.
  ///
  /// In en, this message translates to:
  /// **'Delete Collection'**
  String get deleteCollection;

  /// No description provided for @deleteCollectionContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this collection?'**
  String get deleteCollectionContent;

  /// No description provided for @deleteCollectionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the collection'**
  String get deleteCollectionFailed;

  /// No description provided for @deletePermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Delete permission required. Ask the root admin to grant you the delete permission.'**
  String get deletePermissionRequired;

  /// No description provided for @deleteFilesCheckbox.
  ///
  /// In en, this message translates to:
  /// **'Also delete the files on the server'**
  String get deleteFilesCheckbox;

  /// No description provided for @deleteFilesCheckedHint.
  ///
  /// In en, this message translates to:
  /// **'The files are deleted from the server for good.'**
  String get deleteFilesCheckedHint;

  /// No description provided for @deleteFilesUncheckedHint.
  ///
  /// In en, this message translates to:
  /// **'The files stay on the server, so the next library scan can add this back.'**
  String get deleteFilesUncheckedHint;

  /// No description provided for @deleteFromServerAction.
  ///
  /// In en, this message translates to:
  /// **'Delete from Server'**
  String get deleteFromServerAction;

  /// No description provided for @deleteFromServerTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete from server'**
  String get deleteFromServerTitle;

  /// No description provided for @deleteFromServerContent.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\" from Audiobookshelf?'**
  String deleteFromServerContent(String title);

  /// No description provided for @deletedFromServer.
  ///
  /// In en, this message translates to:
  /// **'Deleted \"{title}\"'**
  String deletedFromServer(String title);

  /// No description provided for @deleteFromServerFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete that. Check the server logs.'**
  String get deleteFromServerFailed;

  /// No description provided for @playlistNotFound.
  ///
  /// In en, this message translates to:
  /// **'Playlist not found'**
  String get playlistNotFound;

  /// No description provided for @deletePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylist;

  /// No description provided for @deletePlaylistContent.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this playlist?'**
  String get deletePlaylistContent;

  /// No description provided for @newPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New Playlist'**
  String get newPlaylist;

  /// No description provided for @playlistNameHint.
  ///
  /// In en, this message translates to:
  /// **'Playlist name'**
  String get playlistNameHint;

  /// No description provided for @addedToName.
  ///
  /// In en, this message translates to:
  /// **'Added to \"{name}\"'**
  String addedToName(String name);

  /// No description provided for @failedToAdd.
  ///
  /// In en, this message translates to:
  /// **'Failed to add'**
  String get failedToAdd;

  /// No description provided for @newCollection.
  ///
  /// In en, this message translates to:
  /// **'New Collection'**
  String get newCollection;

  /// No description provided for @collectionNameHint.
  ///
  /// In en, this message translates to:
  /// **'Collection name'**
  String get collectionNameHint;

  /// No description provided for @listsNewCollectionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Group books into a list you keep'**
  String get listsNewCollectionSubtitle;

  /// No description provided for @listsNewCollectionNeedsBookSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Start it with at least one book'**
  String get listsNewCollectionNeedsBookSubtitle;

  /// No description provided for @listsNewPlaylistSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Line up books to listen to in order'**
  String get listsNewPlaylistSubtitle;

  /// No description provided for @listsAddBooksNow.
  ///
  /// In en, this message translates to:
  /// **'Add books now'**
  String get listsAddBooksNow;

  /// No description provided for @listsPickBooksNext.
  ///
  /// In en, this message translates to:
  /// **'You\'ll pick books next. A collection on this server needs at least one.'**
  String get listsPickBooksNext;

  /// No description provided for @listsCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get listsCreate;

  /// No description provided for @listsCollectionNeedsBook.
  ///
  /// In en, this message translates to:
  /// **'A collection needs at least one book, so nothing was created.'**
  String get listsCollectionNeedsBook;

  /// No description provided for @listsCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create it'**
  String get listsCreateFailed;

  /// No description provided for @castToDevice.
  ///
  /// In en, this message translates to:
  /// **'Cast to Device'**
  String get castToDevice;

  /// No description provided for @settingsGroupCasting.
  ///
  /// In en, this message translates to:
  /// **'Casting'**
  String get settingsGroupCasting;

  /// No description provided for @castThroughPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Cast through this phone'**
  String get castThroughPhoneLabel;

  /// No description provided for @castThroughPhoneSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For a server your cast device can\'t reach on its own. The phone has to stay on the same Wi-Fi while casting'**
  String get castThroughPhoneSubtitle;

  /// No description provided for @castNarratedUnavailable.
  ///
  /// In en, this message translates to:
  /// **'A book narrated from its ebook can\'t be cast'**
  String get castNarratedUnavailable;

  /// No description provided for @searchingForCastDevices.
  ///
  /// In en, this message translates to:
  /// **'Searching for Cast devices...'**
  String get searchingForCastDevices;

  /// No description provided for @castDevice.
  ///
  /// In en, this message translates to:
  /// **'Cast Device'**
  String get castDevice;

  /// No description provided for @stopCasting.
  ///
  /// In en, this message translates to:
  /// **'Stop Casting'**
  String get stopCasting;

  /// No description provided for @disconnect.
  ///
  /// In en, this message translates to:
  /// **'Disconnect'**
  String get disconnect;

  /// No description provided for @audioOutput.
  ///
  /// In en, this message translates to:
  /// **'Audio Output'**
  String get audioOutput;

  /// No description provided for @noOutputDevicesFound.
  ///
  /// In en, this message translates to:
  /// **'No output devices found'**
  String get noOutputDevicesFound;

  /// No description provided for @welcomeToAbsorb.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Absorb'**
  String get welcomeToAbsorb;

  /// No description provided for @welcomeTagline.
  ///
  /// In en, this message translates to:
  /// **'An Audiobookshelf client.'**
  String get welcomeTagline;

  /// No description provided for @welcomeAbsorbingTitle.
  ///
  /// In en, this message translates to:
  /// **'Absorbing'**
  String get welcomeAbsorbingTitle;

  /// No description provided for @welcomeAbsorbingIntro.
  ///
  /// In en, this message translates to:
  /// **'We use \"absorb\" in place of \"play\" and \"listen\". Prefer the classic wording? Switch it in Settings.'**
  String get welcomeAbsorbingIntro;

  /// No description provided for @welcomeAbsorbingTabBullet.
  ///
  /// In en, this message translates to:
  /// **'Absorbing tab - what you\'re currently listening to'**
  String get welcomeAbsorbingTabBullet;

  /// No description provided for @welcomeAbsorbButtonBullet.
  ///
  /// In en, this message translates to:
  /// **'Absorb button - start playback'**
  String get welcomeAbsorbButtonBullet;

  /// No description provided for @welcomeFullyAbsorbBullet.
  ///
  /// In en, this message translates to:
  /// **'Fully Absorb - mark as finished'**
  String get welcomeFullyAbsorbBullet;

  /// No description provided for @welcomeGettingAroundTitle.
  ///
  /// In en, this message translates to:
  /// **'Getting around'**
  String get welcomeGettingAroundTitle;

  /// No description provided for @welcomeGettingAroundBody.
  ///
  /// In en, this message translates to:
  /// **'Tap any cover to open its details. Continue Listening cards are different - tap to play right away, press and hold to open details.'**
  String get welcomeGettingAroundBody;

  /// No description provided for @welcomeMakeItYoursTitle.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get welcomeMakeItYoursTitle;

  /// No description provided for @welcomeMakeItYoursBody.
  ///
  /// In en, this message translates to:
  /// **'Mess around in Settings to tune Absorb to your taste. The Tips & Hidden Features section in there is worth a look.'**
  String get welcomeMakeItYoursBody;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @showLess.
  ///
  /// In en, this message translates to:
  /// **'Show less'**
  String get showLess;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @removeDownloadQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove download?'**
  String get removeDownloadQuestion;

  /// No description provided for @removeDownloadContent.
  ///
  /// In en, this message translates to:
  /// **'This will be removed from your device.'**
  String get removeDownloadContent;

  /// No description provided for @removeWhichDownload.
  ///
  /// In en, this message translates to:
  /// **'The audiobook and the ebook are both on this device. Choose what to remove.'**
  String get removeWhichDownload;

  /// No description provided for @downloadRemoved.
  ///
  /// In en, this message translates to:
  /// **'Download removed'**
  String get downloadRemoved;

  /// No description provided for @finished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get finished;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get saved;

  /// No description provided for @selectLibrary.
  ///
  /// In en, this message translates to:
  /// **'Select Library'**
  String get selectLibrary;

  /// No description provided for @switchLibraryTooltip.
  ///
  /// In en, this message translates to:
  /// **'Switch library'**
  String get switchLibraryTooltip;

  /// No description provided for @refreshTooltip.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refreshTooltip;

  /// No description provided for @openNowPlayingTooltip.
  ///
  /// In en, this message translates to:
  /// **'Open Now Playing'**
  String get openNowPlayingTooltip;

  /// No description provided for @previousChapterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Previous chapter'**
  String get previousChapterTooltip;

  /// No description provided for @nextChapterTooltip.
  ///
  /// In en, this message translates to:
  /// **'Next chapter'**
  String get nextChapterTooltip;

  /// No description provided for @noBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get noBooksFound;

  /// No description provided for @userFallback.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get userFallback;

  /// No description provided for @rootAdmin.
  ///
  /// In en, this message translates to:
  /// **'Root Admin'**
  String get rootAdmin;

  /// No description provided for @admin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get admin;

  /// No description provided for @serverAdmin.
  ///
  /// In en, this message translates to:
  /// **'Server Admin'**
  String get serverAdmin;

  /// No description provided for @serverAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Manage users, libraries & server settings'**
  String get serverAdminSubtitle;

  /// No description provided for @serverUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Server update {version} available'**
  String serverUpdateAvailable(String version);

  /// No description provided for @companionUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Companion update {version} available'**
  String companionUpdateAvailable(String version);

  /// No description provided for @webUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Web update {version} available'**
  String webUpdateAvailable(String version);

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String minutesAgo(int count);

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String hoursAgo(int count);

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String daysAgo(int count);

  /// No description provided for @audible.
  ///
  /// In en, this message translates to:
  /// **'Audible'**
  String get audible;

  /// No description provided for @iTunes.
  ///
  /// In en, this message translates to:
  /// **'iTunes'**
  String get iTunes;

  /// No description provided for @openLibrary.
  ///
  /// In en, this message translates to:
  /// **'Open Library'**
  String get openLibrary;

  /// No description provided for @root.
  ///
  /// In en, this message translates to:
  /// **'Root'**
  String get root;

  /// No description provided for @coverPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Cover play/pause'**
  String get coverPlayPause;

  /// No description provided for @coverPlayPauseOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - tap cover art to play/pause'**
  String get coverPlayPauseOnSubtitle;

  /// No description provided for @coverPlayPauseOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - dedicated play/pause button in controls'**
  String get coverPlayPauseOffSubtitle;

  /// No description provided for @cardBackground.
  ///
  /// In en, this message translates to:
  /// **'Card background'**
  String get cardBackground;

  /// No description provided for @bookCardsBackground.
  ///
  /// In en, this message translates to:
  /// **'Book cards'**
  String get bookCardsBackground;

  /// No description provided for @bookCardsBackgroundSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Behind the player card and book details'**
  String get bookCardsBackgroundSubtitle;

  /// No description provided for @cardBackgroundBlurred.
  ///
  /// In en, this message translates to:
  /// **'Blurred'**
  String get cardBackgroundBlurred;

  /// No description provided for @cardBackgroundGradient.
  ///
  /// In en, this message translates to:
  /// **'Gradient'**
  String get cardBackgroundGradient;

  /// No description provided for @cardBackgroundSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get cardBackgroundSolid;

  /// No description provided for @cardMotionTitle.
  ///
  /// In en, this message translates to:
  /// **'While playing'**
  String get cardMotionTitle;

  /// No description provided for @cardMotionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On the card of the book that is playing'**
  String get cardMotionSubtitle;

  /// No description provided for @cardMotionGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get cardMotionGlow;

  /// No description provided for @cardMotionFireflies.
  ///
  /// In en, this message translates to:
  /// **'Fireflies'**
  String get cardMotionFireflies;

  /// No description provided for @cardBackgroundTonal.
  ///
  /// In en, this message translates to:
  /// **'Tonal'**
  String get cardBackgroundTonal;

  /// No description provided for @watchVersionMismatchTitle.
  ///
  /// In en, this message translates to:
  /// **'Watch and phone don\'t match'**
  String get watchVersionMismatchTitle;

  /// No description provided for @keyboardShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get keyboardShortcuts;

  /// No description provided for @startWithWindowsLabel.
  ///
  /// In en, this message translates to:
  /// **'Start with Windows'**
  String get startWithWindowsLabel;

  /// No description provided for @startWithWindowsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Open the app when you sign in to this computer'**
  String get startWithWindowsSubtitle;

  /// No description provided for @startWithWindowsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change this in Windows'**
  String get startWithWindowsFailed;

  /// No description provided for @shortcutPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play or pause'**
  String get shortcutPlayPause;

  /// No description provided for @shortcutSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip back or forward'**
  String get shortcutSkip;

  /// No description provided for @shortcutChapter.
  ///
  /// In en, this message translates to:
  /// **'Previous or next chapter'**
  String get shortcutChapter;

  /// No description provided for @shortcutTabs.
  ///
  /// In en, this message translates to:
  /// **'Switch tabs'**
  String get shortcutTabs;

  /// No description provided for @shortcutSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get shortcutSearch;

  /// No description provided for @shortcutBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get shortcutBack;

  /// No description provided for @shortcutKeysPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Space'**
  String get shortcutKeysPlayPause;

  /// No description provided for @shortcutKeysSkip.
  ///
  /// In en, this message translates to:
  /// **'{mod} + Left or Right'**
  String shortcutKeysSkip(String mod);

  /// No description provided for @shortcutKeysChapter.
  ///
  /// In en, this message translates to:
  /// **'{mod} + Shift + Left or Right'**
  String shortcutKeysChapter(String mod);

  /// No description provided for @shortcutKeysTabs.
  ///
  /// In en, this message translates to:
  /// **'{mod} + 1 to 5'**
  String shortcutKeysTabs(String mod);

  /// No description provided for @shortcutKeysSearch.
  ///
  /// In en, this message translates to:
  /// **'{mod} + F'**
  String shortcutKeysSearch(String mod);

  /// No description provided for @shortcutKeysSettings.
  ///
  /// In en, this message translates to:
  /// **'{mod} + comma'**
  String shortcutKeysSettings(String mod);

  /// No description provided for @shortcutKeysBack.
  ///
  /// In en, this message translates to:
  /// **'Alt + Left, or the mouse\'s back button'**
  String get shortcutKeysBack;

  /// No description provided for @watchVersionOlderBody.
  ///
  /// In en, this message translates to:
  /// **'Absorb on your watch is older than on this phone. Turn on Auto update in the watch app\'s settings, or install the new watch app.'**
  String get watchVersionOlderBody;

  /// No description provided for @watchVersionNewerBody.
  ///
  /// In en, this message translates to:
  /// **'Absorb on your watch is newer than on this phone. Update Absorb on this phone so the two match.'**
  String get watchVersionNewerBody;

  /// No description provided for @cardBackgroundHydroDip.
  ///
  /// In en, this message translates to:
  /// **'Hydro dip'**
  String get cardBackgroundHydroDip;

  /// No description provided for @cardBackgroundSoak.
  ///
  /// In en, this message translates to:
  /// **'Soak'**
  String get cardBackgroundSoak;

  /// No description provided for @cardBackgroundSoakIn.
  ///
  /// In en, this message translates to:
  /// **'Soak in'**
  String get cardBackgroundSoakIn;

  /// No description provided for @cardSwipeStyle.
  ///
  /// In en, this message translates to:
  /// **'Card swipe style'**
  String get cardSwipeStyle;

  /// No description provided for @cardSwipeStyleClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get cardSwipeStyleClassic;

  /// No description provided for @cardSwipeStyleCarousel.
  ///
  /// In en, this message translates to:
  /// **'Carousel'**
  String get cardSwipeStyleCarousel;

  /// No description provided for @cardSwipeStyleStack.
  ///
  /// In en, this message translates to:
  /// **'Stack'**
  String get cardSwipeStyleStack;

  /// No description provided for @queueModeMergedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Playback stops, manual queue, or auto-plays next item'**
  String get queueModeMergedSubtitle;

  /// No description provided for @queueModeSeriesLabel.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get queueModeSeriesLabel;

  /// No description provided for @queueModeShowLabel.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get queueModeShowLabel;

  /// No description provided for @queueModeInfoSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get queueModeInfoSeries;

  /// No description provided for @queueModeInfoSeriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Automatically plays the next book in a series or the next episode in a podcast show.'**
  String get queueModeInfoSeriesDesc;

  /// No description provided for @resetButtonGridQuestion.
  ///
  /// In en, this message translates to:
  /// **'Reset button grid?'**
  String get resetButtonGridQuestion;

  /// No description provided for @resetButtonGridContent.
  ///
  /// In en, this message translates to:
  /// **'This will restore the default button layout, order, and toggle settings.'**
  String get resetButtonGridContent;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @buttonGridReset.
  ///
  /// In en, this message translates to:
  /// **'Button grid reset'**
  String get buttonGridReset;

  /// No description provided for @resetButtonGrid.
  ///
  /// In en, this message translates to:
  /// **'Reset button grid'**
  String get resetButtonGrid;

  /// No description provided for @chapterBarrierOnRewind.
  ///
  /// In en, this message translates to:
  /// **'Chapter barrier on rewind'**
  String get chapterBarrierOnRewind;

  /// No description provided for @chapterBarrierInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Chapter barrier'**
  String get chapterBarrierInfoTitle;

  /// No description provided for @chapterBarrierInfoContent.
  ///
  /// In en, this message translates to:
  /// **'When skipping back, the playback will snap to the start of the current chapter instead of crossing into the previous one.\n\nDouble-tap the skip back button within 2 seconds to break through the barrier.'**
  String get chapterBarrierInfoContent;

  /// No description provided for @chapterBarrierOnRewindOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - rewind snaps to chapter start'**
  String get chapterBarrierOnRewindOnSubtitle;

  /// No description provided for @chapterBarrierOnRewindOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - rewind crosses chapter boundaries'**
  String get chapterBarrierOnRewindOffSubtitle;

  /// No description provided for @autoRewindOnSubtitleFormat.
  ///
  /// In en, this message translates to:
  /// **'On -{min}s to {max}s based on pause length'**
  String autoRewindOnSubtitleFormat(String min, String max);

  /// No description provided for @rewindOnSessionStart.
  ///
  /// In en, this message translates to:
  /// **'Rewind on session start'**
  String get rewindOnSessionStart;

  /// No description provided for @rewindOnSessionStartInfoContent.
  ///
  /// In en, this message translates to:
  /// **'Normal auto-rewind triggers when you resume from a pause within an active session. This setting adds a rewind when starting a completely new session - for example after the app was closed, playback was stopped, or you open the app fresh.\n\nWhen enabled, playback rewinds by the full max rewind amount at the start of every new session so you can re-hear where you left off.'**
  String get rewindOnSessionStartInfoContent;

  /// No description provided for @rewindOnSessionStartOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - rewinds {seconds}s when starting a new session'**
  String rewindOnSessionStartOnSubtitle(String seconds);

  /// No description provided for @rewindActivationDelayValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s+'**
  String rewindActivationDelayValue(String seconds);

  /// No description provided for @rewindRangeValue.
  ///
  /// In en, this message translates to:
  /// **'{min}s – {max}s'**
  String rewindRangeValue(String min, String max);

  /// No description provided for @rewindSecondsPause.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s pause'**
  String rewindSecondsPause(String seconds);

  /// No description provided for @rewindMinPause.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min pause'**
  String rewindMinPause(String minutes);

  /// No description provided for @rewindHrPause.
  ///
  /// In en, this message translates to:
  /// **'{hours} hr pause'**
  String rewindHrPause(String hours);

  /// No description provided for @rewindOneHrPause.
  ///
  /// In en, this message translates to:
  /// **'1 hr pause'**
  String get rewindOneHrPause;

  /// No description provided for @speedValue.
  ///
  /// In en, this message translates to:
  /// **'{speed}x'**
  String speedValue(String speed);

  /// No description provided for @secondsValue.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String secondsValue(String seconds);

  /// No description provided for @minutesValue.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String minutesValue(int minutes);

  /// No description provided for @chimeBeforeSleep.
  ///
  /// In en, this message translates to:
  /// **'Chime before sleep'**
  String get chimeBeforeSleep;

  /// No description provided for @chimeBeforeSleepOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Plays a gentle bell when the timer is about to end'**
  String get chimeBeforeSleepOnSubtitle;

  /// No description provided for @chimeBeforeSleepOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'No sound warning before sleep'**
  String get chimeBeforeSleepOffSubtitle;

  /// No description provided for @windDownDuration.
  ///
  /// In en, this message translates to:
  /// **'Wind-down duration'**
  String get windDownDuration;

  /// No description provided for @windDownDurationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fade and chime start {seconds}s before sleep'**
  String windDownDurationSubtitle(int seconds);

  /// No description provided for @fadeVolumeOnSubtitleDynamic.
  ///
  /// In en, this message translates to:
  /// **'Gradually lowers volume over the last {seconds}s'**
  String fadeVolumeOnSubtitleDynamic(int seconds);

  /// No description provided for @autoSleepTimerEnabledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{start} – {end} · {duration}'**
  String autoSleepTimerEnabledSubtitle(
    String start,
    String end,
    String duration,
  );

  /// No description provided for @endOfChapterShort.
  ///
  /// In en, this message translates to:
  /// **'End of chapter'**
  String get endOfChapterShort;

  /// No description provided for @endOfChapterOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Stop at the end of the current chapter'**
  String get endOfChapterOnSubtitle;

  /// No description provided for @endOfChapterOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use a timed sleep timer'**
  String get endOfChapterOffSubtitle;

  /// No description provided for @showExplicitBadge.
  ///
  /// In en, this message translates to:
  /// **'Show explicit badge'**
  String get showExplicitBadge;

  /// No description provided for @showExplicitBadgeOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Explicit items show an \"E\" badge'**
  String get showExplicitBadgeOnSubtitle;

  /// No description provided for @showExplicitBadgeOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - explicit badge hidden'**
  String get showExplicitBadgeOffSubtitle;

  /// No description provided for @showEbookBadge.
  ///
  /// In en, this message translates to:
  /// **'Show ebook badge'**
  String get showEbookBadge;

  /// No description provided for @showEbookBadgeOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Books with an ebook show a book icon on the cover'**
  String get showEbookBadgeOnSubtitle;

  /// No description provided for @showEbookBadgeOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - ebook badge hidden'**
  String get showEbookBadgeOffSubtitle;

  /// No description provided for @libraryFallback.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryFallback;

  /// No description provided for @preReleaseUpdatesInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Pre-release Updates'**
  String get preReleaseUpdatesInfoTitle;

  /// No description provided for @preReleaseUpdatesInfoContent.
  ///
  /// In en, this message translates to:
  /// **'When enabled, the update checker will also notify you about alpha and pre-release builds from GitHub. These may be less stable but include the latest features and fixes.'**
  String get preReleaseUpdatesInfoContent;

  /// No description provided for @includePreReleases.
  ///
  /// In en, this message translates to:
  /// **'Include pre-releases'**
  String get includePreReleases;

  /// No description provided for @includePreReleasesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'On - checking for alpha & pre-release builds'**
  String get includePreReleasesOnSubtitle;

  /// No description provided for @includePreReleasesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Off - stable releases only'**
  String get includePreReleasesOffSubtitle;

  /// No description provided for @setTooltip.
  ///
  /// In en, this message translates to:
  /// **'Set'**
  String get setTooltip;

  /// No description provided for @saveAbsorbBackup.
  ///
  /// In en, this message translates to:
  /// **'Save Absorb backup'**
  String get saveAbsorbBackup;

  /// No description provided for @checkForUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check for update'**
  String get checkForUpdate;

  /// No description provided for @onLatestVersion.
  ///
  /// In en, this message translates to:
  /// **'You\'re on the latest version'**
  String get onLatestVersion;

  /// No description provided for @updateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Update available'**
  String get updateAvailable;

  /// No description provided for @preReleaseAvailable.
  ///
  /// In en, this message translates to:
  /// **'Pre-release available'**
  String get preReleaseAvailable;

  /// No description provided for @updateDialogContent.
  ///
  /// In en, this message translates to:
  /// **'A new {kind} of Absorb is available: {latest}\n\nYou are on {current}.'**
  String updateDialogContent(String kind, String latest, String current);

  /// No description provided for @updateKindPreRelease.
  ///
  /// In en, this message translates to:
  /// **'pre-release'**
  String get updateKindPreRelease;

  /// No description provided for @updateKindVersion.
  ///
  /// In en, this message translates to:
  /// **'version'**
  String get updateKindVersion;

  /// No description provided for @downloadButton.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get downloadButton;

  /// No description provided for @updateDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading update...'**
  String get updateDownloading;

  /// No description provided for @updateInstallPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Install permission denied. Enable \"Install unknown apps\" for Absorb in system settings.'**
  String get updateInstallPermissionDenied;

  /// No description provided for @updateOpeningInBrowser.
  ///
  /// In en, this message translates to:
  /// **'In-app update failed, opening browser'**
  String get updateOpeningInBrowser;

  /// No description provided for @sendToEreader.
  ///
  /// In en, this message translates to:
  /// **'Send to E-Reader'**
  String get sendToEreader;

  /// No description provided for @sendingToEreader.
  ///
  /// In en, this message translates to:
  /// **'Sending to {device}...'**
  String sendingToEreader(String device);

  /// No description provided for @sendToEreaderSuccess.
  ///
  /// In en, this message translates to:
  /// **'Sent to {device}'**
  String sendToEreaderSuccess(String device);

  /// No description provided for @sendToEreaderFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t send the ebook'**
  String get sendToEreaderFailed;

  /// No description provided for @pickEreaderDevice.
  ///
  /// In en, this message translates to:
  /// **'Pick a device'**
  String get pickEreaderDevice;

  /// No description provided for @adminEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get adminEmail;

  /// No description provided for @adminEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'SMTP and e-reader devices'**
  String get adminEmailSubtitle;

  /// No description provided for @smtpSection.
  ///
  /// In en, this message translates to:
  /// **'SMTP'**
  String get smtpSection;

  /// No description provided for @smtpSetupGuide.
  ///
  /// In en, this message translates to:
  /// **'Setup guide'**
  String get smtpSetupGuide;

  /// No description provided for @smtpHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get smtpHost;

  /// No description provided for @smtpPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get smtpPort;

  /// No description provided for @smtpSecure.
  ///
  /// In en, this message translates to:
  /// **'Secure'**
  String get smtpSecure;

  /// No description provided for @smtpRejectUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'Reject unauthorized TLS'**
  String get smtpRejectUnauthorized;

  /// No description provided for @smtpUser.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get smtpUser;

  /// No description provided for @smtpPass.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get smtpPass;

  /// No description provided for @smtpFromAddress.
  ///
  /// In en, this message translates to:
  /// **'From address'**
  String get smtpFromAddress;

  /// No description provided for @smtpTestAddress.
  ///
  /// In en, this message translates to:
  /// **'Test address'**
  String get smtpTestAddress;

  /// No description provided for @smtpSendTest.
  ///
  /// In en, this message translates to:
  /// **'Send test'**
  String get smtpSendTest;

  /// No description provided for @smtpSaveSettings.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get smtpSaveSettings;

  /// No description provided for @smtpSaved.
  ///
  /// In en, this message translates to:
  /// **'Email settings saved'**
  String get smtpSaved;

  /// No description provided for @smtpSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save email settings'**
  String get smtpSaveFailed;

  /// No description provided for @smtpTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test email sent'**
  String get smtpTestSent;

  /// No description provided for @smtpTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Test email failed'**
  String get smtpTestFailed;

  /// No description provided for @ereaderDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'E-Reader devices'**
  String get ereaderDevicesTitle;

  /// No description provided for @ereaderDevicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No devices yet. Add one below.'**
  String get ereaderDevicesEmpty;

  /// No description provided for @addEreaderDevice.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get addEreaderDevice;

  /// No description provided for @editEreaderDevice.
  ///
  /// In en, this message translates to:
  /// **'Edit device'**
  String get editEreaderDevice;

  /// No description provided for @deleteEreaderDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteEreaderDevice;

  /// No description provided for @ereaderDeviceName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get ereaderDeviceName;

  /// No description provided for @ereaderDeviceEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get ereaderDeviceEmail;

  /// No description provided for @ereaderAvailability.
  ///
  /// In en, this message translates to:
  /// **'Who can use this device'**
  String get ereaderAvailability;

  /// No description provided for @ereaderAvailAdminOrUp.
  ///
  /// In en, this message translates to:
  /// **'Admins only'**
  String get ereaderAvailAdminOrUp;

  /// No description provided for @ereaderAvailUserOrUp.
  ///
  /// In en, this message translates to:
  /// **'All users'**
  String get ereaderAvailUserOrUp;

  /// No description provided for @ereaderAvailGuestOrUp.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get ereaderAvailGuestOrUp;

  /// No description provided for @ereaderAvailSpecificUsers.
  ///
  /// In en, this message translates to:
  /// **'Specific users'**
  String get ereaderAvailSpecificUsers;

  /// No description provided for @ereaderSpecificUsersN.
  ///
  /// In en, this message translates to:
  /// **'Specific users ({count})'**
  String ereaderSpecificUsersN(int count);

  /// No description provided for @ereaderDevicesSaved.
  ///
  /// In en, this message translates to:
  /// **'Devices saved'**
  String get ereaderDevicesSaved;

  /// No description provided for @ereaderDevicesSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save devices'**
  String get ereaderDevicesSaveFailed;

  /// No description provided for @libraryCountOne.
  ///
  /// In en, this message translates to:
  /// **'{count} library'**
  String libraryCountOne(int count);

  /// No description provided for @libraryCountOther.
  ///
  /// In en, this message translates to:
  /// **'{count} libraries'**
  String libraryCountOther(int count);

  /// No description provided for @serverVersionLabel.
  ///
  /// In en, this message translates to:
  /// **'Server {version}'**
  String serverVersionLabel(String version);

  /// No description provided for @appVersionServerSuffix.
  ///
  /// In en, this message translates to:
  /// **'  ·  Server {version}'**
  String appVersionServerSuffix(String version);

  /// No description provided for @backupDateFormat.
  ///
  /// In en, this message translates to:
  /// **'{month}/{day}/{year}'**
  String backupDateFormat(int month, int day, int year);

  /// No description provided for @backupDetailsSeparator.
  ///
  /// In en, this message translates to:
  /// **' · '**
  String get backupDetailsSeparator;

  /// No description provided for @bookmarksSortedByPositionReversed.
  ///
  /// In en, this message translates to:
  /// **'Sorted by position (reversed)'**
  String get bookmarksSortedByPositionReversed;

  /// No description provided for @bookmarksJumpShortContent.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" at {position}'**
  String bookmarksJumpShortContent(String title, String position);

  /// No description provided for @deleteBookmarkQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete bookmark?'**
  String get deleteBookmarkQuestion;

  /// No description provided for @cardIconsOnlyChip.
  ///
  /// In en, this message translates to:
  /// **'Icons only'**
  String get cardIconsOnlyChip;

  /// No description provided for @cardMoreInGridChip.
  ///
  /// In en, this message translates to:
  /// **'\"More\" in grid'**
  String get cardMoreInGridChip;

  /// No description provided for @cardLayoutHidden.
  ///
  /// In en, this message translates to:
  /// **'Hidden'**
  String get cardLayoutHidden;

  /// No description provided for @roundNameWake.
  ///
  /// In en, this message translates to:
  /// **'Screen on'**
  String get roundNameWake;

  /// No description provided for @roundNameFind.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get roundNameFind;

  /// No description provided for @roundNameTranscript.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get roundNameTranscript;

  /// No description provided for @cardLayoutLimit.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} buttons on the card'**
  String cardLayoutLimit(int count);

  /// No description provided for @cardLayoutLimitBar.
  ///
  /// In en, this message translates to:
  /// **'Up to {count} buttons in the bar, counting More'**
  String cardLayoutLimitBar(int count);

  /// No description provided for @speed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get details;

  /// No description provided for @episodeDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Episode Details'**
  String get episodeDetailsLabel;

  /// No description provided for @bookDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Book Details'**
  String get bookDetailsLabel;

  /// No description provided for @equalizerShort.
  ///
  /// In en, this message translates to:
  /// **'EQ'**
  String get equalizerShort;

  /// No description provided for @equalizerLabel.
  ///
  /// In en, this message translates to:
  /// **'Equalizer'**
  String get equalizerLabel;

  /// No description provided for @cast.
  ///
  /// In en, this message translates to:
  /// **'Cast'**
  String get cast;

  /// No description provided for @castingToDevice.
  ///
  /// In en, this message translates to:
  /// **'Casting to {device}'**
  String castingToDevice(String device);

  /// No description provided for @castToDeviceNamed.
  ///
  /// In en, this message translates to:
  /// **'Cast to {device}'**
  String castToDeviceNamed(String device);

  /// No description provided for @historyShort.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyShort;

  /// No description provided for @atPosition.
  ///
  /// In en, this message translates to:
  /// **'at {position}'**
  String atPosition(String position);

  /// No description provided for @chaptersChip.
  ///
  /// In en, this message translates to:
  /// **'{count} chapters'**
  String chaptersChip(int count);

  /// No description provided for @chapterNumber.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String chapterNumber(int number);

  /// No description provided for @kbpsValue.
  ///
  /// In en, this message translates to:
  /// **'{value} kbps'**
  String kbpsValue(int value);

  /// No description provided for @fileInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'File info'**
  String get fileInfoTitle;

  /// No description provided for @fileInfoFileCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String fileInfoFileCount(int count);

  /// No description provided for @fileInfoNone.
  ///
  /// In en, this message translates to:
  /// **'This book has no file details.'**
  String get fileInfoNone;

  /// No description provided for @fileInfoAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get fileInfoAudio;

  /// No description provided for @fileInfoEbook.
  ///
  /// In en, this message translates to:
  /// **'Ebook'**
  String get fileInfoEbook;

  /// No description provided for @fileInfoOther.
  ///
  /// In en, this message translates to:
  /// **'Other files'**
  String get fileInfoOther;

  /// No description provided for @fileInfoBookOrbitNote.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit doesn\'t report codec or bitrate.'**
  String get fileInfoBookOrbitNote;

  /// No description provided for @fileInfoChannels.
  ///
  /// In en, this message translates to:
  /// **'{count} channels'**
  String fileInfoChannels(int count);

  /// No description provided for @fileInfoCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get fileInfoCover;

  /// No description provided for @fileInfoMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata'**
  String get fileInfoMetadata;

  /// No description provided for @fileInfoSupplement.
  ///
  /// In en, this message translates to:
  /// **'Extra'**
  String get fileInfoSupplement;

  /// No description provided for @fileInfoPathCopied.
  ///
  /// In en, this message translates to:
  /// **'Path copied'**
  String get fileInfoPathCopied;

  /// No description provided for @resetMayNotHaveSynced.
  ///
  /// In en, this message translates to:
  /// **'Reset may not have synced - check your server'**
  String get resetMayNotHaveSynced;

  /// No description provided for @failedToDownloadEbook.
  ///
  /// In en, this message translates to:
  /// **'Failed to download ebook ({code})'**
  String failedToDownloadEbook(int code);

  /// No description provided for @serverReturnedErrorPage.
  ///
  /// In en, this message translates to:
  /// **'Server returned an error page instead of the ebook file'**
  String get serverReturnedErrorPage;

  /// No description provided for @ebookSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved: {filename}'**
  String ebookSaved(String filename);

  /// No description provided for @errorSavingEbook.
  ///
  /// In en, this message translates to:
  /// **'Error saving ebook: {error}'**
  String errorSavingEbook(String error);

  /// No description provided for @failedToSaveError.
  ///
  /// In en, this message translates to:
  /// **'Failed to save: {error}'**
  String failedToSaveError(String error);

  /// No description provided for @adminBackupsLabel.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get adminBackupsLabel;

  /// No description provided for @adminListeningNow.
  ///
  /// In en, this message translates to:
  /// **'Listening Now'**
  String get adminListeningNow;

  /// No description provided for @adminLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get adminLibraries;

  /// No description provided for @adminLibraryShows.
  ///
  /// In en, this message translates to:
  /// **'shows'**
  String get adminLibraryShows;

  /// No description provided for @adminLibraryBooks.
  ///
  /// In en, this message translates to:
  /// **'books'**
  String get adminLibraryBooks;

  /// No description provided for @adminLibraryFolders.
  ///
  /// In en, this message translates to:
  /// **'folders'**
  String get adminLibraryFolders;

  /// No description provided for @adminLibrarySize.
  ///
  /// In en, this message translates to:
  /// **'size'**
  String get adminLibrarySize;

  /// No description provided for @adminLibraryDuration.
  ///
  /// In en, this message translates to:
  /// **'duration'**
  String get adminLibraryDuration;

  /// No description provided for @adminLibraryIssues.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 missing or invalid item} other{{count} missing or invalid items}}'**
  String adminLibraryIssues(int count);

  /// No description provided for @adminLibraryReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get adminLibraryReview;

  /// No description provided for @adminMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Missing Items'**
  String get adminMissingTitle;

  /// No description provided for @adminMissingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Entries in {library} whose files are missing or unreadable'**
  String adminMissingSubtitle(String library);

  /// No description provided for @adminMissingNone.
  ///
  /// In en, this message translates to:
  /// **'No missing or invalid items'**
  String get adminMissingNone;

  /// No description provided for @adminMissingBadge.
  ///
  /// In en, this message translates to:
  /// **'Missing'**
  String get adminMissingBadge;

  /// No description provided for @adminInvalidBadge.
  ///
  /// In en, this message translates to:
  /// **'Invalid'**
  String get adminInvalidBadge;

  /// No description provided for @adminMissingDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove entry'**
  String get adminMissingDeleteTitle;

  /// No description provided for @adminMissingDeleteOneContent.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\" from Audiobookshelf?'**
  String adminMissingDeleteOneContent(String title);

  /// No description provided for @adminMissingDeleteManyContent.
  ///
  /// In en, this message translates to:
  /// **'Remove {count} entries from Audiobookshelf?'**
  String adminMissingDeleteManyContent(int count);

  /// No description provided for @adminMissingDeleteCount.
  ///
  /// In en, this message translates to:
  /// **'Delete {count}'**
  String adminMissingDeleteCount(int count);

  /// No description provided for @adminMissingRemovedOne.
  ///
  /// In en, this message translates to:
  /// **'Removed {title}'**
  String adminMissingRemovedOne(String title);

  /// No description provided for @adminMissingRemovedMany.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Removed 1 entry} other{Removed {count} entries}}'**
  String adminMissingRemovedMany(int count);

  /// No description provided for @adminMissingDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete entry'**
  String get adminMissingDeleteFailed;

  /// No description provided for @adminMatchAction.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get adminMatchAction;

  /// No description provided for @adminMatchingStarted.
  ///
  /// In en, this message translates to:
  /// **'Matching started for {name}'**
  String adminMatchingStarted(String name);

  /// No description provided for @adminMatchFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get adminMatchFailed;

  /// No description provided for @adminScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to scan {name}'**
  String adminScanFailed(String name);

  /// No description provided for @adminPurgeCacheFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get adminPurgeCacheFailed;

  /// No description provided for @adminUsersRootBadge.
  ///
  /// In en, this message translates to:
  /// **'root'**
  String get adminUsersRootBadge;

  /// No description provided for @adminUsersAdminBadge.
  ///
  /// In en, this message translates to:
  /// **'admin'**
  String get adminUsersAdminBadge;

  /// No description provided for @adminUsersDisabledBadge.
  ///
  /// In en, this message translates to:
  /// **'disabled'**
  String get adminUsersDisabledBadge;

  /// No description provided for @adminUsersEditUserTooltip.
  ///
  /// In en, this message translates to:
  /// **'Edit user'**
  String get adminUsersEditUserTooltip;

  /// No description provided for @adminUsersOnlineNow.
  ///
  /// In en, this message translates to:
  /// **'Online now'**
  String get adminUsersOnlineNow;

  /// No description provided for @adminUsersLastSeen.
  ///
  /// In en, this message translates to:
  /// **'Last seen {time}'**
  String adminUsersLastSeen(String time);

  /// No description provided for @adminUsersNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get adminUsersNever;

  /// No description provided for @adminUsersTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get adminUsersTotal;

  /// No description provided for @adminUsersNoReadingActivity.
  ///
  /// In en, this message translates to:
  /// **'No reading activity'**
  String get adminUsersNoReadingActivity;

  /// No description provided for @adminUsersLoadingDots.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get adminUsersLoadingDots;

  /// No description provided for @adminUsersLoadMoreSessions.
  ///
  /// In en, this message translates to:
  /// **'Load more sessions'**
  String get adminUsersLoadMoreSessions;

  /// No description provided for @adminUsersNoRecentSessions.
  ///
  /// In en, this message translates to:
  /// **'No recent sessions'**
  String get adminUsersNoRecentSessions;

  /// No description provided for @adminUsersLibraryProgress.
  ///
  /// In en, this message translates to:
  /// **'Library Progress'**
  String get adminUsersLibraryProgress;

  /// No description provided for @adminUsersLoadMoreRemaining.
  ///
  /// In en, this message translates to:
  /// **'Load More ({count} remaining)'**
  String adminUsersLoadMoreRemaining(int count);

  /// No description provided for @adminUsersMonthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}mo ago'**
  String adminUsersMonthsAgo(int count);

  /// No description provided for @adminUsersNewUser.
  ///
  /// In en, this message translates to:
  /// **'New User'**
  String get adminUsersNewUser;

  /// No description provided for @adminUsersEditUser.
  ///
  /// In en, this message translates to:
  /// **'Edit User'**
  String get adminUsersEditUser;

  /// No description provided for @adminUsersUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get adminUsersUsername;

  /// No description provided for @adminUsersEnterUsername.
  ///
  /// In en, this message translates to:
  /// **'Enter username'**
  String get adminUsersEnterUsername;

  /// No description provided for @adminUsersPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get adminUsersPassword;

  /// No description provided for @adminUsersNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get adminUsersNewPassword;

  /// No description provided for @adminUsersEnterPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter password'**
  String get adminUsersEnterPassword;

  /// No description provided for @adminUsersLeaveBlankToKeep.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to keep current'**
  String get adminUsersLeaveBlankToKeep;

  /// No description provided for @adminUsersAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account Type'**
  String get adminUsersAccountType;

  /// No description provided for @adminUsersTypeGuest.
  ///
  /// In en, this message translates to:
  /// **'Guest'**
  String get adminUsersTypeGuest;

  /// No description provided for @adminUsersTypeUser.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminUsersTypeUser;

  /// No description provided for @adminUsersTypeAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get adminUsersTypeAdmin;

  /// No description provided for @adminUsersStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get adminUsersStatus;

  /// No description provided for @adminUsersAccountActive.
  ///
  /// In en, this message translates to:
  /// **'Account Active'**
  String get adminUsersAccountActive;

  /// No description provided for @adminUsersAccountActiveSub.
  ///
  /// In en, this message translates to:
  /// **'Disabled accounts cannot log in'**
  String get adminUsersAccountActiveSub;

  /// No description provided for @adminUsersLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get adminUsersLocked;

  /// No description provided for @adminUsersLockedSub.
  ///
  /// In en, this message translates to:
  /// **'Prevents password changes'**
  String get adminUsersLockedSub;

  /// No description provided for @adminUsersPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get adminUsersPermissions;

  /// No description provided for @adminUsersPermDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get adminUsersPermDownload;

  /// No description provided for @adminUsersPermUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get adminUsersPermUpdate;

  /// No description provided for @adminUsersPermUpdateSub.
  ///
  /// In en, this message translates to:
  /// **'Edit metadata and library items'**
  String get adminUsersPermUpdateSub;

  /// No description provided for @adminUsersPermDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get adminUsersPermDelete;

  /// No description provided for @adminUsersPermUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get adminUsersPermUpload;

  /// No description provided for @adminUsersPermExplicit.
  ///
  /// In en, this message translates to:
  /// **'Explicit Content'**
  String get adminUsersPermExplicit;

  /// No description provided for @adminUsersLibraryAccess.
  ///
  /// In en, this message translates to:
  /// **'Library Access'**
  String get adminUsersLibraryAccess;

  /// No description provided for @adminUsersAccessAllLibraries.
  ///
  /// In en, this message translates to:
  /// **'Access All Libraries'**
  String get adminUsersAccessAllLibraries;

  /// No description provided for @adminUsersCreateUser.
  ///
  /// In en, this message translates to:
  /// **'Create User'**
  String get adminUsersCreateUser;

  /// No description provided for @adminUsersSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save Changes'**
  String get adminUsersSaveChanges;

  /// No description provided for @adminUsersUsernameRequired.
  ///
  /// In en, this message translates to:
  /// **'Username is required'**
  String get adminUsersUsernameRequired;

  /// No description provided for @adminUsersPickLibrary.
  ///
  /// In en, this message translates to:
  /// **'Pick at least one library, or turn on access to all libraries'**
  String get adminUsersPickLibrary;

  /// No description provided for @adminUsersPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get adminUsersPasswordRequired;

  /// No description provided for @adminUsersUserCreated.
  ///
  /// In en, this message translates to:
  /// **'User created'**
  String get adminUsersUserCreated;

  /// No description provided for @adminUsersUserUpdated.
  ///
  /// In en, this message translates to:
  /// **'User updated'**
  String get adminUsersUserUpdated;

  /// No description provided for @adminUsersFailedCreate.
  ///
  /// In en, this message translates to:
  /// **'Failed to create user'**
  String get adminUsersFailedCreate;

  /// No description provided for @adminUsersFailedUpdate.
  ///
  /// In en, this message translates to:
  /// **'Failed to update user'**
  String get adminUsersFailedUpdate;

  /// No description provided for @adminUsersThisUser.
  ///
  /// In en, this message translates to:
  /// **'this user'**
  String get adminUsersThisUser;

  /// No description provided for @adminUsersDeleteUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete User?'**
  String get adminUsersDeleteUserTitle;

  /// No description provided for @adminUsersDeleteUserContent.
  ///
  /// In en, this message translates to:
  /// **'Permanently delete {name}?'**
  String adminUsersDeleteUserContent(String name);

  /// No description provided for @adminUsersUserDeleted.
  ///
  /// In en, this message translates to:
  /// **'{name} deleted'**
  String adminUsersUserDeleted(String name);

  /// No description provided for @adminUsersFailedDelete.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete user'**
  String get adminUsersFailedDelete;

  /// No description provided for @adminUsersUnlinkOpenId.
  ///
  /// In en, this message translates to:
  /// **'Unlink OpenID'**
  String get adminUsersUnlinkOpenId;

  /// No description provided for @adminUsersUnlinkOpenIdTitle.
  ///
  /// In en, this message translates to:
  /// **'Unlink OpenID?'**
  String get adminUsersUnlinkOpenIdTitle;

  /// No description provided for @adminUsersUnlinkOpenIdContent.
  ///
  /// In en, this message translates to:
  /// **'Remove the OpenID connection for {name}? They\'ll need to sign in with OpenID again to re-link.'**
  String adminUsersUnlinkOpenIdContent(String name);

  /// No description provided for @adminUsersOpenIdUnlinked.
  ///
  /// In en, this message translates to:
  /// **'OpenID unlinked'**
  String get adminUsersOpenIdUnlinked;

  /// No description provided for @adminUsersFailedUnlinkOpenId.
  ///
  /// In en, this message translates to:
  /// **'Failed to unlink OpenID'**
  String get adminUsersFailedUnlinkOpenId;

  /// No description provided for @adminUsersByAuthor.
  ///
  /// In en, this message translates to:
  /// **'by {author}'**
  String adminUsersByAuthor(String author);

  /// No description provided for @adminUsersListened.
  ///
  /// In en, this message translates to:
  /// **'Listened'**
  String get adminUsersListened;

  /// No description provided for @adminUsersStartedAtPosition.
  ///
  /// In en, this message translates to:
  /// **'Started at position'**
  String get adminUsersStartedAtPosition;

  /// No description provided for @adminUsersEndedAtPosition.
  ///
  /// In en, this message translates to:
  /// **'Ended at position'**
  String get adminUsersEndedAtPosition;

  /// No description provided for @adminUsersTotalDuration.
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get adminUsersTotalDuration;

  /// No description provided for @adminUsersStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get adminUsersStarted;

  /// No description provided for @adminUsersUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get adminUsersUpdated;

  /// No description provided for @adminUsersClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get adminUsersClient;

  /// No description provided for @adminUsersDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get adminUsersDevice;

  /// No description provided for @adminUsersOs.
  ///
  /// In en, this message translates to:
  /// **'OS'**
  String get adminUsersOs;

  /// No description provided for @adminUsersPlayMethod.
  ///
  /// In en, this message translates to:
  /// **'Play method'**
  String get adminUsersPlayMethod;

  /// No description provided for @adminUsersPlayDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct play'**
  String get adminUsersPlayDirect;

  /// No description provided for @adminUsersPlayDirectStream.
  ///
  /// In en, this message translates to:
  /// **'Direct stream'**
  String get adminUsersPlayDirectStream;

  /// No description provided for @adminUsersPlayTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcode'**
  String get adminUsersPlayTranscode;

  /// No description provided for @adminUsersPlayLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get adminUsersPlayLocal;

  /// No description provided for @adminPodcastsCheckNewEpisodesTitle.
  ///
  /// In en, this message translates to:
  /// **'Check for New Episodes'**
  String get adminPodcastsCheckNewEpisodesTitle;

  /// No description provided for @adminPodcastsCheckNewEpisodesContent.
  ///
  /// In en, this message translates to:
  /// **'This will check RSS feeds for all podcasts and download any new episodes found (if auto-download is enabled).'**
  String get adminPodcastsCheckNewEpisodesContent;

  /// No description provided for @adminPodcastsCheckNewEpisodesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scan RSS feed and download new episodes'**
  String get adminPodcastsCheckNewEpisodesSubtitle;

  /// No description provided for @adminPodcastsCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get adminPodcastsCheck;

  /// No description provided for @adminPodcastsCheckingForNew.
  ///
  /// In en, this message translates to:
  /// **'Checking for new episodes…'**
  String get adminPodcastsCheckingForNew;

  /// No description provided for @adminPodcastsCheckingForNewDots.
  ///
  /// In en, this message translates to:
  /// **'Checking for new episodes...'**
  String get adminPodcastsCheckingForNewDots;

  /// No description provided for @adminPodcastsFailedCheckEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Failed to check episodes'**
  String get adminPodcastsFailedCheckEpisodes;

  /// No description provided for @adminPodcastsCheckFeedsTooltip.
  ///
  /// In en, this message translates to:
  /// **'Check feeds for new episodes'**
  String get adminPodcastsCheckFeedsTooltip;

  /// No description provided for @adminPodcastsNoPodcastsYet.
  ///
  /// In en, this message translates to:
  /// **'No podcasts yet'**
  String get adminPodcastsNoPodcastsYet;

  /// No description provided for @adminPodcastsTapPlusHint.
  ///
  /// In en, this message translates to:
  /// **'Tap + to search and add shows'**
  String get adminPodcastsTapPlusHint;

  /// No description provided for @adminPodcastsEpisodesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} episodes'**
  String adminPodcastsEpisodesCount(int count);

  /// No description provided for @adminPodcastsAddPodcast.
  ///
  /// In en, this message translates to:
  /// **'Add Podcast'**
  String get adminPodcastsAddPodcast;

  /// No description provided for @adminPodcastsCouldNotFindFeed.
  ///
  /// In en, this message translates to:
  /// **'Could not find podcast feed'**
  String get adminPodcastsCouldNotFindFeed;

  /// No description provided for @adminPodcastsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for podcasts…'**
  String get adminPodcastsSearchHint;

  /// No description provided for @adminPodcastsSearchItunesHint.
  ///
  /// In en, this message translates to:
  /// **'Search iTunes...'**
  String get adminPodcastsSearchItunesHint;

  /// No description provided for @adminPodcastsSearchItunesFor.
  ///
  /// In en, this message translates to:
  /// **'Search iTunes for \"{query}\"'**
  String adminPodcastsSearchItunesFor(String query);

  /// No description provided for @adminPodcastsNoPodcastsFound.
  ///
  /// In en, this message translates to:
  /// **'No podcasts found'**
  String get adminPodcastsNoPodcastsFound;

  /// No description provided for @adminPodcastsRelToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get adminPodcastsRelToday;

  /// No description provided for @adminPodcastsWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}w ago'**
  String adminPodcastsWeeksAgo(int count);

  /// No description provided for @adminPodcastsMonthsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}mo ago'**
  String adminPodcastsMonthsAgo(int count);

  /// No description provided for @adminPodcastsYearsAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}y ago'**
  String adminPodcastsYearsAgo(int count);

  /// No description provided for @adminPodcastsUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated {when}'**
  String adminPodcastsUpdated(String when);

  /// No description provided for @adminPodcastsGenreAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get adminPodcastsGenreAll;

  /// No description provided for @adminPodcastsGenreTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get adminPodcastsGenreTrending;

  /// No description provided for @adminPodcastsGenreArts.
  ///
  /// In en, this message translates to:
  /// **'Arts'**
  String get adminPodcastsGenreArts;

  /// No description provided for @adminPodcastsGenreComedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get adminPodcastsGenreComedy;

  /// No description provided for @adminPodcastsGenreEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get adminPodcastsGenreEducation;

  /// No description provided for @adminPodcastsGenreTvFilm.
  ///
  /// In en, this message translates to:
  /// **'TV & Film'**
  String get adminPodcastsGenreTvFilm;

  /// No description provided for @adminPodcastsGenreMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get adminPodcastsGenreMusic;

  /// No description provided for @adminPodcastsGenreNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get adminPodcastsGenreNews;

  /// No description provided for @adminPodcastsGenreReligion.
  ///
  /// In en, this message translates to:
  /// **'Religion'**
  String get adminPodcastsGenreReligion;

  /// No description provided for @adminPodcastsGenreScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get adminPodcastsGenreScience;

  /// No description provided for @adminPodcastsGenreSports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get adminPodcastsGenreSports;

  /// No description provided for @adminPodcastsGenreTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get adminPodcastsGenreTechnology;

  /// No description provided for @adminPodcastsGenreBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get adminPodcastsGenreBusiness;

  /// No description provided for @adminPodcastsGenreFiction.
  ///
  /// In en, this message translates to:
  /// **'Fiction'**
  String get adminPodcastsGenreFiction;

  /// No description provided for @adminPodcastsGenreSocietyCulture.
  ///
  /// In en, this message translates to:
  /// **'Society & Culture'**
  String get adminPodcastsGenreSocietyCulture;

  /// No description provided for @adminPodcastsGenreHealthFitness.
  ///
  /// In en, this message translates to:
  /// **'Health & Fitness'**
  String get adminPodcastsGenreHealthFitness;

  /// No description provided for @adminPodcastsGenreTrueCrime.
  ///
  /// In en, this message translates to:
  /// **'True Crime'**
  String get adminPodcastsGenreTrueCrime;

  /// No description provided for @adminPodcastsGenreHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get adminPodcastsGenreHistory;

  /// No description provided for @adminPodcastsGenreKidsFamily.
  ///
  /// In en, this message translates to:
  /// **'Kids & Family'**
  String get adminPodcastsGenreKidsFamily;

  /// No description provided for @adminPodcastsPodcastFallback.
  ///
  /// In en, this message translates to:
  /// **'Podcast'**
  String get adminPodcastsPodcastFallback;

  /// No description provided for @adminPodcastsEpisodeFallback.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get adminPodcastsEpisodeFallback;

  /// No description provided for @adminPodcastsNoFeedFound.
  ///
  /// In en, this message translates to:
  /// **'No feed URL found'**
  String get adminPodcastsNoFeedFound;

  /// No description provided for @adminPodcastsNoFeedAvailable.
  ///
  /// In en, this message translates to:
  /// **'No feed URL available'**
  String get adminPodcastsNoFeedAvailable;

  /// No description provided for @adminPodcastsAddedToLibrary.
  ///
  /// In en, this message translates to:
  /// **'{title} added to library'**
  String adminPodcastsAddedToLibrary(String title);

  /// No description provided for @adminPodcastsFailedToAdd.
  ///
  /// In en, this message translates to:
  /// **'Failed to add {title}'**
  String adminPodcastsFailedToAdd(String title);

  /// No description provided for @adminPodcastsEpisodesInFeed.
  ///
  /// In en, this message translates to:
  /// **'{count} episodes in feed'**
  String adminPodcastsEpisodesInFeed(int count);

  /// No description provided for @adminPodcastsMoreEpisodes.
  ///
  /// In en, this message translates to:
  /// **'+ {count} more episodes'**
  String adminPodcastsMoreEpisodes(int count);

  /// No description provided for @adminPodcastsAdding.
  ///
  /// In en, this message translates to:
  /// **'Adding…'**
  String get adminPodcastsAdding;

  /// No description provided for @adminPodcastsAddToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Add to Library'**
  String get adminPodcastsAddToLibrary;

  /// No description provided for @adminPodcastsRemoveShowTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove Show?'**
  String get adminPodcastsRemoveShowTitle;

  /// No description provided for @adminPodcastsRemoveShowContent.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{title}\" and all its episodes from the server? This cannot be undone.'**
  String adminPodcastsRemoveShowContent(String title);

  /// No description provided for @adminPodcastsRemovedShow.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{title}\"'**
  String adminPodcastsRemovedShow(String title);

  /// No description provided for @adminPodcastsFailedRemoveShow.
  ///
  /// In en, this message translates to:
  /// **'Failed to remove show'**
  String get adminPodcastsFailedRemoveShow;

  /// No description provided for @adminPodcastsRemoveShowTooltip.
  ///
  /// In en, this message translates to:
  /// **'Remove show'**
  String get adminPodcastsRemoveShowTooltip;

  /// No description provided for @adminPodcastsSelectMultipleTooltip.
  ///
  /// In en, this message translates to:
  /// **'Select multiple'**
  String get adminPodcastsSelectMultipleTooltip;

  /// No description provided for @adminPodcastsDownloadedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} downloaded'**
  String adminPodcastsDownloadedCount(int count);

  /// No description provided for @adminPodcastsTabDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get adminPodcastsTabDownloaded;

  /// No description provided for @adminPodcastsTabFeed.
  ///
  /// In en, this message translates to:
  /// **'Feed'**
  String get adminPodcastsTabFeed;

  /// No description provided for @adminPodcastsTabSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get adminPodcastsTabSettings;

  /// No description provided for @adminPodcastsDownloadingEpisode.
  ///
  /// In en, this message translates to:
  /// **'Downloading \"{title}\"'**
  String adminPodcastsDownloadingEpisode(String title);

  /// No description provided for @adminPodcastsFailedDownload.
  ///
  /// In en, this message translates to:
  /// **'Failed to download'**
  String get adminPodcastsFailedDownload;

  /// No description provided for @adminPodcastsDeleteEpisodeTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Episode?'**
  String get adminPodcastsDeleteEpisodeTitle;

  /// No description provided for @adminPodcastsDeleteEpisodeContent.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String adminPodcastsDeleteEpisodeContent(String title);

  /// No description provided for @adminPodcastsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Deleted'**
  String get adminPodcastsDeleted;

  /// No description provided for @adminPodcastsFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get adminPodcastsFailed;

  /// No description provided for @adminPodcastsDeleteEpisodesTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete Episodes?'**
  String get adminPodcastsDeleteEpisodesTitle;

  /// No description provided for @adminPodcastsDeleteEpisodesContent.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} episode(s) from the server?'**
  String adminPodcastsDeleteEpisodesContent(int count);

  /// No description provided for @adminPodcastsDeletedEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Deleted {count} episode(s)'**
  String adminPodcastsDeletedEpisodes(int count);

  /// No description provided for @adminPodcastsBrowseFeedToDownload.
  ///
  /// In en, this message translates to:
  /// **'Browse feed to download'**
  String get adminPodcastsBrowseFeedToDownload;

  /// No description provided for @adminPodcastsDownloadingDots.
  ///
  /// In en, this message translates to:
  /// **'Downloading...'**
  String get adminPodcastsDownloadingDots;

  /// No description provided for @adminPodcastsDeleteEpisodesCount.
  ///
  /// In en, this message translates to:
  /// **'Delete {count} episode(s)'**
  String adminPodcastsDeleteEpisodesCount(int count);

  /// No description provided for @adminPodcastsDownloadingCount.
  ///
  /// In en, this message translates to:
  /// **'Downloading {count} episode(s)'**
  String adminPodcastsDownloadingCount(int count);

  /// No description provided for @adminPodcastsDownloadEpisodesCount.
  ///
  /// In en, this message translates to:
  /// **'Download {count} episode(s)'**
  String adminPodcastsDownloadEpisodesCount(int count);

  /// No description provided for @adminPodcastsLookForEpisodesAfter.
  ///
  /// In en, this message translates to:
  /// **'Look for episodes after'**
  String get adminPodcastsLookForEpisodesAfter;

  /// No description provided for @adminPodcastsSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get adminPodcastsSelectDate;

  /// No description provided for @adminPodcastsMaxEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Max episodes to download'**
  String get adminPodcastsMaxEpisodes;

  /// No description provided for @adminPodcastsNoNewEpisodesAfter.
  ///
  /// In en, this message translates to:
  /// **'No new episodes found after {date}'**
  String adminPodcastsNoNewEpisodesAfter(String date);

  /// No description provided for @adminPodcastsFoundNewEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Found {count} new episode(s) - downloading'**
  String adminPodcastsFoundNewEpisodes(int count);

  /// No description provided for @adminPodcastsFailedToCheckNew.
  ///
  /// In en, this message translates to:
  /// **'Failed to check for new episodes'**
  String get adminPodcastsFailedToCheckNew;

  /// No description provided for @adminPodcastsCheckAndDownload.
  ///
  /// In en, this message translates to:
  /// **'Check & Download'**
  String get adminPodcastsCheckAndDownload;

  /// No description provided for @adminPodcastsMatchPodcast.
  ///
  /// In en, this message translates to:
  /// **'Match Podcast'**
  String get adminPodcastsMatchPodcast;

  /// No description provided for @adminPodcastsMatchPodcastSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Search iTunes to update cover and metadata'**
  String get adminPodcastsMatchPodcastSubtitle;

  /// No description provided for @adminPodcastsAutoDownloadNewEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Auto-Download New Episodes'**
  String get adminPodcastsAutoDownloadNewEpisodes;

  /// No description provided for @adminPodcastsAutoDownloadOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Server downloads new episodes automatically'**
  String get adminPodcastsAutoDownloadOnSubtitle;

  /// No description provided for @adminPodcastsAutoDownloadOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'New episodes are not auto-downloaded'**
  String get adminPodcastsAutoDownloadOffSubtitle;

  /// No description provided for @adminPodcastsFailedAutoDownloadUpdate.
  ///
  /// In en, this message translates to:
  /// **'Failed to update auto-download setting'**
  String get adminPodcastsFailedAutoDownloadUpdate;

  /// No description provided for @adminPodcastsMaxEpisodesToKeep.
  ///
  /// In en, this message translates to:
  /// **'Max episodes to keep'**
  String get adminPodcastsMaxEpisodesToKeep;

  /// No description provided for @adminPodcastsMaxEpisodesToKeepHelp.
  ///
  /// In en, this message translates to:
  /// **'0 keeps every episode. After a new episode is auto-downloaded, Audiobookshelf removes the oldest episode when the show is over this limit.'**
  String get adminPodcastsMaxEpisodesToKeepHelp;

  /// No description provided for @adminPodcastsNoEpisodeLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get adminPodcastsNoEpisodeLimit;

  /// No description provided for @adminPodcastsEpisodeLimitInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter 0 or a whole number'**
  String get adminPodcastsEpisodeLimitInvalid;

  /// No description provided for @adminPodcastsCheckSchedule.
  ///
  /// In en, this message translates to:
  /// **'Check Schedule'**
  String get adminPodcastsCheckSchedule;

  /// No description provided for @adminPodcastsFrequency.
  ///
  /// In en, this message translates to:
  /// **'Frequency'**
  String get adminPodcastsFrequency;

  /// No description provided for @adminPodcastsFreqHourly.
  ///
  /// In en, this message translates to:
  /// **'Hourly'**
  String get adminPodcastsFreqHourly;

  /// No description provided for @adminPodcastsFreqDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get adminPodcastsFreqDaily;

  /// No description provided for @adminPodcastsFreqWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get adminPodcastsFreqWeekly;

  /// No description provided for @adminPodcastsDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get adminPodcastsDay;

  /// No description provided for @adminPodcastsTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get adminPodcastsTime;

  /// No description provided for @adminPodcastsDaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get adminPodcastsDaySun;

  /// No description provided for @adminPodcastsDayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get adminPodcastsDayMon;

  /// No description provided for @adminPodcastsDayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get adminPodcastsDayTue;

  /// No description provided for @adminPodcastsDayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get adminPodcastsDayWed;

  /// No description provided for @adminPodcastsDayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get adminPodcastsDayThu;

  /// No description provided for @adminPodcastsDayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get adminPodcastsDayFri;

  /// No description provided for @adminPodcastsDaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get adminPodcastsDaySat;

  /// No description provided for @adminPodcastsFeedUrl.
  ///
  /// In en, this message translates to:
  /// **'Feed URL'**
  String get adminPodcastsFeedUrl;

  /// No description provided for @adminPodcastsBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get adminPodcastsBack;

  /// No description provided for @adminPodcastsRootOnly.
  ///
  /// In en, this message translates to:
  /// **'Root Only'**
  String get adminPodcastsRootOnly;

  /// No description provided for @adminPodcastsDeleting.
  ///
  /// In en, this message translates to:
  /// **'Deleting...'**
  String get adminPodcastsDeleting;

  /// No description provided for @adminPodcastsDeleteEpisode.
  ///
  /// In en, this message translates to:
  /// **'Delete Episode'**
  String get adminPodcastsDeleteEpisode;

  /// No description provided for @adminPodcastsSeasonChip.
  ///
  /// In en, this message translates to:
  /// **'Season {season}'**
  String adminPodcastsSeasonChip(String season);

  /// No description provided for @adminPodcastsEpChip.
  ///
  /// In en, this message translates to:
  /// **'Ep. {number}'**
  String adminPodcastsEpChip(String number);

  /// No description provided for @adminPodcastsApplyingMatch.
  ///
  /// In en, this message translates to:
  /// **'Applying match...'**
  String get adminPodcastsApplyingMatch;

  /// No description provided for @adminPodcastsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No results'**
  String get adminPodcastsNoResults;

  /// No description provided for @adminPodcastsPodcastMatched.
  ///
  /// In en, this message translates to:
  /// **'Podcast matched and updated'**
  String get adminPodcastsPodcastMatched;

  /// No description provided for @adminPodcastsFailedMatch.
  ///
  /// In en, this message translates to:
  /// **'Failed to match podcast'**
  String get adminPodcastsFailedMatch;

  /// No description provided for @adminPodcastsSelectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get adminPodcastsSelectAll;

  /// No description provided for @adminPodcastsSelectAllNew.
  ///
  /// In en, this message translates to:
  /// **'New only'**
  String get adminPodcastsSelectAllNew;

  /// No description provided for @adminPodcastsSortNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get adminPodcastsSortNewestFirst;

  /// No description provided for @adminPodcastsSortOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get adminPodcastsSortOldestFirst;

  /// No description provided for @adminPodcastsEditInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit Info'**
  String get adminPodcastsEditInfo;

  /// No description provided for @adminPodcastsEditInfoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Change title, description, cover and more'**
  String get adminPodcastsEditInfoSubtitle;

  /// No description provided for @adminPodcastsEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Podcast'**
  String get adminPodcastsEditTitle;

  /// No description provided for @adminPodcastsReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Release date'**
  String get adminPodcastsReleaseDate;

  /// No description provided for @adminPodcastsExplicit.
  ///
  /// In en, this message translates to:
  /// **'Explicit'**
  String get adminPodcastsExplicit;

  /// No description provided for @adminPodcastsExplicitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this podcast as explicit'**
  String get adminPodcastsExplicitSubtitle;

  /// No description provided for @episodeListEpisodeFallback.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episodeListEpisodeFallback;

  /// No description provided for @episodeListUnknownPodcast.
  ///
  /// In en, this message translates to:
  /// **'Unknown Podcast'**
  String get episodeListUnknownPodcast;

  /// No description provided for @episodeListMarkedFinished.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode marked as finished} other{{count} episodes marked as finished}}'**
  String episodeListMarkedFinished(int count);

  /// No description provided for @episodeListMarkedUnfinished.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode marked as unfinished} other{{count} episodes marked as unfinished}}'**
  String episodeListMarkedUnfinished(int count);

  /// No description provided for @episodeListUnsubscribeFromNewEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe from New Episodes'**
  String get episodeListUnsubscribeFromNewEpisodes;

  /// No description provided for @episodeListSubscribeToNewEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to New Episodes'**
  String get episodeListSubscribeToNewEpisodes;

  /// No description provided for @episodeListSubscribeTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscribe to this podcast?'**
  String get episodeListSubscribeTitle;

  /// No description provided for @episodeListSubscribeContent.
  ///
  /// In en, this message translates to:
  /// **'New episodes will be automatically downloaded and added to your absorbing queue when they appear on the server.'**
  String get episodeListSubscribeContent;

  /// No description provided for @episodeListSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get episodeListSubscribe;

  /// No description provided for @episodeListShowFinishedEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Show Finished Episodes'**
  String get episodeListShowFinishedEpisodes;

  /// No description provided for @episodeListHideFinishedEpisodes.
  ///
  /// In en, this message translates to:
  /// **'Hide Finished Episodes'**
  String get episodeListHideFinishedEpisodes;

  /// No description provided for @episodeListHideFinished.
  ///
  /// In en, this message translates to:
  /// **'Hide finished'**
  String get episodeListHideFinished;

  /// No description provided for @episodeListShowSettings.
  ///
  /// In en, this message translates to:
  /// **'Show Settings'**
  String get episodeListShowSettings;

  /// No description provided for @episodeListPlaysNewerToOlder.
  ///
  /// In en, this message translates to:
  /// **'Plays newer to older episodes'**
  String get episodeListPlaysNewerToOlder;

  /// No description provided for @episodeListPlaysOlderToNewer.
  ///
  /// In en, this message translates to:
  /// **'Plays older to newer episodes'**
  String get episodeListPlaysOlderToNewer;

  /// No description provided for @episodeListEpisodeCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 episode} other{{count} episodes}}'**
  String episodeListEpisodeCount(int count);

  /// No description provided for @episodeListUnfinishedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 unfinished} other{{count} unfinished}}'**
  String episodeListUnfinishedCount(int count);

  /// No description provided for @episodeListAutoDownloadChip.
  ///
  /// In en, this message translates to:
  /// **'Auto-Download'**
  String get episodeListAutoDownloadChip;

  /// No description provided for @episodeListSubscribedChip.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get episodeListSubscribedChip;

  /// No description provided for @episodeListExplicitChip.
  ///
  /// In en, this message translates to:
  /// **'Explicit'**
  String get episodeListExplicitChip;

  /// No description provided for @episodeListSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get episodeListSortNewest;

  /// No description provided for @episodeListSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get episodeListSortOldest;

  /// No description provided for @episodeListSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort episodes'**
  String get episodeListSortBy;

  /// No description provided for @episodeListSortPubDate.
  ///
  /// In en, this message translates to:
  /// **'Publish date'**
  String get episodeListSortPubDate;

  /// No description provided for @episodeListSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get episodeListSortTitle;

  /// No description provided for @episodeListSortSeason.
  ///
  /// In en, this message translates to:
  /// **'Season'**
  String get episodeListSortSeason;

  /// No description provided for @episodeListSortEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode number'**
  String get episodeListSortEpisode;

  /// No description provided for @episodeListSortFileName.
  ///
  /// In en, this message translates to:
  /// **'File name'**
  String get episodeListSortFileName;

  /// No description provided for @episodeListSortReverseHint.
  ///
  /// In en, this message translates to:
  /// **'Tap again to reverse the order'**
  String get episodeListSortReverseHint;

  /// No description provided for @episodeListAddedToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\" to Absorbing'**
  String episodeListAddedToAbsorbing(String title);

  /// No description provided for @episodeDetailEpisodeFallback.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episodeDetailEpisodeFallback;

  /// No description provided for @episodeDetailMarkedNotFinished.
  ///
  /// In en, this message translates to:
  /// **'Marked as not finished'**
  String get episodeDetailMarkedNotFinished;

  /// No description provided for @episodeDetailMarkedFinishedNice.
  ///
  /// In en, this message translates to:
  /// **'Marked as finished - nice!'**
  String get episodeDetailMarkedFinishedNice;

  /// No description provided for @episodeDetailMarkAbsorbedContent.
  ///
  /// In en, this message translates to:
  /// **'This will set your progress to 100% for this episode.'**
  String get episodeDetailMarkAbsorbedContent;

  /// No description provided for @episodeDetailResetProgressContent.
  ///
  /// In en, this message translates to:
  /// **'This will erase all progress for this episode and set it back to the beginning. This can\'t be undone.'**
  String get episodeDetailResetProgressContent;

  /// No description provided for @episodeDetailToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get episodeDetailToday;

  /// No description provided for @episodeDetailYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get episodeDetailYesterday;

  /// No description provided for @episodeDetailDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String episodeDetailDaysAgo(int count);

  /// No description provided for @episodeDetailWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}w ago'**
  String episodeDetailWeeksAgo(int count);

  /// No description provided for @episodeDetailDurationHm.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String episodeDetailDurationHm(int hours, int minutes);

  /// No description provided for @episodeDetailDurationM.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String episodeDetailDurationM(int minutes);

  /// No description provided for @episodeDetailResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get episodeDetailResume;

  /// No description provided for @episodeDetailPlayEpisode.
  ///
  /// In en, this message translates to:
  /// **'Play Episode'**
  String get episodeDetailPlayEpisode;

  /// No description provided for @episodeDetailEpisodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String episodeDetailEpisodeNumber(String number);

  /// No description provided for @episodeDetailSeasonNumber.
  ///
  /// In en, this message translates to:
  /// **'Season {number}'**
  String episodeDetailSeasonNumber(String number);

  /// No description provided for @editMetadataUpdatedFromMatch.
  ///
  /// In en, this message translates to:
  /// **'Metadata updated from match'**
  String get editMetadataUpdatedFromMatch;

  /// No description provided for @editMetadataConfirmMatch.
  ///
  /// In en, this message translates to:
  /// **'This will update the server metadata for this book using:\n\n\"{title}\"\n\nAll fields and the cover will be overwritten on the server.'**
  String editMetadataConfirmMatch(String title);

  /// No description provided for @editMetadataConfirmMatchWithAuthor.
  ///
  /// In en, this message translates to:
  /// **'This will update the server metadata for this book using:\n\n\"{title}\" by {author}\n\nAll fields and the cover will be overwritten on the server.'**
  String editMetadataConfirmMatchWithAuthor(String title, String author);

  /// No description provided for @seriesBooksFindMissingTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Missing Books'**
  String get seriesBooksFindMissingTitle;

  /// No description provided for @seriesBooksFindMissingContent.
  ///
  /// In en, this message translates to:
  /// **'This searches Audible to find books in this series that may be missing from your library.\n\nBooks are matched by ASIN first (depending on whether your server has ASINs for its books), then falls back to title matching. Results may not be perfectly accurate.'**
  String get seriesBooksFindMissingContent;

  /// No description provided for @seriesBooksCouldNotFindOnAudible.
  ///
  /// In en, this message translates to:
  /// **'Could not find this series on Audible'**
  String get seriesBooksCouldNotFindOnAudible;

  /// No description provided for @seriesBooksMarkAllNotFinishedContent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This will clear the finished status for the 1 book in this series.} other{This will clear the finished status for all {count} books in this series.}}'**
  String seriesBooksMarkAllNotFinishedContent(int count);

  /// No description provided for @seriesBooksFullyAbsorbContent.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This will mark the 1 book in this series as finished.} other{This will mark all {count} books in this series as finished.}}'**
  String seriesBooksFullyAbsorbContent(int count);

  /// No description provided for @seriesBooksUnmarkAll.
  ///
  /// In en, this message translates to:
  /// **'Unmark All'**
  String get seriesBooksUnmarkAll;

  /// No description provided for @seriesBooksShowAllBooks.
  ///
  /// In en, this message translates to:
  /// **'Show all books'**
  String get seriesBooksShowAllBooks;

  /// No description provided for @seriesBooksGroupBySubSeries.
  ///
  /// In en, this message translates to:
  /// **'Group by sub-series'**
  String get seriesBooksGroupBySubSeries;

  /// No description provided for @seriesBooksLoadingSubSeries.
  ///
  /// In en, this message translates to:
  /// **'Loading sub-series...'**
  String get seriesBooksLoadingSubSeries;

  /// No description provided for @seriesBooksBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String seriesBooksBookCount(int count);

  /// No description provided for @seriesBooksDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get seriesBooksDone;

  /// No description provided for @seriesBooksExplicitBadge.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get seriesBooksExplicitBadge;

  /// No description provided for @expandedCardStreaming.
  ///
  /// In en, this message translates to:
  /// **'Streaming'**
  String get expandedCardStreaming;

  /// No description provided for @expandedCardDeviceFallback.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get expandedCardDeviceFallback;

  /// No description provided for @bookmarksScreenPositionInBook.
  ///
  /// In en, this message translates to:
  /// **'{position} in {bookTitle}'**
  String bookmarksScreenPositionInBook(String position, String bookTitle);

  /// No description provided for @bookmarksScreenClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get bookmarksScreenClose;

  /// No description provided for @bookmarksScreenSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get bookmarksScreenSortNewest;

  /// No description provided for @bookmarksScreenSortPosition.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get bookmarksScreenSortPosition;

  /// No description provided for @statsScreenStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count}d'**
  String statsScreenStreakDays(int count);

  /// No description provided for @statsScreenSessionCountOne.
  ///
  /// In en, this message translates to:
  /// **'{count} session'**
  String statsScreenSessionCountOne(int count);

  /// No description provided for @statsScreenSessionCountOther.
  ///
  /// In en, this message translates to:
  /// **'{count} sessions'**
  String statsScreenSessionCountOther(int count);

  /// No description provided for @statsScreenDayMon.
  ///
  /// In en, this message translates to:
  /// **'Mon'**
  String get statsScreenDayMon;

  /// No description provided for @statsScreenDayTue.
  ///
  /// In en, this message translates to:
  /// **'Tue'**
  String get statsScreenDayTue;

  /// No description provided for @statsScreenDayWed.
  ///
  /// In en, this message translates to:
  /// **'Wed'**
  String get statsScreenDayWed;

  /// No description provided for @statsScreenDayThu.
  ///
  /// In en, this message translates to:
  /// **'Thu'**
  String get statsScreenDayThu;

  /// No description provided for @statsScreenDayFri.
  ///
  /// In en, this message translates to:
  /// **'Fri'**
  String get statsScreenDayFri;

  /// No description provided for @statsScreenDaySat.
  ///
  /// In en, this message translates to:
  /// **'Sat'**
  String get statsScreenDaySat;

  /// No description provided for @statsScreenDaySun.
  ///
  /// In en, this message translates to:
  /// **'Sun'**
  String get statsScreenDaySun;

  /// No description provided for @statsScreenDurationHm.
  ///
  /// In en, this message translates to:
  /// **'{h}h {m}m'**
  String statsScreenDurationHm(int h, int m);

  /// No description provided for @statsScreenDurationM.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String statsScreenDurationM(int m);

  /// No description provided for @statsScreenDurationLessThanMin.
  ///
  /// In en, this message translates to:
  /// **'<1m'**
  String get statsScreenDurationLessThanMin;

  /// No description provided for @statsScreenDurationZero.
  ///
  /// In en, this message translates to:
  /// **'0m'**
  String get statsScreenDurationZero;

  /// No description provided for @statsScreenDurationShortH.
  ///
  /// In en, this message translates to:
  /// **'{h}h'**
  String statsScreenDurationShortH(int h);

  /// No description provided for @statsScreenDurationShortM.
  ///
  /// In en, this message translates to:
  /// **'{m}m'**
  String statsScreenDurationShortM(int m);

  /// No description provided for @statsScreenCouldNotLoadItem.
  ///
  /// In en, this message translates to:
  /// **'Could not load item'**
  String get statsScreenCouldNotLoadItem;

  /// No description provided for @statsScreenCouldNotFindEpisode.
  ///
  /// In en, this message translates to:
  /// **'Could not find episode'**
  String get statsScreenCouldNotFindEpisode;

  /// No description provided for @statsScreenByAuthor.
  ///
  /// In en, this message translates to:
  /// **'by {author}'**
  String statsScreenByAuthor(String author);

  /// No description provided for @statsScreenListened.
  ///
  /// In en, this message translates to:
  /// **'Listened'**
  String get statsScreenListened;

  /// No description provided for @sessionEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit session'**
  String get sessionEditTitle;

  /// No description provided for @sessionDayLabel.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get sessionDayLabel;

  /// No description provided for @sessionEndPosition.
  ///
  /// In en, this message translates to:
  /// **'Ending position'**
  String get sessionEndPosition;

  /// No description provided for @sessionEndPositionHint.
  ///
  /// In en, this message translates to:
  /// **'Changing this may also update your current progress.'**
  String get sessionEndPositionHint;

  /// No description provided for @statsViewSessions.
  ///
  /// In en, this message translates to:
  /// **'View sessions'**
  String get statsViewSessions;

  /// No description provided for @statsSessionsForDate.
  ///
  /// In en, this message translates to:
  /// **'Sessions for {date}'**
  String statsSessionsForDate(String date);

  /// No description provided for @statsNoSessionsForDate.
  ///
  /// In en, this message translates to:
  /// **'No listening sessions found for this day'**
  String get statsNoSessionsForDate;

  /// No description provided for @statsSearchSessions.
  ///
  /// In en, this message translates to:
  /// **'Search sessions'**
  String get statsSearchSessions;

  /// No description provided for @statsNoSessionSearchResults.
  ///
  /// In en, this message translates to:
  /// **'No sessions match your search'**
  String get statsNoSessionSearchResults;

  /// No description provided for @statsSessionsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load sessions for this day'**
  String get statsSessionsLoadFailed;

  /// No description provided for @sessionDeleteConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete session?'**
  String get sessionDeleteConfirmTitle;

  /// No description provided for @sessionDeleteConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This removes the session and lowers your listening totals by its time. It cannot be undone.'**
  String get sessionDeleteConfirmBody;

  /// No description provided for @sessionSaved.
  ///
  /// In en, this message translates to:
  /// **'Session updated'**
  String get sessionSaved;

  /// No description provided for @sessionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Session deleted'**
  String get sessionDeleted;

  /// No description provided for @sessionSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save changes'**
  String get sessionSaveFailed;

  /// No description provided for @sessionDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete this session'**
  String get sessionDeleteFailed;

  /// No description provided for @statsScreenStartedAtPosition.
  ///
  /// In en, this message translates to:
  /// **'Started at position'**
  String get statsScreenStartedAtPosition;

  /// No description provided for @statsScreenEndedAtPosition.
  ///
  /// In en, this message translates to:
  /// **'Ended at position'**
  String get statsScreenEndedAtPosition;

  /// No description provided for @statsScreenTotalDuration.
  ///
  /// In en, this message translates to:
  /// **'Total duration'**
  String get statsScreenTotalDuration;

  /// No description provided for @statsScreenStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get statsScreenStarted;

  /// No description provided for @statsScreenUpdated.
  ///
  /// In en, this message translates to:
  /// **'Updated'**
  String get statsScreenUpdated;

  /// No description provided for @statsScreenClient.
  ///
  /// In en, this message translates to:
  /// **'Client'**
  String get statsScreenClient;

  /// No description provided for @statsScreenDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get statsScreenDevice;

  /// No description provided for @statsScreenOs.
  ///
  /// In en, this message translates to:
  /// **'OS'**
  String get statsScreenOs;

  /// No description provided for @statsScreenPlayMethod.
  ///
  /// In en, this message translates to:
  /// **'Play method'**
  String get statsScreenPlayMethod;

  /// No description provided for @statsScreenLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get statsScreenLoading;

  /// No description provided for @statsScreenJumpToStart.
  ///
  /// In en, this message translates to:
  /// **'Jump to start'**
  String get statsScreenJumpToStart;

  /// No description provided for @statsScreenJumpToEnd.
  ///
  /// In en, this message translates to:
  /// **'Jump to end'**
  String get statsScreenJumpToEnd;

  /// No description provided for @statsScreenPlayMethodDirect.
  ///
  /// In en, this message translates to:
  /// **'Direct play'**
  String get statsScreenPlayMethodDirect;

  /// No description provided for @statsScreenPlayMethodDirectStream.
  ///
  /// In en, this message translates to:
  /// **'Direct stream'**
  String get statsScreenPlayMethodDirectStream;

  /// No description provided for @statsScreenPlayMethodTranscode.
  ///
  /// In en, this message translates to:
  /// **'Transcode'**
  String get statsScreenPlayMethodTranscode;

  /// No description provided for @statsScreenPlayMethodLocal.
  ///
  /// In en, this message translates to:
  /// **'Local'**
  String get statsScreenPlayMethodLocal;

  /// No description provided for @statsScreenAmLabel.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get statsScreenAmLabel;

  /// No description provided for @statsScreenPmLabel.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get statsScreenPmLabel;

  /// No description provided for @statsScreenDateAtTime.
  ///
  /// In en, this message translates to:
  /// **'{month} {day}, {year} at {hour}:{minute} {ampm}'**
  String statsScreenDateAtTime(
    String month,
    int day,
    int year,
    int hour,
    String minute,
    String ampm,
  );

  /// No description provided for @statsScreenMonthJan.
  ///
  /// In en, this message translates to:
  /// **'Jan'**
  String get statsScreenMonthJan;

  /// No description provided for @statsScreenMonthFeb.
  ///
  /// In en, this message translates to:
  /// **'Feb'**
  String get statsScreenMonthFeb;

  /// No description provided for @statsScreenMonthMar.
  ///
  /// In en, this message translates to:
  /// **'Mar'**
  String get statsScreenMonthMar;

  /// No description provided for @statsScreenMonthApr.
  ///
  /// In en, this message translates to:
  /// **'Apr'**
  String get statsScreenMonthApr;

  /// No description provided for @statsScreenMonthMay.
  ///
  /// In en, this message translates to:
  /// **'May'**
  String get statsScreenMonthMay;

  /// No description provided for @statsScreenMonthJun.
  ///
  /// In en, this message translates to:
  /// **'Jun'**
  String get statsScreenMonthJun;

  /// No description provided for @statsScreenMonthJul.
  ///
  /// In en, this message translates to:
  /// **'Jul'**
  String get statsScreenMonthJul;

  /// No description provided for @statsScreenMonthAug.
  ///
  /// In en, this message translates to:
  /// **'Aug'**
  String get statsScreenMonthAug;

  /// No description provided for @statsScreenMonthSep.
  ///
  /// In en, this message translates to:
  /// **'Sep'**
  String get statsScreenMonthSep;

  /// No description provided for @statsScreenMonthOct.
  ///
  /// In en, this message translates to:
  /// **'Oct'**
  String get statsScreenMonthOct;

  /// No description provided for @statsScreenMonthNov.
  ///
  /// In en, this message translates to:
  /// **'Nov'**
  String get statsScreenMonthNov;

  /// No description provided for @statsScreenMonthDec.
  ///
  /// In en, this message translates to:
  /// **'Dec'**
  String get statsScreenMonthDec;

  /// No description provided for @upcomingReleasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Releases'**
  String get upcomingReleasesTitle;

  /// No description provided for @upcomingReleasesRescanTitle.
  ///
  /// In en, this message translates to:
  /// **'Rescan?'**
  String get upcomingReleasesRescanTitle;

  /// No description provided for @upcomingReleasesRescanContent.
  ///
  /// In en, this message translates to:
  /// **'These results are {days} days old. Release dates may have changed - would you like to rescan?'**
  String upcomingReleasesRescanContent(int days);

  /// No description provided for @upcomingReleasesNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get upcomingReleasesNotNow;

  /// No description provided for @upcomingReleasesRescan.
  ///
  /// In en, this message translates to:
  /// **'Rescan'**
  String get upcomingReleasesRescan;

  /// No description provided for @upcomingReleasesRescanReleaseDate.
  ///
  /// In en, this message translates to:
  /// **'Rescan Release Date'**
  String get upcomingReleasesRescanReleaseDate;

  /// No description provided for @upcomingReleasesRescanning.
  ///
  /// In en, this message translates to:
  /// **'Rescanning...'**
  String get upcomingReleasesRescanning;

  /// No description provided for @upcomingReleasesUpdatedWithDate.
  ///
  /// In en, this message translates to:
  /// **'Updated - {date}'**
  String upcomingReleasesUpdatedWithDate(String date);

  /// No description provided for @upcomingReleasesNoReleaseDateFound.
  ///
  /// In en, this message translates to:
  /// **'No release date found'**
  String get upcomingReleasesNoReleaseDateFound;

  /// No description provided for @upcomingReleasesRescanFailed.
  ///
  /// In en, this message translates to:
  /// **'Rescan failed'**
  String get upcomingReleasesRescanFailed;

  /// No description provided for @upcomingReleasesRemoveFromList.
  ///
  /// In en, this message translates to:
  /// **'Remove from list'**
  String get upcomingReleasesRemoveFromList;

  /// No description provided for @upcomingReleasesRemovedFromList.
  ///
  /// In en, this message translates to:
  /// **'Removed from list'**
  String get upcomingReleasesRemovedFromList;

  /// No description provided for @upcomingReleasesDateChip.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get upcomingReleasesDateChip;

  /// No description provided for @upcomingReleasesCheckingSeries.
  ///
  /// In en, this message translates to:
  /// **'Checking {name}... ({processed}/{total})'**
  String upcomingReleasesCheckingSeries(String name, int processed, int total);

  /// No description provided for @upcomingReleasesLoadingSeries.
  ///
  /// In en, this message translates to:
  /// **'Loading series...'**
  String get upcomingReleasesLoadingSeries;

  /// No description provided for @upcomingReleasesScannedToday.
  ///
  /// In en, this message translates to:
  /// **'(scanned today)'**
  String get upcomingReleasesScannedToday;

  /// No description provided for @upcomingReleasesServerScan.
  ///
  /// In en, this message translates to:
  /// **'Server scan'**
  String get upcomingReleasesServerScan;

  /// No description provided for @upcomingReleasesServerInfoTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanned by the server'**
  String get upcomingReleasesServerInfoTitle;

  /// No description provided for @upcomingReleasesServerInfoBody.
  ///
  /// In en, this message translates to:
  /// **'An admin set this scan up to run on the server, so it stays up to date for everyone. You can still check one book or one series again from its menu.'**
  String get upcomingReleasesServerInfoBody;

  /// No description provided for @upcomingReleasesServerNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Add a server key in Absorb companion first'**
  String get upcomingReleasesServerNeedsKey;

  /// No description provided for @upcomingReleasesServerNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Could not start the scan'**
  String get upcomingReleasesServerNotStarted;

  /// No description provided for @upcomingReleasesServerNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Could not save that to the server'**
  String get upcomingReleasesServerNotSaved;

  /// No description provided for @upcomingReleasesServerSettings.
  ///
  /// In en, this message translates to:
  /// **'Server scan settings'**
  String get upcomingReleasesServerSettings;

  /// No description provided for @upcomingReleasesServerSettingsDesc.
  ///
  /// In en, this message translates to:
  /// **'Schedule and Audible store'**
  String get upcomingReleasesServerSettingsDesc;

  /// No description provided for @upcomingReleasesServerScanNote.
  ///
  /// In en, this message translates to:
  /// **'This scan runs on the server and covers every library, for everyone.'**
  String get upcomingReleasesServerScanNote;

  /// No description provided for @upcomingReleasesServerScanning.
  ///
  /// In en, this message translates to:
  /// **'The server is starting a scan'**
  String get upcomingReleasesServerScanning;

  /// No description provided for @upcomingReleasesServerNoScanYet.
  ///
  /// In en, this message translates to:
  /// **'The server has not scanned yet'**
  String get upcomingReleasesServerNoScanYet;

  /// No description provided for @upcomingReleasesServerNoScanAdmin.
  ///
  /// In en, this message translates to:
  /// **'Tap Scan series to start the first one.'**
  String get upcomingReleasesServerNoScanAdmin;

  /// No description provided for @upcomingReleasesScannedYesterday.
  ///
  /// In en, this message translates to:
  /// **'(scanned yesterday)'**
  String get upcomingReleasesScannedYesterday;

  /// No description provided for @upcomingReleasesScannedDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'(scanned {days} days ago)'**
  String upcomingReleasesScannedDaysAgo(int days);

  /// No description provided for @upcomingReleasesUpcomingCount.
  ///
  /// In en, this message translates to:
  /// **'{count} upcoming'**
  String upcomingReleasesUpcomingCount(int count);

  /// No description provided for @upcomingReleasesRecentCount.
  ///
  /// In en, this message translates to:
  /// **'{count} recent'**
  String upcomingReleasesRecentCount(int count);

  /// No description provided for @upcomingReleasesNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No upcoming or recent releases found'**
  String get upcomingReleasesNoneFound;

  /// No description provided for @upcomingReleasesAcrossSeries.
  ///
  /// In en, this message translates to:
  /// **'{summary} across {count} series'**
  String upcomingReleasesAcrossSeries(String summary, int count);

  /// No description provided for @upcomingReleasesCheckedSeries.
  ///
  /// In en, this message translates to:
  /// **'Checked {count} series on Audible'**
  String upcomingReleasesCheckedSeries(int count);

  /// No description provided for @upcomingReleasesDateFormat.
  ///
  /// In en, this message translates to:
  /// **'{month} {day}, {year}'**
  String upcomingReleasesDateFormat(String month, int day, int year);

  /// No description provided for @upcomingReleasesSequenceLabel.
  ///
  /// In en, this message translates to:
  /// **'#{sequence}'**
  String upcomingReleasesSequenceLabel(String sequence);

  /// No description provided for @upcomingReleasesBadgeUpcoming.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get upcomingReleasesBadgeUpcoming;

  /// No description provided for @upcomingReleasesBadgeAdded.
  ///
  /// In en, this message translates to:
  /// **'ADDED'**
  String get upcomingReleasesBadgeAdded;

  /// No description provided for @upcomingReleasesBadgeMissing.
  ///
  /// In en, this message translates to:
  /// **'MISSING'**
  String get upcomingReleasesBadgeMissing;

  /// No description provided for @upcomingReleasesScanSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan settings'**
  String get upcomingReleasesScanSettingsTitle;

  /// No description provided for @upcomingReleasesFinishedAfterTitle.
  ///
  /// In en, this message translates to:
  /// **'Consider a series finished after'**
  String get upcomingReleasesFinishedAfterTitle;

  /// No description provided for @upcomingReleasesFinishedAfterDesc.
  ///
  /// In en, this message translates to:
  /// **'Series whose last book is older than this are skipped during scans and only re-checked every month or two.'**
  String get upcomingReleasesFinishedAfterDesc;

  /// No description provided for @upcomingReleasesFinishedAfterYears.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 year} other{{count} years}}'**
  String upcomingReleasesFinishedAfterYears(int count);

  /// No description provided for @upcomingReleasesFinishedAfterNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get upcomingReleasesFinishedAfterNever;

  /// No description provided for @upcomingReleasesSkippedTitle.
  ///
  /// In en, this message translates to:
  /// **'Skipped series'**
  String get upcomingReleasesSkippedTitle;

  /// No description provided for @upcomingReleasesSkippedNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing skipped yet'**
  String get upcomingReleasesSkippedNone;

  /// No description provided for @upcomingReleasesSkippedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 skipped} other{{count} skipped}}'**
  String upcomingReleasesSkippedCount(int count);

  /// No description provided for @upcomingReleasesSkippedLastBook.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Last book under a year ago} =1{Last book 1 year ago} other{Last book {count} years ago}}'**
  String upcomingReleasesSkippedLastBook(int count);

  /// No description provided for @upcomingReleasesSkippedUnmatched.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t match this series on Audible'**
  String get upcomingReleasesSkippedUnmatched;

  /// No description provided for @upcomingReleasesSkippedScanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan now'**
  String get upcomingReleasesSkippedScanNow;

  /// No description provided for @upcomingReleasesSkippedAlwaysScan.
  ///
  /// In en, this message translates to:
  /// **'Always scan'**
  String get upcomingReleasesSkippedAlwaysScan;

  /// No description provided for @upcomingReleasesSkippedNeverScan.
  ///
  /// In en, this message translates to:
  /// **'Never scan'**
  String get upcomingReleasesSkippedNeverScan;

  /// No description provided for @upcomingReleasesSkippedScanFound.
  ///
  /// In en, this message translates to:
  /// **'Found new releases in {name}'**
  String upcomingReleasesSkippedScanFound(String name);

  /// No description provided for @upcomingReleasesSkippedScanNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing new in {name}'**
  String upcomingReleasesSkippedScanNone(String name);

  /// No description provided for @upcomingReleasesSkippedOtherLibrary.
  ///
  /// In en, this message translates to:
  /// **'This list came from a different library. Run a rescan to refresh it.'**
  String get upcomingReleasesSkippedOtherLibrary;

  /// No description provided for @upcomingReleasesChipUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming'**
  String get upcomingReleasesChipUpcoming;

  /// No description provided for @upcomingReleasesChipMissing.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Missing} =1{1 missing} other{{count} missing}}'**
  String upcomingReleasesChipMissing(int count);

  /// No description provided for @upcomingReleasesNoMissing.
  ///
  /// In en, this message translates to:
  /// **'No missing books found'**
  String get upcomingReleasesNoMissing;

  /// No description provided for @upcomingReleasesScanSeries.
  ///
  /// In en, this message translates to:
  /// **'Scan series'**
  String get upcomingReleasesScanSeries;

  /// No description provided for @upcomingReleasesScanUpcomingOption.
  ///
  /// In en, this message translates to:
  /// **'Upcoming releases'**
  String get upcomingReleasesScanUpcomingOption;

  /// No description provided for @upcomingReleasesScanUpcomingOptionDesc.
  ///
  /// In en, this message translates to:
  /// **'Quick scan for new and upcoming books'**
  String get upcomingReleasesScanUpcomingOptionDesc;

  /// No description provided for @upcomingReleasesScanDeepOption.
  ///
  /// In en, this message translates to:
  /// **'Deep scan'**
  String get upcomingReleasesScanDeepOption;

  /// No description provided for @upcomingReleasesScanDeepOptionDesc.
  ///
  /// In en, this message translates to:
  /// **'Also finds missing books in every series - takes longer'**
  String get upcomingReleasesScanDeepOptionDesc;

  /// No description provided for @upcomingReleasesFirstScanNote.
  ///
  /// In en, this message translates to:
  /// **'The first scan checks every series on Audible and can take a few minutes. Later scans get much quicker once your series are sorted.'**
  String get upcomingReleasesFirstScanNote;

  /// No description provided for @upcomingReleasesLastScanReport.
  ///
  /// In en, this message translates to:
  /// **'Last scan report'**
  String get upcomingReleasesLastScanReport;

  /// No description provided for @upcomingReleasesReportChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked on Audible: {count}'**
  String upcomingReleasesReportChecked(int count);

  /// No description provided for @upcomingReleasesReportSkipped.
  ///
  /// In en, this message translates to:
  /// **'Skipped: {count}'**
  String upcomingReleasesReportSkipped(int count);

  /// No description provided for @upcomingReleasesReportUnmatched.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t match on Audible: {count}'**
  String upcomingReleasesReportUnmatched(int count);

  /// No description provided for @upcomingReleasesReportFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to check: {count}'**
  String upcomingReleasesReportFailed(int count);

  /// No description provided for @upcomingReleasesReportFound.
  ///
  /// In en, this message translates to:
  /// **'Found {upcoming} upcoming, {recent} recent'**
  String upcomingReleasesReportFound(int upcoming, int recent);

  /// No description provided for @upcomingReleasesReportFoundDeep.
  ///
  /// In en, this message translates to:
  /// **'Found {upcoming} upcoming, {recent} recent, {missing} missing'**
  String upcomingReleasesReportFoundDeep(int upcoming, int recent, int missing);

  /// No description provided for @upcomingReleasesReportMore.
  ///
  /// In en, this message translates to:
  /// **'+{count} more'**
  String upcomingReleasesReportMore(int count);

  /// No description provided for @upcomingReleasesBadgeNew.
  ///
  /// In en, this message translates to:
  /// **'NEW'**
  String get upcomingReleasesBadgeNew;

  /// No description provided for @upcomingReleasesOpenSeries.
  ///
  /// In en, this message translates to:
  /// **'Open series on Audible'**
  String get upcomingReleasesOpenSeries;

  /// No description provided for @upcomingReleasesOpenLibrarySeries.
  ///
  /// In en, this message translates to:
  /// **'Open series in library'**
  String get upcomingReleasesOpenLibrarySeries;

  /// No description provided for @upcomingReleasesAsinCopied.
  ///
  /// In en, this message translates to:
  /// **'Series ASIN copied'**
  String get upcomingReleasesAsinCopied;

  /// No description provided for @upcomingReleasesSetSeriesAsin.
  ///
  /// In en, this message translates to:
  /// **'Set series ASIN'**
  String get upcomingReleasesSetSeriesAsin;

  /// No description provided for @upcomingReleasesSetAsinInstructions.
  ///
  /// In en, this message translates to:
  /// **'Find the series on audible.com and copy the page link - the ASIN is the 10-character code starting with B0 (like B08S2YN3YS). Pasting the whole link works too.'**
  String get upcomingReleasesSetAsinInstructions;

  /// No description provided for @upcomingReleasesSetAsinHint.
  ///
  /// In en, this message translates to:
  /// **'B0… or audible.com link'**
  String get upcomingReleasesSetAsinHint;

  /// No description provided for @upcomingReleasesSetAsinSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get upcomingReleasesSetAsinSave;

  /// No description provided for @upcomingReleasesSetAsinInvalid.
  ///
  /// In en, this message translates to:
  /// **'No ASIN found in that text'**
  String get upcomingReleasesSetAsinInvalid;

  /// No description provided for @upcomingReleasesSetAsinSaved.
  ///
  /// In en, this message translates to:
  /// **'Series linked - scanning now'**
  String get upcomingReleasesSetAsinSaved;

  /// No description provided for @upcomingReleasesRemoveTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Remove book} other{Remove {count} books}}'**
  String upcomingReleasesRemoveTitle(int count);

  /// No description provided for @upcomingReleasesRemoveThisScan.
  ///
  /// In en, this message translates to:
  /// **'Remove from this scan'**
  String get upcomingReleasesRemoveThisScan;

  /// No description provided for @upcomingReleasesRemoveThisScanDesc.
  ///
  /// In en, this message translates to:
  /// **'Can come back on a future scan'**
  String get upcomingReleasesRemoveThisScanDesc;

  /// No description provided for @upcomingReleasesRemoveForever.
  ///
  /// In en, this message translates to:
  /// **'Remove from this and future scans'**
  String get upcomingReleasesRemoveForever;

  /// No description provided for @upcomingReleasesRemoveForeverDesc.
  ///
  /// In en, this message translates to:
  /// **'Goes to the removed list, restore any time'**
  String get upcomingReleasesRemoveForeverDesc;

  /// No description provided for @upcomingReleasesRemovedForeverToast.
  ///
  /// In en, this message translates to:
  /// **'Removed - won\'t show on future scans'**
  String get upcomingReleasesRemovedForeverToast;

  /// No description provided for @upcomingReleasesRemovedBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Removed books'**
  String get upcomingReleasesRemovedBooksTitle;

  /// No description provided for @upcomingReleasesRemovedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String upcomingReleasesRemovedCount(int count);

  /// No description provided for @upcomingReleasesRemovedNone.
  ///
  /// In en, this message translates to:
  /// **'No removed books'**
  String get upcomingReleasesRemovedNone;

  /// No description provided for @upcomingReleasesRestore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get upcomingReleasesRestore;

  /// No description provided for @upcomingReleasesRestoredToast.
  ///
  /// In en, this message translates to:
  /// **'Restored'**
  String get upcomingReleasesRestoredToast;

  /// No description provided for @upcomingReleasesRestoredNextScan.
  ///
  /// In en, this message translates to:
  /// **'Restored - it will show after the next scan'**
  String get upcomingReleasesRestoredNextScan;

  /// No description provided for @upcomingReleasesSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 selected} other{{count} selected}}'**
  String upcomingReleasesSelectedCount(int count);

  /// No description provided for @upcomingReleasesBulkRequest.
  ///
  /// In en, this message translates to:
  /// **'Request'**
  String get upcomingReleasesBulkRequest;

  /// No description provided for @upcomingReleasesBulkRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get upcomingReleasesBulkRemove;

  /// No description provided for @upcomingReleasesBulkRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 removed} other{{count} removed}}'**
  String upcomingReleasesBulkRemoved(int count);

  /// No description provided for @upcomingReleasesBulkRequestDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 request sent} other{{count} requests sent}}'**
  String upcomingReleasesBulkRequestDone(int count);

  /// No description provided for @upcomingReleasesBulkRequestSkipped.
  ///
  /// In en, this message translates to:
  /// **'{count} skipped'**
  String upcomingReleasesBulkRequestSkipped(int count);

  /// No description provided for @upcomingReleasesBulkScanned.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 series rescanned} other{{count} series rescanned}}'**
  String upcomingReleasesBulkScanned(int count);

  /// No description provided for @upcomingReleasesBulkScanFound.
  ///
  /// In en, this message translates to:
  /// **'{count} with new books'**
  String upcomingReleasesBulkScanFound(int count);

  /// No description provided for @seriesExcludeFromScan.
  ///
  /// In en, this message translates to:
  /// **'Exclude from series scan'**
  String get seriesExcludeFromScan;

  /// No description provided for @seriesIncludeInScan.
  ///
  /// In en, this message translates to:
  /// **'Include in series scan'**
  String get seriesIncludeInScan;

  /// No description provided for @homeScreenEpisodeFallback.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get homeScreenEpisodeFallback;

  /// No description provided for @libraryScreenUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown Title'**
  String get libraryScreenUnknownTitle;

  /// No description provided for @playlistDetailDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get playlistDetailDefaultName;

  /// No description provided for @playlistDetailItemCount.
  ///
  /// In en, this message translates to:
  /// **'{count} items'**
  String playlistDetailItemCount(int count);

  /// No description provided for @playlistDetailUnfinished.
  ///
  /// In en, this message translates to:
  /// **'Unfinished'**
  String get playlistDetailUnfinished;

  /// No description provided for @playlistDetailRemoveFromPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Remove from playlist'**
  String get playlistDetailRemoveFromPlaylist;

  /// No description provided for @playlistDetailDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get playlistDetailDone;

  /// No description provided for @playlistDetailItemsMarkedFinished.
  ///
  /// In en, this message translates to:
  /// **'{count} items marked finished'**
  String playlistDetailItemsMarkedFinished(int count);

  /// No description provided for @playlistDetailItemsMarkedUnfinished.
  ///
  /// In en, this message translates to:
  /// **'{count} items marked unfinished'**
  String playlistDetailItemsMarkedUnfinished(int count);

  /// No description provided for @playlistDetailItemsRemoved.
  ///
  /// In en, this message translates to:
  /// **'{count} items removed'**
  String playlistDetailItemsRemoved(int count);

  /// No description provided for @playlistDetailAddedToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\" to Absorbing'**
  String playlistDetailAddedToAbsorbing(String title);

  /// No description provided for @collectionDetailDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collectionDetailDefaultName;

  /// No description provided for @smartScopeBookCount.
  ///
  /// In en, this message translates to:
  /// **'Smart Scope · {count} books'**
  String smartScopeBookCount(int count);

  /// No description provided for @smartScopeNew.
  ///
  /// In en, this message translates to:
  /// **'New Smart Scope'**
  String get smartScopeNew;

  /// No description provided for @smartScopeNewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save a set of filters as a list that keeps itself up to date'**
  String get smartScopeNewSubtitle;

  /// No description provided for @smartScopeEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Smart Scope'**
  String get smartScopeEditTitle;

  /// No description provided for @smartScopeIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get smartScopeIcon;

  /// No description provided for @smartScopePublic.
  ///
  /// In en, this message translates to:
  /// **'Visible to all users'**
  String get smartScopePublic;

  /// No description provided for @smartScopeKobo.
  ///
  /// In en, this message translates to:
  /// **'Sync to Kobo'**
  String get smartScopeKobo;

  /// No description provided for @smartScopeRules.
  ///
  /// In en, this message translates to:
  /// **'Rules'**
  String get smartScopeRules;

  /// No description provided for @smartScopeMatchAll.
  ///
  /// In en, this message translates to:
  /// **'Match all'**
  String get smartScopeMatchAll;

  /// No description provided for @smartScopeMatchAny.
  ///
  /// In en, this message translates to:
  /// **'Match any'**
  String get smartScopeMatchAny;

  /// No description provided for @smartScopeAddRule.
  ///
  /// In en, this message translates to:
  /// **'Add rule'**
  String get smartScopeAddRule;

  /// No description provided for @smartScopeAddGroup.
  ///
  /// In en, this message translates to:
  /// **'Add group'**
  String get smartScopeAddGroup;

  /// No description provided for @smartScopeGroup.
  ///
  /// In en, this message translates to:
  /// **'Group'**
  String get smartScopeGroup;

  /// No description provided for @smartScopeStartFrom.
  ///
  /// In en, this message translates to:
  /// **'Start from'**
  String get smartScopeStartFrom;

  /// No description provided for @smartScopeFromScratch.
  ///
  /// In en, this message translates to:
  /// **'Build from scratch'**
  String get smartScopeFromScratch;

  /// No description provided for @smartScopeTplHasSeries.
  ///
  /// In en, this message translates to:
  /// **'Has a series'**
  String get smartScopeTplHasSeries;

  /// No description provided for @smartScopeTplRecent.
  ///
  /// In en, this message translates to:
  /// **'Added recently'**
  String get smartScopeTplRecent;

  /// No description provided for @smartScopeTplPdf.
  ///
  /// In en, this message translates to:
  /// **'PDF only'**
  String get smartScopeTplPdf;

  /// No description provided for @smartScopeTplNoGenres.
  ///
  /// In en, this message translates to:
  /// **'No genres'**
  String get smartScopeTplNoGenres;

  /// No description provided for @smartScopeTplEpub.
  ///
  /// In en, this message translates to:
  /// **'EPUB only'**
  String get smartScopeTplEpub;

  /// No description provided for @smartScopeCounting.
  ///
  /// In en, this message translates to:
  /// **'Counting...'**
  String get smartScopeCounting;

  /// No description provided for @smartScopeSort.
  ///
  /// In en, this message translates to:
  /// **'Default sort'**
  String get smartScopeSort;

  /// No description provided for @smartScopeAddSort.
  ///
  /// In en, this message translates to:
  /// **'Add sort level'**
  String get smartScopeAddSort;

  /// No description provided for @smartScopeSortNone.
  ///
  /// In en, this message translates to:
  /// **'No sort set, so books sort by title.'**
  String get smartScopeSortNone;

  /// No description provided for @smartScopeAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get smartScopeAscending;

  /// No description provided for @smartScopeDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get smartScopeDescending;

  /// No description provided for @smartScopeDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete Smart Scope'**
  String get smartScopeDelete;

  /// No description provided for @smartScopeSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the Smart Scope'**
  String get smartScopeSaveFailed;

  /// No description provided for @smartScopeDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the Smart Scope'**
  String get smartScopeDeleteFailed;

  /// No description provided for @smartScopeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the Smart Scope'**
  String get smartScopeLoadFailed;

  /// No description provided for @smartScopeUnsupportedRule.
  ///
  /// In en, this message translates to:
  /// **'This rule can only be changed on the BookOrbit web. It\'s kept as it is.'**
  String get smartScopeUnsupportedRule;

  /// No description provided for @smartScopeAnd.
  ///
  /// In en, this message translates to:
  /// **'and'**
  String get smartScopeAnd;

  /// No description provided for @smartScopeDays.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get smartScopeDays;

  /// No description provided for @smartScopeWeeks.
  ///
  /// In en, this message translates to:
  /// **'weeks'**
  String get smartScopeWeeks;

  /// No description provided for @smartScopeMonths.
  ///
  /// In en, this message translates to:
  /// **'months'**
  String get smartScopeMonths;

  /// No description provided for @smartScopePickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get smartScopePickDate;

  /// No description provided for @smartScopeAddValue.
  ///
  /// In en, this message translates to:
  /// **'Add a value'**
  String get smartScopeAddValue;

  /// No description provided for @smartScopeValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get smartScopeValue;

  /// No description provided for @smartScopeCustomFields.
  ///
  /// In en, this message translates to:
  /// **'Custom fields'**
  String get smartScopeCustomFields;

  /// No description provided for @smartScopeAnyProvider.
  ///
  /// In en, this message translates to:
  /// **'Any provider'**
  String get smartScopeAnyProvider;

  /// No description provided for @smartScopeScoreOutstanding.
  ///
  /// In en, this message translates to:
  /// **'Outstanding'**
  String get smartScopeScoreOutstanding;

  /// No description provided for @smartScopeScoreGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get smartScopeScoreGood;

  /// No description provided for @smartScopeScoreFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get smartScopeScoreFair;

  /// No description provided for @smartScopeScorePoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get smartScopeScorePoor;

  /// No description provided for @smartScopeMb.
  ///
  /// In en, this message translates to:
  /// **'MB'**
  String get smartScopeMb;

  /// No description provided for @smartScopeMaxValues.
  ///
  /// In en, this message translates to:
  /// **'Up to 20 values'**
  String get smartScopeMaxValues;

  /// No description provided for @scopeFieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get scopeFieldTitle;

  /// No description provided for @scopeFieldAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get scopeFieldAuthor;

  /// No description provided for @scopeFieldSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get scopeFieldSeries;

  /// No description provided for @scopeFieldSeriesIndex.
  ///
  /// In en, this message translates to:
  /// **'Series number'**
  String get scopeFieldSeriesIndex;

  /// No description provided for @scopeFieldGenre.
  ///
  /// In en, this message translates to:
  /// **'Genre'**
  String get scopeFieldGenre;

  /// No description provided for @scopeFieldTag.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get scopeFieldTag;

  /// No description provided for @scopeFieldReadStatus.
  ///
  /// In en, this message translates to:
  /// **'Read status'**
  String get scopeFieldReadStatus;

  /// No description provided for @scopeFieldReadProgress.
  ///
  /// In en, this message translates to:
  /// **'Reading progress'**
  String get scopeFieldReadProgress;

  /// No description provided for @scopeFieldRating.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get scopeFieldRating;

  /// No description provided for @scopeFieldFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get scopeFieldFormat;

  /// No description provided for @scopeFieldLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get scopeFieldLibrary;

  /// No description provided for @scopeFieldCollection.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get scopeFieldCollection;

  /// No description provided for @scopeFieldPublisher.
  ///
  /// In en, this message translates to:
  /// **'Publisher'**
  String get scopeFieldPublisher;

  /// No description provided for @scopeFieldLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get scopeFieldLanguage;

  /// No description provided for @scopeFieldPublishedDate.
  ///
  /// In en, this message translates to:
  /// **'Published date'**
  String get scopeFieldPublishedDate;

  /// No description provided for @scopeFieldPublishedYear.
  ///
  /// In en, this message translates to:
  /// **'Published year'**
  String get scopeFieldPublishedYear;

  /// No description provided for @scopeFieldAddedAt.
  ///
  /// In en, this message translates to:
  /// **'Date added'**
  String get scopeFieldAddedAt;

  /// No description provided for @scopeFieldStartedAt.
  ///
  /// In en, this message translates to:
  /// **'Date started'**
  String get scopeFieldStartedAt;

  /// No description provided for @scopeFieldFinishedAt.
  ///
  /// In en, this message translates to:
  /// **'Date finished'**
  String get scopeFieldFinishedAt;

  /// No description provided for @scopeFieldPageCount.
  ///
  /// In en, this message translates to:
  /// **'Page count'**
  String get scopeFieldPageCount;

  /// No description provided for @scopeFieldFileSize.
  ///
  /// In en, this message translates to:
  /// **'File size'**
  String get scopeFieldFileSize;

  /// No description provided for @scopeFieldCommunityRating.
  ///
  /// In en, this message translates to:
  /// **'Community rating'**
  String get scopeFieldCommunityRating;

  /// No description provided for @scopeFieldCommunityRatingCount.
  ///
  /// In en, this message translates to:
  /// **'Community review count'**
  String get scopeFieldCommunityRatingCount;

  /// No description provided for @scopeFieldMetadataScore.
  ///
  /// In en, this message translates to:
  /// **'Metadata score'**
  String get scopeFieldMetadataScore;

  /// No description provided for @scopeFieldIsbn.
  ///
  /// In en, this message translates to:
  /// **'ISBN'**
  String get scopeFieldIsbn;

  /// No description provided for @scopeFieldDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get scopeFieldDescription;

  /// No description provided for @scopeFieldCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get scopeFieldCover;

  /// No description provided for @scopeFieldAudioCover.
  ///
  /// In en, this message translates to:
  /// **'Audiobook cover'**
  String get scopeFieldAudioCover;

  /// No description provided for @scopeFieldFileAvailability.
  ///
  /// In en, this message translates to:
  /// **'File availability'**
  String get scopeFieldFileAvailability;

  /// No description provided for @scopeFieldLockStatus.
  ///
  /// In en, this message translates to:
  /// **'Lock status'**
  String get scopeFieldLockStatus;

  /// No description provided for @scopeFieldSeriesStatus.
  ///
  /// In en, this message translates to:
  /// **'Series status'**
  String get scopeFieldSeriesStatus;

  /// No description provided for @scopeSortUpdatedAt.
  ///
  /// In en, this message translates to:
  /// **'Date updated'**
  String get scopeSortUpdatedAt;

  /// No description provided for @scopeSortLastReadAt.
  ///
  /// In en, this message translates to:
  /// **'Last read'**
  String get scopeSortLastReadAt;

  /// No description provided for @scopeSortRandom.
  ///
  /// In en, this message translates to:
  /// **'Random'**
  String get scopeSortRandom;

  /// No description provided for @scopeOpContains.
  ///
  /// In en, this message translates to:
  /// **'contains'**
  String get scopeOpContains;

  /// No description provided for @scopeOpNotContains.
  ///
  /// In en, this message translates to:
  /// **'does not contain'**
  String get scopeOpNotContains;

  /// No description provided for @scopeOpStartsWith.
  ///
  /// In en, this message translates to:
  /// **'starts with'**
  String get scopeOpStartsWith;

  /// No description provided for @scopeOpEndsWith.
  ///
  /// In en, this message translates to:
  /// **'ends with'**
  String get scopeOpEndsWith;

  /// No description provided for @scopeOpEq.
  ///
  /// In en, this message translates to:
  /// **'is'**
  String get scopeOpEq;

  /// No description provided for @scopeOpNotEq.
  ///
  /// In en, this message translates to:
  /// **'is not'**
  String get scopeOpNotEq;

  /// No description provided for @scopeOpIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'is empty'**
  String get scopeOpIsEmpty;

  /// No description provided for @scopeOpIsNotEmpty.
  ///
  /// In en, this message translates to:
  /// **'is not empty'**
  String get scopeOpIsNotEmpty;

  /// No description provided for @scopeOpGt.
  ///
  /// In en, this message translates to:
  /// **'greater than'**
  String get scopeOpGt;

  /// No description provided for @scopeOpGte.
  ///
  /// In en, this message translates to:
  /// **'at least'**
  String get scopeOpGte;

  /// No description provided for @scopeOpLt.
  ///
  /// In en, this message translates to:
  /// **'less than'**
  String get scopeOpLt;

  /// No description provided for @scopeOpLte.
  ///
  /// In en, this message translates to:
  /// **'at most'**
  String get scopeOpLte;

  /// No description provided for @scopeOpBetween.
  ///
  /// In en, this message translates to:
  /// **'between'**
  String get scopeOpBetween;

  /// No description provided for @scopeOpIncludesAny.
  ///
  /// In en, this message translates to:
  /// **'includes any of'**
  String get scopeOpIncludesAny;

  /// No description provided for @scopeOpIncludesAll.
  ///
  /// In en, this message translates to:
  /// **'includes all of'**
  String get scopeOpIncludesAll;

  /// No description provided for @scopeOpExcludesAll.
  ///
  /// In en, this message translates to:
  /// **'excludes all of'**
  String get scopeOpExcludesAll;

  /// No description provided for @scopeOpBefore.
  ///
  /// In en, this message translates to:
  /// **'before'**
  String get scopeOpBefore;

  /// No description provided for @scopeOpAfter.
  ///
  /// In en, this message translates to:
  /// **'after'**
  String get scopeOpAfter;

  /// No description provided for @scopeOpWithinLast.
  ///
  /// In en, this message translates to:
  /// **'within the last'**
  String get scopeOpWithinLast;

  /// No description provided for @scopeOpIsMissing.
  ///
  /// In en, this message translates to:
  /// **'is missing'**
  String get scopeOpIsMissing;

  /// No description provided for @scopeOpIsPresent.
  ///
  /// In en, this message translates to:
  /// **'is present'**
  String get scopeOpIsPresent;

  /// No description provided for @scopeOpIsUnread.
  ///
  /// In en, this message translates to:
  /// **'is unread'**
  String get scopeOpIsUnread;

  /// No description provided for @scopeOpIsInProgress.
  ///
  /// In en, this message translates to:
  /// **'is in progress'**
  String get scopeOpIsInProgress;

  /// No description provided for @scopeOpIsFinished.
  ///
  /// In en, this message translates to:
  /// **'is finished'**
  String get scopeOpIsFinished;

  /// No description provided for @scopeOpIsLocked.
  ///
  /// In en, this message translates to:
  /// **'is locked'**
  String get scopeOpIsLocked;

  /// No description provided for @scopeOpIsUnlocked.
  ///
  /// In en, this message translates to:
  /// **'is unlocked'**
  String get scopeOpIsUnlocked;

  /// No description provided for @scopeOpIsUpNext.
  ///
  /// In en, this message translates to:
  /// **'is up next'**
  String get scopeOpIsUpNext;

  /// No description provided for @scopeOpIsTrue.
  ///
  /// In en, this message translates to:
  /// **'is yes'**
  String get scopeOpIsTrue;

  /// No description provided for @scopeOpIsFalse.
  ///
  /// In en, this message translates to:
  /// **'is no'**
  String get scopeOpIsFalse;

  /// No description provided for @smartScopeMatchCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No books match} =1{1 book matches} other{{count} books match}}'**
  String smartScopeMatchCount(int count);

  /// No description provided for @smartScopeDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\"? This can\'t be undone.'**
  String smartScopeDeleteConfirm(String name);

  /// No description provided for @collectionDetailBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String collectionDetailBookCount(int count);

  /// No description provided for @collectionDetailDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get collectionDetailDone;

  /// No description provided for @collectionDetailAddedToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\" to Absorbing'**
  String collectionDetailAddedToAbsorbing(String title);

  /// No description provided for @audibleSeriesNoBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No books found on Audible'**
  String get audibleSeriesNoBooksFound;

  /// No description provided for @audibleSeriesFailedToLoad.
  ///
  /// In en, this message translates to:
  /// **'Failed to load series from Audible'**
  String get audibleSeriesFailedToLoad;

  /// No description provided for @audibleSeriesSummary.
  ///
  /// In en, this message translates to:
  /// **'{total} on Audible · {missing} missing'**
  String audibleSeriesSummary(int total, int missing);

  /// No description provided for @audibleSeriesSummaryWithUpcoming.
  ///
  /// In en, this message translates to:
  /// **'{total} on Audible · {missing} missing · {upcoming} upcoming'**
  String audibleSeriesSummaryWithUpcoming(int total, int missing, int upcoming);

  /// No description provided for @audibleSeriesFilterMissing.
  ///
  /// In en, this message translates to:
  /// **'Missing ({count})'**
  String audibleSeriesFilterMissing(int count);

  /// No description provided for @audibleSeriesFilterUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Upcoming ({count})'**
  String audibleSeriesFilterUpcoming(int count);

  /// No description provided for @audibleSeriesFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String audibleSeriesFilterAll(int count);

  /// No description provided for @audibleSeriesSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching Audible...'**
  String get audibleSeriesSearching;

  /// No description provided for @audibleSeriesCompleteSeries.
  ///
  /// In en, this message translates to:
  /// **'You have the complete series!'**
  String get audibleSeriesCompleteSeries;

  /// No description provided for @audibleSeriesNoUpcoming.
  ///
  /// In en, this message translates to:
  /// **'No upcoming releases found'**
  String get audibleSeriesNoUpcoming;

  /// No description provided for @audibleSeriesUpcomingBadge.
  ///
  /// In en, this message translates to:
  /// **'UPCOMING'**
  String get audibleSeriesUpcomingBadge;

  /// No description provided for @audibleSeriesAbridged.
  ///
  /// In en, this message translates to:
  /// **'Abridged'**
  String get audibleSeriesAbridged;

  /// No description provided for @audibleSeriesRegionTitle.
  ///
  /// In en, this message translates to:
  /// **'Audible Region'**
  String get audibleSeriesRegionTitle;

  /// No description provided for @audibleSeriesOpenOnAudible.
  ///
  /// In en, this message translates to:
  /// **'Open on Audible'**
  String get audibleSeriesOpenOnAudible;

  /// No description provided for @audibleSeriesAddToCalendar.
  ///
  /// In en, this message translates to:
  /// **'Add to Calendar'**
  String get audibleSeriesAddToCalendar;

  /// No description provided for @audibleSeriesAddToUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Add to upcoming releases'**
  String get audibleSeriesAddToUpcoming;

  /// No description provided for @audibleSeriesAddedToUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Added to upcoming releases'**
  String get audibleSeriesAddedToUpcoming;

  /// No description provided for @audibleSeriesAlreadyInUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Already on the upcoming page'**
  String get audibleSeriesAlreadyInUpcoming;

  /// No description provided for @audibleSeriesCouldNotOpenAudible.
  ///
  /// In en, this message translates to:
  /// **'Could not open Audible'**
  String get audibleSeriesCouldNotOpenAudible;

  /// No description provided for @audibleSeriesCouldNotOpenCalendar.
  ///
  /// In en, this message translates to:
  /// **'Could not open calendar'**
  String get audibleSeriesCouldNotOpenCalendar;

  /// No description provided for @audibleSeriesCalendarDescription.
  ///
  /// In en, this message translates to:
  /// **'New audiobook release in the {seriesName} series'**
  String audibleSeriesCalendarDescription(String seriesName);

  /// No description provided for @authorBooksGroupBySeries.
  ///
  /// In en, this message translates to:
  /// **'Group by series'**
  String get authorBooksGroupBySeries;

  /// No description provided for @authorBooksList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get authorBooksList;

  /// No description provided for @authorBooksGrid.
  ///
  /// In en, this message translates to:
  /// **'Grid'**
  String get authorBooksGrid;

  /// No description provided for @authorBooksBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count} books'**
  String authorBooksBookCount(int count);

  /// No description provided for @metadataLookupCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get metadataLookupCover;

  /// No description provided for @metadataLookupChooseFields.
  ///
  /// In en, this message translates to:
  /// **'Choose Fields to Apply'**
  String get metadataLookupChooseFields;

  /// No description provided for @metadataLookupApplyFields.
  ///
  /// In en, this message translates to:
  /// **'Apply {count} fields'**
  String metadataLookupApplyFields(int count);

  /// No description provided for @metadataLookupFieldsSavedLocally.
  ///
  /// In en, this message translates to:
  /// **'{count} fields saved locally'**
  String metadataLookupFieldsSavedLocally(int count);

  /// No description provided for @metadataLookupOverrideLocalDisplay.
  ///
  /// In en, this message translates to:
  /// **'Override local display'**
  String get metadataLookupOverrideLocalDisplay;

  /// No description provided for @equalizerPresetFlat.
  ///
  /// In en, this message translates to:
  /// **'Flat'**
  String get equalizerPresetFlat;

  /// No description provided for @equalizerPresetVoiceBoost.
  ///
  /// In en, this message translates to:
  /// **'Voice Boost'**
  String get equalizerPresetVoiceBoost;

  /// No description provided for @equalizerPresetBassBoost.
  ///
  /// In en, this message translates to:
  /// **'Bass Boost'**
  String get equalizerPresetBassBoost;

  /// No description provided for @equalizerPresetTrebleBoost.
  ///
  /// In en, this message translates to:
  /// **'Treble Boost'**
  String get equalizerPresetTrebleBoost;

  /// No description provided for @equalizerPresetPodcast.
  ///
  /// In en, this message translates to:
  /// **'Podcast'**
  String get equalizerPresetPodcast;

  /// No description provided for @equalizerPresetAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Audiobook'**
  String get equalizerPresetAudiobook;

  /// No description provided for @equalizerPresetReduceNoise.
  ///
  /// In en, this message translates to:
  /// **'Reduce Noise'**
  String get equalizerPresetReduceNoise;

  /// No description provided for @equalizerPresetLoudness.
  ///
  /// In en, this message translates to:
  /// **'Loudness'**
  String get equalizerPresetLoudness;

  /// No description provided for @equalizerEditingSavedNamed.
  ///
  /// In en, this message translates to:
  /// **'Editing saved EQ for \"{title}\"'**
  String equalizerEditingSavedNamed(String title);

  /// No description provided for @equalizerEditingSavedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Editing saved EQ'**
  String get equalizerEditingSavedGeneric;

  /// No description provided for @equalizerPerBookEq.
  ///
  /// In en, this message translates to:
  /// **'Per-book EQ'**
  String get equalizerPerBookEq;

  /// No description provided for @notesDeleteNoteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Delete note?'**
  String get notesDeleteNoteQuestion;

  /// No description provided for @notesDeleteNoteContent.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{title}\"?'**
  String notesDeleteNoteContent(String title);

  /// No description provided for @notesExport.
  ///
  /// In en, this message translates to:
  /// **'Export'**
  String get notesExport;

  /// No description provided for @notesNewNote.
  ///
  /// In en, this message translates to:
  /// **'New note'**
  String get notesNewNote;

  /// No description provided for @librarySortFilterUpcomingReleases.
  ///
  /// In en, this message translates to:
  /// **'Scan Series'**
  String get librarySortFilterUpcomingReleases;

  /// No description provided for @librarySortFilterMatchAllAuthorsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fetch a photo and bio for every author from the metadata provider'**
  String get librarySortFilterMatchAllAuthorsSubtitle;

  /// No description provided for @librarySortFilterUpcomingReleasesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check Audible for upcoming and missing books in your series'**
  String get librarySortFilterUpcomingReleasesSubtitle;

  /// No description provided for @sleepTimerSheetChaptersLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter left} other{{count} chapters left}}'**
  String sleepTimerSheetChaptersLeft(int count);

  /// No description provided for @sleepTimerSheetAddMinutesChip.
  ///
  /// In en, this message translates to:
  /// **'+{minutes}m'**
  String sleepTimerSheetAddMinutesChip(int minutes);

  /// No description provided for @sleepTimerSheetAddChaptersChip.
  ///
  /// In en, this message translates to:
  /// **'+{count} ch'**
  String sleepTimerSheetAddChaptersChip(int count);

  /// No description provided for @sleepTimerSheetMinShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String sleepTimerSheetMinShort(int minutes);

  /// No description provided for @sleepTimerSheetSecondsShort.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String sleepTimerSheetSecondsShort(int seconds);

  /// No description provided for @sleepTimerSheetMinSecShort.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m {seconds}s'**
  String sleepTimerSheetMinSecShort(int minutes, int seconds);

  /// No description provided for @sleepTimerSheetChaptersValue.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter} other{{count} chapters}}'**
  String sleepTimerSheetChaptersValue(int count);

  /// No description provided for @sleepTimerSheetChaptersChip.
  ///
  /// In en, this message translates to:
  /// **'{count} ch'**
  String sleepTimerSheetChaptersChip(int count);

  /// No description provided for @sleepTimerSheetStartChapterSleep.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Sleep after 1 chapter} other{Sleep after {count} chapters}}'**
  String sleepTimerSheetStartChapterSleep(int count);

  /// No description provided for @sleepTimerSheetRewindOnSleep.
  ///
  /// In en, this message translates to:
  /// **'Rewind on sleep'**
  String get sleepTimerSheetRewindOnSleep;

  /// No description provided for @sleepTimerSheetShake.
  ///
  /// In en, this message translates to:
  /// **'Shake'**
  String get sleepTimerSheetShake;

  /// No description provided for @sleepTimerSheetAddsMinutes.
  ///
  /// In en, this message translates to:
  /// **'Adds {minutes} min'**
  String sleepTimerSheetAddsMinutes(int minutes);

  /// No description provided for @sleepTimerSheetAddsOneChapter.
  ///
  /// In en, this message translates to:
  /// **'Adds 1 chapter'**
  String get sleepTimerSheetAddsOneChapter;

  /// No description provided for @sleepTimerSheetResetsToFull.
  ///
  /// In en, this message translates to:
  /// **'Resets to full duration'**
  String get sleepTimerSheetResetsToFull;

  /// No description provided for @sleepTimerSheetTabSpecificChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get sleepTimerSheetTabSpecificChapter;

  /// No description provided for @sleepTimerSheetSpecificNoChapters.
  ///
  /// In en, this message translates to:
  /// **'No chapters available'**
  String get sleepTimerSheetSpecificNoChapters;

  /// No description provided for @sleepTimerSheetSpecificChapterFallback.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String sleepTimerSheetSpecificChapterFallback(int number);

  /// No description provided for @sleepTimerSheetSpecificPassedShort.
  ///
  /// In en, this message translates to:
  /// **'passed'**
  String get sleepTimerSheetSpecificPassedShort;

  /// No description provided for @sleepTimerSheetSpecificStart.
  ///
  /// In en, this message translates to:
  /// **'Chapter Start'**
  String get sleepTimerSheetSpecificStart;

  /// No description provided for @sleepTimerSheetSpecificEnd.
  ///
  /// In en, this message translates to:
  /// **'Chapter End'**
  String get sleepTimerSheetSpecificEnd;

  /// No description provided for @sleepTimerSheetSpecificEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer will end at'**
  String get sleepTimerSheetSpecificEndsAt;

  /// No description provided for @sleepTimerSheetSpecificCountdown.
  ///
  /// In en, this message translates to:
  /// **'in {countdown}'**
  String sleepTimerSheetSpecificCountdown(String countdown);

  /// No description provided for @sleepTimerSheetSpecificAlreadyPassed.
  ///
  /// In en, this message translates to:
  /// **'This point has already passed'**
  String get sleepTimerSheetSpecificAlreadyPassed;

  /// No description provided for @sleepTimerSheetSpecificStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start timer'**
  String get sleepTimerSheetSpecificStartButton;

  /// No description provided for @sleepTimerSheetSpecificStartButtonPassed.
  ///
  /// In en, this message translates to:
  /// **'Already passed'**
  String get sleepTimerSheetSpecificStartButtonPassed;

  /// No description provided for @timeAm.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get timeAm;

  /// No description provided for @timePm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get timePm;

  /// No description provided for @collectionPickerCollectionFallback.
  ///
  /// In en, this message translates to:
  /// **'Collection'**
  String get collectionPickerCollectionFallback;

  /// No description provided for @collectionPickerNameWithCount.
  ///
  /// In en, this message translates to:
  /// **'{name} ({count})'**
  String collectionPickerNameWithCount(String name, int count);

  /// No description provided for @playlistPickerPlaylistFallback.
  ///
  /// In en, this message translates to:
  /// **'Playlist'**
  String get playlistPickerPlaylistFallback;

  /// No description provided for @playlistPickerNameWithCount.
  ///
  /// In en, this message translates to:
  /// **'{name} ({count})'**
  String playlistPickerNameWithCount(String name, int count);

  /// No description provided for @cardChaptersPlayFromChapterTitle.
  ///
  /// In en, this message translates to:
  /// **'Play from chapter?'**
  String get cardChaptersPlayFromChapterTitle;

  /// No description provided for @cardChaptersPlayFromChapterContent.
  ///
  /// In en, this message translates to:
  /// **'Start playing from \"{title}\"?'**
  String cardChaptersPlayFromChapterContent(String title);

  /// No description provided for @cardChaptersPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get cardChaptersPlay;

  /// No description provided for @absorbingSharedToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get absorbingSharedToday;

  /// No description provided for @absorbingSharedYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get absorbingSharedYesterday;

  /// No description provided for @absorbingSharedMonday.
  ///
  /// In en, this message translates to:
  /// **'Monday'**
  String get absorbingSharedMonday;

  /// No description provided for @absorbingSharedTuesday.
  ///
  /// In en, this message translates to:
  /// **'Tuesday'**
  String get absorbingSharedTuesday;

  /// No description provided for @absorbingSharedWednesday.
  ///
  /// In en, this message translates to:
  /// **'Wednesday'**
  String get absorbingSharedWednesday;

  /// No description provided for @absorbingSharedThursday.
  ///
  /// In en, this message translates to:
  /// **'Thursday'**
  String get absorbingSharedThursday;

  /// No description provided for @absorbingSharedFriday.
  ///
  /// In en, this message translates to:
  /// **'Friday'**
  String get absorbingSharedFriday;

  /// No description provided for @absorbingSharedSaturday.
  ///
  /// In en, this message translates to:
  /// **'Saturday'**
  String get absorbingSharedSaturday;

  /// No description provided for @absorbingSharedSunday.
  ///
  /// In en, this message translates to:
  /// **'Sunday'**
  String get absorbingSharedSunday;

  /// No description provided for @absorbingSharedAm.
  ///
  /// In en, this message translates to:
  /// **'AM'**
  String get absorbingSharedAm;

  /// No description provided for @absorbingSharedPm.
  ///
  /// In en, this message translates to:
  /// **'PM'**
  String get absorbingSharedPm;

  /// No description provided for @sectionDetailAddedToAbsorbing.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\" to Absorbing'**
  String sectionDetailAddedToAbsorbing(String title);

  /// No description provided for @sectionDetailDoneBadge.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get sectionDetailDoneBadge;

  /// No description provided for @homeCustomizeAddGenreTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Genre Section'**
  String get homeCustomizeAddGenreTitle;

  /// No description provided for @homeCustomizeAddGenreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a genre to show on your home screen'**
  String get homeCustomizeAddGenreSubtitle;

  /// No description provided for @homeSectionDoneBadge.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get homeSectionDoneBadge;

  /// No description provided for @tipsSheetQuickBookmarksTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Bookmarks'**
  String get tipsSheetQuickBookmarksTitle;

  /// No description provided for @tipsSheetQuickBookmarksDesc.
  ///
  /// In en, this message translates to:
  /// **'Long-press the bookmark button on any card to instantly drop a bookmark at your current position without opening the bookmark sheet.'**
  String get tipsSheetQuickBookmarksDesc;

  /// No description provided for @tipsSheetCoverPlayPauseTitle.
  ///
  /// In en, this message translates to:
  /// **'Cover Play/Pause'**
  String get tipsSheetCoverPlayPauseTitle;

  /// No description provided for @tipsSheetCoverPlayPauseDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn on Cover play/pause in Settings under Playback, then tap the cover on any card to play or pause. The controls below lose their play button to make room.'**
  String get tipsSheetCoverPlayPauseDesc;

  /// No description provided for @tipsSheetFullScreenPlayerTitle.
  ///
  /// In en, this message translates to:
  /// **'Full Screen Player'**
  String get tipsSheetFullScreenPlayerTitle;

  /// No description provided for @tipsSheetFullScreenPlayerDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe up on any absorbing card to open the full screen player. Swipe down to dismiss it.'**
  String get tipsSheetFullScreenPlayerDesc;

  /// No description provided for @tipsSheetQuickAddAbsorbingTitle.
  ///
  /// In en, this message translates to:
  /// **'Quick Add to Absorbing'**
  String get tipsSheetQuickAddAbsorbingTitle;

  /// No description provided for @tipsSheetQuickAddAbsorbingDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe right on any book in a list sheet (series, author, search results) to instantly add it to your absorbing queue.'**
  String get tipsSheetQuickAddAbsorbingDesc;

  /// No description provided for @tipsSheetShakeExtendSleepTitle.
  ///
  /// In en, this message translates to:
  /// **'Shake to Extend Sleep'**
  String get tipsSheetShakeExtendSleepTitle;

  /// No description provided for @tipsSheetShakeExtendSleepDesc.
  ///
  /// In en, this message translates to:
  /// **'If you have a sleep timer running and shake your phone, it\'ll add extra minutes. Configure the amount in Settings under Sleep Timer.'**
  String get tipsSheetShakeExtendSleepDesc;

  /// No description provided for @tipsSheetSeriesNavigationTitle.
  ///
  /// In en, this message translates to:
  /// **'Series Navigation'**
  String get tipsSheetSeriesNavigationTitle;

  /// No description provided for @tipsSheetSeriesNavigationDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the series name in a book\'s details to see every book in the series, in reading order.'**
  String get tipsSheetSeriesNavigationDesc;

  /// No description provided for @tipsSheetSwipeBetweenBooksTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe Between Books'**
  String get tipsSheetSwipeBetweenBooksTitle;

  /// No description provided for @tipsSheetSwipeBetweenBooksDesc.
  ///
  /// In en, this message translates to:
  /// **'Swipe left and right on the Absorbing screen to switch between your in-progress books. With Manual queue mode on, the cards also act as your queue, so the next one auto-plays when the current one finishes.'**
  String get tipsSheetSwipeBetweenBooksDesc;

  /// No description provided for @tipsSheetTapToSeekTitle.
  ///
  /// In en, this message translates to:
  /// **'Tap to Seek'**
  String get tipsSheetTapToSeekTitle;

  /// No description provided for @tipsSheetTapToSeekDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap anywhere on the chapter or book progress bar to jump directly to that position. You can also drag the bars for fine-grained control.'**
  String get tipsSheetTapToSeekDesc;

  /// No description provided for @tipsSheetSpeedAdjustedTimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Speed-Adjusted Time'**
  String get tipsSheetSpeedAdjustedTimeTitle;

  /// No description provided for @tipsSheetSpeedAdjustedTimeDesc.
  ///
  /// In en, this message translates to:
  /// **'Every time shown - position, remaining, chapters, bookmarks - adjusts to your playback speed. Listening at 1.5x? The times shown reflect how long they\'ll actually take you.'**
  String get tipsSheetSpeedAdjustedTimeDesc;

  /// No description provided for @tipsSheetPlaybackHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Playback History'**
  String get tipsSheetPlaybackHistoryTitle;

  /// No description provided for @tipsSheetPlaybackHistoryDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the History button on any card to see a timeline of every play, pause, seek, and speed change. Tap any event to jump back to that position.'**
  String get tipsSheetPlaybackHistoryDesc;

  /// No description provided for @tipsSheetAutoRewindTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto-Rewind'**
  String get tipsSheetAutoRewindTitle;

  /// No description provided for @tipsSheetAutoRewindDesc.
  ///
  /// In en, this message translates to:
  /// **'When you resume after a pause, Absorb automatically rewinds a few seconds so you don\'t lose your place. The rewind amount scales with how long you were away. Configure it in Settings.'**
  String get tipsSheetAutoRewindDesc;

  /// No description provided for @tipsSheetSeriesQueueModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Series Queue Mode'**
  String get tipsSheetSeriesQueueModeTitle;

  /// No description provided for @tipsSheetSeriesQueueModeDesc.
  ///
  /// In en, this message translates to:
  /// **'When you finish a book that\'s part of a series, Absorb can automatically play the next book. Set queue mode to \"Series\" in Settings.'**
  String get tipsSheetSeriesQueueModeDesc;

  /// No description provided for @tipsSheetOfflineModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Offline Mode'**
  String get tipsSheetOfflineModeTitle;

  /// No description provided for @tipsSheetOfflineModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the green cloud at the top of Home, Library or Absorbing to go offline. Syncing stops, nothing uses data and only your downloads show. The cloud goes orange while you\'re offline, and tapping it again reconnects. A red cloud means you\'ve been signed out: your downloads still play, and what you listen to syncs once you sign back in.'**
  String get tipsSheetOfflineModeDesc;

  /// No description provided for @tipsSheetUpcomingReleasesTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Releases'**
  String get tipsSheetUpcomingReleasesTitle;

  /// No description provided for @tipsSheetUpcomingReleasesDesc.
  ///
  /// In en, this message translates to:
  /// **'On the Series tab, tap the tab again to open its sort and filter sheet, then choose Upcoming Releases to see new and upcoming books across your series, sorted by release date.'**
  String get tipsSheetUpcomingReleasesDesc;

  /// No description provided for @tipsSheetPerBookEqTitle.
  ///
  /// In en, this message translates to:
  /// **'Per-Book Equalizer'**
  String get tipsSheetPerBookEqTitle;

  /// No description provided for @tipsSheetPerBookEqDesc.
  ///
  /// In en, this message translates to:
  /// **'Each book remembers its own equalizer settings. Tweak EQ once for a sci-fi epic and the next time you play it, it sounds the same.'**
  String get tipsSheetPerBookEqDesc;

  /// No description provided for @tipsSheetPerBookSpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'Per-Book Speed'**
  String get tipsSheetPerBookSpeedTitle;

  /// No description provided for @tipsSheetPerBookSpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'Playback speed is saved per book. Run nonfiction at 1.5x and dramatic fiction at 1.0x without setting it every time.'**
  String get tipsSheetPerBookSpeedDesc;

  /// No description provided for @tipsSheetAutoSleepWindowTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto Sleep Window'**
  String get tipsSheetAutoSleepWindowTitle;

  /// No description provided for @tipsSheetAutoSleepWindowDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn on Auto sleep timer in Settings under Sleep Timer and pick the hours you usually fall asleep. The timer starts itself when you listen in that window.'**
  String get tipsSheetAutoSleepWindowDesc;

  /// No description provided for @tipsSheetSleepFadeChimeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sleep Fade and Chime'**
  String get tipsSheetSleepFadeChimeTitle;

  /// No description provided for @tipsSheetSleepFadeChimeDesc.
  ///
  /// In en, this message translates to:
  /// **'When the sleep timer ends, audio gradually fades out and an optional chime plays so it doesn\'t cut off mid-sentence.'**
  String get tipsSheetSleepFadeChimeDesc;

  /// No description provided for @tipsSheetCarModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Car Mode'**
  String get tipsSheetCarModeTitle;

  /// No description provided for @tipsSheetCarModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the car icon to switch to giant-button mode designed for safer use while driving.'**
  String get tipsSheetCarModeDesc;

  /// No description provided for @tipsSheetAudibleSeriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Missing Books'**
  String get tipsSheetAudibleSeriesTitle;

  /// No description provided for @tipsSheetAudibleSeriesDesc.
  ///
  /// In en, this message translates to:
  /// **'Open a series and tap Find Missing Books to compare it with the full list on Audible and see what you don\'t have yet.'**
  String get tipsSheetAudibleSeriesDesc;

  /// No description provided for @tipsSheetTranscribeBookmarkTitle.
  ///
  /// In en, this message translates to:
  /// **'Transcribe Bookmarks'**
  String get tipsSheetTranscribeBookmarkTitle;

  /// No description provided for @tipsSheetTranscribeBookmarkDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn the audio at any bookmark into text, fully on your device. Enable it in Settings under Advanced > Transcription and download a model, then tap Transcribe on a bookmark - the text lands in its note, ready to fix up or share.'**
  String get tipsSheetTranscribeBookmarkDesc;

  /// No description provided for @tipsSheetFindBetweenFormatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump Between Audiobook and Ebook'**
  String get tipsSheetFindBetweenFormatsTitle;

  /// No description provided for @tipsSheetFindBetweenFormatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap Find in ebook on a card to open the ebook where you\'re listening. In the reader, select some text and tap the headphones to start the audiobook right there. Most books need Transcription turned on in Settings under Advanced. A read aloud EPUB works without it.'**
  String get tipsSheetFindBetweenFormatsDesc;

  /// No description provided for @tipsSheetShareQuoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Quotes'**
  String get tipsSheetShareQuoteTitle;

  /// No description provided for @tipsSheetShareQuoteDesc.
  ///
  /// In en, this message translates to:
  /// **'Share an ebook highlight or a bookmark note as an image with the quote over the book cover. Look for the share option on highlights and in the bookmark sheet.'**
  String get tipsSheetShareQuoteDesc;

  /// No description provided for @tipsSheetClipExportTitle.
  ///
  /// In en, this message translates to:
  /// **'Export Audio Clips'**
  String get tipsSheetClipExportTitle;

  /// No description provided for @tipsSheetClipExportDesc.
  ///
  /// In en, this message translates to:
  /// **'Open a bookmark and tap Export clip to trim and save a short audio snippet of the book, cover art included - great for sharing a favorite scene.'**
  String get tipsSheetClipExportDesc;

  /// No description provided for @tipsSheetAllHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'All Highlights in One Place'**
  String get tipsSheetAllHighlightsTitle;

  /// No description provided for @tipsSheetAllHighlightsDesc.
  ///
  /// In en, this message translates to:
  /// **'The All Bookmarks page has a Highlights tab collecting every ebook highlight from every book. Tap one to share it or jump back into the book.'**
  String get tipsSheetAllHighlightsDesc;

  /// No description provided for @tipsSheetVolumeKeyPagesTitle.
  ///
  /// In en, this message translates to:
  /// **'Volume-Key Page Turns'**
  String get tipsSheetVolumeKeyPagesTitle;

  /// No description provided for @tipsSheetVolumeKeyPagesDesc.
  ///
  /// In en, this message translates to:
  /// **'Turn ebook pages with the volume keys. Enable it in the reader\'s settings - normal or mirrored direction, and it can stay on even while audio is playing.'**
  String get tipsSheetVolumeKeyPagesDesc;

  /// No description provided for @tipsSheetSettingsSyncTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings Sync'**
  String get tipsSheetSettingsSyncTitle;

  /// No description provided for @tipsSheetSettingsSyncDesc.
  ///
  /// In en, this message translates to:
  /// **'Keep your settings, per-book speeds and Absorbing order in step across devices through your own WebDAV server. Set it up in Settings under Backup and sync.'**
  String get tipsSheetSettingsSyncDesc;

  /// No description provided for @tipsSheetNavLongPressTitle.
  ///
  /// In en, this message translates to:
  /// **'Long-Press the Bottom Tabs'**
  String get tipsSheetNavLongPressTitle;

  /// No description provided for @tipsSheetNavLongPressDesc.
  ///
  /// In en, this message translates to:
  /// **'Hold any tab at the bottom and pick what holding it does, like play or pause, search or your current book\'s details. Change it later in Settings under Advanced, in Tab hold shortcuts.'**
  String get tipsSheetNavLongPressDesc;

  /// No description provided for @tipsSheetReadAlongTitle.
  ///
  /// In en, this message translates to:
  /// **'Read Along on the Card'**
  String get tipsSheetReadAlongTitle;

  /// No description provided for @tipsSheetReadAlongDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap Read along on a card and the cover makes way for the words as they\'re read. A read aloud EPUB works right away, and other audiobooks need Transcription turned on. Size, color and where it opens are in Settings under Advanced.'**
  String get tipsSheetReadAlongDesc;

  /// No description provided for @tipsSheetJumpUndoTitle.
  ///
  /// In en, this message translates to:
  /// **'Undo a Jump'**
  String get tipsSheetJumpUndoTitle;

  /// No description provided for @tipsSheetJumpUndoDesc.
  ///
  /// In en, this message translates to:
  /// **'Bumped the progress bar? Tap Undo on the card right after and you\'re back where you were.'**
  String get tipsSheetJumpUndoDesc;

  /// No description provided for @tipsSheetReaderSwipeTitle.
  ///
  /// In en, this message translates to:
  /// **'Swipe the Reader\'s Player'**
  String get tipsSheetReaderSwipeTitle;

  /// No description provided for @tipsSheetReaderSwipeDesc.
  ///
  /// In en, this message translates to:
  /// **'While a book plays in the reader, swipe the small player right or left to skip. Swipe it up for the rest of the controls.'**
  String get tipsSheetReaderSwipeDesc;

  /// No description provided for @tipsSheetSentenceModeTitle.
  ///
  /// In en, this message translates to:
  /// **'Sentence Mode'**
  String get tipsSheetSentenceModeTitle;

  /// No description provided for @tipsSheetSentenceModeDesc.
  ///
  /// In en, this message translates to:
  /// **'Read one sentence at a time, with nothing else on the page. Turn it on in the reader\'s settings.'**
  String get tipsSheetSentenceModeDesc;

  /// No description provided for @tipsSheetTapZonesTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Own Tap Zones'**
  String get tipsSheetTapZonesTitle;

  /// No description provided for @tipsSheetTapZonesDesc.
  ///
  /// In en, this message translates to:
  /// **'Choose what tapping each part of a page does, and drag the lines to resize the squares. Look for Tap zones in the reader\'s settings.'**
  String get tipsSheetTapZonesDesc;

  /// No description provided for @tipsSheetAutoScrollTitle.
  ///
  /// In en, this message translates to:
  /// **'Auto Scroll'**
  String get tipsSheetAutoScrollTitle;

  /// No description provided for @tipsSheetAutoScrollDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap Auto scroll in the reader and the pages move on their own. Drag the middle of the screen to change the speed and tap to stop. Hold the button to set a sleep timer for it.'**
  String get tipsSheetAutoScrollDesc;

  /// No description provided for @tipsSheetQuickMenuTitle.
  ///
  /// In en, this message translates to:
  /// **'Hold a Book'**
  String get tipsSheetQuickMenuTitle;

  /// No description provided for @tipsSheetQuickMenuDesc.
  ///
  /// In en, this message translates to:
  /// **'Press and hold a book on Home or in the Library for quick actions, without opening its details.'**
  String get tipsSheetQuickMenuDesc;

  /// No description provided for @tipsSheetShareStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Share Your Stats'**
  String get tipsSheetShareStatsTitle;

  /// No description provided for @tipsSheetShareStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the share button on the Stats page to turn your week, month or year of listening and reading into pictures. You choose what goes in them.'**
  String get tipsSheetShareStatsDesc;

  /// No description provided for @tipsSheetLibrarySpeedTitle.
  ///
  /// In en, this message translates to:
  /// **'A Speed for Each Library'**
  String get tipsSheetLibrarySpeedTitle;

  /// No description provided for @tipsSheetLibrarySpeedDesc.
  ///
  /// In en, this message translates to:
  /// **'Give each library its own default speed and skip times, so podcasts can start faster than audiobooks. It\'s in Settings under Library.'**
  String get tipsSheetLibrarySpeedDesc;

  /// No description provided for @tipsSheetEditLayoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Arrange the Card\'s Buttons'**
  String get tipsSheetEditLayoutTitle;

  /// No description provided for @tipsSheetEditLayoutDesc.
  ///
  /// In en, this message translates to:
  /// **'Open More on a card and tap the pencil to pick which buttons show on the card and in what order.'**
  String get tipsSheetEditLayoutDesc;

  /// No description provided for @tipsSheetAppLookTitle.
  ///
  /// In en, this message translates to:
  /// **'Color From the Cover'**
  String get tipsSheetAppLookTitle;

  /// No description provided for @tipsSheetAppLookDesc.
  ///
  /// In en, this message translates to:
  /// **'In Settings under Appearance, let the app take its color from the book you\'re playing. The Tonal background carries that color through every page.'**
  String get tipsSheetAppLookDesc;

  /// No description provided for @tipsSectionListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get tipsSectionListening;

  /// No description provided for @tipsSectionReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get tipsSectionReading;

  /// No description provided for @tipsSectionFinding.
  ///
  /// In en, this message translates to:
  /// **'Finding books'**
  String get tipsSectionFinding;

  /// No description provided for @tipsSectionSaving.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks and sharing'**
  String get tipsSectionSaving;

  /// No description provided for @tipsSectionYours.
  ///
  /// In en, this message translates to:
  /// **'Make it yours'**
  String get tipsSectionYours;

  /// No description provided for @bookCardUnknownTitle.
  ///
  /// In en, this message translates to:
  /// **'Unknown Title'**
  String get bookCardUnknownTitle;

  /// No description provided for @bookCardExplicitBadge.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get bookCardExplicitBadge;

  /// No description provided for @bookCardDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get bookCardDone;

  /// No description provided for @bookCardSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get bookCardSaved;

  /// No description provided for @episodeRowEpisode.
  ///
  /// In en, this message translates to:
  /// **'Episode'**
  String get episodeRowEpisode;

  /// No description provided for @episodeRowToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get episodeRowToday;

  /// No description provided for @episodeRowYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get episodeRowYesterday;

  /// No description provided for @episodeRowDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String episodeRowDaysAgo(int count);

  /// No description provided for @episodeRowWeeksAgo.
  ///
  /// In en, this message translates to:
  /// **'{count}w ago'**
  String episodeRowWeeksAgo(int count);

  /// No description provided for @episodeRowDurationHm.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String episodeRowDurationHm(int hours, int minutes);

  /// No description provided for @episodeRowDurationM.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String episodeRowDurationM(int minutes);

  /// No description provided for @episodeRowSeasonShort.
  ///
  /// In en, this message translates to:
  /// **'S{number}'**
  String episodeRowSeasonShort(String number);

  /// No description provided for @episodeRowEpisodeShort.
  ///
  /// In en, this message translates to:
  /// **'E{number}'**
  String episodeRowEpisodeShort(String number);

  /// No description provided for @librarySearchResultsExplicitBadge.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get librarySearchResultsExplicitBadge;

  /// No description provided for @librarySearchResultsDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get librarySearchResultsDone;

  /// No description provided for @librarySearchResultsSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get librarySearchResultsSaved;

  /// No description provided for @librarySearchResultsSequence.
  ///
  /// In en, this message translates to:
  /// **'#{number}'**
  String librarySearchResultsSequence(String number);

  /// No description provided for @librarySearchResultsUnknownSeries.
  ///
  /// In en, this message translates to:
  /// **'Unknown Series'**
  String get librarySearchResultsUnknownSeries;

  /// No description provided for @librarySearchResultsUnknownEpisode.
  ///
  /// In en, this message translates to:
  /// **'Unknown Episode'**
  String get librarySearchResultsUnknownEpisode;

  /// No description provided for @librarySearchResultsBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String librarySearchResultsBookCount(int count);

  /// No description provided for @libraryGridTilesExplicitBadge.
  ///
  /// In en, this message translates to:
  /// **'E'**
  String get libraryGridTilesExplicitBadge;

  /// No description provided for @libraryGridTilesDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get libraryGridTilesDone;

  /// No description provided for @libraryGridTilesSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get libraryGridTilesSaved;

  /// No description provided for @libraryGridTilesSequence.
  ///
  /// In en, this message translates to:
  /// **'#{number}'**
  String libraryGridTilesSequence(String number);

  /// No description provided for @libraryGridTilesUnknownSeries.
  ///
  /// In en, this message translates to:
  /// **'Unknown Series'**
  String get libraryGridTilesUnknownSeries;

  /// No description provided for @seriesCardUnknownSeries.
  ///
  /// In en, this message translates to:
  /// **'Unknown Series'**
  String get seriesCardUnknownSeries;

  /// No description provided for @seriesCardBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String seriesCardBookCount(int count);

  /// No description provided for @cardProgressFineScrubbing.
  ///
  /// In en, this message translates to:
  /// **'Fine Scrubbing'**
  String get cardProgressFineScrubbing;

  /// No description provided for @cardProgressQuarterSpeed.
  ///
  /// In en, this message translates to:
  /// **'Quarter Speed'**
  String get cardProgressQuarterSpeed;

  /// No description provided for @cardProgressHalfSpeed.
  ///
  /// In en, this message translates to:
  /// **'Half Speed'**
  String get cardProgressHalfSpeed;

  /// No description provided for @cardProgressChapterPrefix.
  ///
  /// In en, this message translates to:
  /// **'Chapter {number}'**
  String cardProgressChapterPrefix(String number);

  /// No description provided for @cardEdgeProgressFineScrubbing.
  ///
  /// In en, this message translates to:
  /// **'Fine Scrubbing'**
  String get cardEdgeProgressFineScrubbing;

  /// No description provided for @cardEdgeProgressQuarterSpeed.
  ///
  /// In en, this message translates to:
  /// **'Quarter Speed'**
  String get cardEdgeProgressQuarterSpeed;

  /// No description provided for @cardEdgeProgressHalfSpeed.
  ///
  /// In en, this message translates to:
  /// **'Half Speed'**
  String get cardEdgeProgressHalfSpeed;

  /// No description provided for @authSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired. Please log in again.'**
  String get authSessionExpired;

  /// No description provided for @authCannotReachServer.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach server at {url}'**
  String authCannotReachServer(String url);

  /// No description provided for @authInvalidUsernameOrPassword.
  ///
  /// In en, this message translates to:
  /// **'Invalid username or password'**
  String get authInvalidUsernameOrPassword;

  /// No description provided for @authTooManyTries.
  ///
  /// In en, this message translates to:
  /// **'Too many sign-in tries. Wait a few minutes and try again.'**
  String get authTooManyTries;

  /// No description provided for @authInvalidApiKey.
  ///
  /// In en, this message translates to:
  /// **'Invalid API key'**
  String get authInvalidApiKey;

  /// No description provided for @authLoginFailedDetail.
  ///
  /// In en, this message translates to:
  /// **'Login failed - check your server address and credentials'**
  String get authLoginFailedDetail;

  /// No description provided for @authUnexpectedServerResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected server response'**
  String get authUnexpectedServerResponse;

  /// No description provided for @authSsoUnexpectedResponse.
  ///
  /// In en, this message translates to:
  /// **'SSO returned an unexpected response'**
  String get authSsoUnexpectedResponse;

  /// No description provided for @authSwitchedToLocalServer.
  ///
  /// In en, this message translates to:
  /// **'Switched to local server'**
  String get authSwitchedToLocalServer;

  /// No description provided for @authSwitchedToRemoteServer.
  ///
  /// In en, this message translates to:
  /// **'Switched to remote server'**
  String get authSwitchedToRemoteServer;

  /// No description provided for @lpDeletedFinishedDownload.
  ///
  /// In en, this message translates to:
  /// **'Deleted finished download'**
  String get lpDeletedFinishedDownload;

  /// No description provided for @lpSubscribedPodcastDownloading.
  ///
  /// In en, this message translates to:
  /// **'{showTitle}: {count, plural, =1{1 new episode downloading} other{{count} new episodes downloading}}'**
  String lpSubscribedPodcastDownloading(String showTitle, int count);

  /// No description provided for @lpSubscribedEpisodeAddedStart.
  ///
  /// In en, this message translates to:
  /// **'{showTitle} added to the top of your queue'**
  String lpSubscribedEpisodeAddedStart(String showTitle);

  /// No description provided for @lpSubscribedEpisodeAddedSecond.
  ///
  /// In en, this message translates to:
  /// **'{showTitle} added 2nd in your queue'**
  String lpSubscribedEpisodeAddedSecond(String showTitle);

  /// No description provided for @lpSubscribedEpisodeAddedEnd.
  ///
  /// In en, this message translates to:
  /// **'{showTitle} added to the end of your queue'**
  String lpSubscribedEpisodeAddedEnd(String showTitle);

  /// No description provided for @lpSubscribedEpisodeDownloaded.
  ///
  /// In en, this message translates to:
  /// **'New {showTitle} episode downloaded'**
  String lpSubscribedEpisodeDownloaded(String showTitle);

  /// No description provided for @statsWeekStartsOn.
  ///
  /// In en, this message translates to:
  /// **'Week starts on'**
  String get statsWeekStartsOn;

  /// No description provided for @episodeListNewEpisodePosition.
  ///
  /// In en, this message translates to:
  /// **'New episode position'**
  String get episodeListNewEpisodePosition;

  /// No description provided for @episodeListPositionTop.
  ///
  /// In en, this message translates to:
  /// **'Top of queue'**
  String get episodeListPositionTop;

  /// No description provided for @episodeListPositionSecond.
  ///
  /// In en, this message translates to:
  /// **'Second in queue'**
  String get episodeListPositionSecond;

  /// No description provided for @episodeListPositionEnd.
  ///
  /// In en, this message translates to:
  /// **'End of queue'**
  String get episodeListPositionEnd;

  /// No description provided for @episodeListPositionNone.
  ///
  /// In en, this message translates to:
  /// **'Don\'t add to queue'**
  String get episodeListPositionNone;

  /// No description provided for @episodeListPositionNoneDesc.
  ///
  /// In en, this message translates to:
  /// **'Still notified and downloaded'**
  String get episodeListPositionNoneDesc;

  /// No description provided for @sleepRewindUndoNote.
  ///
  /// In en, this message translates to:
  /// **'Hit play within {minutes} minutes and the rewind is undone'**
  String sleepRewindUndoNote(int minutes);

  /// No description provided for @lpQueueDownloadingItems.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Queue: downloading 1 item} other{Queue: downloading {count} items}}'**
  String lpQueueDownloadingItems(int count);

  /// No description provided for @lpDownloadingBooks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Downloading 1 book} other{Downloading {count} books}}'**
  String lpDownloadingBooks(int count);

  /// No description provided for @lpDownloadingEpisodes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Downloading 1 episode} other{Downloading {count} episodes}}'**
  String lpDownloadingEpisodes(int count);

  /// No description provided for @downloadNotifProgressChannelName.
  ///
  /// In en, this message translates to:
  /// **'Download Progress'**
  String get downloadNotifProgressChannelName;

  /// No description provided for @downloadNotifProgressChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows progress during audiobook downloads'**
  String get downloadNotifProgressChannelDesc;

  /// No description provided for @downloadNotifAlertChannelName.
  ///
  /// In en, this message translates to:
  /// **'Download Alerts'**
  String get downloadNotifAlertChannelName;

  /// No description provided for @downloadNotifAlertChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Notifications when downloads finish or fail'**
  String get downloadNotifAlertChannelDesc;

  /// No description provided for @downloadNotifDownloadingTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading…'**
  String get downloadNotifDownloadingTitle;

  /// No description provided for @downloadNotifActiveCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 download active} other{{count} downloads active}}'**
  String downloadNotifActiveCount(int count);

  /// No description provided for @downloadNotifSlotTitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading: {title}'**
  String downloadNotifSlotTitle(String title);

  /// No description provided for @downloadNotifStartingLabel.
  ///
  /// In en, this message translates to:
  /// **'Starting…'**
  String get downloadNotifStartingLabel;

  /// No description provided for @downloadNotifCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Complete'**
  String get downloadNotifCompleteTitle;

  /// No description provided for @downloadNotifCompleteBody.
  ///
  /// In en, this message translates to:
  /// **'{title} is ready to listen offline'**
  String downloadNotifCompleteBody(String title);

  /// No description provided for @downloadNotifFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Download Failed'**
  String get downloadNotifFailedTitle;

  /// No description provided for @upcomingNotifChannelName.
  ///
  /// In en, this message translates to:
  /// **'Upcoming Release Scan'**
  String get upcomingNotifChannelName;

  /// No description provided for @upcomingNotifChannelDesc.
  ///
  /// In en, this message translates to:
  /// **'Shows progress while scanning for upcoming releases'**
  String get upcomingNotifChannelDesc;

  /// No description provided for @upcomingNotifScanTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning for upcoming releases'**
  String get upcomingNotifScanTitle;

  /// No description provided for @upcomingNotifStartingScan.
  ///
  /// In en, this message translates to:
  /// **'Starting scan…'**
  String get upcomingNotifStartingScan;

  /// No description provided for @upcomingNotifCheckingSeries.
  ///
  /// In en, this message translates to:
  /// **'Checking {seriesName}… ({current}/{total})'**
  String upcomingNotifCheckingSeries(String seriesName, int current, int total);

  /// No description provided for @upcomingNotifFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Upcoming releases found!'**
  String get upcomingNotifFoundTitle;

  /// No description provided for @upcomingNotifFoundBody.
  ///
  /// In en, this message translates to:
  /// **'{books} upcoming across {series, plural, =1{1 series} other{{series} series}}'**
  String upcomingNotifFoundBody(int books, int series);

  /// No description provided for @androidAutoTabContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get androidAutoTabContinue;

  /// No description provided for @androidAutoTabLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get androidAutoTabLibrary;

  /// No description provided for @androidAutoTabDownloads.
  ///
  /// In en, this message translates to:
  /// **'Downloads'**
  String get androidAutoTabDownloads;

  /// No description provided for @settingsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search settings...'**
  String get settingsSearchHint;

  /// No description provided for @settingsSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching settings'**
  String get settingsSearchNoResults;

  /// No description provided for @carConnectAutoplay.
  ///
  /// In en, this message translates to:
  /// **'Start playback when Android Auto connects'**
  String get carConnectAutoplay;

  /// No description provided for @carConnectAutoplayIos.
  ///
  /// In en, this message translates to:
  /// **'Start playback when CarPlay connects'**
  String get carConnectAutoplayIos;

  /// No description provided for @carConnectAutoplayOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The last book you were listening to starts by itself when the car connects'**
  String get carConnectAutoplayOnSubtitle;

  /// No description provided for @carConnectAutoplayOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Playback waits for you to press play'**
  String get carConnectAutoplayOffSubtitle;

  /// No description provided for @sectionCar.
  ///
  /// In en, this message translates to:
  /// **'Android Auto'**
  String get sectionCar;

  /// No description provided for @sectionCarIos.
  ///
  /// In en, this message translates to:
  /// **'CarPlay'**
  String get sectionCarIos;

  /// No description provided for @sectionSiri.
  ///
  /// In en, this message translates to:
  /// **'Siri'**
  String get sectionSiri;

  /// No description provided for @siriUseWithSiri.
  ///
  /// In en, this message translates to:
  /// **'Use with Siri'**
  String get siriUseWithSiri;

  /// No description provided for @siriStatusOn.
  ///
  /// In en, this message translates to:
  /// **'On. Siri can find and play your books and podcasts by name.'**
  String get siriStatusOn;

  /// No description provided for @siriStatusAsk.
  ///
  /// In en, this message translates to:
  /// **'Let Siri find and play your books and podcasts by name.'**
  String get siriStatusAsk;

  /// No description provided for @siriStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Siri is turned off for Absorb. Turn it on in iOS Settings.'**
  String get siriStatusOff;

  /// No description provided for @siriAllow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get siriAllow;

  /// No description provided for @siriOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get siriOpenSettings;

  /// No description provided for @siriThingsToSay.
  ///
  /// In en, this message translates to:
  /// **'Things to say'**
  String get siriThingsToSay;

  /// No description provided for @siriExamples.
  ///
  /// In en, this message translates to:
  /// **'\"Play [book title] on Absorb\"\n\"Play [series name] on Absorb\"\n\"Play something by [author] on Absorb\"\n\"Play the latest episode of [podcast] on Absorb\"\n\"Resume Absorb\"\n\"Skip back in Absorb\"\n\"Next chapter in Absorb\"\n\"Set a sleep timer in Absorb\"\n\"Add a bookmark in Absorb\"\n\"What am I listening to in Absorb\"'**
  String get siriExamples;

  /// No description provided for @siriShortcutsNote.
  ///
  /// In en, this message translates to:
  /// **'Resume, pause, skips, chapters, the sleep timer, bookmarks and what\'s playing work even without this permission. They are also in the Shortcuts app for automations and the Action button.'**
  String get siriShortcutsNote;

  /// No description provided for @carBookOrder.
  ///
  /// In en, this message translates to:
  /// **'Book order in the car'**
  String get carBookOrder;

  /// No description provided for @carBookOrderReverse.
  ///
  /// In en, this message translates to:
  /// **'Reverse book order'**
  String get carBookOrderReverse;

  /// No description provided for @carBookOrderReverseSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Z to A, or oldest added first'**
  String get carBookOrderReverseSubtitle;

  /// No description provided for @carPodcastOrder.
  ///
  /// In en, this message translates to:
  /// **'Podcast order in the car'**
  String get carPodcastOrder;

  /// No description provided for @carEpisodesOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest episodes first'**
  String get carEpisodesOldestFirst;

  /// No description provided for @carEpisodesOldestFirstSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For shows you listen to from the start'**
  String get carEpisodesOldestFirstSubtitle;

  /// No description provided for @carGroupContinue.
  ///
  /// In en, this message translates to:
  /// **'Group Continue by library'**
  String get carGroupContinue;

  /// No description provided for @carGroupContinueSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A folder for each library, then your 10 most recent'**
  String get carGroupContinueSubtitle;

  /// No description provided for @androidAutoCatBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get androidAutoCatBooks;

  /// No description provided for @androidAutoCatSeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get androidAutoCatSeries;

  /// No description provided for @androidAutoCatAuthors.
  ///
  /// In en, this message translates to:
  /// **'Authors'**
  String get androidAutoCatAuthors;

  /// No description provided for @androidAutoCatCollections.
  ///
  /// In en, this message translates to:
  /// **'Collections'**
  String get androidAutoCatCollections;

  /// No description provided for @androidAutoCatPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get androidAutoCatPlaylists;

  /// No description provided for @showTipsAgain.
  ///
  /// In en, this message translates to:
  /// **'Show tips again'**
  String get showTipsAgain;

  /// No description provided for @showTipsAgainSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Bring back feature tips you\'ve dismissed'**
  String get showTipsAgainSubtitle;

  /// No description provided for @tipsRestored.
  ///
  /// In en, this message translates to:
  /// **'Tips restored'**
  String get tipsRestored;

  /// No description provided for @resetSpeedPresets.
  ///
  /// In en, this message translates to:
  /// **'Reset speed presets'**
  String get resetSpeedPresets;

  /// No description provided for @resetSpeedPresetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Restore the default playback speed chips'**
  String get resetSpeedPresetsSubtitle;

  /// No description provided for @speedPresetsReset.
  ///
  /// In en, this message translates to:
  /// **'Speed presets reset'**
  String get speedPresetsReset;

  /// No description provided for @editAuthor.
  ///
  /// In en, this message translates to:
  /// **'Edit author'**
  String get editAuthor;

  /// No description provided for @authorName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get authorName;

  /// No description provided for @authorImage.
  ///
  /// In en, this message translates to:
  /// **'Author image'**
  String get authorImage;

  /// No description provided for @authorRemoveImage.
  ///
  /// In en, this message translates to:
  /// **'Remove image'**
  String get authorRemoveImage;

  /// No description provided for @authorRemoveImageTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove author image?'**
  String get authorRemoveImageTitle;

  /// No description provided for @authorRemoveImageConfirm.
  ///
  /// In en, this message translates to:
  /// **'This deletes the image on the server.'**
  String get authorRemoveImageConfirm;

  /// No description provided for @authorImageRemoved.
  ///
  /// In en, this message translates to:
  /// **'Image removed'**
  String get authorImageRemoved;

  /// No description provided for @authorImageFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update author image'**
  String get authorImageFailed;

  /// No description provided for @authorUpdated.
  ///
  /// In en, this message translates to:
  /// **'Author updated'**
  String get authorUpdated;

  /// No description provided for @authorUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update author'**
  String get authorUpdateFailed;

  /// No description provided for @authorMatched.
  ///
  /// In en, this message translates to:
  /// **'Author updated from match'**
  String get authorMatched;

  /// No description provided for @authorNoMatchFound.
  ///
  /// In en, this message translates to:
  /// **'No match found'**
  String get authorNoMatchFound;

  /// No description provided for @authorMergedInto.
  ///
  /// In en, this message translates to:
  /// **'Merged into {name}'**
  String authorMergedInto(String name);

  /// No description provided for @authorQuickMatchHint.
  ///
  /// In en, this message translates to:
  /// **'Pull name, ASIN, description and image from Audible for the chosen region.'**
  String get authorQuickMatchHint;

  /// No description provided for @region.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get region;

  /// No description provided for @editTabDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get editTabDetails;

  /// No description provided for @editTabCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get editTabCover;

  /// No description provided for @editTabMatch.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get editTabMatch;

  /// No description provided for @editTabEmbed.
  ///
  /// In en, this message translates to:
  /// **'Embed'**
  String get editTabEmbed;

  /// No description provided for @chapterEditorTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Chapters'**
  String get chapterEditorTitle;

  /// No description provided for @chapterNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Not connected to a server'**
  String get chapterNotConnected;

  /// No description provided for @chapterErrorFirstNotZero.
  ///
  /// In en, this message translates to:
  /// **'First chapter must start at 0:00'**
  String get chapterErrorFirstNotZero;

  /// No description provided for @chapterErrorStartAfterPrevious.
  ///
  /// In en, this message translates to:
  /// **'Start must come after the previous chapter'**
  String get chapterErrorStartAfterPrevious;

  /// No description provided for @chapterErrorStartBeforeEnd.
  ///
  /// In en, this message translates to:
  /// **'Start must be before the book ends'**
  String get chapterErrorStartBeforeEnd;

  /// No description provided for @chapterErrorTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Title required'**
  String get chapterErrorTitleRequired;

  /// No description provided for @chapterEditStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit start time'**
  String get chapterEditStartTitle;

  /// No description provided for @chapterTimeHintSeconds.
  ///
  /// In en, this message translates to:
  /// **'Seconds'**
  String get chapterTimeHintSeconds;

  /// No description provided for @chapterTimeHintFull.
  ///
  /// In en, this message translates to:
  /// **'HH:MM:SS or seconds'**
  String get chapterTimeHintFull;

  /// No description provided for @chapterInvalidTime.
  ///
  /// In en, this message translates to:
  /// **'Invalid time'**
  String get chapterInvalidTime;

  /// No description provided for @chapterLocked.
  ///
  /// In en, this message translates to:
  /// **'Chapter is locked'**
  String get chapterLocked;

  /// No description provided for @chapterAllLocked.
  ///
  /// In en, this message translates to:
  /// **'All chapters are locked'**
  String get chapterAllLocked;

  /// No description provided for @chapterTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Track {number}'**
  String chapterTrackTitle(int number);

  /// No description provided for @chapterNoAudioForPosition.
  ///
  /// In en, this message translates to:
  /// **'No audio for this position'**
  String get chapterNoAudioForPosition;

  /// No description provided for @chapterCouldNotPlayPreview.
  ///
  /// In en, this message translates to:
  /// **'Could not play preview'**
  String get chapterCouldNotPlayPreview;

  /// No description provided for @chapterStartSetTo.
  ///
  /// In en, this message translates to:
  /// **'Start set to {time}'**
  String chapterStartSetTo(String time);

  /// No description provided for @chapterAddNumberedTitle.
  ///
  /// In en, this message translates to:
  /// **'Add numbered chapters'**
  String get chapterAddNumberedTitle;

  /// No description provided for @chapterNextPreview.
  ///
  /// In en, this message translates to:
  /// **'Next: \"{first}\", \"{second}\", ...'**
  String chapterNextPreview(String first, String second);

  /// No description provided for @chapterHowMany.
  ///
  /// In en, this message translates to:
  /// **'How many chapters'**
  String get chapterHowMany;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @chapterCountRange.
  ///
  /// In en, this message translates to:
  /// **'Enter a count between 1 and 150'**
  String get chapterCountRange;

  /// No description provided for @chapterTitlesUpdated.
  ///
  /// In en, this message translates to:
  /// **'Chapter titles updated'**
  String get chapterTitlesUpdated;

  /// No description provided for @chaptersApplied.
  ///
  /// In en, this message translates to:
  /// **'Chapters applied'**
  String get chaptersApplied;

  /// No description provided for @chapterDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get chapterDiscardTitle;

  /// No description provided for @chapterDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'Revert to the saved chapters.'**
  String get chapterDiscardMessage;

  /// No description provided for @chapterRemoveAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove all chapters?'**
  String get chapterRemoveAllTitle;

  /// No description provided for @chapterRemoveAllMessage.
  ///
  /// In en, this message translates to:
  /// **'This removes every chapter from this book.'**
  String get chapterRemoveAllMessage;

  /// No description provided for @chapterAllRemoved.
  ///
  /// In en, this message translates to:
  /// **'All chapters removed'**
  String get chapterAllRemoved;

  /// No description provided for @chapterFixHighlighted.
  ///
  /// In en, this message translates to:
  /// **'Fix the highlighted chapters first'**
  String get chapterFixHighlighted;

  /// No description provided for @chaptersUpdated.
  ///
  /// In en, this message translates to:
  /// **'Chapters updated'**
  String get chaptersUpdated;

  /// No description provided for @chapterReadAlongOnly.
  ///
  /// In en, this message translates to:
  /// **'This book\'s chapters come from its read along ebook and can\'t be edited'**
  String get chapterReadAlongOnly;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @chapterSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save chapters'**
  String get chapterSaveButton;

  /// No description provided for @chapterAddHint.
  ///
  /// In en, this message translates to:
  /// **'Add chapter (e.g. \"Chapter 01\")'**
  String get chapterAddHint;

  /// No description provided for @chapterAddTooltip.
  ///
  /// In en, this message translates to:
  /// **'Add chapter(s)'**
  String get chapterAddTooltip;

  /// No description provided for @chapterRemoveAll.
  ///
  /// In en, this message translates to:
  /// **'Remove All'**
  String get chapterRemoveAll;

  /// No description provided for @chapterShiftTimes.
  ///
  /// In en, this message translates to:
  /// **'Shift Times'**
  String get chapterShiftTimes;

  /// No description provided for @chapterFromTracks.
  ///
  /// In en, this message translates to:
  /// **'From Tracks'**
  String get chapterFromTracks;

  /// No description provided for @chapterLookup.
  ///
  /// In en, this message translates to:
  /// **'Lookup'**
  String get chapterLookup;

  /// No description provided for @chapterShowSeconds.
  ///
  /// In en, this message translates to:
  /// **'Show seconds'**
  String get chapterShowSeconds;

  /// No description provided for @chapterWindowMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String chapterWindowMinutes(int minutes);

  /// No description provided for @chapterLoopCut.
  ///
  /// In en, this message translates to:
  /// **'Loop the cut'**
  String get chapterLoopCut;

  /// No description provided for @chapterFindStart.
  ///
  /// In en, this message translates to:
  /// **'Find the start'**
  String get chapterFindStart;

  /// No description provided for @chapterFindStartListening.
  ///
  /// In en, this message translates to:
  /// **'Listening around the marker'**
  String get chapterFindStartListening;

  /// No description provided for @chapterFindStartNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing here sounds like a chapter start'**
  String get chapterFindStartNone;

  /// No description provided for @chapterFindStartWider.
  ///
  /// In en, this message translates to:
  /// **'Search wider'**
  String get chapterFindStartWider;

  /// No description provided for @chapterFindStartCeiling.
  ///
  /// In en, this message translates to:
  /// **'Searched half an hour around the marker. The start is further off than that, or there\'s no chapter announcement to hear.'**
  String get chapterFindStartCeiling;

  /// No description provided for @chapterFindStartStrong.
  ///
  /// In en, this message translates to:
  /// **'Sounds like this chapter'**
  String get chapterFindStartStrong;

  /// No description provided for @chapterFindStartMaybe.
  ///
  /// In en, this message translates to:
  /// **'Chapter-like words'**
  String get chapterFindStartMaybe;

  /// No description provided for @chapterFindStartGap.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s gap'**
  String chapterFindStartGap(String seconds);

  /// No description provided for @chapterFindStartRange.
  ///
  /// In en, this message translates to:
  /// **'Searched {from} to {to}'**
  String chapterFindStartRange(String from, String to);

  /// No description provided for @chapterFindStartNeedsModel.
  ///
  /// In en, this message translates to:
  /// **'Turn on transcription in Settings and download a model first'**
  String get chapterFindStartNeedsModel;

  /// No description provided for @chapterFindStartUseThis.
  ///
  /// In en, this message translates to:
  /// **'Use this'**
  String get chapterFindStartUseThis;

  /// No description provided for @chapterFindStartTitle.
  ///
  /// In en, this message translates to:
  /// **'Title: {title}'**
  String chapterFindStartTitle(String title);

  /// No description provided for @chapterShiftBySeconds.
  ///
  /// In en, this message translates to:
  /// **'Shift by (seconds)'**
  String get chapterShiftBySeconds;

  /// No description provided for @chapterShiftHint.
  ///
  /// In en, this message translates to:
  /// **'Shifts every unlocked chapter. Use a negative value to move them earlier.'**
  String get chapterShiftHint;

  /// No description provided for @chapterTitleHint.
  ///
  /// In en, this message translates to:
  /// **'Chapter title'**
  String get chapterTitleHint;

  /// No description provided for @chapterStopPreview.
  ///
  /// In en, this message translates to:
  /// **'Stop preview'**
  String get chapterStopPreview;

  /// No description provided for @chapterPreviewFromHere.
  ///
  /// In en, this message translates to:
  /// **'Preview from here'**
  String get chapterPreviewFromHere;

  /// No description provided for @chapterScrubHint.
  ///
  /// In en, this message translates to:
  /// **'Drag or nudge to move the start'**
  String get chapterScrubHint;

  /// No description provided for @chapterStartAt.
  ///
  /// In en, this message translates to:
  /// **'Start at {time}'**
  String chapterStartAt(String time);

  /// No description provided for @chapterUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get chapterUnlock;

  /// No description provided for @chapterLock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get chapterLock;

  /// No description provided for @chapterInsertBelow.
  ///
  /// In en, this message translates to:
  /// **'Insert below'**
  String get chapterInsertBelow;

  /// No description provided for @chapterFindTitle.
  ///
  /// In en, this message translates to:
  /// **'Find chapters'**
  String get chapterFindTitle;

  /// No description provided for @chapterFindSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Looks up chapters from Audible/Audnexus by ASIN.'**
  String get chapterFindSubtitle;

  /// No description provided for @chapterEnterAsin.
  ///
  /// In en, this message translates to:
  /// **'Enter an ASIN'**
  String get chapterEnterAsin;

  /// No description provided for @chapterLookupFailed.
  ///
  /// In en, this message translates to:
  /// **'Lookup failed - check the ASIN'**
  String get chapterLookupFailed;

  /// No description provided for @chapterNoChaptersFound.
  ///
  /// In en, this message translates to:
  /// **'No chapters found for that ASIN'**
  String get chapterNoChaptersFound;

  /// No description provided for @chapterRemoveBranding.
  ///
  /// In en, this message translates to:
  /// **'Remove Audible branding (intro/outro)'**
  String get chapterRemoveBranding;

  /// No description provided for @chapterFoundCount.
  ///
  /// In en, this message translates to:
  /// **'{count} chapters found'**
  String chapterFoundCount(int count);

  /// No description provided for @chapterAudibleVsBook.
  ///
  /// In en, this message translates to:
  /// **'Audible {audible}  -  Book {book}'**
  String chapterAudibleVsBook(String audible, String book);

  /// No description provided for @chapterAudibleLonger.
  ///
  /// In en, this message translates to:
  /// **'The Audible version is longer than your file - later chapters may not line up.'**
  String get chapterAudibleLonger;

  /// No description provided for @chapterAudibleShorter.
  ///
  /// In en, this message translates to:
  /// **'The Audible version is shorter than your file - chapters may not line up.'**
  String get chapterAudibleShorter;

  /// No description provided for @chapterTitlesOnly.
  ///
  /// In en, this message translates to:
  /// **'Titles only'**
  String get chapterTitlesOnly;

  /// No description provided for @chapterApplyChapters.
  ///
  /// In en, this message translates to:
  /// **'Apply chapters'**
  String get chapterApplyChapters;

  /// No description provided for @coverSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search for a cover'**
  String get coverSearchTitle;

  /// No description provided for @coverSearchRefineHint.
  ///
  /// In en, this message translates to:
  /// **'Refine the title/author to clean up results - this does not change the book.'**
  String get coverSearchRefineHint;

  /// No description provided for @coverNoneFound.
  ///
  /// In en, this message translates to:
  /// **'No covers found'**
  String get coverNoneFound;

  /// No description provided for @coverEnterTitleFirst.
  ///
  /// In en, this message translates to:
  /// **'Enter a title first'**
  String get coverEnterTitleFirst;

  /// No description provided for @coverUpdated.
  ///
  /// In en, this message translates to:
  /// **'Cover updated'**
  String get coverUpdated;

  /// No description provided for @coverCouldNotUpdate.
  ///
  /// In en, this message translates to:
  /// **'Could not update cover'**
  String get coverCouldNotUpdate;

  /// No description provided for @coverApply.
  ///
  /// In en, this message translates to:
  /// **'Apply cover'**
  String get coverApply;

  /// No description provided for @coverUnknownResolution.
  ///
  /// In en, this message translates to:
  /// **'Unknown resolution'**
  String get coverUnknownResolution;

  /// No description provided for @embedIntro.
  ///
  /// In en, this message translates to:
  /// **'Embed metadata into audio files including cover image and chapters.'**
  String get embedIntro;

  /// No description provided for @embedBackupOption.
  ///
  /// In en, this message translates to:
  /// **'Back up audio files first'**
  String get embedBackupOption;

  /// No description provided for @embedNoteInFolder.
  ///
  /// In en, this message translates to:
  /// **'Metadata will be embedded in the audio tracks inside your audiobook folder.'**
  String get embedNoteInFolder;

  /// No description provided for @embedNoteMultiTrack.
  ///
  /// In en, this message translates to:
  /// **'Chapters are not embedded in multi-track audiobooks.'**
  String get embedNoteMultiTrack;

  /// No description provided for @embedNoteNavigateAway.
  ///
  /// In en, this message translates to:
  /// **'Once the task is started you can navigate away from this page.'**
  String get embedNoteNavigateAway;

  /// No description provided for @embedStartButton.
  ///
  /// In en, this message translates to:
  /// **'Start Metadata Embed'**
  String get embedStartButton;

  /// No description provided for @embedProgress.
  ///
  /// In en, this message translates to:
  /// **'Embedding {percent}%'**
  String embedProgress(String percent);

  /// No description provided for @embedProgressIndeterminate.
  ///
  /// In en, this message translates to:
  /// **'Embedding...'**
  String get embedProgressIndeterminate;

  /// No description provided for @taskProgressKeepsRunning.
  ///
  /// In en, this message translates to:
  /// **'{percent}% - keeps running if you leave this page'**
  String taskProgressKeepsRunning(String percent);

  /// No description provided for @taskStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting...'**
  String get taskStarting;

  /// No description provided for @embedBackupNoteIntro.
  ///
  /// In en, this message translates to:
  /// **'A backup of your original audio files will be stored on the server in '**
  String get embedBackupNoteIntro;

  /// No description provided for @embedBackupNotePath.
  ///
  /// In en, this message translates to:
  /// **'/metadata/cache/items/{itemId}/'**
  String embedBackupNotePath(String itemId);

  /// No description provided for @embedBackupNoteOutro.
  ///
  /// In en, this message translates to:
  /// **'. Make sure to periodically purge the items cache.'**
  String get embedBackupNoteOutro;

  /// No description provided for @embedDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Embed metadata'**
  String get embedDialogTitle;

  /// No description provided for @embedConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Embed metadata into {count, plural, one{# audio file} other{# audio files}}? Your audio files will be rewritten{backup}.'**
  String embedConfirmMessage(int count, String backup);

  /// No description provided for @embedConfirmBackupClause.
  ///
  /// In en, this message translates to:
  /// **' (originals backed up first)'**
  String get embedConfirmBackupClause;

  /// No description provided for @embedConfirmAction.
  ///
  /// In en, this message translates to:
  /// **'Embed'**
  String get embedConfirmAction;

  /// No description provided for @embedCouldNotStart.
  ///
  /// In en, this message translates to:
  /// **'Could not start embed'**
  String get embedCouldNotStart;

  /// No description provided for @embedStarted.
  ///
  /// In en, this message translates to:
  /// **'Embed started'**
  String get embedStarted;

  /// No description provided for @embedComplete.
  ///
  /// In en, this message translates to:
  /// **'Embed complete'**
  String get embedComplete;

  /// No description provided for @embedFailed.
  ///
  /// In en, this message translates to:
  /// **'Embed failed'**
  String get embedFailed;

  /// No description provided for @encodeComplete.
  ///
  /// In en, this message translates to:
  /// **'Encode complete'**
  String get encodeComplete;

  /// No description provided for @encodeFailedTask.
  ///
  /// In en, this message translates to:
  /// **'Encode failed'**
  String get encodeFailedTask;

  /// No description provided for @encodeProgress.
  ///
  /// In en, this message translates to:
  /// **'Encoding {percent}%'**
  String encodeProgress(String percent);

  /// No description provided for @encodeProgressIndeterminate.
  ///
  /// In en, this message translates to:
  /// **'Encoding...'**
  String get encodeProgressIndeterminate;

  /// No description provided for @adminApiKeys.
  ///
  /// In en, this message translates to:
  /// **'API Keys'**
  String get adminApiKeys;

  /// No description provided for @adminApiKeysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Programmatic access tokens'**
  String get adminApiKeysSubtitle;

  /// No description provided for @adminApiKeysNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New API Key'**
  String get adminApiKeysNewTitle;

  /// No description provided for @adminApiKeysName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get adminApiKeysName;

  /// No description provided for @adminApiKeysNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Home Assistant'**
  String get adminApiKeysNameHint;

  /// No description provided for @adminApiKeysOwner.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get adminApiKeysOwner;

  /// No description provided for @adminApiKeysExpiration.
  ///
  /// In en, this message translates to:
  /// **'Expiration'**
  String get adminApiKeysExpiration;

  /// No description provided for @adminApiKeysActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get adminApiKeysActive;

  /// No description provided for @adminApiKeysActiveSub.
  ///
  /// In en, this message translates to:
  /// **'Key works as soon as it\'s created'**
  String get adminApiKeysActiveSub;

  /// No description provided for @adminApiKeysInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get adminApiKeysInactive;

  /// No description provided for @adminApiKeysExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get adminApiKeysExpired;

  /// No description provided for @adminApiKeysCreate.
  ///
  /// In en, this message translates to:
  /// **'Create Key'**
  String get adminApiKeysCreate;

  /// No description provided for @adminApiKeysCreated.
  ///
  /// In en, this message translates to:
  /// **'API key created'**
  String get adminApiKeysCreated;

  /// No description provided for @adminApiKeysTokenLabel.
  ///
  /// In en, this message translates to:
  /// **'Your new API key'**
  String get adminApiKeysTokenLabel;

  /// No description provided for @adminApiKeysCopyWarning.
  ///
  /// In en, this message translates to:
  /// **'Copy this key now. For security it won\'t be shown again.'**
  String get adminApiKeysCopyWarning;

  /// No description provided for @adminApiKeysCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get adminApiKeysCopy;

  /// No description provided for @adminApiKeysCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get adminApiKeysCopied;

  /// No description provided for @adminApiKeysDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get adminApiKeysDone;

  /// No description provided for @adminApiKeysDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke API key?'**
  String get adminApiKeysDeleteTitle;

  /// No description provided for @adminApiKeysDeleted.
  ///
  /// In en, this message translates to:
  /// **'API key revoked'**
  String get adminApiKeysDeleted;

  /// No description provided for @adminApiKeysRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get adminApiKeysRevoke;

  /// No description provided for @adminApiKeysSetActive.
  ///
  /// In en, this message translates to:
  /// **'Set active'**
  String get adminApiKeysSetActive;

  /// No description provided for @adminApiKeysSetInactive.
  ///
  /// In en, this message translates to:
  /// **'Set inactive'**
  String get adminApiKeysSetInactive;

  /// No description provided for @adminApiKeysFailedCreate.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create API key'**
  String get adminApiKeysFailedCreate;

  /// No description provided for @adminApiKeysFailedDelete.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t revoke API key'**
  String get adminApiKeysFailedDelete;

  /// No description provided for @adminApiKeysFailedUpdate.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update API key'**
  String get adminApiKeysFailedUpdate;

  /// No description provided for @adminApiKeysEmpty.
  ///
  /// In en, this message translates to:
  /// **'No API keys yet'**
  String get adminApiKeysEmpty;

  /// No description provided for @adminApiKeysEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Create one to let apps and scripts reach your server'**
  String get adminApiKeysEmptySub;

  /// No description provided for @adminApiKeysNeverUsed.
  ///
  /// In en, this message translates to:
  /// **'Never used'**
  String get adminApiKeysNeverUsed;

  /// No description provided for @adminApiKeysNeverExpires.
  ///
  /// In en, this message translates to:
  /// **'No expiration'**
  String get adminApiKeysNeverExpires;

  /// No description provided for @adminApiKeysNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name'**
  String get adminApiKeysNameRequired;

  /// No description provided for @adminApiKeysUserRequired.
  ///
  /// In en, this message translates to:
  /// **'Pick a user'**
  String get adminApiKeysUserRequired;

  /// No description provided for @adminApiKeysExpNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get adminApiKeysExpNever;

  /// No description provided for @adminApiKeysExp7d.
  ///
  /// In en, this message translates to:
  /// **'7 days'**
  String get adminApiKeysExp7d;

  /// No description provided for @adminApiKeysExp30d.
  ///
  /// In en, this message translates to:
  /// **'30 days'**
  String get adminApiKeysExp30d;

  /// No description provided for @adminApiKeysExp90d.
  ///
  /// In en, this message translates to:
  /// **'90 days'**
  String get adminApiKeysExp90d;

  /// No description provided for @adminApiKeysExp1y.
  ///
  /// In en, this message translates to:
  /// **'1 year'**
  String get adminApiKeysExp1y;

  /// No description provided for @adminApiKeysLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used {time}'**
  String adminApiKeysLastUsed(String time);

  /// No description provided for @adminApiKeysExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String adminApiKeysExpiresOn(String date);

  /// No description provided for @adminApiKeysDeleteContent.
  ///
  /// In en, this message translates to:
  /// **'Revoke \"{name}\"? Apps using this key will lose access immediately.'**
  String adminApiKeysDeleteContent(String name);

  /// No description provided for @endOfEpisode.
  ///
  /// In en, this message translates to:
  /// **'End of Episode'**
  String get endOfEpisode;

  /// No description provided for @sleepTimerSheetEpisodeSleepStart.
  ///
  /// In en, this message translates to:
  /// **'Sleep at end of episode'**
  String get sleepTimerSheetEpisodeSleepStart;

  /// No description provided for @bookmarkListen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get bookmarkListen;

  /// No description provided for @bookmarkPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get bookmarkPause;

  /// No description provided for @bookmarkPreviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t play this spot.'**
  String get bookmarkPreviewFailed;

  /// No description provided for @clipExport.
  ///
  /// In en, this message translates to:
  /// **'Export clip'**
  String get clipExport;

  /// No description provided for @clipJumpToStart.
  ///
  /// In en, this message translates to:
  /// **'Jump to start'**
  String get clipJumpToStart;

  /// No description provided for @clipJumpToEnd.
  ///
  /// In en, this message translates to:
  /// **'Jump to end'**
  String get clipJumpToEnd;

  /// No description provided for @clipSetStart.
  ///
  /// In en, this message translates to:
  /// **'Set start'**
  String get clipSetStart;

  /// No description provided for @clipSetEnd.
  ///
  /// In en, this message translates to:
  /// **'Set end'**
  String get clipSetEnd;

  /// No description provided for @clipInLabel.
  ///
  /// In en, this message translates to:
  /// **'In'**
  String get clipInLabel;

  /// No description provided for @clipOutLabel.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get clipOutLabel;

  /// No description provided for @clipSave.
  ///
  /// In en, this message translates to:
  /// **'Save clip'**
  String get clipSave;

  /// No description provided for @clipExportSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved {filename}'**
  String clipExportSaved(String filename);

  /// No description provided for @clipExportClamped.
  ///
  /// In en, this message translates to:
  /// **'Clip saved, shortened to the end of this track'**
  String get clipExportClamped;

  /// No description provided for @clipExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t export the clip.'**
  String get clipExportFailed;

  /// No description provided for @clipDownloadToExport.
  ///
  /// In en, this message translates to:
  /// **'Download this book first to export a clip on iPhone.'**
  String get clipDownloadToExport;

  /// No description provided for @fsPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Select folder'**
  String get fsPickerTitle;

  /// No description provided for @fsServerRoot.
  ///
  /// In en, this message translates to:
  /// **'Server root'**
  String get fsServerRoot;

  /// No description provided for @fsEmptyFolder.
  ///
  /// In en, this message translates to:
  /// **'No subfolders here'**
  String get fsEmptyFolder;

  /// No description provided for @fsUseThisFolder.
  ///
  /// In en, this message translates to:
  /// **'Use this folder'**
  String get fsUseThisFolder;

  /// No description provided for @adminLibrariesManage.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get adminLibrariesManage;

  /// No description provided for @adminLibrariesManageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Create, edit and reorder'**
  String get adminLibrariesManageSubtitle;

  /// No description provided for @adminUploadTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload media'**
  String get adminUploadTitle;

  /// No description provided for @adminUploadSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add books and podcasts from files'**
  String get adminUploadSubtitle;

  /// No description provided for @adminUploadNoLibraries.
  ///
  /// In en, this message translates to:
  /// **'Create a library before uploading media.'**
  String get adminUploadNoLibraries;

  /// No description provided for @adminUploadDestination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get adminUploadDestination;

  /// No description provided for @adminUploadFolder.
  ///
  /// In en, this message translates to:
  /// **'Library folder'**
  String get adminUploadFolder;

  /// No description provided for @adminUploadDetails.
  ///
  /// In en, this message translates to:
  /// **'Item details'**
  String get adminUploadDetails;

  /// No description provided for @adminUploadOptional.
  ///
  /// In en, this message translates to:
  /// **'Optional'**
  String get adminUploadOptional;

  /// No description provided for @adminUploadAutoMetadata.
  ///
  /// In en, this message translates to:
  /// **'Auto-fetch metadata'**
  String get adminUploadAutoMetadata;

  /// No description provided for @adminUploadAutoMetadataSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Fill title, author and series from the best match'**
  String get adminUploadAutoMetadataSubtitle;

  /// No description provided for @adminUploadMetadataProvider.
  ///
  /// In en, this message translates to:
  /// **'Metadata provider'**
  String get adminUploadMetadataProvider;

  /// No description provided for @adminUploadMetadataSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching for metadata...'**
  String get adminUploadMetadataSearching;

  /// No description provided for @adminUploadMetadataNoResults.
  ///
  /// In en, this message translates to:
  /// **'No metadata match found. You can still upload this item.'**
  String get adminUploadMetadataNoResults;

  /// No description provided for @adminUploadMetadataFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search for metadata. You can still upload this item.'**
  String get adminUploadMetadataFailed;

  /// No description provided for @adminUploadDestinationPreview.
  ///
  /// In en, this message translates to:
  /// **'Server destination'**
  String get adminUploadDestinationPreview;

  /// No description provided for @adminUploadFiles.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get adminUploadFiles;

  /// No description provided for @adminUploadSelectedFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String adminUploadSelectedFiles(int count);

  /// No description provided for @adminUploadChooseFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose files'**
  String get adminUploadChooseFiles;

  /// No description provided for @adminUploadAddFiles.
  ///
  /// In en, this message translates to:
  /// **'Add files'**
  String get adminUploadAddFiles;

  /// No description provided for @adminUploadBookFilesHint.
  ///
  /// In en, this message translates to:
  /// **'Choose audio or ebook files. You can also include covers and metadata files.'**
  String get adminUploadBookFilesHint;

  /// No description provided for @adminUploadPodcastFilesHint.
  ///
  /// In en, this message translates to:
  /// **'Choose one or more audio files. You can also include covers and metadata files.'**
  String get adminUploadPodcastFilesHint;

  /// No description provided for @adminUploadUnsupportedFiles.
  ///
  /// In en, this message translates to:
  /// **'Some selected files are not supported by Audiobookshelf.'**
  String get adminUploadUnsupportedFiles;

  /// No description provided for @adminUploadFilePickerFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open the selected files.'**
  String get adminUploadFilePickerFailed;

  /// No description provided for @adminUploadTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title'**
  String get adminUploadTitleRequired;

  /// No description provided for @adminUploadLibraryRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a library'**
  String get adminUploadLibraryRequired;

  /// No description provided for @adminUploadFolderRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a library folder'**
  String get adminUploadFolderRequired;

  /// No description provided for @adminUploadFilesRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one file'**
  String get adminUploadFilesRequired;

  /// No description provided for @adminUploadPodcastFileRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one audio file for this podcast.'**
  String get adminUploadPodcastFileRequired;

  /// No description provided for @adminUploadBookFileRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one audio or ebook file for this book.'**
  String get adminUploadBookFileRequired;

  /// No description provided for @adminUploadPathCheckFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check the destination folder. Nothing was uploaded.'**
  String get adminUploadPathCheckFailed;

  /// No description provided for @adminUploadDestinationExists.
  ///
  /// In en, this message translates to:
  /// **'That destination folder already exists on the server.'**
  String get adminUploadDestinationExists;

  /// No description provided for @adminUploadDestinationUsedBy.
  ///
  /// In en, this message translates to:
  /// **'That destination is already used by \"{title}\".'**
  String adminUploadDestinationUsedBy(String title);

  /// No description provided for @adminUploadAddToExistingTitle.
  ///
  /// In en, this message translates to:
  /// **'Folder already exists'**
  String get adminUploadAddToExistingTitle;

  /// No description provided for @adminUploadAddToExisting.
  ///
  /// In en, this message translates to:
  /// **'That folder belongs to \"{title}\". Add the files to it? The server picks them up on its next scan.'**
  String adminUploadAddToExisting(String title);

  /// No description provided for @adminUploadAddToExistingNoItem.
  ///
  /// In en, this message translates to:
  /// **'That folder already exists on the server. Add the files to it?'**
  String get adminUploadAddToExistingNoItem;

  /// No description provided for @adminUploadAddToBook.
  ///
  /// In en, this message translates to:
  /// **'Add to an existing book'**
  String get adminUploadAddToBook;

  /// No description provided for @adminUploadAddToBookHint.
  ///
  /// In en, this message translates to:
  /// **'Search this library'**
  String get adminUploadAddToBookHint;

  /// No description provided for @adminUploadNoBooksFound.
  ///
  /// In en, this message translates to:
  /// **'No books found'**
  String get adminUploadNoBooksFound;

  /// No description provided for @adminUploadAddingTo.
  ///
  /// In en, this message translates to:
  /// **'Adding files to \"{title}\"'**
  String adminUploadAddingTo(String title);

  /// No description provided for @adminUploadAddedTo.
  ///
  /// In en, this message translates to:
  /// **'Added files to \"{title}\"'**
  String adminUploadAddedTo(String title);

  /// No description provided for @adminUploadTargetNoFolder.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find that book\'s folder on the server.'**
  String get adminUploadTargetNoFolder;

  /// No description provided for @adminUploadTargetFolderMismatch.
  ///
  /// In en, this message translates to:
  /// **'The server would put these files in \"{preview}\", not in that book\'s folder \"{folder}\". Nothing was uploaded.'**
  String adminUploadTargetFolderMismatch(String preview, String folder);

  /// No description provided for @adminUploadUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading...'**
  String get adminUploadUploading;

  /// No description provided for @adminUploadProgress.
  ///
  /// In en, this message translates to:
  /// **'Uploading {percent}%'**
  String adminUploadProgress(int percent);

  /// No description provided for @adminUploadButton.
  ///
  /// In en, this message translates to:
  /// **'Upload'**
  String get adminUploadButton;

  /// No description provided for @adminUploadComplete.
  ///
  /// In en, this message translates to:
  /// **'Uploaded \"{title}\"'**
  String adminUploadComplete(String title);

  /// No description provided for @adminUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Upload failed'**
  String get adminUploadFailed;

  /// No description provided for @adminUploadFailedReason.
  ///
  /// In en, this message translates to:
  /// **'Upload failed: {error}'**
  String adminUploadFailedReason(String error);

  /// No description provided for @adminUploadReselectFiles.
  ///
  /// In en, this message translates to:
  /// **'Choose the files again before retrying.'**
  String get adminUploadReselectFiles;

  /// No description provided for @adminServerSettings.
  ///
  /// In en, this message translates to:
  /// **'Server settings'**
  String get adminServerSettings;

  /// No description provided for @adminServerSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Scanner, storage and sorting'**
  String get adminServerSettingsSubtitle;

  /// No description provided for @adminAuthentication.
  ///
  /// In en, this message translates to:
  /// **'Authentication'**
  String get adminAuthentication;

  /// No description provided for @adminAuthenticationSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Password and OpenID Connect sign-in'**
  String get adminAuthenticationSubtitle;

  /// No description provided for @adminStats.
  ///
  /// In en, this message translates to:
  /// **'Statistics'**
  String get adminStats;

  /// No description provided for @adminStatsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Library and listening totals'**
  String get adminStatsSubtitle;

  /// No description provided for @adminAllSessions.
  ///
  /// In en, this message translates to:
  /// **'All sessions'**
  String get adminAllSessions;

  /// No description provided for @adminAllSessionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'View and manage all listening sessions'**
  String get adminAllSessionsSubtitle;

  /// No description provided for @adminSessionsAllUsers.
  ///
  /// In en, this message translates to:
  /// **'All users'**
  String get adminSessionsAllUsers;

  /// No description provided for @adminSessionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions'**
  String get adminSessionsEmpty;

  /// No description provided for @statsLibraryTotals.
  ///
  /// In en, this message translates to:
  /// **'Library totals'**
  String get statsLibraryTotals;

  /// No description provided for @statsTotalItems.
  ///
  /// In en, this message translates to:
  /// **'Items'**
  String get statsTotalItems;

  /// No description provided for @statsAudioFiles.
  ///
  /// In en, this message translates to:
  /// **'Audio files'**
  String get statsAudioFiles;

  /// No description provided for @statsTotalSize.
  ///
  /// In en, this message translates to:
  /// **'Total size'**
  String get statsTotalSize;

  /// No description provided for @statsBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get statsBooks;

  /// No description provided for @statsPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get statsPodcasts;

  /// No description provided for @statsBooksSize.
  ///
  /// In en, this message translates to:
  /// **'Books size'**
  String get statsBooksSize;

  /// No description provided for @statsYearReview.
  ///
  /// In en, this message translates to:
  /// **'Year in Review'**
  String get statsYearReview;

  /// No description provided for @statsNoYearData.
  ///
  /// In en, this message translates to:
  /// **'No data for this year'**
  String get statsNoYearData;

  /// No description provided for @statsListeningTime.
  ///
  /// In en, this message translates to:
  /// **'Listening time'**
  String get statsListeningTime;

  /// No description provided for @statsSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get statsSessions;

  /// No description provided for @statsBooksAdded.
  ///
  /// In en, this message translates to:
  /// **'Books added'**
  String get statsBooksAdded;

  /// No description provided for @statsAuthorsAdded.
  ///
  /// In en, this message translates to:
  /// **'Authors added'**
  String get statsAuthorsAdded;

  /// No description provided for @statsTopAuthors.
  ///
  /// In en, this message translates to:
  /// **'Top authors'**
  String get statsTopAuthors;

  /// No description provided for @statsTopNarrators.
  ///
  /// In en, this message translates to:
  /// **'Top narrators'**
  String get statsTopNarrators;

  /// No description provided for @statsTopGenres.
  ///
  /// In en, this message translates to:
  /// **'Top genres'**
  String get statsTopGenres;

  /// No description provided for @srvScannerSection.
  ///
  /// In en, this message translates to:
  /// **'Scanner'**
  String get srvScannerSection;

  /// No description provided for @srvFindCovers.
  ///
  /// In en, this message translates to:
  /// **'Find covers'**
  String get srvFindCovers;

  /// No description provided for @srvCoverProvider.
  ///
  /// In en, this message translates to:
  /// **'Cover provider'**
  String get srvCoverProvider;

  /// No description provided for @srvParseSubtitles.
  ///
  /// In en, this message translates to:
  /// **'Parse subtitles from filename'**
  String get srvParseSubtitles;

  /// No description provided for @srvPreferMatched.
  ///
  /// In en, this message translates to:
  /// **'Prefer matched metadata'**
  String get srvPreferMatched;

  /// No description provided for @srvDisableWatcher.
  ///
  /// In en, this message translates to:
  /// **'Disable folder watcher'**
  String get srvDisableWatcher;

  /// No description provided for @srvStorageSection.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get srvStorageSection;

  /// No description provided for @srvStoreCover.
  ///
  /// In en, this message translates to:
  /// **'Store cover with item'**
  String get srvStoreCover;

  /// No description provided for @srvStoreMetadata.
  ///
  /// In en, this message translates to:
  /// **'Store metadata with item'**
  String get srvStoreMetadata;

  /// No description provided for @srvMetadataFormat.
  ///
  /// In en, this message translates to:
  /// **'Metadata file format'**
  String get srvMetadataFormat;

  /// No description provided for @srvFormatSection.
  ///
  /// In en, this message translates to:
  /// **'Display and format'**
  String get srvFormatSection;

  /// No description provided for @srvDateFormat.
  ///
  /// In en, this message translates to:
  /// **'Date format'**
  String get srvDateFormat;

  /// No description provided for @srvTimeFormat.
  ///
  /// In en, this message translates to:
  /// **'Time format'**
  String get srvTimeFormat;

  /// No description provided for @srvLanguage.
  ///
  /// In en, this message translates to:
  /// **'Server language'**
  String get srvLanguage;

  /// No description provided for @srvChromecast.
  ///
  /// In en, this message translates to:
  /// **'Chromecast support'**
  String get srvChromecast;

  /// No description provided for @srvAllowIframe.
  ///
  /// In en, this message translates to:
  /// **'Allow iframe embedding'**
  String get srvAllowIframe;

  /// No description provided for @srvSortingSection.
  ///
  /// In en, this message translates to:
  /// **'Sorting'**
  String get srvSortingSection;

  /// No description provided for @srvIgnorePrefixes.
  ///
  /// In en, this message translates to:
  /// **'Ignore prefixes when sorting'**
  String get srvIgnorePrefixes;

  /// No description provided for @srvSortingPrefixes.
  ///
  /// In en, this message translates to:
  /// **'Sorting prefixes'**
  String get srvSortingPrefixes;

  /// No description provided for @srvAddPrefix.
  ///
  /// In en, this message translates to:
  /// **'Add prefix'**
  String get srvAddPrefix;

  /// No description provided for @srvSave.
  ///
  /// In en, this message translates to:
  /// **'Save settings'**
  String get srvSave;

  /// No description provided for @srvSavePrefixes.
  ///
  /// In en, this message translates to:
  /// **'Save prefixes'**
  String get srvSavePrefixes;

  /// No description provided for @srvSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get srvSaved;

  /// No description provided for @srvSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save settings'**
  String get srvSaveFailed;

  /// No description provided for @srvPrefixesSaved.
  ///
  /// In en, this message translates to:
  /// **'Sorting prefixes updated'**
  String get srvPrefixesSaved;

  /// No description provided for @authSetLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load authentication settings'**
  String get authSetLoadFailed;

  /// No description provided for @authSetCustomMessage.
  ///
  /// In en, this message translates to:
  /// **'Custom message on login'**
  String get authSetCustomMessage;

  /// No description provided for @authSetMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get authSetMessage;

  /// No description provided for @authSetPasswordAuth.
  ///
  /// In en, this message translates to:
  /// **'Password authentication'**
  String get authSetPasswordAuth;

  /// No description provided for @authSetOpenId.
  ///
  /// In en, this message translates to:
  /// **'OpenID Connect authentication'**
  String get authSetOpenId;

  /// No description provided for @authSetGuide.
  ///
  /// In en, this message translates to:
  /// **'Setup guide'**
  String get authSetGuide;

  /// No description provided for @authSetIssuerUrl.
  ///
  /// In en, this message translates to:
  /// **'Issuer URL'**
  String get authSetIssuerUrl;

  /// No description provided for @authSetAutoPopulate.
  ///
  /// In en, this message translates to:
  /// **'Auto-populate'**
  String get authSetAutoPopulate;

  /// No description provided for @authSetAuthorizeUrl.
  ///
  /// In en, this message translates to:
  /// **'Authorize URL'**
  String get authSetAuthorizeUrl;

  /// No description provided for @authSetTokenUrl.
  ///
  /// In en, this message translates to:
  /// **'Token URL'**
  String get authSetTokenUrl;

  /// No description provided for @authSetUserinfoUrl.
  ///
  /// In en, this message translates to:
  /// **'Userinfo URL'**
  String get authSetUserinfoUrl;

  /// No description provided for @authSetJwksUrl.
  ///
  /// In en, this message translates to:
  /// **'JWKS URL'**
  String get authSetJwksUrl;

  /// No description provided for @authSetLogoutUrl.
  ///
  /// In en, this message translates to:
  /// **'Logout URL'**
  String get authSetLogoutUrl;

  /// No description provided for @authSetClientId.
  ///
  /// In en, this message translates to:
  /// **'Client ID'**
  String get authSetClientId;

  /// No description provided for @authSetClientSecret.
  ///
  /// In en, this message translates to:
  /// **'Client secret'**
  String get authSetClientSecret;

  /// No description provided for @authSetSigningAlgorithm.
  ///
  /// In en, this message translates to:
  /// **'Signing algorithm'**
  String get authSetSigningAlgorithm;

  /// No description provided for @authSetRedirectUris.
  ///
  /// In en, this message translates to:
  /// **'Allowed mobile redirect URIs'**
  String get authSetRedirectUris;

  /// No description provided for @authSetRedirectUrisInfo.
  ///
  /// In en, this message translates to:
  /// **'Apps can only return to these addresses after sign-in. Absorb uses absorb://oauth. An asterisk (*) as the only entry allows any address.'**
  String get authSetRedirectUrisInfo;

  /// No description provided for @authSetAddRedirectUri.
  ///
  /// In en, this message translates to:
  /// **'Add URI'**
  String get authSetAddRedirectUri;

  /// No description provided for @authSetAddAbsorbRedirect.
  ///
  /// In en, this message translates to:
  /// **'Add absorb://oauth'**
  String get authSetAddAbsorbRedirect;

  /// No description provided for @authSetSubfolder.
  ///
  /// In en, this message translates to:
  /// **'Subfolder for redirect URLs'**
  String get authSetSubfolder;

  /// No description provided for @authSetSubfolderNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get authSetSubfolderNone;

  /// No description provided for @authSetWebRedirectInfo.
  ///
  /// In en, this message translates to:
  /// **'Allow these URLs in your OAuth provider so sign-in can return to the web app:'**
  String get authSetWebRedirectInfo;

  /// No description provided for @authSetButtonText.
  ///
  /// In en, this message translates to:
  /// **'Button text'**
  String get authSetButtonText;

  /// No description provided for @authSetMatchExisting.
  ///
  /// In en, this message translates to:
  /// **'Match existing users by'**
  String get authSetMatchExisting;

  /// No description provided for @authSetMatchNone.
  ///
  /// In en, this message translates to:
  /// **'Do not match'**
  String get authSetMatchNone;

  /// No description provided for @authSetMatchEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get authSetMatchEmail;

  /// No description provided for @authSetMatchUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get authSetMatchUsername;

  /// No description provided for @authSetMatchExistingInfo.
  ///
  /// In en, this message translates to:
  /// **'Used to link existing users. Once linked, users are matched by their unique ID from the provider.'**
  String get authSetMatchExistingInfo;

  /// No description provided for @authSetAutoLaunch.
  ///
  /// In en, this message translates to:
  /// **'Auto launch'**
  String get authSetAutoLaunch;

  /// No description provided for @authSetAutoLaunchInfo.
  ///
  /// In en, this message translates to:
  /// **'Open the provider automatically from the web login page. /login?autoLaunch=0 skips it.'**
  String get authSetAutoLaunchInfo;

  /// No description provided for @authSetAutoRegister.
  ///
  /// In en, this message translates to:
  /// **'Auto register'**
  String get authSetAutoRegister;

  /// No description provided for @authSetAutoRegisterInfo.
  ///
  /// In en, this message translates to:
  /// **'Create new users automatically after they sign in'**
  String get authSetAutoRegisterInfo;

  /// No description provided for @authSetClaimsInfo.
  ///
  /// In en, this message translates to:
  /// **'Leave these empty to turn off group and permission assignment. New users then get the User role.'**
  String get authSetClaimsInfo;

  /// No description provided for @authSetGroupClaim.
  ///
  /// In en, this message translates to:
  /// **'Group claim'**
  String get authSetGroupClaim;

  /// No description provided for @authSetGroupClaimInfo.
  ///
  /// In en, this message translates to:
  /// **'Claim that lists the user\'s groups, usually groups. Groups named admin, user or guest set the role, and the highest one wins. If no group matches, sign-in is refused.'**
  String get authSetGroupClaimInfo;

  /// No description provided for @authSetPermsClaim.
  ///
  /// In en, this message translates to:
  /// **'Advanced permission claim'**
  String get authSetPermsClaim;

  /// No description provided for @authSetPermsClaimInfo.
  ///
  /// In en, this message translates to:
  /// **'Claim with permissions for non-admin users. If the claim is missing, sign-in is refused, and a missing option counts as off. Expected format:'**
  String get authSetPermsClaimInfo;

  /// No description provided for @authSetRestartNote.
  ///
  /// In en, this message translates to:
  /// **'Restart the server after saving to apply OpenID Connect changes.'**
  String get authSetRestartNote;

  /// No description provided for @authSetNoChanges.
  ///
  /// In en, this message translates to:
  /// **'No changes to save'**
  String get authSetNoChanges;

  /// No description provided for @authSetNeedOneMethod.
  ///
  /// In en, this message translates to:
  /// **'Turn on at least one sign-in method'**
  String get authSetNeedOneMethod;

  /// No description provided for @authSetFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String authSetFieldRequired(String field);

  /// No description provided for @authSetInvalidRedirectUri.
  ///
  /// In en, this message translates to:
  /// **'Invalid redirect URI: {uri}'**
  String authSetInvalidRedirectUri(String uri);

  /// No description provided for @authSetAsteriskAlone.
  ///
  /// In en, this message translates to:
  /// **'An asterisk (*) must be the only redirect URI'**
  String get authSetAsteriskAlone;

  /// No description provided for @authSetInvalidClaim.
  ///
  /// In en, this message translates to:
  /// **'{field} is not a valid claim name'**
  String authSetInvalidClaim(String field);

  /// No description provided for @authSetIssuerFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t read the issuer: {error}'**
  String authSetIssuerFailed(String error);

  /// No description provided for @libNoneYet.
  ///
  /// In en, this message translates to:
  /// **'No libraries yet'**
  String get libNoneYet;

  /// No description provided for @libReorderFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the new order'**
  String get libReorderFailed;

  /// No description provided for @libDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete library?'**
  String get libDeleteTitle;

  /// No description provided for @libDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'This permanently removes the library and all of its items from the server.'**
  String get libDeleteBody;

  /// No description provided for @libDeleted.
  ///
  /// In en, this message translates to:
  /// **'Library deleted'**
  String get libDeleted;

  /// No description provided for @libDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete library'**
  String get libDeleteFailed;

  /// No description provided for @libFolderCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 folder} other{{count} folders}}'**
  String libFolderCount(int count);

  /// No description provided for @libNewTitle.
  ///
  /// In en, this message translates to:
  /// **'New library'**
  String get libNewTitle;

  /// No description provided for @libEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit library'**
  String get libEditTitle;

  /// No description provided for @libName.
  ///
  /// In en, this message translates to:
  /// **'Library name'**
  String get libName;

  /// No description provided for @libMediaType.
  ///
  /// In en, this message translates to:
  /// **'Media type'**
  String get libMediaType;

  /// No description provided for @libMediaBook.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get libMediaBook;

  /// No description provided for @libMediaPodcast.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get libMediaPodcast;

  /// No description provided for @libProvider.
  ///
  /// In en, this message translates to:
  /// **'Metadata provider'**
  String get libProvider;

  /// No description provided for @libIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get libIcon;

  /// No description provided for @libFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get libFolders;

  /// No description provided for @libAddFolder.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get libAddFolder;

  /// No description provided for @libNoFolders.
  ///
  /// In en, this message translates to:
  /// **'Add at least one folder'**
  String get libNoFolders;

  /// No description provided for @libAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced settings'**
  String get libAdvanced;

  /// No description provided for @libCoverShape.
  ///
  /// In en, this message translates to:
  /// **'Cover shape'**
  String get libCoverShape;

  /// No description provided for @libCoverSquare.
  ///
  /// In en, this message translates to:
  /// **'Square'**
  String get libCoverSquare;

  /// No description provided for @libCoverStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get libCoverStandard;

  /// No description provided for @libDisableWatcher.
  ///
  /// In en, this message translates to:
  /// **'Disable folder watcher'**
  String get libDisableWatcher;

  /// No description provided for @libSkipAsin.
  ///
  /// In en, this message translates to:
  /// **'Skip matching books that have an ASIN'**
  String get libSkipAsin;

  /// No description provided for @libSkipIsbn.
  ///
  /// In en, this message translates to:
  /// **'Skip matching books that have an ISBN'**
  String get libSkipIsbn;

  /// No description provided for @libHideSingleSeries.
  ///
  /// In en, this message translates to:
  /// **'Hide single-book series'**
  String get libHideSingleSeries;

  /// No description provided for @libAudiobooksOnly.
  ///
  /// In en, this message translates to:
  /// **'Audiobooks only'**
  String get libAudiobooksOnly;

  /// No description provided for @libEpubScripted.
  ///
  /// In en, this message translates to:
  /// **'Allow scripted ePub content'**
  String get libEpubScripted;

  /// No description provided for @libLaterBooksOnly.
  ///
  /// In en, this message translates to:
  /// **'Only show later books in Continue Series'**
  String get libLaterBooksOnly;

  /// No description provided for @libPodcastRegion.
  ///
  /// In en, this message translates to:
  /// **'Podcast search region'**
  String get libPodcastRegion;

  /// No description provided for @libMarkPercent.
  ///
  /// In en, this message translates to:
  /// **'Finished at % complete'**
  String get libMarkPercent;

  /// No description provided for @libMarkTime.
  ///
  /// In en, this message translates to:
  /// **'Finished with seconds left'**
  String get libMarkTime;

  /// No description provided for @libAutoScan.
  ///
  /// In en, this message translates to:
  /// **'Auto-scan schedule (cron)'**
  String get libAutoScan;

  /// No description provided for @libCreate.
  ///
  /// In en, this message translates to:
  /// **'Create library'**
  String get libCreate;

  /// No description provided for @libUpdate.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get libUpdate;

  /// No description provided for @libNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a library name'**
  String get libNameRequired;

  /// No description provided for @libCreated.
  ///
  /// In en, this message translates to:
  /// **'Library created'**
  String get libCreated;

  /// No description provided for @libCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t create library'**
  String get libCreateFailed;

  /// No description provided for @libUpdated.
  ///
  /// In en, this message translates to:
  /// **'Library updated'**
  String get libUpdated;

  /// No description provided for @libUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update library'**
  String get libUpdateFailed;

  /// No description provided for @libRemoveFoldersTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove folders?'**
  String get libRemoveFoldersTitle;

  /// No description provided for @libRemoveFoldersBody.
  ///
  /// In en, this message translates to:
  /// **'Removing a folder deletes its items from the library. This can\'t be undone.'**
  String get libRemoveFoldersBody;

  /// No description provided for @readEbook.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readEbook;

  /// No description provided for @ebookDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get ebookDownload;

  /// No description provided for @ebookDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get ebookDownloaded;

  /// No description provided for @ebookSavedOffline.
  ///
  /// In en, this message translates to:
  /// **'Saved for offline reading'**
  String get ebookSavedOffline;

  /// No description provided for @ebookRemovedOffline.
  ///
  /// In en, this message translates to:
  /// **'Removed from offline'**
  String get ebookRemovedOffline;

  /// No description provided for @ebookOfflineFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download the ebook'**
  String get ebookOfflineFailed;

  /// No description provided for @ebookSaveToDevice.
  ///
  /// In en, this message translates to:
  /// **'Save to device'**
  String get ebookSaveToDevice;

  /// No description provided for @ebookSaveToDeviceTitle.
  ///
  /// In en, this message translates to:
  /// **'Save to device?'**
  String get ebookSaveToDeviceTitle;

  /// No description provided for @ebookSaveToDeviceBody.
  ///
  /// In en, this message translates to:
  /// **'This saves a copy of the ebook file somewhere on your device (you pick where). It won\'t make the book available offline in the reader - use Download for that.'**
  String get ebookSaveToDeviceBody;

  /// No description provided for @ebookSaveNarratedBody.
  ///
  /// In en, this message translates to:
  /// **'This EPUB has its narration built in, so the full file is large. Text only saves just the book\'s text and pictures, which is much smaller.'**
  String get ebookSaveNarratedBody;

  /// No description provided for @ebookSaveTextOnly.
  ///
  /// In en, this message translates to:
  /// **'Text only'**
  String get ebookSaveTextOnly;

  /// No description provided for @ebookSaveWithNarration.
  ///
  /// In en, this message translates to:
  /// **'With narration'**
  String get ebookSaveWithNarration;

  /// No description provided for @readerFormatUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This ebook format can\'t be opened in the reader yet'**
  String get readerFormatUnsupported;

  /// No description provided for @readerCouldNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This ebook couldn\'t be opened. The file may be damaged.'**
  String get readerCouldNotOpen;

  /// No description provided for @moreActions.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreActions;

  /// No description provided for @readerChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get readerChapters;

  /// No description provided for @readerAudioChapters.
  ///
  /// In en, this message translates to:
  /// **'Audio chapters'**
  String get readerAudioChapters;

  /// No description provided for @readerSettings.
  ///
  /// In en, this message translates to:
  /// **'Reader Settings'**
  String get readerSettings;

  /// No description provided for @readerFontSize.
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get readerFontSize;

  /// No description provided for @readerLineSpacing.
  ///
  /// In en, this message translates to:
  /// **'Line Spacing'**
  String get readerLineSpacing;

  /// No description provided for @readerTextAlignment.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get readerTextAlignment;

  /// No description provided for @readerAlignJustified.
  ///
  /// In en, this message translates to:
  /// **'Justified'**
  String get readerAlignJustified;

  /// No description provided for @readerAlignLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get readerAlignLeft;

  /// No description provided for @readerSideMargins.
  ///
  /// In en, this message translates to:
  /// **'Side margins'**
  String get readerSideMargins;

  /// No description provided for @readerTopBottom.
  ///
  /// In en, this message translates to:
  /// **'Top & bottom'**
  String get readerTopBottom;

  /// No description provided for @readerPageLayout.
  ///
  /// In en, this message translates to:
  /// **'Page layout'**
  String get readerPageLayout;

  /// No description provided for @readerPinTopBar.
  ///
  /// In en, this message translates to:
  /// **'Keep the title and progress bar on screen'**
  String get readerPinTopBar;

  /// No description provided for @readerPinTopBarHint.
  ///
  /// In en, this message translates to:
  /// **'Pins them above the page instead of showing them on tap. The page gets a little shorter so no text is covered.'**
  String get readerPinTopBarHint;

  /// No description provided for @readerTopBarProgress.
  ///
  /// In en, this message translates to:
  /// **'Top bar progress'**
  String get readerTopBarProgress;

  /// No description provided for @readerTopBarProgressBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get readerTopBarProgressBook;

  /// No description provided for @readerTopBarProgressChapter.
  ///
  /// In en, this message translates to:
  /// **'Chapter'**
  String get readerTopBarProgressChapter;

  /// No description provided for @readerTopBarProgressBoth.
  ///
  /// In en, this message translates to:
  /// **'Both'**
  String get readerTopBarProgressBoth;

  /// No description provided for @readerSectionText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get readerSectionText;

  /// No description provided for @readerSectionPage.
  ///
  /// In en, this message translates to:
  /// **'Page'**
  String get readerSectionPage;

  /// No description provided for @readerSectionTopBar.
  ///
  /// In en, this message translates to:
  /// **'Top bar and screen'**
  String get readerSectionTopBar;

  /// No description provided for @readerSectionControls.
  ///
  /// In en, this message translates to:
  /// **'Controls'**
  String get readerSectionControls;

  /// No description provided for @readerSectionStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get readerSectionStats;

  /// No description provided for @readerSectionReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readerSectionReading;

  /// No description provided for @readerSectionScreen.
  ///
  /// In en, this message translates to:
  /// **'Screen'**
  String get readerSectionScreen;

  /// No description provided for @readerParagraphSpacing.
  ///
  /// In en, this message translates to:
  /// **'Paragraph spacing'**
  String get readerParagraphSpacing;

  /// No description provided for @readerParagraphSpacingBook.
  ///
  /// In en, this message translates to:
  /// **'Book\'s own'**
  String get readerParagraphSpacingBook;

  /// No description provided for @readerTapZones.
  ///
  /// In en, this message translates to:
  /// **'Tap zones'**
  String get readerTapZones;

  /// No description provided for @readerTapZonesHint.
  ///
  /// In en, this message translates to:
  /// **'Drag the lines to resize the squares. Tap a square to change what it does, or start from a layout.'**
  String get readerTapZonesHint;

  /// No description provided for @readerTapZonesCardTop.
  ///
  /// In en, this message translates to:
  /// **'Move to the top'**
  String get readerTapZonesCardTop;

  /// No description provided for @readerTapZonesCardBottom.
  ///
  /// In en, this message translates to:
  /// **'Move to the bottom'**
  String get readerTapZonesCardBottom;

  /// No description provided for @readerTapZonesCardHide.
  ///
  /// In en, this message translates to:
  /// **'Shrink the card'**
  String get readerTapZonesCardHide;

  /// No description provided for @readerTapZonesCardShow.
  ///
  /// In en, this message translates to:
  /// **'Show the card'**
  String get readerTapZonesCardShow;

  /// No description provided for @readerTapPrev.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get readerTapPrev;

  /// No description provided for @readerTapNext.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get readerTapNext;

  /// No description provided for @readerTapMenu.
  ///
  /// In en, this message translates to:
  /// **'Show controls'**
  String get readerTapMenu;

  /// No description provided for @readerTapNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get readerTapNothing;

  /// No description provided for @readerTapKeepMenu.
  ///
  /// In en, this message translates to:
  /// **'One square has to show the controls'**
  String get readerTapKeepMenu;

  /// No description provided for @readerHideControls.
  ///
  /// In en, this message translates to:
  /// **'Hide controls after'**
  String get readerHideControls;

  /// No description provided for @readerHideControlsNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get readerHideControlsNever;

  /// No description provided for @readerBarNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes and highlights'**
  String get readerBarNotes;

  /// No description provided for @readerHideControlsAfter.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String readerHideControlsAfter(int seconds);

  /// No description provided for @playerDownloadStreamingInstead.
  ///
  /// In en, this message translates to:
  /// **'This download couldn\'t be played, so it\'s streaming from the server. Downloading it again may fix it.'**
  String get playerDownloadStreamingInstead;

  /// No description provided for @readerPageTurn.
  ///
  /// In en, this message translates to:
  /// **'Page turn'**
  String get readerPageTurn;

  /// No description provided for @readerTurnInput.
  ///
  /// In en, this message translates to:
  /// **'Turn pages with'**
  String get readerTurnInput;

  /// No description provided for @readerTurnInputBoth.
  ///
  /// In en, this message translates to:
  /// **'Taps and swipes'**
  String get readerTurnInputBoth;

  /// No description provided for @readerTurnInputTap.
  ///
  /// In en, this message translates to:
  /// **'Taps'**
  String get readerTurnInputTap;

  /// No description provided for @readerTurnInputSwipe.
  ///
  /// In en, this message translates to:
  /// **'Swipes'**
  String get readerTurnInputSwipe;

  /// No description provided for @readerPageTurnNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get readerPageTurnNone;

  /// No description provided for @readerPageTurnSlide.
  ///
  /// In en, this message translates to:
  /// **'Slide'**
  String get readerPageTurnSlide;

  /// No description provided for @readerPageTurnCurl.
  ///
  /// In en, this message translates to:
  /// **'Curl'**
  String get readerPageTurnCurl;

  /// No description provided for @readerPageTurnRipple.
  ///
  /// In en, this message translates to:
  /// **'Ripple'**
  String get readerPageTurnRipple;

  /// No description provided for @readerScrollMode.
  ///
  /// In en, this message translates to:
  /// **'Scroll mode'**
  String get readerScrollMode;

  /// No description provided for @readerSentenceMode.
  ///
  /// In en, this message translates to:
  /// **'Sentence mode'**
  String get readerSentenceMode;

  /// No description provided for @readerSentenceModeHint.
  ///
  /// In en, this message translates to:
  /// **'One sentence at a time, tap or swipe to move on. Applies to every book.'**
  String get readerSentenceModeHint;

  /// No description provided for @readerSentencesAtATime.
  ///
  /// In en, this message translates to:
  /// **'Sentences at a time'**
  String get readerSentencesAtATime;

  /// No description provided for @readerSentenceTransition.
  ///
  /// In en, this message translates to:
  /// **'Transition'**
  String get readerSentenceTransition;

  /// No description provided for @readerSentenceTransitionFade.
  ///
  /// In en, this message translates to:
  /// **'Fade'**
  String get readerSentenceTransitionFade;

  /// No description provided for @readerSentenceTransitionBurst.
  ///
  /// In en, this message translates to:
  /// **'Burst'**
  String get readerSentenceTransitionBurst;

  /// No description provided for @readerSentenceSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get readerSentenceSpeed;

  /// No description provided for @readerSentenceAutoAdvance.
  ///
  /// In en, this message translates to:
  /// **'Auto advance'**
  String get readerSentenceAutoAdvance;

  /// No description provided for @readerSentenceWpmValue.
  ///
  /// In en, this message translates to:
  /// **'{wpm} words per minute'**
  String readerSentenceWpmValue(int wpm);

  /// No description provided for @readerSentencePreparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing sentences'**
  String get readerSentencePreparing;

  /// No description provided for @readerSentenceEnd.
  ///
  /// In en, this message translates to:
  /// **'That\'s the end of the book'**
  String get readerSentenceEnd;

  /// No description provided for @readerScrollModeHint.
  ///
  /// In en, this message translates to:
  /// **'Scroll down through the book instead of turning pages. Applies to every book.'**
  String get readerScrollModeHint;

  /// No description provided for @readerKeepAwake.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on'**
  String get readerKeepAwake;

  /// No description provided for @readerKeepAwakeHint.
  ///
  /// In en, this message translates to:
  /// **'Stops the screen timing out while you read at your own pace. Auto scroll and read along always keep it on.'**
  String get readerKeepAwakeHint;

  /// No description provided for @readerLayoutAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get readerLayoutAuto;

  /// No description provided for @readerLayoutSingle.
  ///
  /// In en, this message translates to:
  /// **'Single'**
  String get readerLayoutSingle;

  /// No description provided for @readerLayoutTwoPage.
  ///
  /// In en, this message translates to:
  /// **'Two-page'**
  String get readerLayoutTwoPage;

  /// No description provided for @readerTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get readerTheme;

  /// No description provided for @readerFont.
  ///
  /// In en, this message translates to:
  /// **'Font'**
  String get readerFont;

  /// No description provided for @readerVolumeNav.
  ///
  /// In en, this message translates to:
  /// **'Volume keys turn pages'**
  String get readerVolumeNav;

  /// No description provided for @readerVolumeNavOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get readerVolumeNavOff;

  /// No description provided for @readerVolumeNavNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get readerVolumeNavNormal;

  /// No description provided for @readerVolumeNavMirrored.
  ///
  /// In en, this message translates to:
  /// **'Mirrored'**
  String get readerVolumeNavMirrored;

  /// No description provided for @readerAutoScroll.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll'**
  String get readerAutoScroll;

  /// No description provided for @readerAutoScrollSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The next page paints over this one from the top down - drag the middle of the screen to change speed, tap to stop'**
  String get readerAutoScrollSubtitle;

  /// No description provided for @readerAutoScrollStarted.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll started'**
  String get readerAutoScrollStarted;

  /// No description provided for @readerAutoScrollLook.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll look'**
  String get readerAutoScrollLook;

  /// No description provided for @readerAutoScrollLookHint.
  ///
  /// In en, this message translates to:
  /// **'Rolling blind paints the next page over this one from the top down. Disappearing Ink writes the page in at your reading speed and fades it out behind.'**
  String get readerAutoScrollLookHint;

  /// No description provided for @readerAutoScrollLookBlind.
  ///
  /// In en, this message translates to:
  /// **'Rolling blind'**
  String get readerAutoScrollLookBlind;

  /// No description provided for @readerAutoScrollPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused - press and hold to stop'**
  String get readerAutoScrollPaused;

  /// No description provided for @readerAutoScrollResumed.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll resumed'**
  String get readerAutoScrollResumed;

  /// No description provided for @readerAutoScrollStopped.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll off'**
  String get readerAutoScrollStopped;

  /// No description provided for @readerAutoScrollEndOfBook.
  ///
  /// In en, this message translates to:
  /// **'End of book - auto scroll off'**
  String get readerAutoScrollEndOfBook;

  /// No description provided for @readerMoreControls.
  ///
  /// In en, this message translates to:
  /// **'More controls'**
  String get readerMoreControls;

  /// No description provided for @readerTuckPlayer.
  ///
  /// In en, this message translates to:
  /// **'Tuck the player away'**
  String get readerTuckPlayer;

  /// No description provided for @readerShowPlayer.
  ///
  /// In en, this message translates to:
  /// **'Show the player'**
  String get readerShowPlayer;

  /// No description provided for @readerSwipeToSkip.
  ///
  /// In en, this message translates to:
  /// **'Swipe the player right or left to skip. Swipe up for the rest of the controls.'**
  String get readerSwipeToSkip;

  /// No description provided for @readerAutoScrollSleep.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll sleep timer'**
  String get readerAutoScrollSleep;

  /// No description provided for @readerAutoScrollSleepHint.
  ///
  /// In en, this message translates to:
  /// **'Stops the scrolling after a while and lets the screen go dark.'**
  String get readerAutoScrollSleepHint;

  /// No description provided for @readerAutoScrollSleepMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String readerAutoScrollSleepMinutes(int minutes);

  /// No description provided for @readerAutoScrollSleepLeft.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min left'**
  String readerAutoScrollSleepLeft(int minutes);

  /// No description provided for @readerAutoScrollSleepIn.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll stops in {minutes} min'**
  String readerAutoScrollSleepIn(int minutes);

  /// No description provided for @readerAutoScrollSleepOff.
  ///
  /// In en, this message translates to:
  /// **'Auto scroll sleep timer off'**
  String get readerAutoScrollSleepOff;

  /// No description provided for @readerAutoScrollSleepEnded.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer - auto scroll off'**
  String get readerAutoScrollSleepEnded;

  /// No description provided for @readerDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Download started'**
  String get readerDownloadStarted;

  /// No description provided for @detailChaptersJumpTitle.
  ///
  /// In en, this message translates to:
  /// **'Jump to this chapter?'**
  String get detailChaptersJumpTitle;

  /// No description provided for @detailChaptersJumpContent.
  ///
  /// In en, this message translates to:
  /// **'Playback moves to \"{title}\".'**
  String detailChaptersJumpContent(String title);

  /// No description provided for @detailChaptersJump.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get detailChaptersJump;

  /// No description provided for @detailChaptersFinished.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chapter finished} other{{count} chapters finished}}'**
  String detailChaptersFinished(int count);

  /// No description provided for @detailOtherListeners.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No other listeners} =1{1 other listener} other{{count} other listeners}}'**
  String detailOtherListeners(int count);

  /// No description provided for @seriesUpNext.
  ///
  /// In en, this message translates to:
  /// **'Up next'**
  String get seriesUpNext;

  /// No description provided for @seriesJumpToUpNext.
  ///
  /// In en, this message translates to:
  /// **'Jump to up next'**
  String get seriesJumpToUpNext;

  /// No description provided for @seriesStatsFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get seriesStatsFinished;

  /// No description provided for @seriesStatsListened.
  ///
  /// In en, this message translates to:
  /// **'Listened'**
  String get seriesStatsListened;

  /// No description provided for @seriesStatsLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get seriesStatsLeft;

  /// No description provided for @seriesFinishedOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String seriesFinishedOf(int done, int total);

  /// No description provided for @detailSessionsNone.
  ///
  /// In en, this message translates to:
  /// **'No listening sessions yet'**
  String get detailSessionsNone;

  /// No description provided for @detailSessionsAll.
  ///
  /// In en, this message translates to:
  /// **'All {count} sessions'**
  String detailSessionsAll(int count);

  /// No description provided for @readerVolumeNavWhilePlaying.
  ///
  /// In en, this message translates to:
  /// **'Even while audio is playing'**
  String get readerVolumeNavWhilePlaying;

  /// No description provided for @readerTranslateWith.
  ///
  /// In en, this message translates to:
  /// **'Translate with'**
  String get readerTranslateWith;

  /// No description provided for @readerTranslateApp.
  ///
  /// In en, this message translates to:
  /// **'App on this device'**
  String get readerTranslateApp;

  /// No description provided for @readerTranslateApple.
  ///
  /// In en, this message translates to:
  /// **'Built into iOS'**
  String get readerTranslateApple;

  /// No description provided for @readerTranslateWeb.
  ///
  /// In en, this message translates to:
  /// **'Opens in your browser'**
  String get readerTranslateWeb;

  /// No description provided for @readerTranslateHint.
  ///
  /// In en, this message translates to:
  /// **'Selected text is sent to the translator you pick.'**
  String get readerTranslateHint;

  /// No description provided for @readerMoreFonts.
  ///
  /// In en, this message translates to:
  /// **'Download more fonts'**
  String get readerMoreFonts;

  /// No description provided for @readerFontRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove download'**
  String get readerFontRemove;

  /// No description provided for @readerServerFonts.
  ///
  /// In en, this message translates to:
  /// **'From your server'**
  String get readerServerFonts;

  /// No description provided for @readerFontNewerVersion.
  ///
  /// In en, this message translates to:
  /// **'A newer version is out: {name}'**
  String readerFontNewerVersion(String name);

  /// No description provided for @readerFontGetNewer.
  ///
  /// In en, this message translates to:
  /// **'Get the newer version'**
  String get readerFontGetNewer;

  /// No description provided for @readerFontTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Too large to use in the reader'**
  String get readerFontTooLarge;

  /// No description provided for @readerFontDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t download {font}'**
  String readerFontDownloadFailed(String font);

  /// No description provided for @readerAnnotations.
  ///
  /// In en, this message translates to:
  /// **'Annotations'**
  String get readerAnnotations;

  /// No description provided for @readerHighlights.
  ///
  /// In en, this message translates to:
  /// **'Highlights ({count})'**
  String readerHighlights(int count);

  /// No description provided for @readerBookmarks.
  ///
  /// In en, this message translates to:
  /// **'Bookmarks ({count})'**
  String readerBookmarks(int count);

  /// No description provided for @readerNoHighlights.
  ///
  /// In en, this message translates to:
  /// **'No highlights yet'**
  String get readerNoHighlights;

  /// No description provided for @readerWords.
  ///
  /// In en, this message translates to:
  /// **'Words ({count})'**
  String readerWords(int count);

  /// No description provided for @readerHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get readerHistory;

  /// No description provided for @sessionReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get sessionReading;

  /// No description provided for @readerHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Pages you leave are listed here, so you can always get back to them.'**
  String get readerHistoryEmpty;

  /// No description provided for @readerHistoryClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed the book'**
  String get readerHistoryClosed;

  /// No description provided for @readerHistoryBeforeJump.
  ///
  /// In en, this message translates to:
  /// **'Before a jump'**
  String get readerHistoryBeforeJump;

  /// No description provided for @readerHistoryBeforeSync.
  ///
  /// In en, this message translates to:
  /// **'Before matching the audio'**
  String get readerHistoryBeforeSync;

  /// No description provided for @readerLogReading.
  ///
  /// In en, this message translates to:
  /// **'Count reading time in stats'**
  String get readerLogReading;

  /// No description provided for @readerLogReadingHint.
  ///
  /// In en, this message translates to:
  /// **'Logs your time in the reader as a session so it shows in your stats. On Audiobookshelf it counts as listening time.'**
  String get readerLogReadingHint;

  /// No description provided for @readerNoBookmarks.
  ///
  /// In en, this message translates to:
  /// **'No bookmarks yet'**
  String get readerNoBookmarks;

  /// No description provided for @readerBookmarkDefault.
  ///
  /// In en, this message translates to:
  /// **'Bookmark'**
  String get readerBookmarkDefault;

  /// No description provided for @readerNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get readerNoteTitle;

  /// No description provided for @readerNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note...'**
  String get readerNoteHint;

  /// No description provided for @backupAndSync.
  ///
  /// In en, this message translates to:
  /// **'Backup and sync'**
  String get backupAndSync;

  /// No description provided for @backupAndSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Save a backup file, or keep settings in step across devices'**
  String get backupAndSyncSubtitle;

  /// No description provided for @syncSettingsNeedServer.
  ///
  /// In en, this message translates to:
  /// **'Need a server?'**
  String get syncSettingsNeedServer;

  /// No description provided for @syncSettingsNeedServerSub.
  ///
  /// In en, this message translates to:
  /// **'Any WebDAV server works. Nextcloud is a free self-hosted one.'**
  String get syncSettingsNeedServerSub;

  /// No description provided for @syncSettingsConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get syncSettingsConnection;

  /// No description provided for @syncSettingsConnectionNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set up yet'**
  String get syncSettingsConnectionNotSet;

  /// No description provided for @syncSettingsBackupFile.
  ///
  /// In en, this message translates to:
  /// **'Backup file'**
  String get syncSettingsBackupFile;

  /// No description provided for @syncSettingsBackupFilePlain.
  ///
  /// In en, this message translates to:
  /// **'Save everything to a file you keep.'**
  String get syncSettingsBackupFilePlain;

  /// No description provided for @syncSettingsBackupFileWithSync.
  ///
  /// In en, this message translates to:
  /// **'Save everything to a file you keep. Include login info and restoring it on another phone turns sync on there too.'**
  String get syncSettingsBackupFileWithSync;

  /// No description provided for @syncSettingsStatusOff.
  ///
  /// In en, this message translates to:
  /// **'Not syncing'**
  String get syncSettingsStatusOff;

  /// No description provided for @syncSettingsStatusProblem.
  ///
  /// In en, this message translates to:
  /// **'Could not reach your server'**
  String get syncSettingsStatusProblem;

  /// No description provided for @syncSettings.
  ///
  /// In en, this message translates to:
  /// **'Sync settings between devices'**
  String get syncSettings;

  /// No description provided for @syncSettingsExtras.
  ///
  /// In en, this message translates to:
  /// **'Also sync'**
  String get syncSettingsExtras;

  /// No description provided for @syncSettingsIncludeLook.
  ///
  /// In en, this message translates to:
  /// **'Theme and look'**
  String get syncSettingsIncludeLook;

  /// No description provided for @syncSettingsIncludeLookSub.
  ///
  /// In en, this message translates to:
  /// **'Turn off to keep this device\'s own theme, colors and card background'**
  String get syncSettingsIncludeLookSub;

  /// No description provided for @syncSettingsIncludeRmab.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook settings'**
  String get syncSettingsIncludeRmab;

  /// No description provided for @syncSettingsIncludeRmabSub.
  ///
  /// In en, this message translates to:
  /// **'Puts your ReadMeABook API token in the synced file'**
  String get syncSettingsIncludeRmabSub;

  /// No description provided for @syncSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep your settings in step through your own WebDAV server'**
  String get syncSettingsSubtitle;

  /// No description provided for @syncSettingsSubtitleCompanion.
  ///
  /// In en, this message translates to:
  /// **'Keep your settings in step through this server\'s Absorb companion or your own WebDAV server'**
  String get syncSettingsSubtitleCompanion;

  /// No description provided for @syncSettingsKeptOn.
  ///
  /// In en, this message translates to:
  /// **'Keep them on'**
  String get syncSettingsKeptOn;

  /// No description provided for @syncSettingsOnCompanion.
  ///
  /// In en, this message translates to:
  /// **'Absorb companion'**
  String get syncSettingsOnCompanion;

  /// No description provided for @syncSettingsOnWebdav.
  ///
  /// In en, this message translates to:
  /// **'WebDAV'**
  String get syncSettingsOnWebdav;

  /// No description provided for @syncSettingsCompanionDescription.
  ///
  /// In en, this message translates to:
  /// **'Kept on your server, under your account. Nothing to set up.'**
  String get syncSettingsCompanionDescription;

  /// No description provided for @syncSettingsNoCompanion.
  ///
  /// In en, this message translates to:
  /// **'No Absorb companion answered on this server'**
  String get syncSettingsNoCompanion;

  /// No description provided for @syncSettingsCompanionAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept your sign-in'**
  String get syncSettingsCompanionAuthFailed;

  /// No description provided for @companionAdmin.
  ///
  /// In en, this message translates to:
  /// **'Absorb companion'**
  String get companionAdmin;

  /// No description provided for @companionAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what the companion offers everyone on this server'**
  String get companionAdminSubtitle;

  /// No description provided for @companionAdminIntro.
  ///
  /// In en, this message translates to:
  /// **'The companion runs beside your server and keeps things the server has no place for. Whatever is switched on here is there for every account.'**
  String get companionAdminIntro;

  /// No description provided for @companionGroupPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get companionGroupPersonal;

  /// No description provided for @companionGroupShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get companionGroupShared;

  /// No description provided for @companionGroupCompanion.
  ///
  /// In en, this message translates to:
  /// **'Companion'**
  String get companionGroupCompanion;

  /// No description provided for @companionFeatureSync.
  ///
  /// In en, this message translates to:
  /// **'Settings sync'**
  String get companionFeatureSync;

  /// No description provided for @companionFeatureSyncSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each person can keep their Absorb settings in step between their devices'**
  String get companionFeatureSyncSubtitle;

  /// No description provided for @companionFeatureLocked.
  ///
  /// In en, this message translates to:
  /// **'Left out in the container\'s own settings'**
  String get companionFeatureLocked;

  /// No description provided for @companionAdminLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not read the companion\'s settings'**
  String get companionAdminLoadFailed;

  /// No description provided for @companionAdminSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save that'**
  String get companionAdminSaveFailed;

  /// No description provided for @companionVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String companionVersion(String version);

  /// No description provided for @companionLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get companionLogs;

  /// No description provided for @companionLogsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What the companion has been doing'**
  String get companionLogsSubtitle;

  /// No description provided for @companionLogsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing logged yet'**
  String get companionLogsEmpty;

  /// No description provided for @companionLogsFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the log'**
  String get companionLogsFailed;

  /// No description provided for @companionLogsTooOld.
  ///
  /// In en, this message translates to:
  /// **'Update the companion to see its log here'**
  String get companionLogsTooOld;

  /// No description provided for @companionLogsNotAdmin.
  ///
  /// In en, this message translates to:
  /// **'Only an admin of the server can read this'**
  String get companionLogsNotAdmin;

  /// No description provided for @companionLogsSignIn.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept this sign-in'**
  String get companionLogsSignIn;

  /// No description provided for @companionLogsUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the companion'**
  String get companionLogsUnreachable;

  /// No description provided for @companionLogsAnswered.
  ///
  /// In en, this message translates to:
  /// **'The companion answered {status}'**
  String companionLogsAnswered(int status);

  /// No description provided for @companionLogsSave.
  ///
  /// In en, this message translates to:
  /// **'Save to file'**
  String get companionLogsSave;

  /// No description provided for @companionFeatureSeries.
  ///
  /// In en, this message translates to:
  /// **'Series scan'**
  String get companionFeatureSeries;

  /// No description provided for @companionFeatureSeriesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The companion checks every series for upcoming and missing books, so nobody\'s phone has to. Needs a server key'**
  String get companionFeatureSeriesSubtitle;

  /// No description provided for @companionFeaturePodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get companionFeaturePodcasts;

  /// No description provided for @companionFeaturePodcastsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A Podcasts library for BookOrbit. Episodes download to the companion\'s data folder'**
  String get companionFeaturePodcastsSubtitle;

  /// No description provided for @companionPodcastsWho.
  ///
  /// In en, this message translates to:
  /// **'Who sees podcasts'**
  String get companionPodcastsWho;

  /// No description provided for @companionPodcastsOnlyAdmins.
  ///
  /// In en, this message translates to:
  /// **'Only admins'**
  String get companionPodcastsOnlyAdmins;

  /// No description provided for @companionPodcastsPickHint.
  ///
  /// In en, this message translates to:
  /// **'Admins always see podcasts. People show up here once they have opened Absorb on this server.'**
  String get companionPodcastsPickHint;

  /// No description provided for @seriesScanSchedule.
  ///
  /// In en, this message translates to:
  /// **'How often'**
  String get seriesScanSchedule;

  /// No description provided for @seriesScanOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get seriesScanOff;

  /// No description provided for @seriesScanDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get seriesScanDaily;

  /// No description provided for @seriesScanWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get seriesScanWeekly;

  /// No description provided for @seriesScanMonthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get seriesScanMonthly;

  /// No description provided for @seriesScanDayOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Day of the month'**
  String get seriesScanDayOfMonth;

  /// No description provided for @seriesScanShortMonths.
  ///
  /// In en, this message translates to:
  /// **'Shorter months use their last day'**
  String get seriesScanShortMonths;

  /// No description provided for @seriesScanStartsAt.
  ///
  /// In en, this message translates to:
  /// **'Scheduled scans start around {time}'**
  String seriesScanStartsAt(String time);

  /// No description provided for @seriesScanScheduleDeep.
  ///
  /// In en, this message translates to:
  /// **'Deep scan on the schedule'**
  String get seriesScanScheduleDeep;

  /// No description provided for @seriesScanScheduleDeepDesc.
  ///
  /// In en, this message translates to:
  /// **'Checks every series, even finished ones, and finds missing books. Takes longer.'**
  String get seriesScanScheduleDeepDesc;

  /// No description provided for @seriesScanStore.
  ///
  /// In en, this message translates to:
  /// **'Audible store'**
  String get seriesScanStore;

  /// No description provided for @seriesScanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan now'**
  String get seriesScanNow;

  /// No description provided for @seriesScanStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get seriesScanStop;

  /// No description provided for @seriesScanNeedsKey.
  ///
  /// In en, this message translates to:
  /// **'Add a server key below first'**
  String get seriesScanNeedsKey;

  /// No description provided for @seriesScanStarting.
  ///
  /// In en, this message translates to:
  /// **'Starting the scan'**
  String get seriesScanStarting;

  /// No description provided for @seriesScanChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking {name} ({done} of {total})'**
  String seriesScanChecking(String name, int done, int total);

  /// No description provided for @seriesScanLast.
  ///
  /// In en, this message translates to:
  /// **'Last scan {date}: {upcoming} upcoming, {recent} new, {missing} missing'**
  String seriesScanLast(String date, int upcoming, int recent, int missing);

  /// No description provided for @seriesScanNever.
  ///
  /// In en, this message translates to:
  /// **'No scan yet'**
  String get seriesScanNever;

  /// No description provided for @seriesScanDidNotFinish.
  ///
  /// In en, this message translates to:
  /// **'The last scan did not finish'**
  String get seriesScanDidNotFinish;

  /// No description provided for @companionKeyTitle.
  ///
  /// In en, this message translates to:
  /// **'Server key'**
  String get companionKeyTitle;

  /// No description provided for @companionKeyIntro.
  ///
  /// In en, this message translates to:
  /// **'With an API key, the companion can do work on the server by itself, with nobody\'s app open. It reads shared listening progress on Audiobookshelf and runs the series scan.'**
  String get companionKeyIntro;

  /// No description provided for @companionKeyCreate.
  ///
  /// In en, this message translates to:
  /// **'Create a key'**
  String get companionKeyCreate;

  /// No description provided for @companionKeyPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste a key'**
  String get companionKeyPaste;

  /// No description provided for @companionKeyCreateConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a server key?'**
  String get companionKeyCreateConfirmTitle;

  /// No description provided for @companionKeyCreateConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'This makes an API key named Absorb companion on the server, with your admin access, and hands it to the companion. The companion keeps it in its data folder and never shows it again.'**
  String get companionKeyCreateConfirmBody;

  /// No description provided for @companionKeyPasteHint.
  ///
  /// In en, this message translates to:
  /// **'An API key with admin access'**
  String get companionKeyPasteHint;

  /// No description provided for @companionKeyAddedBy.
  ///
  /// In en, this message translates to:
  /// **'Added by {name} on {date}'**
  String companionKeyAddedBy(String name, String date);

  /// No description provided for @companionKeyAddedOn.
  ///
  /// In en, this message translates to:
  /// **'Added on {date}'**
  String companionKeyAddedOn(String date);

  /// No description provided for @companionKeyWorking.
  ///
  /// In en, this message translates to:
  /// **'The server accepts it'**
  String get companionKeyWorking;

  /// No description provided for @companionKeyNotWorking.
  ///
  /// In en, this message translates to:
  /// **'The server no longer accepts this key'**
  String get companionKeyNotWorking;

  /// No description provided for @companionKeyUnchecked.
  ///
  /// In en, this message translates to:
  /// **'Could not check it with the server just now'**
  String get companionKeyUnchecked;

  /// No description provided for @companionKeyRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get companionKeyRemove;

  /// No description provided for @companionKeyRemoveConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Remove the server key?'**
  String get companionKeyRemoveConfirmTitle;

  /// No description provided for @companionKeyRemoveConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'The companion forgets the key. The key stays on the server until you delete it there.'**
  String get companionKeyRemoveConfirmBody;

  /// No description provided for @companionKeyRemoveConfirmBodyBoth.
  ///
  /// In en, this message translates to:
  /// **'The companion forgets the key, and the key is deleted from the server.'**
  String get companionKeyRemoveConfirmBodyBoth;

  /// No description provided for @companionKeyCreateFailed.
  ///
  /// In en, this message translates to:
  /// **'The server did not make a key'**
  String get companionKeyCreateFailed;

  /// No description provided for @companionKeyNotAKey.
  ///
  /// In en, this message translates to:
  /// **'That is not an API key of this server'**
  String get companionKeyNotAKey;

  /// No description provided for @companionKeyRefused.
  ///
  /// In en, this message translates to:
  /// **'The server did not accept that key'**
  String get companionKeyRefused;

  /// No description provided for @companionKeyNotAdmin.
  ///
  /// In en, this message translates to:
  /// **'That key does not have admin access'**
  String get companionKeyNotAdmin;

  /// No description provided for @companionKeyAddFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not hand the key to the companion'**
  String get companionKeyAddFailed;

  /// No description provided for @companionKeyReadOnly.
  ///
  /// In en, this message translates to:
  /// **'That key can only read. Use an API key that can make changes'**
  String get companionKeyReadOnly;

  /// No description provided for @companionKeyUnconfirmed.
  ///
  /// In en, this message translates to:
  /// **'Could not check what that key can do. Sign in with your password, not an API key, and try again'**
  String get companionKeyUnconfirmed;

  /// No description provided for @companionSignInKeyReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Your API key can only read, so the companion cannot save your changes. Sign in with a key that can make changes, or with your password'**
  String get companionSignInKeyReadOnly;

  /// No description provided for @companionSignInKeyUnchecked.
  ///
  /// In en, this message translates to:
  /// **'The companion could not check your API key. Try again later'**
  String get companionSignInKeyUnchecked;

  /// No description provided for @companionKeyRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove the key'**
  String get companionKeyRemoveFailed;

  /// No description provided for @companionKeyStillOnServer.
  ///
  /// In en, this message translates to:
  /// **'Removed here, but the key is still on the server. Delete it there.'**
  String get companionKeyStillOnServer;

  /// No description provided for @companionFeatureRatings.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get companionFeatureRatings;

  /// No description provided for @companionFeatureRatingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People can rate books and see what others on this server gave them'**
  String get companionFeatureRatingsSubtitle;

  /// No description provided for @companionFeatureRatingNames.
  ///
  /// In en, this message translates to:
  /// **'Show names on ratings'**
  String get companionFeatureRatingNames;

  /// No description provided for @companionFeatureRatingNamesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'When off, people see the average and their own rating only'**
  String get companionFeatureRatingNamesSubtitle;

  /// No description provided for @companionFeatureAnnouncements.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get companionFeatureAnnouncements;

  /// No description provided for @companionFeatureAnnouncementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Send a short note to everyone on this server, or only to the people you pick'**
  String get companionFeatureAnnouncementsSubtitle;

  /// No description provided for @ratingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Ratings'**
  String get ratingsTitle;

  /// No description provided for @ratingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What people on this server rated'**
  String get ratingsSubtitle;

  /// No description provided for @ratingsYours.
  ///
  /// In en, this message translates to:
  /// **'Your rating'**
  String get ratingsYours;

  /// No description provided for @ratingsTapOrDrag.
  ///
  /// In en, this message translates to:
  /// **'Tap or drag the stars'**
  String get ratingsTapOrDrag;

  /// No description provided for @ratingsClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get ratingsClear;

  /// No description provided for @ratingsEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone on this server'**
  String get ratingsEveryone;

  /// No description provided for @ratingsOnServer.
  ///
  /// In en, this message translates to:
  /// **'on this server'**
  String get ratingsOnServer;

  /// No description provided for @ratingsWriteReview.
  ///
  /// In en, this message translates to:
  /// **'Write a review'**
  String get ratingsWriteReview;

  /// No description provided for @ratingsYourReview.
  ///
  /// In en, this message translates to:
  /// **'Your review'**
  String get ratingsYourReview;

  /// No description provided for @ratingsReviewHint.
  ///
  /// In en, this message translates to:
  /// **'What did you think?'**
  String get ratingsReviewHint;

  /// No description provided for @ratingsRemoveReview.
  ///
  /// In en, this message translates to:
  /// **'Remove review'**
  String get ratingsRemoveReview;

  /// No description provided for @ratingsRemoveReviewConfirm.
  ///
  /// In en, this message translates to:
  /// **'Remove this review? The stars stay.'**
  String get ratingsRemoveReviewConfirm;

  /// No description provided for @ratingsRemoveReviewFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove that'**
  String get ratingsRemoveReviewFailed;

  /// No description provided for @companionFeatureRecommendations.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get companionFeatureRecommendations;

  /// No description provided for @companionFeatureRecommendationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People can recommend a book to others on this server, and see who else uses Absorb here'**
  String get companionFeatureRecommendationsSubtitle;

  /// No description provided for @companionFeatureNotes.
  ///
  /// In en, this message translates to:
  /// **'Private notes'**
  String get companionFeatureNotes;

  /// No description provided for @companionFeatureNotesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Each person can keep their own note on a book'**
  String get companionFeatureNotesSubtitle;

  /// No description provided for @companionFeatureReading.
  ///
  /// In en, this message translates to:
  /// **'Reading now'**
  String get companionFeatureReading;

  /// No description provided for @companionFeatureReadingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People who choose to can share what they are reading and how far along they are'**
  String get companionFeatureReadingSubtitle;

  /// No description provided for @readingNowTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading now'**
  String get readingNowTitle;

  /// No description provided for @readingNowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What people on this server are reading'**
  String get readingNowSubtitle;

  /// No description provided for @readingShareMine.
  ///
  /// In en, this message translates to:
  /// **'Share what I\'m reading'**
  String get readingShareMine;

  /// No description provided for @readingShareMineSubtitle.
  ///
  /// In en, this message translates to:
  /// **'People on this server see the books you are part way through and how far along you are. Turning this off removes them.'**
  String get readingShareMineSubtitle;

  /// No description provided for @readingShareFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not change that'**
  String get readingShareFailed;

  /// No description provided for @readingNobody.
  ///
  /// In en, this message translates to:
  /// **'Nobody is sharing yet'**
  String get readingNobody;

  /// No description provided for @readingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this'**
  String get readingLoadFailed;

  /// No description provided for @readingAlsoOnBook.
  ///
  /// In en, this message translates to:
  /// **'Also on this book'**
  String get readingAlsoOnBook;

  /// No description provided for @readingPin.
  ///
  /// In en, this message translates to:
  /// **'Pin to the top'**
  String get readingPin;

  /// No description provided for @readingUnpin.
  ///
  /// In en, this message translates to:
  /// **'Unpin'**
  String get readingUnpin;

  /// No description provided for @readingListenFromHere.
  ///
  /// In en, this message translates to:
  /// **'Listen from here'**
  String get readingListenFromHere;

  /// No description provided for @readingListenConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Listen from {name}\'s spot?'**
  String readingListenConfirmTitle(String name);

  /// No description provided for @readingListenConfirmBody.
  ///
  /// In en, this message translates to:
  /// **'Starts at {spot}. Your own place in this book moves there.'**
  String readingListenConfirmBody(String spot);

  /// No description provided for @readingListen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get readingListen;

  /// No description provided for @readingListenFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t start that book'**
  String get readingListenFailed;

  /// No description provided for @recommendBook.
  ///
  /// In en, this message translates to:
  /// **'Recommend'**
  String get recommendBook;

  /// No description provided for @recommendTo.
  ///
  /// In en, this message translates to:
  /// **'Recommend to'**
  String get recommendTo;

  /// No description provided for @recommendNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a note (optional)'**
  String get recommendNoteHint;

  /// No description provided for @recommendSend.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get recommendSend;

  /// No description provided for @recommendSent.
  ///
  /// In en, this message translates to:
  /// **'Recommendation sent'**
  String get recommendSent;

  /// No description provided for @recommendFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not send that'**
  String get recommendFailed;

  /// No description provided for @recommendNoPeople.
  ///
  /// In en, this message translates to:
  /// **'Nobody else has opened Absorb on this server yet.'**
  String get recommendNoPeople;

  /// No description provided for @recommendationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommendations'**
  String get recommendationsTitle;

  /// No description provided for @recommendationsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Books people here picked for you'**
  String get recommendationsSubtitle;

  /// No description provided for @recommendationsForYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get recommendationsForYou;

  /// No description provided for @recommendationsFromYou.
  ///
  /// In en, this message translates to:
  /// **'From you'**
  String get recommendationsFromYou;

  /// No description provided for @recommendationsPopupTitle.
  ///
  /// In en, this message translates to:
  /// **'Recommended for you'**
  String get recommendationsPopupTitle;

  /// No description provided for @seriesArrivalsPopupTitle.
  ///
  /// In en, this message translates to:
  /// **'New in your series'**
  String get seriesArrivalsPopupTitle;

  /// No description provided for @seriesArrivalsTurnOff.
  ///
  /// In en, this message translates to:
  /// **'Turn these off'**
  String get seriesArrivalsTurnOff;

  /// No description provided for @seriesArrivalsOffToast.
  ///
  /// In en, this message translates to:
  /// **'Turned off. You can turn it back on in Scan Series settings.'**
  String get seriesArrivalsOffToast;

  /// No description provided for @seriesArrivalsSetting.
  ///
  /// In en, this message translates to:
  /// **'New books in my series'**
  String get seriesArrivalsSetting;

  /// No description provided for @seriesArrivalsSettingDesc.
  ///
  /// In en, this message translates to:
  /// **'Show a note when a book is added to a series I finished'**
  String get seriesArrivalsSettingDesc;

  /// No description provided for @recommendationFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String recommendationFrom(String name);

  /// No description provided for @recommendationTo.
  ///
  /// In en, this message translates to:
  /// **'To {names}'**
  String recommendationTo(String names);

  /// No description provided for @recommendationOpen.
  ///
  /// In en, this message translates to:
  /// **'Open book'**
  String get recommendationOpen;

  /// No description provided for @recommendationsNoneForYou.
  ///
  /// In en, this message translates to:
  /// **'Nothing recommended to you yet'**
  String get recommendationsNoneForYou;

  /// No description provided for @recommendationsNoneFromYou.
  ///
  /// In en, this message translates to:
  /// **'You have not recommended anything yet'**
  String get recommendationsNoneFromYou;

  /// No description provided for @recommendationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load recommendations'**
  String get recommendationsLoadFailed;

  /// No description provided for @recommendationRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not remove that'**
  String get recommendationRemoveFailed;

  /// No description provided for @ratingsNone.
  ///
  /// In en, this message translates to:
  /// **'No one has rated this yet'**
  String get ratingsNone;

  /// No description provided for @ratingsYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get ratingsYou;

  /// No description provided for @ratingsSeeAll.
  ///
  /// In en, this message translates to:
  /// **'All ratings'**
  String get ratingsSeeAll;

  /// No description provided for @ratingsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your rating'**
  String get ratingsSaveFailed;

  /// No description provided for @ratingsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load ratings'**
  String get ratingsLoadFailed;

  /// No description provided for @ratingsTabMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get ratingsTabMine;

  /// No description provided for @ratingsTabEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get ratingsTabEveryone;

  /// No description provided for @ratingsSortRating.
  ///
  /// In en, this message translates to:
  /// **'Highest rated'**
  String get ratingsSortRating;

  /// No description provided for @ratingsSortCount.
  ///
  /// In en, this message translates to:
  /// **'Most rated'**
  String get ratingsSortCount;

  /// No description provided for @ratingsSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Most recent'**
  String get ratingsSortRecent;

  /// No description provided for @ratingsEmptyMine.
  ///
  /// In en, this message translates to:
  /// **'You have not rated anything yet'**
  String get ratingsEmptyMine;

  /// No description provided for @ratingsEmptyEveryone.
  ///
  /// In en, this message translates to:
  /// **'Nothing has been rated on this server yet'**
  String get ratingsEmptyEveryone;

  /// No description provided for @ratingsYouGave.
  ///
  /// In en, this message translates to:
  /// **'You gave it {value}'**
  String ratingsYouGave(String value);

  /// No description provided for @announcementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcements'**
  String get announcementsTitle;

  /// No description provided for @announcementTitle.
  ///
  /// In en, this message translates to:
  /// **'Announcement'**
  String get announcementTitle;

  /// No description provided for @announcementFrom.
  ///
  /// In en, this message translates to:
  /// **'From {name}'**
  String announcementFrom(String name);

  /// No description provided for @announcementHint.
  ///
  /// In en, this message translates to:
  /// **'Write a short note'**
  String get announcementHint;

  /// No description provided for @announcementPost.
  ///
  /// In en, this message translates to:
  /// **'Post'**
  String get announcementPost;

  /// No description provided for @announcementPostFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not post that'**
  String get announcementPostFailed;

  /// No description provided for @announcementDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not delete that'**
  String get announcementDeleteFailed;

  /// No description provided for @announcementDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete this announcement?'**
  String get announcementDeleteConfirm;

  /// No description provided for @announcementNone.
  ///
  /// In en, this message translates to:
  /// **'Nothing posted'**
  String get announcementNone;

  /// No description provided for @announcementTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get announcementTo;

  /// No description provided for @announcementEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get announcementEveryone;

  /// No description provided for @announcementForNames.
  ///
  /// In en, this message translates to:
  /// **'For {names}'**
  String announcementForNames(String names);

  /// No description provided for @announcementPeopleCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String announcementPeopleCount(int count);

  /// No description provided for @announcementPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Who is this for'**
  String get announcementPickTitle;

  /// No description provided for @announcementPickHint.
  ///
  /// In en, this message translates to:
  /// **'People show up here once they have opened Absorb on this server.'**
  String get announcementPickHint;

  /// No description provided for @announcementsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notes from this server\'s admins'**
  String get announcementsSubtitle;

  /// No description provided for @announcementsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load announcements'**
  String get announcementsLoadFailed;

  /// No description provided for @announcementNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get announcementNew;

  /// No description provided for @syncSettingsEnable.
  ///
  /// In en, this message translates to:
  /// **'Sync settings'**
  String get syncSettingsEnable;

  /// No description provided for @syncSettingsServerUrl.
  ///
  /// In en, this message translates to:
  /// **'WebDAV folder URL'**
  String get syncSettingsServerUrl;

  /// No description provided for @syncSettingsServerUrlHint.
  ///
  /// In en, this message translates to:
  /// **'https://cloud.example.com/remote.php/dav/files/you/Absorb'**
  String get syncSettingsServerUrlHint;

  /// No description provided for @syncSettingsUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get syncSettingsUsername;

  /// No description provided for @syncSettingsPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get syncSettingsPassword;

  /// No description provided for @syncSettingsHeaders.
  ///
  /// In en, this message translates to:
  /// **'Custom headers (optional)'**
  String get syncSettingsHeaders;

  /// No description provided for @syncSettingsHeadersHint.
  ///
  /// In en, this message translates to:
  /// **'One per line, like CF-Access-Client-Id: abc123'**
  String get syncSettingsHeadersHint;

  /// No description provided for @syncSettingsTest.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get syncSettingsTest;

  /// No description provided for @syncSettingsHoldToUpload.
  ///
  /// In en, this message translates to:
  /// **'Hold to upload now'**
  String get syncSettingsHoldToUpload;

  /// No description provided for @syncSettingsUploadNow.
  ///
  /// In en, this message translates to:
  /// **'Upload now'**
  String get syncSettingsUploadNow;

  /// No description provided for @syncSettingsDownloadNow.
  ///
  /// In en, this message translates to:
  /// **'Download now'**
  String get syncSettingsDownloadNow;

  /// No description provided for @syncSettingsOk.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get syncSettingsOk;

  /// No description provided for @syncSettingsNoRemote.
  ///
  /// In en, this message translates to:
  /// **'Connected - nothing synced yet'**
  String get syncSettingsNoRemote;

  /// No description provided for @syncSettingsAuthFailed.
  ///
  /// In en, this message translates to:
  /// **'Wrong username or password'**
  String get syncSettingsAuthFailed;

  /// No description provided for @syncSettingsNetworkError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach that address'**
  String get syncSettingsNetworkError;

  /// No description provided for @syncSettingsNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'Fill in the address, username and password first'**
  String get syncSettingsNotConfigured;

  /// No description provided for @syncSettingsTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Your settings are too big to sync'**
  String get syncSettingsTooLarge;

  /// No description provided for @syncSettingsUploaded.
  ///
  /// In en, this message translates to:
  /// **'Settings uploaded'**
  String get syncSettingsUploaded;

  /// No description provided for @syncSettingsApplied.
  ///
  /// In en, this message translates to:
  /// **'Settings updated from your other device'**
  String get syncSettingsApplied;

  /// No description provided for @syncSettingsAppliedCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{1 setting updated from your other device} other{{count} settings updated from your other device}}'**
  String syncSettingsAppliedCount(int count);

  /// No description provided for @syncSettingsUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Already up to date'**
  String get syncSettingsUpToDate;

  /// No description provided for @syncSettingsLastSynced.
  ///
  /// In en, this message translates to:
  /// **'Last synced {when}'**
  String syncSettingsLastSynced(String when);

  /// No description provided for @syncSettingsNever.
  ///
  /// In en, this message translates to:
  /// **'Not synced yet'**
  String get syncSettingsNever;

  /// No description provided for @navHoldPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Holding {tab} will...'**
  String navHoldPickTitle(String tab);

  /// No description provided for @navHoldPickBody.
  ///
  /// In en, this message translates to:
  /// **'Choose what a long press on this tab does. You can change it later in Settings.'**
  String get navHoldPickBody;

  /// No description provided for @navHoldSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Tab hold shortcuts'**
  String get navHoldSettingTitle;

  /// No description provided for @navHoldSettingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What holding each tab does'**
  String get navHoldSettingSubtitle;

  /// No description provided for @navHoldAskNextTime.
  ///
  /// In en, this message translates to:
  /// **'Ask next time'**
  String get navHoldAskNextTime;

  /// No description provided for @navHoldNothing.
  ///
  /// In en, this message translates to:
  /// **'Nothing'**
  String get navHoldNothing;

  /// No description provided for @navHoldPlayPause.
  ///
  /// In en, this message translates to:
  /// **'Play / pause'**
  String get navHoldPlayPause;

  /// No description provided for @navHoldOfflineMode.
  ///
  /// In en, this message translates to:
  /// **'Offline mode'**
  String get navHoldOfflineMode;

  /// No description provided for @navHoldOfflineOn.
  ///
  /// In en, this message translates to:
  /// **'Offline mode on'**
  String get navHoldOfflineOn;

  /// No description provided for @navHoldOfflineOff.
  ///
  /// In en, this message translates to:
  /// **'Offline mode off'**
  String get navHoldOfflineOff;

  /// No description provided for @navHoldMenu.
  ///
  /// In en, this message translates to:
  /// **'Always show menu'**
  String get navHoldMenu;

  /// No description provided for @navHoldStop.
  ///
  /// In en, this message translates to:
  /// **'Stop playback'**
  String get navHoldStop;

  /// No description provided for @navHoldRmabSearch.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook search'**
  String get navHoldRmabSearch;

  /// No description provided for @navHoldRmabRequests.
  ///
  /// In en, this message translates to:
  /// **'My book requests'**
  String get navHoldRmabRequests;

  /// No description provided for @navHoldRmabWeb.
  ///
  /// In en, this message translates to:
  /// **'ReadMeABook site'**
  String get navHoldRmabWeb;

  /// No description provided for @navHoldAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get navHoldAdd;

  /// No description provided for @navHoldMoveLeft.
  ///
  /// In en, this message translates to:
  /// **'Move left'**
  String get navHoldMoveLeft;

  /// No description provided for @navHoldMoveRight.
  ///
  /// In en, this message translates to:
  /// **'Move right'**
  String get navHoldMoveRight;

  /// No description provided for @navHoldRemoveFromMenu.
  ///
  /// In en, this message translates to:
  /// **'Remove from menu'**
  String get navHoldRemoveFromMenu;

  /// No description provided for @navHoldEditHint.
  ///
  /// In en, this message translates to:
  /// **'Hold an item to move or remove it'**
  String get navHoldEditHint;

  /// No description provided for @navHoldResetMenu.
  ///
  /// In en, this message translates to:
  /// **'Reset the hold menu items'**
  String get navHoldResetMenu;

  /// No description provided for @navHoldMenuReset.
  ///
  /// In en, this message translates to:
  /// **'Menu items reset'**
  String get navHoldMenuReset;

  /// No description provided for @bookStatsAction.
  ///
  /// In en, this message translates to:
  /// **'Listening stats'**
  String get bookStatsAction;

  /// No description provided for @bookStatsYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get bookStatsYou;

  /// No description provided for @bookStatsEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get bookStatsEveryone;

  /// No description provided for @bookStatsListened.
  ///
  /// In en, this message translates to:
  /// **'Time listened'**
  String get bookStatsListened;

  /// No description provided for @bookStatsSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get bookStatsSessions;

  /// No description provided for @bookStatsFirst.
  ///
  /// In en, this message translates to:
  /// **'First listened'**
  String get bookStatsFirst;

  /// No description provided for @bookStatsLast.
  ///
  /// In en, this message translates to:
  /// **'Last listened'**
  String get bookStatsLast;

  /// No description provided for @bookStatsListeners.
  ///
  /// In en, this message translates to:
  /// **'People who started it'**
  String get bookStatsListeners;

  /// No description provided for @bookStatsFinishedCount.
  ///
  /// In en, this message translates to:
  /// **'People who finished it'**
  String get bookStatsFinishedCount;

  /// No description provided for @bookStatsTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Time listened by everyone'**
  String get bookStatsTotalTime;

  /// No description provided for @bookStatsNobody.
  ///
  /// In en, this message translates to:
  /// **'Nobody has started this yet'**
  String get bookStatsNobody;

  /// No description provided for @bookStatsScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning through sessions, this could take a while...'**
  String get bookStatsScanning;

  /// No description provided for @bookStatsScanningCount.
  ///
  /// In en, this message translates to:
  /// **'Scanning through sessions, {done} of {total} people...'**
  String bookStatsScanningCount(int done, int total);

  /// No description provided for @bookStatsLastChecked.
  ///
  /// In en, this message translates to:
  /// **'Checked {when}'**
  String bookStatsLastChecked(String when);

  /// No description provided for @activityYourReading.
  ///
  /// In en, this message translates to:
  /// **'Your reading'**
  String get activityYourReading;

  /// No description provided for @activityYourListening.
  ///
  /// In en, this message translates to:
  /// **'Your listening'**
  String get activityYourListening;

  /// No description provided for @activityLastRead.
  ///
  /// In en, this message translates to:
  /// **'Last read {when}'**
  String activityLastRead(String when);

  /// No description provided for @activityLastListened.
  ///
  /// In en, this message translates to:
  /// **'Last listened {when}'**
  String activityLastListened(String when);

  /// No description provided for @activityNotStarted.
  ///
  /// In en, this message translates to:
  /// **'Not started'**
  String get activityNotStarted;

  /// No description provided for @activityNoReading.
  ///
  /// In en, this message translates to:
  /// **'No reading sessions yet'**
  String get activityNoReading;

  /// No description provided for @activityTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get activityTime;

  /// No description provided for @activityAverage.
  ///
  /// In en, this message translates to:
  /// **'Avg'**
  String get activityAverage;

  /// No description provided for @activityProgress.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get activityProgress;

  /// No description provided for @activityReached.
  ///
  /// In en, this message translates to:
  /// **'{percent} reached'**
  String activityReached(String percent);

  /// No description provided for @readingLogTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading log'**
  String get readingLogTitle;

  /// No description provided for @readingLogTotalTime.
  ///
  /// In en, this message translates to:
  /// **'Total time'**
  String get readingLogTotalTime;

  /// No description provided for @readingLogAverageSession.
  ///
  /// In en, this message translates to:
  /// **'Average session'**
  String get readingLogAverageSession;

  /// No description provided for @readingLogActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Active days'**
  String get readingLogActiveDays;

  /// No description provided for @readingLogActiveDaysOf.
  ///
  /// In en, this message translates to:
  /// **'{active} of {total}'**
  String readingLogActiveDaysOf(int active, int total);

  /// No description provided for @readingLogPace.
  ///
  /// In en, this message translates to:
  /// **'Pace'**
  String get readingLogPace;

  /// No description provided for @readingLogPacePerHour.
  ///
  /// In en, this message translates to:
  /// **'{percent}%/h'**
  String readingLogPacePerHour(String percent);

  /// No description provided for @readingLogLastRead.
  ///
  /// In en, this message translates to:
  /// **'Last read'**
  String get readingLogLastRead;

  /// No description provided for @readingLogStarted.
  ///
  /// In en, this message translates to:
  /// **'Started'**
  String get readingLogStarted;

  /// No description provided for @readingLogFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get readingLogFinished;

  /// No description provided for @readingLogNotSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get readingLogNotSet;

  /// No description provided for @readingLogLeftMinutes.
  ///
  /// In en, this message translates to:
  /// **'About {m}m to finish'**
  String readingLogLeftMinutes(int m);

  /// No description provided for @readingLogLeftHours.
  ///
  /// In en, this message translates to:
  /// **'About {h}h to finish'**
  String readingLogLeftHours(int h);

  /// No description provided for @readingLogLeftHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'About {h}h {m}m to finish'**
  String readingLogLeftHoursMinutes(int h, int m);

  /// No description provided for @readingLogLeftMax.
  ///
  /// In en, this message translates to:
  /// **'Over 99h to finish'**
  String get readingLogLeftMax;

  /// No description provided for @readingLogUpOnLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Up {percent}% on the week before'**
  String readingLogUpOnLastWeek(int percent);

  /// No description provided for @readingLogDownOnLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Down {percent}% on the week before'**
  String readingLogDownOnLastWeek(int percent);

  /// No description provided for @readingLogNewThisWeek.
  ///
  /// In en, this message translates to:
  /// **'New this week'**
  String get readingLogNewThisWeek;

  /// No description provided for @readingLogSameAsLastWeek.
  ///
  /// In en, this message translates to:
  /// **'Same as the week before'**
  String get readingLogSameAsLastWeek;

  /// No description provided for @readingLogQuietTwoWeeks.
  ///
  /// In en, this message translates to:
  /// **'Nothing in the last two weeks'**
  String get readingLogQuietTwoWeeks;

  /// No description provided for @readingLogWhereYouRead.
  ///
  /// In en, this message translates to:
  /// **'Where you read it'**
  String get readingLogWhereYouRead;

  /// No description provided for @readingLogSourceIos.
  ///
  /// In en, this message translates to:
  /// **'iOS app'**
  String get readingLogSourceIos;

  /// No description provided for @readingLogSourceAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android app'**
  String get readingLogSourceAndroid;

  /// No description provided for @readingLogChartTitle.
  ///
  /// In en, this message translates to:
  /// **'Progress over time'**
  String get readingLogChartTitle;

  /// No description provided for @readingLogChartPosition.
  ///
  /// In en, this message translates to:
  /// **'Position reached'**
  String get readingLogChartPosition;

  /// No description provided for @readingLogChartMinutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get readingLogChartMinutes;

  /// No description provided for @readingLogRecords.
  ///
  /// In en, this message translates to:
  /// **'Records'**
  String get readingLogRecords;

  /// No description provided for @readingLogLongestSession.
  ///
  /// In en, this message translates to:
  /// **'Longest session'**
  String get readingLogLongestSession;

  /// No description provided for @readingLogBestDay.
  ///
  /// In en, this message translates to:
  /// **'Best day'**
  String get readingLogBestDay;

  /// No description provided for @readingLogLongestStreak.
  ///
  /// In en, this message translates to:
  /// **'Longest streak'**
  String get readingLogLongestStreak;

  /// No description provided for @readingLogStreakDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String readingLogStreakDays(int count);

  /// No description provided for @readingLogJumpedBack.
  ///
  /// In en, this message translates to:
  /// **'Jumped back'**
  String get readingLogJumpedBack;

  /// No description provided for @readingLogJumpedBackTimes.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 time} other{{count} times}}'**
  String readingLogJumpedBackTimes(int count);

  /// No description provided for @readingLogFirstOpened.
  ///
  /// In en, this message translates to:
  /// **'First opened'**
  String get readingLogFirstOpened;

  /// No description provided for @readingLogAttempts.
  ///
  /// In en, this message translates to:
  /// **'Attempts'**
  String get readingLogAttempts;

  /// No description provided for @readingLogAttempt.
  ///
  /// In en, this message translates to:
  /// **'Attempt {index}'**
  String readingLogAttempt(int index);

  /// No description provided for @readingLogAttemptBegan.
  ///
  /// In en, this message translates to:
  /// **'Attempt {index} began'**
  String readingLogAttemptBegan(int index);

  /// No description provided for @readingLogOutcomeCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get readingLogOutcomeCompleted;

  /// No description provided for @readingLogOutcomeSkimmed.
  ///
  /// In en, this message translates to:
  /// **'Skimmed'**
  String get readingLogOutcomeSkimmed;

  /// No description provided for @readingLogOutcomeAbandoned.
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get readingLogOutcomeAbandoned;

  /// No description provided for @readingLogOutcomeInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get readingLogOutcomeInProgress;

  /// No description provided for @readingLogSpanRange.
  ///
  /// In en, this message translates to:
  /// **'{from} to {to}'**
  String readingLogSpanRange(String from, String to);

  /// No description provided for @readingLogSpanSince.
  ///
  /// In en, this message translates to:
  /// **'Since {from}'**
  String readingLogSpanSince(String from);

  /// No description provided for @readingLogSpanEnded.
  ///
  /// In en, this message translates to:
  /// **'Ended {to}'**
  String readingLogSpanEnded(String to);

  /// No description provided for @readingLogSpanUnknown.
  ///
  /// In en, this message translates to:
  /// **'No dates recorded'**
  String get readingLogSpanUnknown;

  /// No description provided for @readingLogSessionCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 session} other{{count} sessions}}'**
  String readingLogSessionCount(int count);

  /// No description provided for @readingLogShowing.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total}'**
  String readingLogShowing(int shown, int total);

  /// No description provided for @readingLogGapDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day without reading} other{{count} days without reading}}'**
  String readingLogGapDays(int count);

  /// No description provided for @readingLogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No sessions recorded yet'**
  String get readingLogEmpty;

  /// No description provided for @readingLogEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Sessions show up here as you read or listen, from any app or device that syncs with BookOrbit.'**
  String get readingLogEmptyHint;

  /// No description provided for @readingLogNoMatches.
  ///
  /// In en, this message translates to:
  /// **'No sessions in this range'**
  String get readingLogNoMatches;

  /// No description provided for @readingLogAllTime.
  ///
  /// In en, this message translates to:
  /// **'All time'**
  String get readingLogAllTime;

  /// No description provided for @readingLogLast30.
  ///
  /// In en, this message translates to:
  /// **'Last 30 days'**
  String get readingLogLast30;

  /// No description provided for @readingLogLast90.
  ///
  /// In en, this message translates to:
  /// **'Last 90 days'**
  String get readingLogLast90;

  /// No description provided for @readingLogThisYear.
  ///
  /// In en, this message translates to:
  /// **'This year'**
  String get readingLogThisYear;

  /// No description provided for @readingLogAllFormats.
  ///
  /// In en, this message translates to:
  /// **'All formats'**
  String get readingLogAllFormats;

  /// No description provided for @readingLogSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get readingLogSortBy;

  /// No description provided for @readingLogSortDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get readingLogSortDay;

  /// No description provided for @readingLogSortLength.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get readingLogSortLength;

  /// No description provided for @readingLogSortChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get readingLogSortChange;

  /// No description provided for @readingLogSortReached.
  ///
  /// In en, this message translates to:
  /// **'Reached'**
  String get readingLogSortReached;

  /// No description provided for @readingLogNewestFirst.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get readingLogNewestFirst;

  /// No description provided for @readingLogOldestFirst.
  ///
  /// In en, this message translates to:
  /// **'Oldest first'**
  String get readingLogOldestFirst;

  /// No description provided for @readingLogMostFirst.
  ///
  /// In en, this message translates to:
  /// **'Most first'**
  String get readingLogMostFirst;

  /// No description provided for @readingLogLeastFirst.
  ///
  /// In en, this message translates to:
  /// **'Least first'**
  String get readingLogLeastFirst;

  /// No description provided for @readingLogDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this session?'**
  String get readingLogDeleteTitle;

  /// No description provided for @readingLogDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'It comes off the book\'s reading log and your stats on BookOrbit.'**
  String get readingLogDeleteBody;

  /// No description provided for @readingLogDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t delete the session'**
  String get readingLogDeleteFailed;

  /// No description provided for @readingLogMergeAttempt.
  ///
  /// In en, this message translates to:
  /// **'Merge with the attempt before'**
  String get readingLogMergeAttempt;

  /// No description provided for @readingLogMergeTitle.
  ///
  /// In en, this message translates to:
  /// **'Merge attempt {later} with attempt {earlier}?'**
  String readingLogMergeTitle(int later, int earlier);

  /// No description provided for @readingLogMergeBody.
  ///
  /// In en, this message translates to:
  /// **'They become one attempt with the sessions of both. It starts when attempt {earlier} did and ends the way attempt {later} did. This can\'t be undone.'**
  String readingLogMergeBody(int later, int earlier);

  /// No description provided for @readingLogMerge.
  ///
  /// In en, this message translates to:
  /// **'Merge'**
  String get readingLogMerge;

  /// No description provided for @readingLogMergeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t merge the attempts. Check the list and try again.'**
  String get readingLogMergeFailed;

  /// No description provided for @readingLogLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the reading log'**
  String get readingLogLoadFailed;

  /// No description provided for @navHoldServerScan.
  ///
  /// In en, this message translates to:
  /// **'Server scan'**
  String get navHoldServerScan;

  /// No description provided for @navHoldScanAll.
  ///
  /// In en, this message translates to:
  /// **'Scan all libraries'**
  String get navHoldScanAll;

  /// No description provided for @navHoldScanLibrary.
  ///
  /// In en, this message translates to:
  /// **'Scan {name}'**
  String navHoldScanLibrary(String name);

  /// No description provided for @navHoldScanStarted.
  ///
  /// In en, this message translates to:
  /// **'Scan started'**
  String get navHoldScanStarted;

  /// No description provided for @navHoldScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not start the scan'**
  String get navHoldScanFailed;

  /// No description provided for @navHoldAdminLogs.
  ///
  /// In en, this message translates to:
  /// **'Server logs'**
  String get navHoldAdminLogs;

  /// No description provided for @navHoldAdminPage.
  ///
  /// In en, this message translates to:
  /// **'Admin: {page}'**
  String navHoldAdminPage(String page);

  /// No description provided for @navHoldNothingPlaying.
  ///
  /// In en, this message translates to:
  /// **'Nothing to play yet'**
  String get navHoldNothingPlaying;

  /// No description provided for @navHoldReadBook.
  ///
  /// In en, this message translates to:
  /// **'Read current book'**
  String get navHoldReadBook;

  /// No description provided for @navHoldBookDetails.
  ///
  /// In en, this message translates to:
  /// **'Current book details'**
  String get navHoldBookDetails;

  /// No description provided for @syncSourceTitle.
  ///
  /// In en, this message translates to:
  /// **'Which copy should sync keep?'**
  String get syncSourceTitle;

  /// No description provided for @syncSourceBody.
  ///
  /// In en, this message translates to:
  /// **'This backup turned settings sync on. Use the server\'s last sync, or make this backup the source of truth? Choosing the backup replaces the copy on the server for all your synced devices.'**
  String get syncSourceBody;

  /// No description provided for @syncSourceUseServer.
  ///
  /// In en, this message translates to:
  /// **'Server\'s last sync'**
  String get syncSourceUseServer;

  /// No description provided for @syncSourceUseBackup.
  ///
  /// In en, this message translates to:
  /// **'This backup'**
  String get syncSourceUseBackup;

  /// No description provided for @syncSettingsWhatTravels.
  ///
  /// In en, this message translates to:
  /// **'Your preferences, per-book speeds, home layout, Absorbing order, notes and ebook highlights travel. Logins, download folders, auto-download switches, reader looks and anything not yet sent to your server stay on this device.'**
  String get syncSettingsWhatTravels;

  /// No description provided for @syncSettingsDownloadWarnTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace this device\'s settings?'**
  String get syncSettingsDownloadWarnTitle;

  /// No description provided for @syncSettingsDownloadWarnBody.
  ///
  /// In en, this message translates to:
  /// **'The synced copy will overwrite the settings on this device.'**
  String get syncSettingsDownloadWarnBody;

  /// No description provided for @syncSettingsDownloadWarnConfirm.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get syncSettingsDownloadWarnConfirm;

  /// No description provided for @syncFirstTitle.
  ///
  /// In en, this message translates to:
  /// **'Your server already has settings'**
  String get syncFirstTitle;

  /// No description provided for @syncFirstBody.
  ///
  /// In en, this message translates to:
  /// **'Another device has synced settings for this account. Download them to this device, or replace them with the settings on this device? Replacing changes them on every synced device.'**
  String get syncFirstBody;

  /// No description provided for @syncFirstDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get syncFirstDownload;

  /// No description provided for @syncFirstUseDevice.
  ///
  /// In en, this message translates to:
  /// **'Use this device'**
  String get syncFirstUseDevice;

  /// No description provided for @syncHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Earlier settings'**
  String get syncHistoryTitle;

  /// No description provided for @syncHistoryBody.
  ///
  /// In en, this message translates to:
  /// **'This device keeps its settings from before a sync changed them, so you can go back. Lists, notes and highlights are not included.'**
  String get syncHistoryBody;

  /// No description provided for @syncHistoryKeep.
  ///
  /// In en, this message translates to:
  /// **'Copies to keep'**
  String get syncHistoryKeep;

  /// No description provided for @syncHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing kept yet'**
  String get syncHistoryEmpty;

  /// No description provided for @syncHistoryBeforeSync.
  ///
  /// In en, this message translates to:
  /// **'Before a sync'**
  String get syncHistoryBeforeSync;

  /// No description provided for @syncHistoryBeforeDownload.
  ///
  /// In en, this message translates to:
  /// **'Before a download'**
  String get syncHistoryBeforeDownload;

  /// No description provided for @syncHistoryBeforeGoBack.
  ///
  /// In en, this message translates to:
  /// **'Before going back'**
  String get syncHistoryBeforeGoBack;

  /// No description provided for @syncHistoryGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go back'**
  String get syncHistoryGoBack;

  /// No description provided for @syncHistoryGoBackTitle.
  ///
  /// In en, this message translates to:
  /// **'Go back to these settings?'**
  String get syncHistoryGoBackTitle;

  /// No description provided for @syncHistoryGoBackBody.
  ///
  /// In en, this message translates to:
  /// **'This device goes back to its settings from {when}. Your other devices get them on their next sync.'**
  String syncHistoryGoBackBody(String when);

  /// No description provided for @syncHistoryRestored.
  ///
  /// In en, this message translates to:
  /// **'Settings restored'**
  String get syncHistoryRestored;

  /// No description provided for @readerCopied.
  ///
  /// In en, this message translates to:
  /// **'Copied to clipboard'**
  String get readerCopied;

  /// No description provided for @dictionaryNotFound.
  ///
  /// In en, this message translates to:
  /// **'No definition found for this word.'**
  String get dictionaryNotFound;

  /// No description provided for @dictionaryError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the dictionary. Check your connection.'**
  String get dictionaryError;

  /// No description provided for @dictionaryRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get dictionaryRetry;

  /// No description provided for @dictionarySearchWeb.
  ///
  /// In en, this message translates to:
  /// **'Search the web'**
  String get dictionarySearchWeb;

  /// No description provided for @readerTooltipCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get readerTooltipCopy;

  /// No description provided for @readerTooltipSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get readerTooltipSearch;

  /// No description provided for @readerTooltipDefine.
  ///
  /// In en, this message translates to:
  /// **'Define'**
  String get readerTooltipDefine;

  /// No description provided for @readerTooltipTranslate.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get readerTooltipTranslate;

  /// No description provided for @readerSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search this book…'**
  String get readerSearchHint;

  /// No description provided for @readerSearchMatches.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} match for \"{query}\"} other{{count} matches for \"{query}\"}}'**
  String readerSearchMatches(int count, String query);

  /// No description provided for @readerSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'Type a word or phrase and tap search.'**
  String get readerSearchEmpty;

  /// No description provided for @readerSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matches for \"{query}\".'**
  String readerSearchNoResults(String query);

  /// No description provided for @transcriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get transcriptionTitle;

  /// No description provided for @transcriptionAdvancedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'For transcribing bookmarks and finding your spot between audiobook and ebook'**
  String get transcriptionAdvancedSubtitle;

  /// No description provided for @transcriptionEnable.
  ///
  /// In en, this message translates to:
  /// **'Enable transcription'**
  String get transcriptionEnable;

  /// No description provided for @transcriptionEnableSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds Transcribe to bookmarks, Find position in ebook to the player, and Find in audiobook to the reader'**
  String get transcriptionEnableSubtitle;

  /// No description provided for @transcriptionDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Runs entirely on your device, nothing is sent anywhere. It uses extra battery and processing while it works, and only downloaded books can be transcribed.'**
  String get transcriptionDisclaimer;

  /// No description provided for @transcriptionNeedModelHint.
  ///
  /// In en, this message translates to:
  /// **'Download a model below to start transcribing.'**
  String get transcriptionNeedModelHint;

  /// No description provided for @transcriptionModelSection.
  ///
  /// In en, this message translates to:
  /// **'Models'**
  String get transcriptionModelSection;

  /// No description provided for @transcriptionModelTiny.
  ///
  /// In en, this message translates to:
  /// **'Tiny'**
  String get transcriptionModelTiny;

  /// No description provided for @transcriptionModelTinyDesc.
  ///
  /// In en, this message translates to:
  /// **'Quickest, less accurate. About 31 MB.'**
  String get transcriptionModelTinyDesc;

  /// No description provided for @transcriptionModelBase.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get transcriptionModelBase;

  /// No description provided for @transcriptionModelBaseDesc.
  ///
  /// In en, this message translates to:
  /// **'A good middle ground. About 57 MB.'**
  String get transcriptionModelBaseDesc;

  /// No description provided for @transcriptionModelSmall.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get transcriptionModelSmall;

  /// No description provided for @transcriptionModelSmallDesc.
  ///
  /// In en, this message translates to:
  /// **'Slower but most accurate - best on a high-end phone. About 182 MB.'**
  String get transcriptionModelSmallDesc;

  /// No description provided for @transcriptionAutoHint.
  ///
  /// In en, this message translates to:
  /// **'With more than one downloaded, each job picks between them. Books with an ebook get the quickest one, since the exact words come from the ebook anyway. Books without one get the most accurate - except read along, which stays below Small so it can keep up with the narration.'**
  String get transcriptionAutoHint;

  /// No description provided for @transcriptionDownload.
  ///
  /// In en, this message translates to:
  /// **'Download'**
  String get transcriptionDownload;

  /// No description provided for @transcriptionDownloadFailed.
  ///
  /// In en, this message translates to:
  /// **'Download failed. Check your connection and try again.'**
  String get transcriptionDownloadFailed;

  /// No description provided for @transcribe.
  ///
  /// In en, this message translates to:
  /// **'Transcribe'**
  String get transcribe;

  /// No description provided for @transcribing.
  ///
  /// In en, this message translates to:
  /// **'Transcribing...'**
  String get transcribing;

  /// No description provided for @transcriptionResultTitle.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get transcriptionResultTitle;

  /// No description provided for @transcriptionSaveToNote.
  ///
  /// In en, this message translates to:
  /// **'Save to note'**
  String get transcriptionSaveToNote;

  /// No description provided for @transcriptionSavedToNote.
  ///
  /// In en, this message translates to:
  /// **'Saved to bookmark note'**
  String get transcriptionSavedToNote;

  /// No description provided for @transcriptionDisabledHint.
  ///
  /// In en, this message translates to:
  /// **'Turn on bookmark transcription in Settings, under Advanced.'**
  String get transcriptionDisabledHint;

  /// No description provided for @transcriptionNoModelDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Download a transcription model in Settings first.'**
  String get transcriptionNoModelDownloaded;

  /// No description provided for @transcriptionNotDownloadedBook.
  ///
  /// In en, this message translates to:
  /// **'Download this book or connect to your server to transcribe it.'**
  String get transcriptionNotDownloadedBook;

  /// No description provided for @transcriptionNoMetadataMsg.
  ///
  /// In en, this message translates to:
  /// **'Can\'t locate this spot in the download. Try re-downloading the book.'**
  String get transcriptionNoMetadataMsg;

  /// No description provided for @transcriptionBusyMsg.
  ///
  /// In en, this message translates to:
  /// **'Already transcribing something. Give it a moment.'**
  String get transcriptionBusyMsg;

  /// No description provided for @transcriptionEmptyMsg.
  ///
  /// In en, this message translates to:
  /// **'No speech was found at this spot.'**
  String get transcriptionEmptyMsg;

  /// No description provided for @transcriptionFailedMsg.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t transcribe this spot. Please try again.'**
  String get transcriptionFailedMsg;

  /// No description provided for @transcriptionPlaySnippet.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get transcriptionPlaySnippet;

  /// No description provided for @transcriptionPauseSnippet.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get transcriptionPauseSnippet;

  /// No description provided for @transcriptionIntroBody.
  ///
  /// In en, this message translates to:
  /// **'This listens to the chosen amount of audio, starting just before the bookmark, and turns it into text on your device. Longer clips take longer, and transcription isn\'t 100% accurate. The text is saved into the bookmark\'s note when it\'s done, ready to fix up or share.'**
  String get transcriptionIntroBody;

  /// No description provided for @transcriptionUseEbookText.
  ///
  /// In en, this message translates to:
  /// **'Use the ebook\'s exact text when it can be matched'**
  String get transcriptionUseEbookText;

  /// No description provided for @lyricsMode.
  ///
  /// In en, this message translates to:
  /// **'Live transcript'**
  String get lyricsMode;

  /// No description provided for @lyricsListeningAhead.
  ///
  /// In en, this message translates to:
  /// **'Listening ahead...'**
  String get lyricsListeningAhead;

  /// No description provided for @lyricsFindingWords.
  ///
  /// In en, this message translates to:
  /// **'Opening the book...'**
  String get lyricsFindingWords;

  /// No description provided for @lyricsAudioUnreadable.
  ///
  /// In en, this message translates to:
  /// **'Live transcript stopped. Couldn\'t load this book\'s audio.'**
  String get lyricsAudioUnreadable;

  /// No description provided for @lyricsNoWords.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the words for this book'**
  String get lyricsNoWords;

  /// No description provided for @cardShowCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get cardShowCover;

  /// No description provided for @lyricsDisplaySection.
  ///
  /// In en, this message translates to:
  /// **'Live transcript'**
  String get lyricsDisplaySection;

  /// No description provided for @lyricsFontSize.
  ///
  /// In en, this message translates to:
  /// **'Line size'**
  String get lyricsFontSize;

  /// No description provided for @readAlongSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What it needs, and how the words look'**
  String get readAlongSettingsSubtitle;

  /// No description provided for @readAlongNeedsOne.
  ///
  /// In en, this message translates to:
  /// **'Read along needs one of these'**
  String get readAlongNeedsOne;

  /// No description provided for @readAlongNeedsThis.
  ///
  /// In en, this message translates to:
  /// **'Read along needs this'**
  String get readAlongNeedsThis;

  /// No description provided for @readAlongNeedsEpub.
  ///
  /// In en, this message translates to:
  /// **'A read aloud EPUB'**
  String get readAlongNeedsEpub;

  /// No description provided for @readAlongNeedsEpubHint.
  ///
  /// In en, this message translates to:
  /// **'The narration and its timing are already in the book, so there is nothing to set up.'**
  String get readAlongNeedsEpubHint;

  /// No description provided for @readAlongNeedsWhisper.
  ///
  /// In en, this message translates to:
  /// **'Transcription'**
  String get readAlongNeedsWhisper;

  /// No description provided for @readAlongNeedsWhisperHint.
  ///
  /// In en, this message translates to:
  /// **'For other audiobooks, Whisper listens along and writes out the words on this device.'**
  String get readAlongNeedsWhisperHint;

  /// No description provided for @readAlongWhisperReady.
  ///
  /// In en, this message translates to:
  /// **'Ready'**
  String get readAlongWhisperReady;

  /// No description provided for @readAlongWhisperSetUp.
  ///
  /// In en, this message translates to:
  /// **'Set up'**
  String get readAlongWhisperSetUp;

  /// No description provided for @readAlongOpens.
  ///
  /// In en, this message translates to:
  /// **'Read along opens'**
  String get readAlongOpens;

  /// No description provided for @readAlongOpensHint.
  ///
  /// In en, this message translates to:
  /// **'The card shows the words in place of the cover while you listen. The reader opens the whole ebook.'**
  String get readAlongOpensHint;

  /// No description provided for @readAlongOpensCard.
  ///
  /// In en, this message translates to:
  /// **'On the card'**
  String get readAlongOpensCard;

  /// No description provided for @readAlongOpensReader.
  ///
  /// In en, this message translates to:
  /// **'In the reader'**
  String get readAlongOpensReader;

  /// No description provided for @lyricsBatteryInfo.
  ///
  /// In en, this message translates to:
  /// **'Transcribing while you listen uses extra battery and processing. On phones with slower processors, lines can take longer to appear.'**
  String get lyricsBatteryInfo;

  /// No description provided for @lyricsClearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear transcript cache'**
  String get lyricsClearCache;

  /// No description provided for @lyricsClearCacheHint.
  ///
  /// In en, this message translates to:
  /// **'{size} of saved transcript lines. Cleared books and episodes are transcribed again as you listen.'**
  String lyricsClearCacheHint(String size);

  /// No description provided for @lyricsClearCacheConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete the saved transcripts for every book and episode? They rebuild automatically as you listen.'**
  String get lyricsClearCacheConfirm;

  /// No description provided for @lyricsCacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Transcript cache cleared'**
  String get lyricsCacheCleared;

  /// No description provided for @lyricsIntroBody.
  ///
  /// In en, this message translates to:
  /// **'This listens a little ahead of the narration and shows each line as it is spoken, transcribed on your phone - nothing leaves the device. After turning it on, hold off on pressing play for a few seconds while it gets ahead. The transcript appears once its head start is ready, and starting paused gives it the smoothest run. It uses extra battery and processing while it runs.'**
  String get lyricsIntroBody;

  /// No description provided for @lyricsBuildingLead.
  ///
  /// In en, this message translates to:
  /// **'Getting ahead of the narration... {percent}'**
  String lyricsBuildingLead(String percent);

  /// No description provided for @lyricsCantKeepUp.
  ///
  /// In en, this message translates to:
  /// **'Can\'t transcribe as fast as you\'re listening at {speed}'**
  String lyricsCantKeepUp(String speed);

  /// No description provided for @lyricsTurnOn.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get lyricsTurnOn;

  /// No description provided for @readAlong.
  ///
  /// In en, this message translates to:
  /// **'Read along'**
  String get readAlong;

  /// No description provided for @readAlongNeedsPlaying.
  ///
  /// In en, this message translates to:
  /// **'Play this book\'s audiobook first'**
  String get readAlongNeedsPlaying;

  /// No description provided for @narrationListen.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get narrationListen;

  /// No description provided for @narrationPlayFromHere.
  ///
  /// In en, this message translates to:
  /// **'Play from here'**
  String get narrationPlayFromHere;

  /// No description provided for @narrationPreparing.
  ///
  /// In en, this message translates to:
  /// **'Getting the narration ready'**
  String get narrationPreparing;

  /// No description provided for @narrationNone.
  ///
  /// In en, this message translates to:
  /// **'This ebook has no narration to play'**
  String get narrationNone;

  /// No description provided for @narrationDownloadTitle.
  ///
  /// In en, this message translates to:
  /// **'Download to listen'**
  String get narrationDownloadTitle;

  /// No description provided for @narrationDownloadBody.
  ///
  /// In en, this message translates to:
  /// **'This book is an EPUB3 that reads itself aloud. Audiobookshelf can\'t stream its narration, so the audio needs to be downloaded before it plays.'**
  String get narrationDownloadBody;

  /// No description provided for @narrationDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Downloading the narration. Tap Absorb when it finishes.'**
  String get narrationDownloadStarted;

  /// No description provided for @narrationTextBody.
  ///
  /// In en, this message translates to:
  /// **'This book\'s EPUB has its own words for every moment of the audio, so the text is copied straight from the book. Pick how much to add to the bookmark\'s note.'**
  String get narrationTextBody;

  /// No description provided for @narrationTextLoading.
  ///
  /// In en, this message translates to:
  /// **'Getting the words from the book'**
  String get narrationTextLoading;

  /// No description provided for @downloadToAbsorb.
  ///
  /// In en, this message translates to:
  /// **'Download to Absorb'**
  String get downloadToAbsorb;

  /// No description provided for @narrationUpNextTitle.
  ///
  /// In en, this message translates to:
  /// **'Download what\'s up next'**
  String get narrationUpNextTitle;

  /// No description provided for @narrationUpNextBody.
  ///
  /// In en, this message translates to:
  /// **'{title} is next in your queue. It\'s an EPUB3 that reads itself aloud, so it needs to be downloaded before it can play.'**
  String narrationUpNextBody(String title);

  /// No description provided for @narrationQueueStopped.
  ///
  /// In en, this message translates to:
  /// **'Stopped before {title}. Download it to keep going.'**
  String narrationQueueStopped(String title);

  /// No description provided for @transcriptionNeedsDownload.
  ///
  /// In en, this message translates to:
  /// **'This needs the audio on your phone. Download it now?'**
  String get transcriptionNeedsDownload;

  /// No description provided for @transcriptionDownloadStarted.
  ///
  /// In en, this message translates to:
  /// **'Downloading. Turn this on again when it finishes'**
  String get transcriptionDownloadStarted;

  /// No description provided for @readAlongFollow.
  ///
  /// In en, this message translates to:
  /// **'Read along follows'**
  String get readAlongFollow;

  /// No description provided for @syncReadingListening.
  ///
  /// In en, this message translates to:
  /// **'Keep reading and listening in sync'**
  String get syncReadingListening;

  /// No description provided for @syncReadingListeningHint.
  ///
  /// In en, this message translates to:
  /// **'For books with an audiobook and an ebook. When you stop listening, the ebook moves to where you stopped. When you leave the reader, the audiobook moves to your page. Only moves forward.'**
  String get syncReadingListeningHint;

  /// No description provided for @syncEbookMoved.
  ///
  /// In en, this message translates to:
  /// **'Ebook moved to where you stopped listening'**
  String get syncEbookMoved;

  /// No description provided for @syncAudioMoved.
  ///
  /// In en, this message translates to:
  /// **'Audiobook moved to where you stopped reading'**
  String get syncAudioMoved;

  /// No description provided for @syncAudioOffer.
  ///
  /// In en, this message translates to:
  /// **'Tap to jump to where you stopped reading'**
  String get syncAudioOffer;

  /// No description provided for @syncFindingAudio.
  ///
  /// In en, this message translates to:
  /// **'Finding your page in the audiobook'**
  String get syncFindingAudio;

  /// No description provided for @syncFindingEbook.
  ///
  /// In en, this message translates to:
  /// **'Finding your spot in the ebook'**
  String get syncFindingEbook;

  /// No description provided for @syncFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sync your place'**
  String get syncFailed;

  /// No description provided for @syncAlreadyTogether.
  ///
  /// In en, this message translates to:
  /// **'Already in sync'**
  String get syncAlreadyTogether;

  /// No description provided for @syncPosition.
  ///
  /// In en, this message translates to:
  /// **'Sync position'**
  String get syncPosition;

  /// No description provided for @readAlongFollowHint.
  ///
  /// In en, this message translates to:
  /// **'Most read aloud EPUBs only have timing for whole sentences. With transcription, word timing is worked out and can drift slightly.'**
  String get readAlongFollowHint;

  /// No description provided for @readAlongFollowWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get readAlongFollowWord;

  /// No description provided for @readAlongFollowSentence.
  ///
  /// In en, this message translates to:
  /// **'Sentence'**
  String get readAlongFollowSentence;

  /// No description provided for @readAlongStyle.
  ///
  /// In en, this message translates to:
  /// **'Highlight style'**
  String get readAlongStyle;

  /// No description provided for @readAlongStyleHint.
  ///
  /// In en, this message translates to:
  /// **'Classic colors the words as they are read. Disappearing Ink writes them onto the page as they are read and fades them out behind. Only used in the reader.'**
  String get readAlongStyleHint;

  /// No description provided for @readAlongStyleClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get readAlongStyleClassic;

  /// No description provided for @readAlongStyleInk.
  ///
  /// In en, this message translates to:
  /// **'Disappearing Ink'**
  String get readAlongStyleInk;

  /// No description provided for @readAlongAsReading.
  ///
  /// In en, this message translates to:
  /// **'Count read along as reading time'**
  String get readAlongAsReading;

  /// No description provided for @readAlongAsReadingHint.
  ///
  /// In en, this message translates to:
  /// **'When this is off, it counts as listening time in your stats.'**
  String get readAlongAsReadingHint;

  /// No description provided for @readAlongColor.
  ///
  /// In en, this message translates to:
  /// **'Read along color'**
  String get readAlongColor;

  /// Read along pill after 45s of narration that matches nothing on the page
  ///
  /// In en, this message translates to:
  /// **'Can\'t find the narration on the page'**
  String get readAlongLost;

  /// Ebook reader button that returns the page to the sentence being narrated after the reader moved away during read along
  ///
  /// In en, this message translates to:
  /// **'Back to narration'**
  String get readAlongBackToNarration;

  /// No description provided for @findInEbook.
  ///
  /// In en, this message translates to:
  /// **'Find in ebook'**
  String get findInEbook;

  /// No description provided for @findInEbookSearching.
  ///
  /// In en, this message translates to:
  /// **'Finding this spot in the ebook...'**
  String get findInEbookSearching;

  /// No description provided for @findInEbookNotFound.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find this spot in the ebook.'**
  String get findInEbookNotFound;

  /// No description provided for @findInEbookNeedsEpub.
  ///
  /// In en, this message translates to:
  /// **'Find in ebook needs an EPUB ebook.'**
  String get findInEbookNeedsEpub;

  /// No description provided for @findInEbookNoEbook.
  ///
  /// In en, this message translates to:
  /// **'This book doesn\'t have an ebook.'**
  String get findInEbookNoEbook;

  /// No description provided for @findInAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Find in audiobook'**
  String get findInAudiobook;

  /// No description provided for @findInAudiobookSearching.
  ///
  /// In en, this message translates to:
  /// **'Finding this spot in the audiobook...'**
  String get findInAudiobookSearching;

  /// No description provided for @findInAudiobookStillSearching.
  ///
  /// In en, this message translates to:
  /// **'Still searching the audio for this spot...'**
  String get findInAudiobookStillSearching;

  /// No description provided for @findInAudiobookSearchingLong.
  ///
  /// In en, this message translates to:
  /// **'Long chapter, still searching. This can take a minute or two...'**
  String get findInAudiobookSearchingLong;

  /// No description provided for @findInAudiobookNotFound.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t find this spot in the audiobook.'**
  String get findInAudiobookNotFound;

  /// No description provided for @transcriptionWhisperInfo.
  ///
  /// In en, this message translates to:
  /// **'Transcription is powered by Whisper, an open speech recognition model that listens to the narration and writes out the words - all on this device.'**
  String get transcriptionWhisperInfo;

  /// No description provided for @transcriptionWhisperLearnMore.
  ///
  /// In en, this message translates to:
  /// **'Learn more about Whisper'**
  String get transcriptionWhisperLearnMore;

  /// No description provided for @findInAudiobookIntroBody.
  ///
  /// In en, this message translates to:
  /// **'This listens to the audiobook near where you\'re reading and matches it to this passage, all on your device. It can take up to a minute. If the spot can\'t be matched confidently, nothing moves.'**
  String get findInAudiobookIntroBody;

  /// No description provided for @findInAudiobookAfterLabel.
  ///
  /// In en, this message translates to:
  /// **'When the spot is found'**
  String get findInAudiobookAfterLabel;

  /// No description provided for @findInAudiobookStay.
  ///
  /// In en, this message translates to:
  /// **'Keep reading'**
  String get findInAudiobookStay;

  /// No description provided for @findInAudiobookGoPlayer.
  ///
  /// In en, this message translates to:
  /// **'Open the player'**
  String get findInAudiobookGoPlayer;

  /// No description provided for @findInAudiobookPlaying.
  ///
  /// In en, this message translates to:
  /// **'Playing this passage in the audiobook'**
  String get findInAudiobookPlaying;

  /// No description provided for @catchUpAudioAhead.
  ///
  /// In en, this message translates to:
  /// **'The audiobook is further along. Tap to go there.'**
  String get catchUpAudioAhead;

  /// No description provided for @catchUpPageAhead.
  ///
  /// In en, this message translates to:
  /// **'This page is ahead of the audiobook. Tap to move the audiobook here.'**
  String get catchUpPageAhead;

  /// No description provided for @readerShortcutButton.
  ///
  /// In en, this message translates to:
  /// **'Shortcut button'**
  String get readerShortcutButton;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep screen on'**
  String get keepScreenOn;

  /// No description provided for @keepScreenOnActive.
  ///
  /// In en, this message translates to:
  /// **'Screen stays on'**
  String get keepScreenOnActive;

  /// No description provided for @keepScreenOnUntilClosed.
  ///
  /// In en, this message translates to:
  /// **'Screen stays on until you close the app'**
  String get keepScreenOnUntilClosed;

  /// No description provided for @keepScreenOnOff.
  ///
  /// In en, this message translates to:
  /// **'Screen can turn off again'**
  String get keepScreenOnOff;

  /// No description provided for @keepScreenOnOffUntilRestart.
  ///
  /// In en, this message translates to:
  /// **'Off until the app restarts. The Settings switch stays on'**
  String get keepScreenOnOffUntilRestart;

  /// No description provided for @keepScreenOnPlayer.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on in the player'**
  String get keepScreenOnPlayer;

  /// No description provided for @keepScreenOnPlayerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while the player is open'**
  String get keepScreenOnPlayerSubtitle;

  /// No description provided for @keepScreenOnCarMode.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on in car mode'**
  String get keepScreenOnCarMode;

  /// No description provided for @keepScreenOnCarModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The screen stays on while car mode is open'**
  String get keepScreenOnCarModeSubtitle;

  /// No description provided for @loginServerType.
  ///
  /// In en, this message translates to:
  /// **'Server type'**
  String get loginServerType;

  /// No description provided for @authBookOrbitDefaultPassword.
  ///
  /// In en, this message translates to:
  /// **'This account still has its default password. Change it in BookOrbit, then sign in again.'**
  String get authBookOrbitDefaultPassword;

  /// No description provided for @authBookOrbitPasswordOff.
  ///
  /// In en, this message translates to:
  /// **'Password sign-in is turned off on this server. Sign in with a magic link or single sign-on.'**
  String get authBookOrbitPasswordOff;

  /// No description provided for @authBookOrbitMagicLinkBrowserOnly.
  ///
  /// In en, this message translates to:
  /// **'This server only accepts magic links in a browser. Sign in with your password or an API key instead.'**
  String get authBookOrbitMagicLinkBrowserOnly;

  /// No description provided for @authServerIsBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'This is a BookOrbit server. Choose BookOrbit above the server address.'**
  String get authServerIsBookOrbit;

  /// No description provided for @authServerIsAudiobookshelf.
  ///
  /// In en, this message translates to:
  /// **'This is an Audiobookshelf server. Choose Audiobookshelf above the server address.'**
  String get authServerIsAudiobookshelf;

  /// No description provided for @castNotAvailableBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'Casting is not available with BookOrbit servers'**
  String get castNotAvailableBookOrbit;

  /// No description provided for @loginMagicLink.
  ///
  /// In en, this message translates to:
  /// **'Magic link'**
  String get loginMagicLink;

  /// No description provided for @loginMagicLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in with a BookOrbit magic link, or paste a password link to set your password.'**
  String get loginMagicLinkDescription;

  /// No description provided for @collectionPublicTitle.
  ///
  /// In en, this message translates to:
  /// **'Public'**
  String get collectionPublicTitle;

  /// No description provided for @collectionPublicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everyone on this server can see this collection'**
  String get collectionPublicSubtitle;

  /// No description provided for @loginSignInWithProvider.
  ///
  /// In en, this message translates to:
  /// **'Sign in with {provider}'**
  String loginSignInWithProvider(String provider);

  /// No description provided for @loginSignInWithSso.
  ///
  /// In en, this message translates to:
  /// **'Sign in with SSO'**
  String get loginSignInWithSso;

  /// No description provided for @loginChooseSsoProvider.
  ///
  /// In en, this message translates to:
  /// **'Choose how to sign in'**
  String get loginChooseSsoProvider;

  /// No description provided for @loginRedirectUriBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'Redirect URI: bookorbit://oauth2-callback'**
  String get loginRedirectUriBookOrbit;

  /// No description provided for @readStatusTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading status'**
  String get readStatusTitle;

  /// No description provided for @readStatusHint.
  ///
  /// In en, this message translates to:
  /// **'Listening to or reading the book can change this again.'**
  String get readStatusHint;

  /// No description provided for @readStatusUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get readStatusUnread;

  /// No description provided for @readStatusWantToRead.
  ///
  /// In en, this message translates to:
  /// **'Want to read'**
  String get readStatusWantToRead;

  /// No description provided for @readStatusReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get readStatusReading;

  /// No description provided for @readStatusOnHold.
  ///
  /// In en, this message translates to:
  /// **'On hold'**
  String get readStatusOnHold;

  /// No description provided for @readStatusRereading.
  ///
  /// In en, this message translates to:
  /// **'Rereading'**
  String get readStatusRereading;

  /// No description provided for @readStatusRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get readStatusRead;

  /// No description provided for @readStatusSkimmed.
  ///
  /// In en, this message translates to:
  /// **'Skimmed'**
  String get readStatusSkimmed;

  /// No description provided for @readStatusAbandoned.
  ///
  /// In en, this message translates to:
  /// **'Abandoned'**
  String get readStatusAbandoned;

  /// No description provided for @personalNoteTitle.
  ///
  /// In en, this message translates to:
  /// **'Your note'**
  String get personalNoteTitle;

  /// No description provided for @personalNoteAdd.
  ///
  /// In en, this message translates to:
  /// **'Add a private note'**
  String get personalNoteAdd;

  /// No description provided for @personalNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Only you can see this note.'**
  String get personalNoteHint;

  /// No description provided for @moreLikeThis.
  ///
  /// In en, this message translates to:
  /// **'More like this'**
  String get moreLikeThis;

  /// No description provided for @coverSlotAudiobook.
  ///
  /// In en, this message translates to:
  /// **'Audiobook cover'**
  String get coverSlotAudiobook;

  /// No description provided for @coverSlotBook.
  ///
  /// In en, this message translates to:
  /// **'Book cover'**
  String get coverSlotBook;

  /// No description provided for @cardButtonShape.
  ///
  /// In en, this message translates to:
  /// **'Button shape'**
  String get cardButtonShape;

  /// No description provided for @cardButtonShapeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Wide pills in a grid, round buttons with their names under them, or one bar of icons'**
  String get cardButtonShapeSubtitle;

  /// No description provided for @cardButtonShapePills.
  ///
  /// In en, this message translates to:
  /// **'Pills'**
  String get cardButtonShapePills;

  /// No description provided for @cardButtonShapeRound.
  ///
  /// In en, this message translates to:
  /// **'Round'**
  String get cardButtonShapeRound;

  /// No description provided for @cardButtonShapeBar.
  ///
  /// In en, this message translates to:
  /// **'Bar'**
  String get cardButtonShapeBar;

  /// No description provided for @cardButtonFill.
  ///
  /// In en, this message translates to:
  /// **'Button background'**
  String get cardButtonFill;

  /// No description provided for @cardButtonFillSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How the buttons on the player card are filled'**
  String get cardButtonFillSubtitle;

  /// No description provided for @cardButtonFillClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get cardButtonFillClear;

  /// No description provided for @cardButtonFillSubtle.
  ///
  /// In en, this message translates to:
  /// **'Subtle'**
  String get cardButtonFillSubtle;

  /// No description provided for @cardButtonFillSolid.
  ///
  /// In en, this message translates to:
  /// **'Solid'**
  String get cardButtonFillSolid;

  /// No description provided for @signedOutTapToSignIn.
  ///
  /// In en, this message translates to:
  /// **'Signed out. Tap to sign in again.'**
  String get signedOutTapToSignIn;

  /// No description provided for @authSignedOutKeepListening.
  ///
  /// In en, this message translates to:
  /// **'You\'ve been signed out. Downloads still play. Tap the red cloud to sign in again.'**
  String get authSignedOutKeepListening;

  /// No description provided for @signedOutSyncNote.
  ///
  /// In en, this message translates to:
  /// **'What you listen to while signed out is kept on this phone and syncs when you sign back in as {username} on {server}. Any way of signing in to that account works.'**
  String signedOutSyncNote(String username, String server);

  /// No description provided for @comicReadingDirection.
  ///
  /// In en, this message translates to:
  /// **'Reading direction'**
  String get comicReadingDirection;

  /// No description provided for @comicPageNumber.
  ///
  /// In en, this message translates to:
  /// **'Page {page}'**
  String comicPageNumber(int page);

  /// No description provided for @comicBookmarkRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t remove the bookmark from the server. Try again when you\'re online.'**
  String get comicBookmarkRemoveFailed;

  /// No description provided for @comicLeftToRight.
  ///
  /// In en, this message translates to:
  /// **'Left to right'**
  String get comicLeftToRight;

  /// No description provided for @comicRightToLeft.
  ///
  /// In en, this message translates to:
  /// **'Right to left (manga)'**
  String get comicRightToLeft;

  /// Short name under the reading direction button in the comic reader's bottom panel
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get readerDirection;

  /// No description provided for @comicNeedsConnection.
  ///
  /// In en, this message translates to:
  /// **'This comic opens page by page from your server, so it needs a connection.'**
  String get comicNeedsConnection;

  /// No description provided for @comicNoPages.
  ///
  /// In en, this message translates to:
  /// **'No pages found in this comic.'**
  String get comicNoPages;

  /// No description provided for @boAdminTitle.
  ///
  /// In en, this message translates to:
  /// **'Server admin'**
  String get boAdminTitle;

  /// No description provided for @boAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Users and libraries on this BookOrbit server'**
  String get boAdminSubtitle;

  /// No description provided for @boAdminUsers.
  ///
  /// In en, this message translates to:
  /// **'Users'**
  String get boAdminUsers;

  /// No description provided for @boAdminLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get boAdminLibraries;

  /// No description provided for @boAdminUserCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 person} other{{count} people}}'**
  String boAdminUserCount(int count);

  /// No description provided for @boAdminLibraryCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 library} other{{count} libraries}}'**
  String boAdminLibraryCount(int count);

  /// No description provided for @boAdminSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get boAdminSaved;

  /// No description provided for @boAdminFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t work. Try again.'**
  String get boAdminFailed;

  /// No description provided for @boAdminOffline.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t reach the server.'**
  String get boAdminOffline;

  /// No description provided for @boUsersSearch.
  ///
  /// In en, this message translates to:
  /// **'Search users'**
  String get boUsersSearch;

  /// No description provided for @boUsersNone.
  ///
  /// In en, this message translates to:
  /// **'No users here'**
  String get boUsersNone;

  /// No description provided for @boUsersFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get boUsersFilterAll;

  /// No description provided for @boUsersFilterAdmins.
  ///
  /// In en, this message translates to:
  /// **'Admins'**
  String get boUsersFilterAdmins;

  /// No description provided for @boUsersFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get boUsersFilterActive;

  /// No description provided for @boUsersFilterInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get boUsersFilterInactive;

  /// No description provided for @boUsersFilterAttention.
  ///
  /// In en, this message translates to:
  /// **'Needs attention'**
  String get boUsersFilterAttention;

  /// No description provided for @boUserBadgeAdmin.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get boUserBadgeAdmin;

  /// No description provided for @boUserBadgeInactive.
  ///
  /// In en, this message translates to:
  /// **'Inactive'**
  String get boUserBadgeInactive;

  /// No description provided for @boUserBadgeLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get boUserBadgeLocked;

  /// No description provided for @boUserBadgeNoPassword.
  ///
  /// In en, this message translates to:
  /// **'No password yet'**
  String get boUserBadgeNoPassword;

  /// No description provided for @boUserLastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {date}'**
  String boUserLastActive(String date);

  /// No description provided for @boUserNeverSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Never signed in'**
  String get boUserNeverSignedIn;

  /// No description provided for @boUserNew.
  ///
  /// In en, this message translates to:
  /// **'New user'**
  String get boUserNew;

  /// No description provided for @boUserCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get boUserCreate;

  /// No description provided for @boUserUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get boUserUsername;

  /// No description provided for @boUserUsernameHint.
  ///
  /// In en, this message translates to:
  /// **'At least 3 characters. It cannot be changed later.'**
  String get boUserUsernameHint;

  /// No description provided for @boUserName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get boUserName;

  /// No description provided for @boUserEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get boUserEmail;

  /// No description provided for @boUserEmailInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get boUserEmailInvalid;

  /// No description provided for @boUserActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get boUserActive;

  /// No description provided for @boUserActiveSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Inactive users can\'t sign in'**
  String get boUserActiveSubtitle;

  /// No description provided for @boUserAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrator'**
  String get boUserAdmin;

  /// No description provided for @boUserAdminSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Full access to everything on the server'**
  String get boUserAdminSubtitle;

  /// No description provided for @boUserAdminHasAll.
  ///
  /// In en, this message translates to:
  /// **'Administrators have every permission and see every library.'**
  String get boUserAdminHasAll;

  /// No description provided for @boUserPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get boUserPermissions;

  /// No description provided for @boUserPresetNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get boUserPresetNone;

  /// No description provided for @boUserPresetStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get boUserPresetStandard;

  /// No description provided for @boUserPresetEverything.
  ///
  /// In en, this message translates to:
  /// **'Everything'**
  String get boUserPresetEverything;

  /// No description provided for @boUserLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get boUserLibraries;

  /// No description provided for @boUserLibrariesHint.
  ///
  /// In en, this message translates to:
  /// **'The libraries this person can see.'**
  String get boUserLibrariesHint;

  /// No description provided for @boUserRestrictions.
  ///
  /// In en, this message translates to:
  /// **'Restrictions'**
  String get boUserRestrictions;

  /// No description provided for @boUserLimitBooks.
  ///
  /// In en, this message translates to:
  /// **'Limit which books they see'**
  String get boUserLimitBooks;

  /// No description provided for @boUserLimitBooksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Show or hide books by tag or genre'**
  String get boUserLimitBooksSubtitle;

  /// No description provided for @boUserLimitOff.
  ///
  /// In en, this message translates to:
  /// **'They can see every book in their libraries.'**
  String get boUserLimitOff;

  /// No description provided for @boUserLimitAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrators see every book, so book limits don\'t apply to them.'**
  String get boUserLimitAdmin;

  /// No description provided for @boUserLimitAfterCreate.
  ///
  /// In en, this message translates to:
  /// **'Book limits can be set once the user is created.'**
  String get boUserLimitAfterCreate;

  /// No description provided for @boUserLimitLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this user\'s book limits.'**
  String get boUserLimitLoadFailed;

  /// No description provided for @boUserLimitOnlyTags.
  ///
  /// In en, this message translates to:
  /// **'Only show books with these tags'**
  String get boUserLimitOnlyTags;

  /// No description provided for @boUserLimitHideTags.
  ///
  /// In en, this message translates to:
  /// **'Hide books with these tags'**
  String get boUserLimitHideTags;

  /// No description provided for @boUserLimitOnlyGenres.
  ///
  /// In en, this message translates to:
  /// **'Only show books with these genres'**
  String get boUserLimitOnlyGenres;

  /// No description provided for @boUserLimitHideGenres.
  ///
  /// In en, this message translates to:
  /// **'Hide books with these genres'**
  String get boUserLimitHideGenres;

  /// No description provided for @boUserLimitHowTo.
  ///
  /// In en, this message translates to:
  /// **'Type in a box to search this server\'s tags or genres, then tap one to add it. Add as many as you need.'**
  String get boUserLimitHowTo;

  /// No description provided for @boPickerNoMatch.
  ///
  /// In en, this message translates to:
  /// **'Nothing on the server matches that.'**
  String get boPickerNoMatch;

  /// No description provided for @boPickerAllAdded.
  ///
  /// In en, this message translates to:
  /// **'Every match is already added.'**
  String get boPickerAllAdded;

  /// No description provided for @boPickerSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search. Check the connection and try again.'**
  String get boPickerSearchFailed;

  /// No description provided for @boUserLimitSearchTags.
  ///
  /// In en, this message translates to:
  /// **'Search tags'**
  String get boUserLimitSearchTags;

  /// No description provided for @boUserLimitSearchGenres.
  ///
  /// In en, this message translates to:
  /// **'Search genres'**
  String get boUserLimitSearchGenres;

  /// No description provided for @boUserLimitSeeRequested.
  ///
  /// In en, this message translates to:
  /// **'Let them see books they asked for'**
  String get boUserLimitSeeRequested;

  /// No description provided for @boUserLimitSeeRequestedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A book added from their own request shows up even if these limits would hide it.'**
  String get boUserLimitSeeRequestedSubtitle;

  /// No description provided for @boUserLimitsPartlySaved.
  ///
  /// In en, this message translates to:
  /// **'Your other changes saved, but the book limits didn\'t. {reason}'**
  String boUserLimitsPartlySaved(String reason);

  /// No description provided for @boUserDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo account'**
  String get boUserDemo;

  /// No description provided for @boUserDemoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keeps this account to BookOrbit\'s limited demo mode'**
  String get boUserDemoSubtitle;

  /// No description provided for @boUserBadgeLimited.
  ///
  /// In en, this message translates to:
  /// **'Limited books'**
  String get boUserBadgeLimited;

  /// No description provided for @boUserBadgeDemo.
  ///
  /// In en, this message translates to:
  /// **'Demo'**
  String get boUserBadgeDemo;

  /// No description provided for @boUserPasswordLink.
  ///
  /// In en, this message translates to:
  /// **'Send password link'**
  String get boUserPasswordLink;

  /// No description provided for @boUserPasswordLinkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A link to set a new password'**
  String get boUserPasswordLinkSubtitle;

  /// No description provided for @boUserExternal.
  ///
  /// In en, this message translates to:
  /// **'Signs in through single sign-on, so the password is managed there.'**
  String get boUserExternal;

  /// No description provided for @boUserUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock account'**
  String get boUserUnlock;

  /// No description provided for @boUserUnlocked.
  ///
  /// In en, this message translates to:
  /// **'Account unlocked'**
  String get boUserUnlocked;

  /// No description provided for @boUserDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete user'**
  String get boUserDelete;

  /// No description provided for @boUserDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String boUserDeleteTitle(String name);

  /// No description provided for @boUserDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Their account and everything they have on this server are removed. This cannot be undone.'**
  String get boUserDeleteBody;

  /// No description provided for @boUserDeleted.
  ///
  /// In en, this message translates to:
  /// **'User deleted'**
  String get boUserDeleted;

  /// No description provided for @boUserLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Password link'**
  String get boUserLinkTitle;

  /// No description provided for @boUserLinkBody.
  ///
  /// In en, this message translates to:
  /// **'Share this link with {name}. It lets them set a password and works for 15 minutes.'**
  String boUserLinkBody(String name);

  /// No description provided for @boUserLinkBodyUntil.
  ///
  /// In en, this message translates to:
  /// **'Share this link with {name}. It lets them set a password and works until {time}.'**
  String boUserLinkBodyUntil(String name, String time);

  /// No description provided for @boPasswordRules.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, with an uppercase letter, a lowercase letter and a number.'**
  String get boPasswordRules;

  /// No description provided for @boSetPasswordTitle.
  ///
  /// In en, this message translates to:
  /// **'Set your password'**
  String get boSetPasswordTitle;

  /// No description provided for @boSetPasswordSubmit.
  ///
  /// In en, this message translates to:
  /// **'Set password and sign in'**
  String get boSetPasswordSubmit;

  /// No description provided for @boSetPasswordLinkBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a password for {username} on {server}.'**
  String boSetPasswordLinkBody(String username, String server);

  /// No description provided for @boSetPasswordLinkBodyNoName.
  ///
  /// In en, this message translates to:
  /// **'Choose a password for your account on {server}.'**
  String boSetPasswordLinkBodyNoName(String server);

  /// No description provided for @boSetPasswordStartingBody.
  ///
  /// In en, this message translates to:
  /// **'This account still has the password it was created with. Choose a new one to finish signing in.'**
  String get boSetPasswordStartingBody;

  /// No description provided for @boSetPasswordTrust.
  ///
  /// In en, this message translates to:
  /// **'Only continue if you trust who sent this link.'**
  String get boSetPasswordTrust;

  /// No description provided for @boPasswordLinkExpired.
  ///
  /// In en, this message translates to:
  /// **'This link has expired or was already used. Ask your server admin for a new one.'**
  String get boPasswordLinkExpired;

  /// No description provided for @boPasswordSetSignInFailed.
  ///
  /// In en, this message translates to:
  /// **'Your password is set, but signing in failed: {error}'**
  String boPasswordSetSignInFailed(String error);

  /// No description provided for @boChangePasswordSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Update your BookOrbit password'**
  String get boChangePasswordSubtitle;

  /// No description provided for @boPasswordChangeEffect.
  ///
  /// In en, this message translates to:
  /// **'Changing your password signs out your other BookOrbit sessions. This device stays signed in.'**
  String get boPasswordChangeEffect;

  /// No description provided for @boPasswordChanged.
  ///
  /// In en, this message translates to:
  /// **'Password changed. Other signed-in devices were signed out.'**
  String get boPasswordChanged;

  /// No description provided for @boPasswordShareDescription.
  ///
  /// In en, this message translates to:
  /// **'Send this link or have {username} scan the QR code to choose a password and sign in to Absorb. It works for 15 minutes.'**
  String boPasswordShareDescription(String username);

  /// No description provided for @boPasswordShareDescriptionUntil.
  ///
  /// In en, this message translates to:
  /// **'Send this link or have {username} scan the QR code to choose a password and sign in to Absorb. It works until {time}.'**
  String boPasswordShareDescriptionUntil(String username, String time);

  /// No description provided for @boPasswordShareWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this link can choose the password for {username} until it is used or expires.'**
  String boPasswordShareWarning(String username);

  /// No description provided for @setupLinkCopyWebLink.
  ///
  /// In en, this message translates to:
  /// **'Copy web link'**
  String get setupLinkCopyWebLink;

  /// No description provided for @boUserLinkCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy link'**
  String get boUserLinkCopy;

  /// No description provided for @boUserLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied'**
  String get boUserLinkCopied;

  /// No description provided for @boUserLinkShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get boUserLinkShare;

  /// No description provided for @boUserNoLink.
  ///
  /// In en, this message translates to:
  /// **'The user was added, but the server sent no password link. Send one from their page.'**
  String get boUserNoLink;

  /// No description provided for @boPermGroupLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library and books'**
  String get boPermGroupLibrary;

  /// No description provided for @boPermGroupRequests.
  ///
  /// In en, this message translates to:
  /// **'Book requests'**
  String get boPermGroupRequests;

  /// No description provided for @boPermGroupDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get boPermGroupDevices;

  /// No description provided for @boPermGroupIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Reading integrations'**
  String get boPermGroupIntegrations;

  /// No description provided for @boPermGroupDock.
  ///
  /// In en, this message translates to:
  /// **'Book Dock'**
  String get boPermGroupDock;

  /// No description provided for @boPermGroupEmail.
  ///
  /// In en, this message translates to:
  /// **'Email and notifications'**
  String get boPermGroupEmail;

  /// No description provided for @boPermGroupAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administration'**
  String get boPermGroupAdmin;

  /// No description provided for @boPermLibraryDownload.
  ///
  /// In en, this message translates to:
  /// **'Download books'**
  String get boPermLibraryDownload;

  /// No description provided for @boPermLibraryUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload books'**
  String get boPermLibraryUpload;

  /// No description provided for @boPermLibraryEditMetadata.
  ///
  /// In en, this message translates to:
  /// **'Edit metadata'**
  String get boPermLibraryEditMetadata;

  /// No description provided for @boPermLibraryDeleteBooks.
  ///
  /// In en, this message translates to:
  /// **'Delete books'**
  String get boPermLibraryDeleteBooks;

  /// No description provided for @boPermBookRequestAccess.
  ///
  /// In en, this message translates to:
  /// **'Request books'**
  String get boPermBookRequestAccess;

  /// No description provided for @boPermBookRequestAutoApprove.
  ///
  /// In en, this message translates to:
  /// **'Requests approved automatically'**
  String get boPermBookRequestAutoApprove;

  /// No description provided for @boPermBookRequestSelfFulfill.
  ///
  /// In en, this message translates to:
  /// **'Download requested books directly'**
  String get boPermBookRequestSelfFulfill;

  /// No description provided for @boPermManageBookRequests.
  ///
  /// In en, this message translates to:
  /// **'Manage book requests'**
  String get boPermManageBookRequests;

  /// No description provided for @boPermKoboSync.
  ///
  /// In en, this message translates to:
  /// **'Kobo sync'**
  String get boPermKoboSync;

  /// No description provided for @boPermKoreaderSync.
  ///
  /// In en, this message translates to:
  /// **'KOReader sync'**
  String get boPermKoreaderSync;

  /// No description provided for @boPermOpdsAccess.
  ///
  /// In en, this message translates to:
  /// **'OPDS access'**
  String get boPermOpdsAccess;

  /// No description provided for @boPermHardcoverSync.
  ///
  /// In en, this message translates to:
  /// **'Hardcover sync'**
  String get boPermHardcoverSync;

  /// No description provided for @boPermReadwiseSync.
  ///
  /// In en, this message translates to:
  /// **'Readwise sync'**
  String get boPermReadwiseSync;

  /// No description provided for @boPermStorygraphSync.
  ///
  /// In en, this message translates to:
  /// **'StoryGraph sync'**
  String get boPermStorygraphSync;

  /// No description provided for @boPermBookDockAccess.
  ///
  /// In en, this message translates to:
  /// **'Use the Book Dock'**
  String get boPermBookDockAccess;

  /// No description provided for @boPermManageBookDock.
  ///
  /// In en, this message translates to:
  /// **'Manage the Book Dock'**
  String get boPermManageBookDock;

  /// No description provided for @boPermEmailSend.
  ///
  /// In en, this message translates to:
  /// **'Send books by email'**
  String get boPermEmailSend;

  /// No description provided for @boPermNotificationAccess.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get boPermNotificationAccess;

  /// No description provided for @boPermManageEmail.
  ///
  /// In en, this message translates to:
  /// **'Manage email'**
  String get boPermManageEmail;

  /// No description provided for @boPermManageLibraries.
  ///
  /// In en, this message translates to:
  /// **'Manage libraries'**
  String get boPermManageLibraries;

  /// No description provided for @boPermManageMetadataConfig.
  ///
  /// In en, this message translates to:
  /// **'Metadata settings'**
  String get boPermManageMetadataConfig;

  /// No description provided for @boPermManageIcons.
  ///
  /// In en, this message translates to:
  /// **'Manage icons'**
  String get boPermManageIcons;

  /// No description provided for @boPermManageUsers.
  ///
  /// In en, this message translates to:
  /// **'Manage users'**
  String get boPermManageUsers;

  /// No description provided for @boPermViewUserActivity.
  ///
  /// In en, this message translates to:
  /// **'View user activity'**
  String get boPermViewUserActivity;

  /// No description provided for @boPermViewAuditLog.
  ///
  /// In en, this message translates to:
  /// **'View the audit log'**
  String get boPermViewAuditLog;

  /// No description provided for @boPermManageAppSettings.
  ///
  /// In en, this message translates to:
  /// **'App settings'**
  String get boPermManageAppSettings;

  /// No description provided for @boLibsNone.
  ///
  /// In en, this message translates to:
  /// **'No libraries yet'**
  String get boLibsNone;

  /// No description provided for @boLibBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String boLibBookCount(int count);

  /// No description provided for @boLibScanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan now'**
  String get boLibScanNow;

  /// No description provided for @boLibScanStarted.
  ///
  /// In en, this message translates to:
  /// **'Scan started'**
  String get boLibScanStarted;

  /// No description provided for @boLibScanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning'**
  String get boLibScanning;

  /// No description provided for @boLibLastScan.
  ///
  /// In en, this message translates to:
  /// **'Scanned {date}: {added} added, {updated} updated, {missing} missing'**
  String boLibLastScan(String date, int added, int updated, int missing);

  /// No description provided for @boLibScanFailed.
  ///
  /// In en, this message translates to:
  /// **'The last scan failed'**
  String get boLibScanFailed;

  /// No description provided for @boLibNeverScanned.
  ///
  /// In en, this message translates to:
  /// **'Not scanned yet'**
  String get boLibNeverScanned;

  /// No description provided for @boLibNew.
  ///
  /// In en, this message translates to:
  /// **'New library'**
  String get boLibNew;

  /// No description provided for @boLibName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get boLibName;

  /// No description provided for @boLibNeedName.
  ///
  /// In en, this message translates to:
  /// **'Give the library a name'**
  String get boLibNeedName;

  /// No description provided for @boLibIcon.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get boLibIcon;

  /// No description provided for @boLibFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get boLibFolders;

  /// No description provided for @boLibFoldersHint.
  ///
  /// In en, this message translates to:
  /// **'Folders on the server where this library\'s books live.'**
  String get boLibFoldersHint;

  /// No description provided for @boLibNeedFolder.
  ///
  /// In en, this message translates to:
  /// **'Add at least one folder'**
  String get boLibNeedFolder;

  /// No description provided for @boLibAddFolder.
  ///
  /// In en, this message translates to:
  /// **'Add folder'**
  String get boLibAddFolder;

  /// No description provided for @boLibFolderFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 file} other{{count} files}}'**
  String boLibFolderFiles(int count);

  /// No description provided for @boLibFolderInUse.
  ///
  /// In en, this message translates to:
  /// **'Already in {library}'**
  String boLibFolderInUse(String library);

  /// No description provided for @boLibFolderUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The server can\'t read this folder'**
  String get boLibFolderUnreadable;

  /// No description provided for @boLibFolderRescan.
  ///
  /// In en, this message translates to:
  /// **'Changing the folders rescans the library.'**
  String get boLibFolderRescan;

  /// No description provided for @boLibOrganization.
  ///
  /// In en, this message translates to:
  /// **'Books are stored as'**
  String get boLibOrganization;

  /// No description provided for @boLibPerFolder.
  ///
  /// In en, this message translates to:
  /// **'One book per folder'**
  String get boLibPerFolder;

  /// No description provided for @boLibPerFile.
  ///
  /// In en, this message translates to:
  /// **'One book per file'**
  String get boLibPerFile;

  /// No description provided for @boLibOrganizationFixed.
  ///
  /// In en, this message translates to:
  /// **'This cannot be changed after the library is created.'**
  String get boLibOrganizationFixed;

  /// No description provided for @boLibWatch.
  ///
  /// In en, this message translates to:
  /// **'Watch for changes'**
  String get boLibWatch;

  /// No description provided for @boLibWatchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick up new and changed files as they appear'**
  String get boLibWatchSubtitle;

  /// No description provided for @boLibSchedule.
  ///
  /// In en, this message translates to:
  /// **'Scheduled scan'**
  String get boLibSchedule;

  /// No description provided for @boLibScheduleOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get boLibScheduleOff;

  /// No description provided for @boLibScheduleDaily.
  ///
  /// In en, this message translates to:
  /// **'Daily'**
  String get boLibScheduleDaily;

  /// No description provided for @boLibScheduleWeekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get boLibScheduleWeekly;

  /// No description provided for @boLibScheduleCustom.
  ///
  /// In en, this message translates to:
  /// **'Custom ({cron})'**
  String boLibScheduleCustom(String cron);

  /// No description provided for @boLibScheduleHint.
  ///
  /// In en, this message translates to:
  /// **'Runs at 3 AM server time.'**
  String get boLibScheduleHint;

  /// No description provided for @boLibCovers.
  ///
  /// In en, this message translates to:
  /// **'Cover shape'**
  String get boLibCovers;

  /// No description provided for @boLibCoverBook.
  ///
  /// In en, this message translates to:
  /// **'Book (2:3)'**
  String get boLibCoverBook;

  /// No description provided for @boLibCoverSquare.
  ///
  /// In en, this message translates to:
  /// **'Square (1:1)'**
  String get boLibCoverSquare;

  /// No description provided for @boLibAccess.
  ///
  /// In en, this message translates to:
  /// **'Who can see it'**
  String get boLibAccess;

  /// No description provided for @boLibAccessHint.
  ///
  /// In en, this message translates to:
  /// **'Administrators see every library. Others need access here.'**
  String get boLibAccessHint;

  /// No description provided for @boLibAccessNone.
  ///
  /// In en, this message translates to:
  /// **'Only administrators so far'**
  String get boLibAccessNone;

  /// No description provided for @boLibAccessAdd.
  ///
  /// In en, this message translates to:
  /// **'Add person'**
  String get boLibAccessAdd;

  /// No description provided for @boLibAccessEveryoneHas.
  ///
  /// In en, this message translates to:
  /// **'Everyone already has access'**
  String get boLibAccessEveryoneHas;

  /// No description provided for @boLibLevelViewer.
  ///
  /// In en, this message translates to:
  /// **'Viewer'**
  String get boLibLevelViewer;

  /// No description provided for @boLibLevelEditor.
  ///
  /// In en, this message translates to:
  /// **'Editor'**
  String get boLibLevelEditor;

  /// No description provided for @boLibLevelOwner.
  ///
  /// In en, this message translates to:
  /// **'Owner'**
  String get boLibLevelOwner;

  /// No description provided for @boLibAccessRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove access'**
  String get boLibAccessRemove;

  /// No description provided for @boLibDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete library'**
  String get boLibDelete;

  /// No description provided for @boLibDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String boLibDeleteTitle(String name);

  /// No description provided for @boLibDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'The library is removed from BookOrbit, with its books\' progress and highlights. The files on the server stay where they are.'**
  String get boLibDeleteBody;

  /// No description provided for @boLibDeleted.
  ///
  /// In en, this message translates to:
  /// **'Library deleted'**
  String get boLibDeleted;

  /// No description provided for @boFolderPickTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a folder'**
  String get boFolderPickTitle;

  /// No description provided for @boFolderUseThis.
  ///
  /// In en, this message translates to:
  /// **'Use this folder'**
  String get boFolderUseThis;

  /// No description provided for @boFolderEmpty.
  ///
  /// In en, this message translates to:
  /// **'No folders inside'**
  String get boFolderEmpty;

  /// No description provided for @statsTotalTime.
  ///
  /// In en, this message translates to:
  /// **'TOTAL TIME'**
  String get statsTotalTime;

  /// No description provided for @statsTotalReadingTime.
  ///
  /// In en, this message translates to:
  /// **'TOTAL READING TIME'**
  String get statsTotalReadingTime;

  /// No description provided for @statsDaysOfTime.
  ///
  /// In en, this message translates to:
  /// **'That\'s {days} days'**
  String statsDaysOfTime(String days);

  /// No description provided for @statsHoursOfTime.
  ///
  /// In en, this message translates to:
  /// **'That\'s {hours} hours'**
  String statsHoursOfTime(String hours);

  /// No description provided for @statsMediaAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get statsMediaAll;

  /// No description provided for @statsMediaListening.
  ///
  /// In en, this message translates to:
  /// **'Listening'**
  String get statsMediaListening;

  /// No description provided for @statsMediaReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get statsMediaReading;

  /// No description provided for @statsZoneMismatch.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit counts your days in {server}, but this phone is set to {phone}. Time late in the day can land on the wrong day.'**
  String statsZoneMismatch(String server, String phone);

  /// No description provided for @statsZoneUse.
  ///
  /// In en, this message translates to:
  /// **'Use {zone}'**
  String statsZoneUse(String zone);

  /// No description provided for @statsZoneSaved.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit now uses {zone}. Older days can take a few minutes to catch up.'**
  String statsZoneSaved(String zone);

  /// No description provided for @statsZoneFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change the time zone on BookOrbit'**
  String get statsZoneFailed;

  /// No description provided for @statsTimeOfDay.
  ///
  /// In en, this message translates to:
  /// **'Time of day'**
  String get statsTimeOfDay;

  /// No description provided for @statsBusiestAround.
  ///
  /// In en, this message translates to:
  /// **'Busiest around {time}'**
  String statsBusiestAround(String time);

  /// No description provided for @statsFinishedByMonth.
  ///
  /// In en, this message translates to:
  /// **'Books finished by month'**
  String get statsFinishedByMonth;

  /// No description provided for @statsFinishedLast12.
  ///
  /// In en, this message translates to:
  /// **'{count} in the last 12 months'**
  String statsFinishedLast12(int count);

  /// No description provided for @statsWhereTitle.
  ///
  /// In en, this message translates to:
  /// **'Where you listen and read'**
  String get statsWhereTitle;

  /// No description provided for @statsLast12Months.
  ///
  /// In en, this message translates to:
  /// **'Last 12 months'**
  String get statsLast12Months;

  /// No description provided for @statsHabits.
  ///
  /// In en, this message translates to:
  /// **'Habits'**
  String get statsHabits;

  /// No description provided for @statsTypicalSession.
  ///
  /// In en, this message translates to:
  /// **'Typical session'**
  String get statsTypicalSession;

  /// No description provided for @statsProgressPerSession.
  ///
  /// In en, this message translates to:
  /// **'Progress per session'**
  String get statsProgressPerSession;

  /// No description provided for @statsTimeToFinish.
  ///
  /// In en, this message translates to:
  /// **'Time to finish'**
  String get statsTimeToFinish;

  /// No description provided for @statsDayCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String statsDayCount(int count);

  /// No description provided for @statsBooksStarted.
  ///
  /// In en, this message translates to:
  /// **'Books started'**
  String get statsBooksStarted;

  /// No description provided for @statsBooksInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get statsBooksInProgress;

  /// No description provided for @statsAverageProgress.
  ///
  /// In en, this message translates to:
  /// **'Average progress'**
  String get statsAverageProgress;

  /// No description provided for @statsTopBooks.
  ///
  /// In en, this message translates to:
  /// **'Top books'**
  String get statsTopBooks;

  /// No description provided for @statsYearRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get statsYearRead;

  /// No description provided for @boNotificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Nothing new} =1{1 unread} other{{count} unread}}'**
  String boNotificationsUnread(int count);

  /// No description provided for @boNotificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get boNotificationsMarkAllRead;

  /// No description provided for @boNotificationsClearAll.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get boNotificationsClearAll;

  /// No description provided for @boNotificationsClearTitle.
  ///
  /// In en, this message translates to:
  /// **'Clear all notifications?'**
  String get boNotificationsClearTitle;

  /// No description provided for @boNotificationsClearBody.
  ///
  /// In en, this message translates to:
  /// **'This removes every notification from your BookOrbit account.'**
  String get boNotificationsClearBody;

  /// No description provided for @boNotificationsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get boNotificationsEmpty;

  /// No description provided for @boNotificationsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load notifications'**
  String get boNotificationsLoadFailed;

  /// No description provided for @boNotificationsUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t update notifications on BookOrbit'**
  String get boNotificationsUpdateFailed;

  /// No description provided for @boNotificationsOccurrences.
  ///
  /// In en, this message translates to:
  /// **'Happened {count} times'**
  String boNotificationsOccurrences(int count);

  /// No description provided for @boNotificationsSettings.
  ///
  /// In en, this message translates to:
  /// **'Notification settings'**
  String get boNotificationsSettings;

  /// No description provided for @boNotificationsSettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'Choose which notifications BookOrbit keeps for you.'**
  String get boNotificationsSettingsIntro;

  /// No description provided for @boNotificationsProblemsHint.
  ///
  /// In en, this message translates to:
  /// **'Problems only notifies you when something fails or needs attention.'**
  String get boNotificationsProblemsHint;

  /// No description provided for @boNotificationLevelOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get boNotificationLevelOff;

  /// No description provided for @boNotificationLevelProblems.
  ///
  /// In en, this message translates to:
  /// **'Problems'**
  String get boNotificationLevelProblems;

  /// No description provided for @boNotificationLevelAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get boNotificationLevelAll;

  /// No description provided for @boNotificationsSaved.
  ///
  /// In en, this message translates to:
  /// **'Notification settings saved'**
  String get boNotificationsSaved;

  /// No description provided for @boNotificationsSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save notification settings'**
  String get boNotificationsSaveFailed;

  /// No description provided for @boNotificationGroupLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get boNotificationGroupLibrary;

  /// No description provided for @boNotificationGroupFiles.
  ///
  /// In en, this message translates to:
  /// **'Files'**
  String get boNotificationGroupFiles;

  /// No description provided for @boNotificationGroupIntegrations.
  ///
  /// In en, this message translates to:
  /// **'Integrations'**
  String get boNotificationGroupIntegrations;

  /// No description provided for @boNotificationGroupPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get boNotificationGroupPersonal;

  /// No description provided for @boNotifyScanning.
  ///
  /// In en, this message translates to:
  /// **'Library scanning'**
  String get boNotifyScanning;

  /// No description provided for @boNotifyScanningDesc.
  ///
  /// In en, this message translates to:
  /// **'When a library scan finishes, fails, or finds missing books.'**
  String get boNotifyScanningDesc;

  /// No description provided for @boNotifyMetadata.
  ///
  /// In en, this message translates to:
  /// **'Metadata fetching'**
  String get boNotifyMetadata;

  /// No description provided for @boNotifyMetadataDesc.
  ///
  /// In en, this message translates to:
  /// **'When metadata lookups for your books finish or fail.'**
  String get boNotifyMetadataDesc;

  /// No description provided for @boNotifyAuthorEnrichment.
  ///
  /// In en, this message translates to:
  /// **'Author details'**
  String get boNotifyAuthorEnrichment;

  /// No description provided for @boNotifyAuthorEnrichmentDesc.
  ///
  /// In en, this message translates to:
  /// **'When author biographies and photos finish downloading.'**
  String get boNotifyAuthorEnrichmentDesc;

  /// No description provided for @boNotifyFileWriteBack.
  ///
  /// In en, this message translates to:
  /// **'Saving to files'**
  String get boNotifyFileWriteBack;

  /// No description provided for @boNotifyFileWriteBackDesc.
  ///
  /// In en, this message translates to:
  /// **'When edited details are saved into the book files on disk.'**
  String get boNotifyFileWriteBackDesc;

  /// No description provided for @boNotifyFileRename.
  ///
  /// In en, this message translates to:
  /// **'File renaming'**
  String get boNotifyFileRename;

  /// No description provided for @boNotifyFileRenameDesc.
  ///
  /// In en, this message translates to:
  /// **'When a book file is renamed to match your naming pattern.'**
  String get boNotifyFileRenameDesc;

  /// No description provided for @boNotifyBulkRename.
  ///
  /// In en, this message translates to:
  /// **'Bulk renaming'**
  String get boNotifyBulkRename;

  /// No description provided for @boNotifyBulkRenameDesc.
  ///
  /// In en, this message translates to:
  /// **'When renaming many books, or moving books between libraries, finishes or fails.'**
  String get boNotifyBulkRenameDesc;

  /// No description provided for @boNotifyMigration.
  ///
  /// In en, this message translates to:
  /// **'Imports'**
  String get boNotifyMigration;

  /// No description provided for @boNotifyMigrationDesc.
  ///
  /// In en, this message translates to:
  /// **'When an import from another library app finishes or fails.'**
  String get boNotifyMigrationDesc;

  /// No description provided for @boNotifyBookDock.
  ///
  /// In en, this message translates to:
  /// **'Book Dock'**
  String get boNotifyBookDock;

  /// No description provided for @boNotifyBookDockDesc.
  ///
  /// In en, this message translates to:
  /// **'When Book Dock finishes adding books or runs into problems.'**
  String get boNotifyBookDockDesc;

  /// No description provided for @boNotifyBookRequests.
  ///
  /// In en, this message translates to:
  /// **'Book requests'**
  String get boNotifyBookRequests;

  /// No description provided for @boNotifyBookRequestsDesc.
  ///
  /// In en, this message translates to:
  /// **'When a book request is submitted or decided, or the book becomes available.'**
  String get boNotifyBookRequestsDesc;

  /// No description provided for @boNotifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Email delivery'**
  String get boNotifyEmail;

  /// No description provided for @boNotifyEmailDesc.
  ///
  /// In en, this message translates to:
  /// **'When sending a book by email works or fails.'**
  String get boNotifyEmailDesc;

  /// No description provided for @boNotifyAchievements.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get boNotifyAchievements;

  /// No description provided for @boNotifyAchievementsDesc.
  ///
  /// In en, this message translates to:
  /// **'When you unlock a new achievement.'**
  String get boNotifyAchievementsDesc;

  /// No description provided for @achievementsTitle.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsTitle;

  /// No description provided for @achievementsEarnedSummary.
  ///
  /// In en, this message translates to:
  /// **'{earned} of {total} earned'**
  String achievementsEarnedSummary(int earned, int total);

  /// No description provided for @achievementsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get achievementsFilterAll;

  /// No description provided for @achievementsFilterEarned.
  ///
  /// In en, this message translates to:
  /// **'Earned'**
  String get achievementsFilterEarned;

  /// No description provided for @achievementsFilterInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get achievementsFilterInProgress;

  /// No description provided for @achievementsFilterLocked.
  ///
  /// In en, this message translates to:
  /// **'Locked'**
  String get achievementsFilterLocked;

  /// No description provided for @achievementsCategoryReading.
  ///
  /// In en, this message translates to:
  /// **'Reading'**
  String get achievementsCategoryReading;

  /// No description provided for @achievementsCategoryLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get achievementsCategoryLibrary;

  /// No description provided for @achievementsCategoryExploration.
  ///
  /// In en, this message translates to:
  /// **'Exploration'**
  String get achievementsCategoryExploration;

  /// No description provided for @achievementsCategoryDedication.
  ///
  /// In en, this message translates to:
  /// **'Dedication'**
  String get achievementsCategoryDedication;

  /// No description provided for @achievementsCategoryDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get achievementsCategoryDevices;

  /// No description provided for @achievementsRarityCommon.
  ///
  /// In en, this message translates to:
  /// **'Common'**
  String get achievementsRarityCommon;

  /// No description provided for @achievementsRarityRare.
  ///
  /// In en, this message translates to:
  /// **'Rare'**
  String get achievementsRarityRare;

  /// No description provided for @achievementsRarityEpic.
  ///
  /// In en, this message translates to:
  /// **'Epic'**
  String get achievementsRarityEpic;

  /// No description provided for @achievementsRarityLegendary.
  ///
  /// In en, this message translates to:
  /// **'Legendary'**
  String get achievementsRarityLegendary;

  /// No description provided for @achievementsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load achievements'**
  String get achievementsLoadFailed;

  /// No description provided for @achievementsNoneMatch.
  ///
  /// In en, this message translates to:
  /// **'No achievements match this filter'**
  String get achievementsNoneMatch;

  /// No description provided for @achievementsSecretName.
  ///
  /// In en, this message translates to:
  /// **'Secret achievement'**
  String get achievementsSecretName;

  /// No description provided for @achievementsSecretHint.
  ///
  /// In en, this message translates to:
  /// **'Keep reading to reveal this one.'**
  String get achievementsSecretHint;

  /// No description provided for @achievementsEarnedOn.
  ///
  /// In en, this message translates to:
  /// **'Earned {date}'**
  String achievementsEarnedOn(String date);

  /// No description provided for @achievementsWhileReading.
  ///
  /// In en, this message translates to:
  /// **'While reading {title}'**
  String achievementsWhileReading(String title);

  /// No description provided for @achievementsTierOf.
  ///
  /// In en, this message translates to:
  /// **'Tier {earned} of {total}'**
  String achievementsTierOf(int earned, int total);

  /// No description provided for @achievementsTiers.
  ///
  /// In en, this message translates to:
  /// **'Tiers'**
  String get achievementsTiers;

  /// No description provided for @achievementsAllTiers.
  ///
  /// In en, this message translates to:
  /// **'Every tier earned'**
  String get achievementsAllTiers;

  /// No description provided for @achievementsProgress.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold}'**
  String achievementsProgress(String current, String threshold);

  /// No description provided for @achievementsProgressBooks.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} books'**
  String achievementsProgressBooks(String current, String threshold);

  /// No description provided for @achievementsProgressPages.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} pages'**
  String achievementsProgressPages(String current, String threshold);

  /// No description provided for @achievementsProgressHours.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} hours'**
  String achievementsProgressHours(String current, String threshold);

  /// No description provided for @achievementsProgressAnnotations.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} highlights and notes'**
  String achievementsProgressAnnotations(String current, String threshold);

  /// No description provided for @achievementsProgressRatings.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} ratings'**
  String achievementsProgressRatings(String current, String threshold);

  /// No description provided for @achievementsProgressGenres.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} genres'**
  String achievementsProgressGenres(String current, String threshold);

  /// No description provided for @achievementsProgressLanguages.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} languages'**
  String achievementsProgressLanguages(String current, String threshold);

  /// No description provided for @achievementsProgressDays.
  ///
  /// In en, this message translates to:
  /// **'{current} / {threshold} days'**
  String achievementsProgressDays(String current, String threshold);

  /// No description provided for @achievementsHowToGetIt.
  ///
  /// In en, this message translates to:
  /// **'How to get it'**
  String get achievementsHowToGetIt;

  /// No description provided for @achievementsHintReadingPace.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You read 1 hour in the last {days} days.} other{You read {count} hours in the last {days} days.}}'**
  String achievementsHintReadingPace(int count, int days);

  /// No description provided for @achievementsHintEtaDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 day at this pace.} other{About {count} days at this pace.}}'**
  String achievementsHintEtaDays(int count);

  /// No description provided for @achievementsHintEtaWeeks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 week at this pace.} other{About {count} weeks at this pace.}}'**
  String achievementsHintEtaWeeks(int count);

  /// No description provided for @achievementsHintEtaMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{About 1 month at this pace.} other{About {count} months at this pace.}}'**
  String achievementsHintEtaMonths(int count);

  /// No description provided for @achievementsHintDecadeUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book from the {decade}s is waiting on your shelves.} other{{count} books from the {decade}s are waiting on your shelves.}}'**
  String achievementsHintDecadeUnread(int count, String decade);

  /// No description provided for @achievementsHintCenturyUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book from the {century}s is waiting on your shelves.} other{{count} books from the {century}s are waiting on your shelves.}}'**
  String achievementsHintCenturyUnread(int count, String century);

  /// No description provided for @achievementsHintStalled.
  ///
  /// In en, this message translates to:
  /// **'{title} is {percent} read and was started on {date}.'**
  String achievementsHintStalled(String title, String percent, String date);

  /// No description provided for @achievementsHintStalledNoProgress.
  ///
  /// In en, this message translates to:
  /// **'{title} was started on {date}.'**
  String achievementsHintStalledNoProgress(String title, String date);

  /// No description provided for @achievementsHintUntitledBook.
  ///
  /// In en, this message translates to:
  /// **'A book in progress'**
  String get achievementsHintUntitledBook;

  /// No description provided for @achievementsHintNearlyFinished.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book in progress is past {percent}.} other{{count} books in progress are past {percent}.}}'**
  String achievementsHintNearlyFinished(int count, String percent);

  /// No description provided for @achievementsHintUnrated.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book you finished has no rating yet.} other{{count} books you finished have no rating yet.}}'**
  String achievementsHintUnrated(int count);

  /// No description provided for @achievementsHintShortBooks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book under {pages} pages is waiting on your shelves.} other{{count} books under {pages} pages are waiting on your shelves.}}'**
  String achievementsHintShortBooks(int count, String pages);

  /// No description provided for @achievementsHintAlreadyStarted.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 is already in progress.} other{{count} are already in progress.}}'**
  String achievementsHintAlreadyStarted(int count);

  /// No description provided for @achievementsHintLongBooks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book of {pages} pages or more is waiting on your shelves.} other{{count} books of {pages} pages or more are waiting on your shelves.}}'**
  String achievementsHintLongBooks(int count, String pages);

  /// No description provided for @achievementsHintOldBooks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book published before {year} is waiting on your shelves.} other{{count} books published before {year} are waiting on your shelves.}}'**
  String achievementsHintOldBooks(int count, String year);

  /// No description provided for @achievementsHintAuthorUnread.
  ///
  /// In en, this message translates to:
  /// **'{author}: {finished} finished, {count} more on your shelves.'**
  String achievementsHintAuthorUnread(String author, int finished, int count);

  /// No description provided for @achievementsHintLanguageUnread.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book in {language} is waiting on your shelves.} other{{count} books in {language} are waiting on your shelves.}}'**
  String achievementsHintLanguageUnread(int count, String language);

  /// No description provided for @achievementsHintMonthsRead.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{You have read in 1 month of {year} so far.} other{You have read in {count} months of {year} so far.}}'**
  String achievementsHintMonthsRead(int count, String year);

  /// No description provided for @achievementsHintMonthsLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{months} is left.} other{{months} are left.}}'**
  String achievementsHintMonthsLeft(int count, String months);

  /// No description provided for @achievementsHintNoLongBook.
  ///
  /// In en, this message translates to:
  /// **'No book on your shelves has {pages} pages or more yet.'**
  String achievementsHintNoLongBook(String pages);

  /// No description provided for @achievementsHintNothingBefore.
  ///
  /// In en, this message translates to:
  /// **'Nothing on your shelves was published before {year}.'**
  String achievementsHintNothingBefore(String year);

  /// No description provided for @achievementsHintTooFewDecades.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your shelves span only 1 decade so far.} other{Your shelves span only {count} decades so far.}}'**
  String achievementsHintTooFewDecades(int count);

  /// No description provided for @achievementsHintTooFewCenturies.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your shelves span only 1 century so far.} other{Your shelves span only {count} centuries so far.}}'**
  String achievementsHintTooFewCenturies(int count);

  /// No description provided for @achievementsHintMissedMonth.
  ///
  /// In en, this message translates to:
  /// **'You did not read in {month}, so {year} is out of reach. The count starts again in January.'**
  String achievementsHintMissedMonth(String month, String year);

  /// No description provided for @achievementsSwitch.
  ///
  /// In en, this message translates to:
  /// **'Achievements'**
  String get achievementsSwitch;

  /// No description provided for @achievementsSwitchSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Track achievements on BookOrbit. Turning this off hides them here and on the web.'**
  String get achievementsSwitchSubtitle;

  /// No description provided for @achievementsTurnedOn.
  ///
  /// In en, this message translates to:
  /// **'Achievements turned on'**
  String get achievementsTurnedOn;

  /// No description provided for @achievementsTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Achievements turned off'**
  String get achievementsTurnedOff;

  /// No description provided for @achievementsSwitchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change achievements on BookOrbit'**
  String get achievementsSwitchFailed;

  /// No description provided for @boLibraryVisibilityTitle.
  ///
  /// In en, this message translates to:
  /// **'Library visibility'**
  String get boLibraryVisibilityTitle;

  /// No description provided for @boLibraryVisibilityIntro.
  ///
  /// In en, this message translates to:
  /// **'Hide a library from any of these places. It stays in the library list, search and its own page. This is saved on your account, so the web app follows it too.'**
  String get boLibraryVisibilityIntro;

  /// No description provided for @boLibraryVisibilityShelves.
  ///
  /// In en, this message translates to:
  /// **'Shelves'**
  String get boLibraryVisibilityShelves;

  /// No description provided for @boLibraryVisibilityShelvesDesc.
  ///
  /// In en, this message translates to:
  /// **'Continue Reading, Continue Listening, Up Next in Series and Discover Something New.'**
  String get boLibraryVisibilityShelvesDesc;

  /// No description provided for @boLibraryVisibilitySeries.
  ///
  /// In en, this message translates to:
  /// **'Series'**
  String get boLibraryVisibilitySeries;

  /// No description provided for @boLibraryVisibilitySeriesDesc.
  ///
  /// In en, this message translates to:
  /// **'The Series page. A series split across libraries keeps the books from libraries still shown.'**
  String get boLibraryVisibilitySeriesDesc;

  /// No description provided for @boLibraryVisibilityStats.
  ///
  /// In en, this message translates to:
  /// **'Stats'**
  String get boLibraryVisibilityStats;

  /// No description provided for @boLibraryVisibilityStatsDesc.
  ///
  /// In en, this message translates to:
  /// **'Stats, reading history and Year in Review. Reading is still recorded, so showing the library again brings its numbers back.'**
  String get boLibraryVisibilityStatsDesc;

  /// No description provided for @boLibraryVisibilitySaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save library visibility'**
  String get boLibraryVisibilitySaveFailed;

  /// No description provided for @readAlongPaused.
  ///
  /// In en, this message translates to:
  /// **'Paused'**
  String get readAlongPaused;

  /// No description provided for @readAlongPausedHint.
  ///
  /// In en, this message translates to:
  /// **'It keeps its place and starts again once resumed.'**
  String get readAlongPausedHint;

  /// No description provided for @readAlongPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get readAlongPause;

  /// No description provided for @readAlongResume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get readAlongResume;

  /// No description provided for @boQuickMatchStillRunning.
  ///
  /// In en, this message translates to:
  /// **'Still matching on the server ({count})'**
  String boQuickMatchStillRunning(int count);

  /// No description provided for @boQuickMatchBusy.
  ///
  /// In en, this message translates to:
  /// **'The server already has too many matches waiting. Try again once some finish.'**
  String get boQuickMatchBusy;

  /// No description provided for @boNotifyStoryGuides.
  ///
  /// In en, this message translates to:
  /// **'Story guides'**
  String get boNotifyStoryGuides;

  /// No description provided for @boNotifyStoryGuidesDesc.
  ///
  /// In en, this message translates to:
  /// **'When a story guide you started building is ready or fails.'**
  String get boNotifyStoryGuidesDesc;

  /// No description provided for @boNotifyBulkActions.
  ///
  /// In en, this message translates to:
  /// **'Bulk actions'**
  String get boNotifyBulkActions;

  /// No description provided for @boNotifyBulkActionsDesc.
  ///
  /// In en, this message translates to:
  /// **'When a bulk action you started finishes after you left it, stops, or is cut short by a restart.'**
  String get boNotifyBulkActionsDesc;

  /// No description provided for @boNotifyReadAlong.
  ///
  /// In en, this message translates to:
  /// **'Read alongs'**
  String get boNotifyReadAlong;

  /// No description provided for @boNotifyReadAlongDesc.
  ///
  /// In en, this message translates to:
  /// **'When a read along you started is ready, needs a look, or fails.'**
  String get boNotifyReadAlongDesc;

  /// No description provided for @readAlongCreate.
  ///
  /// In en, this message translates to:
  /// **'Create read along'**
  String get readAlongCreate;

  /// No description provided for @readAlongLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t check whether a read along can be made for this book.'**
  String get readAlongLoadFailed;

  /// No description provided for @readAlongCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get readAlongCheckAgain;

  /// No description provided for @readAlongWhyWorkerOffline.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit\'s read along worker is offline right now.'**
  String get readAlongWhyWorkerOffline;

  /// No description provided for @readAlongWhyWorkerOutdated.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit\'s read along worker needs an update to work with this server.'**
  String get readAlongWhyWorkerOutdated;

  /// No description provided for @readAlongWhyFilesMissing.
  ///
  /// In en, this message translates to:
  /// **'Restore this book\'s missing files to make a read along.'**
  String get readAlongWhyFilesMissing;

  /// No description provided for @readAlongWhyNoEpub.
  ///
  /// In en, this message translates to:
  /// **'Add a plain EPUB to this book to make a read along.'**
  String get readAlongWhyNoEpub;

  /// No description provided for @readAlongWhyNoEpubHasOne.
  ///
  /// In en, this message translates to:
  /// **'This book already has a read along and no plain EPUB to make another from.'**
  String get readAlongWhyNoEpubHasOne;

  /// No description provided for @readAlongWhyTooManyTracks.
  ///
  /// In en, this message translates to:
  /// **'This audiobook has more files than a read along can be made from.'**
  String get readAlongWhyTooManyTracks;

  /// No description provided for @readAlongWhyEpubNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This library doesn\'t take EPUB files, so a read along can\'t be added.'**
  String get readAlongWhyEpubNotAllowed;

  /// No description provided for @readAlongWhyNotMounted.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit\'s read along worker can\'t reach this library\'s folder.'**
  String get readAlongWhyNotMounted;

  /// No description provided for @readAlongWhyReadOnly.
  ///
  /// In en, this message translates to:
  /// **'This library is read only, so BookOrbit can\'t add a read along to it.'**
  String get readAlongWhyReadOnly;

  /// No description provided for @readAlongWhyRunning.
  ///
  /// In en, this message translates to:
  /// **'A read along is already being made for this book.'**
  String get readAlongWhyRunning;

  /// No description provided for @readAlongWhyUnknown.
  ///
  /// In en, this message translates to:
  /// **'A read along can\'t be made for this book right now.'**
  String get readAlongWhyUnknown;

  /// No description provided for @readAlongSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Create a read along'**
  String get readAlongSheetTitle;

  /// No description provided for @readAlongSheetIntro.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit matches the narration to the ebook text and adds an EPUB that highlights along with the audio.'**
  String get readAlongSheetIntro;

  /// No description provided for @readAlongEbook.
  ///
  /// In en, this message translates to:
  /// **'Ebook'**
  String get readAlongEbook;

  /// No description provided for @readAlongEbookHint.
  ///
  /// In en, this message translates to:
  /// **'Pick the plain EPUB that matches the narration.'**
  String get readAlongEbookHint;

  /// No description provided for @readAlongAudio.
  ///
  /// In en, this message translates to:
  /// **'Audiobook'**
  String get readAlongAudio;

  /// No description provided for @readAlongTracks.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 track} other{{count} tracks}}'**
  String readAlongTracks(int count);

  /// No description provided for @readAlongExistingTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This book already has a read along} other{This book already has {count} read alongs}}'**
  String readAlongExistingTitle(int count);

  /// No description provided for @readAlongReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace {name}'**
  String readAlongReplace(String name);

  /// No description provided for @readAlongKeepBoth.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Keep both} other{Keep all of them}}'**
  String readAlongKeepBoth(int count);

  /// No description provided for @readAlongKeepHint.
  ///
  /// In en, this message translates to:
  /// **'The new read along is added as another file.'**
  String get readAlongKeepHint;

  /// No description provided for @readAlongReplaceHint.
  ///
  /// In en, this message translates to:
  /// **'The old file is only replaced once the new one passes its checks, and reading spots carry over.'**
  String get readAlongReplaceHint;

  /// No description provided for @readAlongReplaceNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Replacing a read along needs permission to delete books, so the new one is added as another file.'**
  String get readAlongReplaceNotAllowed;

  /// No description provided for @readAlongMadeByBookOrbit.
  ///
  /// In en, this message translates to:
  /// **'Made by BookOrbit'**
  String get readAlongMadeByBookOrbit;

  /// No description provided for @readAlongImported.
  ///
  /// In en, this message translates to:
  /// **'Imported'**
  String get readAlongImported;

  /// No description provided for @readAlongLanguage.
  ///
  /// In en, this message translates to:
  /// **'Narration language'**
  String get readAlongLanguage;

  /// No description provided for @readAlongPickLanguage.
  ///
  /// In en, this message translates to:
  /// **'Choose a language'**
  String get readAlongPickLanguage;

  /// No description provided for @readAlongLanguageUnsupported.
  ///
  /// In en, this message translates to:
  /// **'The speech model doesn\'t know this book\'s language ({language}).'**
  String readAlongLanguageUnsupported(String language);

  /// No description provided for @readAlongLanguageFromBook.
  ///
  /// In en, this message translates to:
  /// **'From this book\'s details.'**
  String get readAlongLanguageFromBook;

  /// No description provided for @readAlongLanguageIsDefault.
  ///
  /// In en, this message translates to:
  /// **'Your default language.'**
  String get readAlongLanguageIsDefault;

  /// No description provided for @readAlongLanguageSaved.
  ///
  /// In en, this message translates to:
  /// **'Saved as your default language.'**
  String get readAlongLanguageSaved;

  /// No description provided for @readAlongSetDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get readAlongSetDefault;

  /// No description provided for @readAlongDefaultFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save your default language.'**
  String get readAlongDefaultFailed;

  /// No description provided for @readAlongHighlighting.
  ///
  /// In en, this message translates to:
  /// **'Highlighting'**
  String get readAlongHighlighting;

  /// No description provided for @readAlongSentence.
  ///
  /// In en, this message translates to:
  /// **'Sentence'**
  String get readAlongSentence;

  /// No description provided for @readAlongSentenceHint.
  ///
  /// In en, this message translates to:
  /// **'Highlights one sentence at a time. Recommended.'**
  String get readAlongSentenceHint;

  /// No description provided for @readAlongWord.
  ///
  /// In en, this message translates to:
  /// **'Word'**
  String get readAlongWord;

  /// No description provided for @readAlongWordHint.
  ///
  /// In en, this message translates to:
  /// **'Highlights each word. Takes longer and makes a bigger file. Still experimental.'**
  String get readAlongWordHint;

  /// No description provided for @readAlongEstimatedSize.
  ///
  /// In en, this message translates to:
  /// **'Estimated size: {size}'**
  String readAlongEstimatedSize(String size);

  /// No description provided for @readAlongBackgroundNote.
  ///
  /// In en, this message translates to:
  /// **'Runs on the server, so you can close this. Long audiobooks can take hours, and the first run for a language downloads its speech model.'**
  String get readAlongBackgroundNote;

  /// No description provided for @readAlongLowDisk.
  ///
  /// In en, this message translates to:
  /// **'Low disk space: this needs about {needed} of working space on the worker, which has {free} free.'**
  String readAlongLowDisk(String needed, String free);

  /// No description provided for @readAlongStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get readAlongStart;

  /// No description provided for @readAlongStartFailed.
  ///
  /// In en, this message translates to:
  /// **'The read along couldn\'t be started. Try again.'**
  String get readAlongStartFailed;

  /// No description provided for @readAlongStartInvalid.
  ///
  /// In en, this message translates to:
  /// **'Some of the picked files are no longer on this book. Check them and try again.'**
  String get readAlongStartInvalid;

  /// No description provided for @readAlongStartOffline.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit\'s read along worker is offline. Try again later.'**
  String get readAlongStartOffline;

  /// No description provided for @readAlongNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to do that.'**
  String get readAlongNotAllowed;

  /// No description provided for @readAlongGone.
  ///
  /// In en, this message translates to:
  /// **'This read along job is gone.'**
  String get readAlongGone;

  /// No description provided for @readAlongMovedOn.
  ///
  /// In en, this message translates to:
  /// **'This job had already moved on. It now shows where it is.'**
  String get readAlongMovedOn;

  /// No description provided for @readAlongActionFailed.
  ///
  /// In en, this message translates to:
  /// **'That didn\'t go through. Try again.'**
  String get readAlongActionFailed;

  /// No description provided for @readAlongStartedBy.
  ///
  /// In en, this message translates to:
  /// **'Started by {name}'**
  String readAlongStartedBy(String name);

  /// No description provided for @readAlongStartedByOther.
  ///
  /// In en, this message translates to:
  /// **'Started by another user'**
  String get readAlongStartedByOther;

  /// No description provided for @readAlongWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting to start'**
  String get readAlongWaiting;

  /// No description provided for @readAlongNextInLine.
  ///
  /// In en, this message translates to:
  /// **'Next in line'**
  String get readAlongNextInLine;

  /// No description provided for @readAlongJobsAhead.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 job ahead} other{{count} jobs ahead}}'**
  String readAlongJobsAhead(int count);

  /// No description provided for @readAlongStopping.
  ///
  /// In en, this message translates to:
  /// **'Stopping'**
  String get readAlongStopping;

  /// No description provided for @readAlongStoppingHint.
  ///
  /// In en, this message translates to:
  /// **'Finishing the current step, then it stops. Nothing will be added to this book.'**
  String get readAlongStoppingHint;

  /// No description provided for @readAlongStagePreparingAudio.
  ///
  /// In en, this message translates to:
  /// **'Preparing the audio'**
  String get readAlongStagePreparingAudio;

  /// No description provided for @readAlongStageDownloadingModel.
  ///
  /// In en, this message translates to:
  /// **'Downloading the speech model'**
  String get readAlongStageDownloadingModel;

  /// No description provided for @readAlongStageListening.
  ///
  /// In en, this message translates to:
  /// **'Listening to the narration'**
  String get readAlongStageListening;

  /// No description provided for @readAlongStageMarkingUp.
  ///
  /// In en, this message translates to:
  /// **'Marking up the ebook text'**
  String get readAlongStageMarkingUp;

  /// No description provided for @readAlongStageAligning.
  ///
  /// In en, this message translates to:
  /// **'Matching the text to the narration'**
  String get readAlongStageAligning;

  /// No description provided for @readAlongStageChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking the result'**
  String get readAlongStageChecking;

  /// No description provided for @readAlongStagePublishing.
  ///
  /// In en, this message translates to:
  /// **'Adding the read along to this book'**
  String get readAlongStagePublishing;

  /// No description provided for @readAlongStageWorking.
  ///
  /// In en, this message translates to:
  /// **'Working'**
  String get readAlongStageWorking;

  /// No description provided for @readAlongFileOf.
  ///
  /// In en, this message translates to:
  /// **'File {current} of {total}'**
  String readAlongFileOf(int current, int total);

  /// No description provided for @readAlongTrackOf.
  ///
  /// In en, this message translates to:
  /// **'Track {current} of {total}'**
  String readAlongTrackOf(int current, int total);

  /// No description provided for @readAlongChapterOf.
  ///
  /// In en, this message translates to:
  /// **'Chapter {current} of {total}'**
  String readAlongChapterOf(int current, int total);

  /// No description provided for @readAlongStepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String readAlongStepOf(int current, int total);

  /// No description provided for @readAlongFirstRun.
  ///
  /// In en, this message translates to:
  /// **'First run for this language'**
  String get readAlongFirstRun;

  /// No description provided for @readAlongJustStarted.
  ///
  /// In en, this message translates to:
  /// **'Just started'**
  String get readAlongJustStarted;

  /// No description provided for @readAlongRunningFor.
  ///
  /// In en, this message translates to:
  /// **'Running for {duration}'**
  String readAlongRunningFor(String duration);

  /// No description provided for @readAlongStepAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get readAlongStepAudio;

  /// No description provided for @readAlongStepSpeech.
  ///
  /// In en, this message translates to:
  /// **'Speech'**
  String get readAlongStepSpeech;

  /// No description provided for @readAlongStepText.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get readAlongStepText;

  /// No description provided for @readAlongStepAlign.
  ///
  /// In en, this message translates to:
  /// **'Align'**
  String get readAlongStepAlign;

  /// No description provided for @readAlongStepCheck.
  ///
  /// In en, this message translates to:
  /// **'Check'**
  String get readAlongStepCheck;

  /// No description provided for @readAlongStepAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get readAlongStepAdd;

  /// No description provided for @readAlongReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for review'**
  String get readAlongReviewTitle;

  /// No description provided for @readAlongReviewMatched.
  ///
  /// In en, this message translates to:
  /// **'{percent} of the text matched the narration. Check it before adding it to the book.'**
  String readAlongReviewMatched(String percent);

  /// No description provided for @readAlongReviewPlain.
  ///
  /// In en, this message translates to:
  /// **'Check it before adding it to the book.'**
  String get readAlongReviewPlain;

  /// No description provided for @readAlongReviewWeb.
  ///
  /// In en, this message translates to:
  /// **'To leave chapters out and match again, open this book in BookOrbit on the web.'**
  String get readAlongReviewWeb;

  /// No description provided for @readAlongReviewExpires.
  ///
  /// In en, this message translates to:
  /// **'Thrown away on its own on {date} unless you review it.'**
  String readAlongReviewExpires(String date);

  /// No description provided for @readAlongAddAnyway.
  ///
  /// In en, this message translates to:
  /// **'Add it anyway'**
  String get readAlongAddAnyway;

  /// No description provided for @readAlongDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get readAlongDiscard;

  /// No description provided for @readAlongDiscardPrompt.
  ///
  /// In en, this message translates to:
  /// **'Discard this read along?'**
  String get readAlongDiscardPrompt;

  /// No description provided for @readAlongKeepIt.
  ///
  /// In en, this message translates to:
  /// **'Keep it'**
  String get readAlongKeepIt;

  /// No description provided for @readAlongReady.
  ///
  /// In en, this message translates to:
  /// **'Read along ready'**
  String get readAlongReady;

  /// No description provided for @readAlongReadyWarnings.
  ///
  /// In en, this message translates to:
  /// **'Read along ready, with warnings'**
  String get readAlongReadyWarnings;

  /// No description provided for @readAlongAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to this book as a new EPUB.'**
  String get readAlongAdded;

  /// No description provided for @readAlongReplaced.
  ///
  /// In en, this message translates to:
  /// **'Replaced the old read along. Reading spots carry over.'**
  String get readAlongReplaced;

  /// No description provided for @readAlongMatchedSentences.
  ///
  /// In en, this message translates to:
  /// **'{matched} of {total} sentences matched the narration'**
  String readAlongMatchedSentences(String matched, String total);

  /// No description provided for @readAlongAudioUsed.
  ///
  /// In en, this message translates to:
  /// **'{percent} of the audio used'**
  String readAlongAudioUsed(String percent);

  /// No description provided for @readAlongOutside.
  ///
  /// In en, this message translates to:
  /// **'Not in the narration, so left without audio: {chapters}.'**
  String readAlongOutside(String chapters);

  /// No description provided for @readAlongOutsideMore.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 more chapter} other{{count} more chapters}}'**
  String readAlongOutsideMore(int count);

  /// No description provided for @readAlongWarnUnaligned.
  ///
  /// In en, this message translates to:
  /// **'One or more audio tracks couldn\'t be matched.'**
  String get readAlongWarnUnaligned;

  /// No description provided for @readAlongWarnUnmatched.
  ///
  /// In en, this message translates to:
  /// **'A noticeable amount of the ebook text wasn\'t matched to the narration.'**
  String get readAlongWarnUnmatched;

  /// No description provided for @readAlongWarnInterpolated.
  ///
  /// In en, this message translates to:
  /// **'Some text timing was estimated between confident matches.'**
  String get readAlongWarnInterpolated;

  /// No description provided for @readAlongWarnDropped.
  ///
  /// In en, this message translates to:
  /// **'Some ebook text was left out of the highlighting.'**
  String get readAlongWarnDropped;

  /// No description provided for @readAlongFailed.
  ///
  /// In en, this message translates to:
  /// **'Read along failed'**
  String get readAlongFailed;

  /// No description provided for @readAlongCancelled.
  ///
  /// In en, this message translates to:
  /// **'Read along cancelled'**
  String get readAlongCancelled;

  /// No description provided for @readAlongDiscarded.
  ///
  /// In en, this message translates to:
  /// **'Read along thrown away'**
  String get readAlongDiscarded;

  /// No description provided for @readAlongNothingAdded.
  ///
  /// In en, this message translates to:
  /// **'Nothing was added to this book.'**
  String get readAlongNothingAdded;

  /// No description provided for @readAlongExpired.
  ///
  /// In en, this message translates to:
  /// **'It wasn\'t reviewed within 14 days, so nothing was added to this book.'**
  String get readAlongExpired;

  /// No description provided for @readAlongRetryUntil.
  ///
  /// In en, this message translates to:
  /// **'Retry picks up from the last finished step until {date}.'**
  String readAlongRetryUntil(String date);

  /// No description provided for @readAlongStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get readAlongStartOver;

  /// No description provided for @readAlongCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel read along'**
  String get readAlongCancel;

  /// No description provided for @readAlongCancelPrompt.
  ///
  /// In en, this message translates to:
  /// **'Cancel this read along?'**
  String get readAlongCancelPrompt;

  /// No description provided for @readAlongKeepRunning.
  ///
  /// In en, this message translates to:
  /// **'Keep running'**
  String get readAlongKeepRunning;

  /// No description provided for @readAlongErrorWorkerOffline.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit couldn\'t reach its read along worker.'**
  String get readAlongErrorWorkerOffline;

  /// No description provided for @readAlongErrorWorkerCrashed.
  ///
  /// In en, this message translates to:
  /// **'The read along worker stopped unexpectedly.'**
  String get readAlongErrorWorkerCrashed;

  /// No description provided for @readAlongErrorSourceMissing.
  ///
  /// In en, this message translates to:
  /// **'A picked file is no longer there.'**
  String get readAlongErrorSourceMissing;

  /// No description provided for @readAlongErrorSourceChanged.
  ///
  /// In en, this message translates to:
  /// **'A picked file changed after the job started.'**
  String get readAlongErrorSourceChanged;

  /// No description provided for @readAlongErrorInvalidSource.
  ///
  /// In en, this message translates to:
  /// **'The EPUB or audiobook couldn\'t be read.'**
  String get readAlongErrorInvalidSource;

  /// No description provided for @readAlongErrorLanguage.
  ///
  /// In en, this message translates to:
  /// **'The speech model doesn\'t know the picked language.'**
  String get readAlongErrorLanguage;

  /// No description provided for @readAlongErrorStorage.
  ///
  /// In en, this message translates to:
  /// **'There isn\'t enough free disk space on the worker to finish.'**
  String get readAlongErrorStorage;

  /// No description provided for @readAlongErrorAudio.
  ///
  /// In en, this message translates to:
  /// **'The audiobook couldn\'t be prepared.'**
  String get readAlongErrorAudio;

  /// No description provided for @readAlongErrorModel.
  ///
  /// In en, this message translates to:
  /// **'The speech model couldn\'t be downloaded.'**
  String get readAlongErrorModel;

  /// No description provided for @readAlongErrorListening.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition failed while listening to the narration.'**
  String get readAlongErrorListening;

  /// No description provided for @readAlongErrorMarkup.
  ///
  /// In en, this message translates to:
  /// **'The ebook text couldn\'t be prepared for matching.'**
  String get readAlongErrorMarkup;

  /// No description provided for @readAlongErrorAlignment.
  ///
  /// In en, this message translates to:
  /// **'The text couldn\'t be matched to the narration.'**
  String get readAlongErrorAlignment;

  /// No description provided for @readAlongErrorOutput.
  ///
  /// In en, this message translates to:
  /// **'The new EPUB failed its checks.'**
  String get readAlongErrorOutput;

  /// No description provided for @readAlongErrorPublish.
  ///
  /// In en, this message translates to:
  /// **'The new EPUB couldn\'t be added to this book.'**
  String get readAlongErrorPublish;

  /// No description provided for @readAlongErrorDiscarded.
  ///
  /// In en, this message translates to:
  /// **'It was thrown away at review.'**
  String get readAlongErrorDiscarded;

  /// No description provided for @readAlongErrorCancelled.
  ///
  /// In en, this message translates to:
  /// **'It was cancelled.'**
  String get readAlongErrorCancelled;

  /// No description provided for @readAlongErrorUnknown.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong while making the read along.'**
  String get readAlongErrorUnknown;

  /// No description provided for @fileInfoNoAudiobook.
  ///
  /// In en, this message translates to:
  /// **'No audiobook yet'**
  String get fileInfoNoAudiobook;

  /// No description provided for @fileInfoNoEbook.
  ///
  /// In en, this message translates to:
  /// **'No e-book yet'**
  String get fileInfoNoEbook;

  /// No description provided for @fileInfoRequestedBySomeone.
  ///
  /// In en, this message translates to:
  /// **'Requested by someone else'**
  String get fileInfoRequestedBySomeone;

  /// No description provided for @fileInfoOwnedSeparately.
  ///
  /// In en, this message translates to:
  /// **'In your library as a separate book'**
  String get fileInfoOwnedSeparately;

  /// No description provided for @fileInfoCopyPath.
  ///
  /// In en, this message translates to:
  /// **'Copy path'**
  String get fileInfoCopyPath;

  /// No description provided for @fileInfoSave.
  ///
  /// In en, this message translates to:
  /// **'Save a copy'**
  String get fileInfoSave;

  /// No description provided for @fileInfoSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t save the file'**
  String get fileInfoSaveFailed;

  /// No description provided for @fileInfoDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete file?'**
  String get fileInfoDeleteTitle;

  /// No description provided for @fileInfoDeletePrompt.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" will be deleted from the server. This can\'t be undone.'**
  String fileInfoDeletePrompt(String name);

  /// No description provided for @fileInfoDeleteLast.
  ///
  /// In en, this message translates to:
  /// **'It\'s the book\'s last audio or e-book file, so the book will show as missing.'**
  String get fileInfoDeleteLast;

  /// No description provided for @fileInfoDeleteNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to delete files'**
  String get fileInfoDeleteNotAllowed;

  /// No description provided for @chapterSourceEmbedded.
  ///
  /// In en, this message translates to:
  /// **'Read from the audio files'**
  String get chapterSourceEmbedded;

  /// No description provided for @chapterSourceTracks.
  ///
  /// In en, this message translates to:
  /// **'One chapter per audio file, not saved'**
  String get chapterSourceTracks;

  /// No description provided for @chapterSourceProvider.
  ///
  /// In en, this message translates to:
  /// **'From fetched metadata'**
  String get chapterSourceProvider;

  /// No description provided for @chapterSourceMigration.
  ///
  /// In en, this message translates to:
  /// **'Imported from Audiobookshelf'**
  String get chapterSourceMigration;

  /// No description provided for @chapterSourceManual.
  ///
  /// In en, this message translates to:
  /// **'Edited in BookOrbit'**
  String get chapterSourceManual;

  /// No description provided for @chapterSourceManualBy.
  ///
  /// In en, this message translates to:
  /// **'Edited by {name}'**
  String chapterSourceManualBy(String name);

  /// No description provided for @chapterSourceNone.
  ///
  /// In en, this message translates to:
  /// **'No chapters yet'**
  String get chapterSourceNone;

  /// No description provided for @chapterProtected.
  ///
  /// In en, this message translates to:
  /// **'Protected from rescans'**
  String get chapterProtected;

  /// No description provided for @chapterNotProtected.
  ///
  /// In en, this message translates to:
  /// **'A rescan can replace these'**
  String get chapterNotProtected;

  /// No description provided for @chapterProtectOnSave.
  ///
  /// In en, this message translates to:
  /// **'Protect from rescans'**
  String get chapterProtectOnSave;

  /// No description provided for @chapterGetFrom.
  ///
  /// In en, this message translates to:
  /// **'Get Chapters From'**
  String get chapterGetFrom;

  /// No description provided for @chapterFromFiles.
  ///
  /// In en, this message translates to:
  /// **'The audio files'**
  String get chapterFromFiles;

  /// No description provided for @chapterFromEbookToc.
  ///
  /// In en, this message translates to:
  /// **'The e-book\'s contents'**
  String get chapterFromEbookToc;

  /// No description provided for @chapterFromReadAlong.
  ///
  /// In en, this message translates to:
  /// **'The read along'**
  String get chapterFromReadAlong;

  /// No description provided for @chapterFromHistory.
  ///
  /// In en, this message translates to:
  /// **'Earlier versions'**
  String get chapterFromHistory;

  /// No description provided for @chapterHistoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Earlier versions'**
  String get chapterHistoryTitle;

  /// No description provided for @chapterHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Saved versions show up here.'**
  String get chapterHistoryEmpty;

  /// No description provided for @chapterHistoryBy.
  ///
  /// In en, this message translates to:
  /// **'{source} by {name}'**
  String chapterHistoryBy(String source, String name);

  /// No description provided for @chapterReadingFiles.
  ///
  /// In en, this message translates to:
  /// **'Reading the audio files...'**
  String get chapterReadingFiles;

  /// No description provided for @chapterRevertToFiles.
  ///
  /// In en, this message translates to:
  /// **'Revert to Files'**
  String get chapterRevertToFiles;

  /// No description provided for @chapterRevertTitle.
  ///
  /// In en, this message translates to:
  /// **'Go back to the chapters in the files?'**
  String get chapterRevertTitle;

  /// No description provided for @chapterRevertMessage.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit reads the chapters in the audio files again and stops protecting them from rescans. Unsaved edits are lost. The current list stays in the earlier versions.'**
  String get chapterRevertMessage;

  /// No description provided for @chapterReverted.
  ///
  /// In en, this message translates to:
  /// **'Chapters set back to the audio files'**
  String get chapterReverted;

  /// No description provided for @chapterWriteFiles.
  ///
  /// In en, this message translates to:
  /// **'Write to Files'**
  String get chapterWriteFiles;

  /// No description provided for @chapterWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Write the chapters into the audio files?'**
  String get chapterWriteTitle;

  /// No description provided for @chapterWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{This rewrites the book\'s audio file with these chapters.} other{This rewrites the book\'s {count} audio files with these chapters.}} The audio itself is copied unchanged. Phones that already downloaded the book keep their copy until it\'s downloaded again.'**
  String chapterWriteMessage(int count);

  /// No description provided for @chapterWriteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get chapterWriteConfirm;

  /// No description provided for @chapterWriting.
  ///
  /// In en, this message translates to:
  /// **'Writing the chapters into the audio files...'**
  String get chapterWriting;

  /// No description provided for @chapterWritten.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Chapters written into the audio file} other{Chapters written into all {count} audio files}}'**
  String chapterWritten(int count);

  /// No description provided for @chapterWrittenPartly.
  ///
  /// In en, this message translates to:
  /// **'Chapters written into {written} of {total} files. The rest were left as they were.'**
  String chapterWrittenPartly(int written, int total);

  /// No description provided for @chapterStaleTitle.
  ///
  /// In en, this message translates to:
  /// **'These chapters changed'**
  String get chapterStaleTitle;

  /// No description provided for @chapterStaleMessage.
  ///
  /// In en, this message translates to:
  /// **'Someone else saved these chapters after you opened them. Reload to see their version. Your edits stay until you do.'**
  String get chapterStaleMessage;

  /// No description provided for @chapterReload.
  ///
  /// In en, this message translates to:
  /// **'Reload'**
  String get chapterReload;

  /// No description provided for @chapterKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get chapterKeepEditing;

  /// No description provided for @matchExplicitYes.
  ///
  /// In en, this message translates to:
  /// **'Marked explicit'**
  String get matchExplicitYes;

  /// No description provided for @matchExplicitNo.
  ///
  /// In en, this message translates to:
  /// **'Not explicit'**
  String get matchExplicitNo;

  /// No description provided for @matchAbridgedYes.
  ///
  /// In en, this message translates to:
  /// **'Abridged'**
  String get matchAbridgedYes;

  /// No description provided for @matchAbridgedNo.
  ///
  /// In en, this message translates to:
  /// **'Unabridged'**
  String get matchAbridgedNo;

  /// No description provided for @boQuickMatchBody.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit looks up {count, plural, =1{this book} other{these {count} books}} and fills in what it finds, following its metadata settings.'**
  String boQuickMatchBody(int count);

  /// No description provided for @boQuickMatchIgnoreCache.
  ///
  /// In en, this message translates to:
  /// **'Ask every source again'**
  String get boQuickMatchIgnoreCache;

  /// No description provided for @boQuickMatchIgnoreCacheHint.
  ///
  /// In en, this message translates to:
  /// **'Skips saved answers. Slower, and uses more of each source\'s request limit.'**
  String get boQuickMatchIgnoreCacheHint;

  /// No description provided for @boAdminServerCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{None yet} =1{1 mail server} other{{count} mail servers}}'**
  String boAdminServerCount(int count);

  /// No description provided for @boEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Send by email'**
  String get boEmailTitle;

  /// No description provided for @boEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Devices, mail servers and templates for sending books'**
  String get boEmailSubtitle;

  /// No description provided for @boEmailTabDevices.
  ///
  /// In en, this message translates to:
  /// **'Devices'**
  String get boEmailTabDevices;

  /// No description provided for @boEmailTabServers.
  ///
  /// In en, this message translates to:
  /// **'Mail servers'**
  String get boEmailTabServers;

  /// No description provided for @boEmailTabTemplates.
  ///
  /// In en, this message translates to:
  /// **'Templates'**
  String get boEmailTabTemplates;

  /// No description provided for @boEmailTabHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get boEmailTabHistory;

  /// No description provided for @boEmailName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get boEmailName;

  /// No description provided for @boEmailDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete {name}?'**
  String boEmailDeleteTitle(String name);

  /// No description provided for @boEmailMakeDefault.
  ///
  /// In en, this message translates to:
  /// **'Make default'**
  String get boEmailMakeDefault;

  /// No description provided for @boEmailBadgeDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get boEmailBadgeDefault;

  /// No description provided for @boEmailBadgeShared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get boEmailBadgeShared;

  /// No description provided for @boEmailBadgeSystem.
  ///
  /// In en, this message translates to:
  /// **'Password resets'**
  String get boEmailBadgeSystem;

  /// No description provided for @boEmailBadgeBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built in'**
  String get boEmailBadgeBuiltIn;

  /// No description provided for @boEmailDevicesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No devices yet. Add your e-reader\'s email address to send it books.'**
  String get boEmailDevicesEmpty;

  /// No description provided for @boEmailAddDevice.
  ///
  /// In en, this message translates to:
  /// **'Add device'**
  String get boEmailAddDevice;

  /// No description provided for @boEmailNewDevice.
  ///
  /// In en, this message translates to:
  /// **'New device'**
  String get boEmailNewDevice;

  /// No description provided for @boEmailDeviceNameHint.
  ///
  /// In en, this message translates to:
  /// **'My Kindle'**
  String get boEmailDeviceNameHint;

  /// No description provided for @boEmailDeviceAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get boEmailDeviceAddress;

  /// No description provided for @boEmailDeviceType.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get boEmailDeviceType;

  /// No description provided for @boEmailDeviceNone.
  ///
  /// In en, this message translates to:
  /// **'Person or inbox'**
  String get boEmailDeviceNone;

  /// No description provided for @boEmailDeviceKindle.
  ///
  /// In en, this message translates to:
  /// **'Kindle'**
  String get boEmailDeviceKindle;

  /// No description provided for @boEmailDeviceKobo.
  ///
  /// In en, this message translates to:
  /// **'Kobo'**
  String get boEmailDeviceKobo;

  /// No description provided for @boEmailDeviceOther.
  ///
  /// In en, this message translates to:
  /// **'Other e-reader'**
  String get boEmailDeviceOther;

  /// No description provided for @boEmailKindleHint.
  ///
  /// In en, this message translates to:
  /// **'Kindle gets the subject \"convert\" and only takes EPUB and PDF by email.'**
  String get boEmailKindleHint;

  /// No description provided for @boEmailKindleApprove.
  ///
  /// In en, this message translates to:
  /// **'Kindle drops mail from addresses it doesn\'t know. In Amazon\'s Personal Document Settings, add {address} to the approved list.'**
  String boEmailKindleApprove(String address);

  /// No description provided for @boEmailKindleApproveNoServer.
  ///
  /// In en, this message translates to:
  /// **'Add a mail server first to see the address Kindle needs to approve.'**
  String get boEmailKindleApproveNoServer;

  /// No description provided for @boEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'Format'**
  String get boEmailFormat;

  /// No description provided for @boEmailFormatPrimary.
  ///
  /// In en, this message translates to:
  /// **'Book\'s main file'**
  String get boEmailFormatPrimary;

  /// No description provided for @boEmailFormatHint.
  ///
  /// In en, this message translates to:
  /// **'A book without this format gets its main file.'**
  String get boEmailFormatHint;

  /// No description provided for @boEmailReadAlong.
  ///
  /// In en, this message translates to:
  /// **'Read along books'**
  String get boEmailReadAlong;

  /// No description provided for @boEmailReadAlongAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get boEmailReadAlongAuto;

  /// No description provided for @boEmailReadAlongAutoHint.
  ///
  /// In en, this message translates to:
  /// **'Text only when a copy can be made, otherwise the original.'**
  String get boEmailReadAlongAutoHint;

  /// No description provided for @boEmailReadAlongText.
  ///
  /// In en, this message translates to:
  /// **'Text only'**
  String get boEmailReadAlongText;

  /// No description provided for @boEmailReadAlongTextHint.
  ///
  /// In en, this message translates to:
  /// **'Narration removed. Small enough for email.'**
  String get boEmailReadAlongTextHint;

  /// No description provided for @boEmailReadAlongOriginal.
  ///
  /// In en, this message translates to:
  /// **'With narration'**
  String get boEmailReadAlongOriginal;

  /// No description provided for @boEmailReadAlongOriginalHint.
  ///
  /// In en, this message translates to:
  /// **'Keeps the narration. Often 100 MB or more, over most mail servers\' limits.'**
  String get boEmailReadAlongOriginalHint;

  /// No description provided for @boEmailTemplate.
  ///
  /// In en, this message translates to:
  /// **'Template'**
  String get boEmailTemplate;

  /// No description provided for @boEmailTemplateYourDefault.
  ///
  /// In en, this message translates to:
  /// **'Your default'**
  String get boEmailTemplateYourDefault;

  /// No description provided for @boEmailTemplateKindleHint.
  ///
  /// In en, this message translates to:
  /// **'Kindle never shows the message, so it skips the template.'**
  String get boEmailTemplateKindleHint;

  /// No description provided for @boEmailDefaultDevice.
  ///
  /// In en, this message translates to:
  /// **'Default device'**
  String get boEmailDefaultDevice;

  /// No description provided for @boEmailDefaultDeviceHint.
  ///
  /// In en, this message translates to:
  /// **'Picked first when you send a book.'**
  String get boEmailDefaultDeviceHint;

  /// No description provided for @boEmailSendTest.
  ///
  /// In en, this message translates to:
  /// **'Send a test email'**
  String get boEmailSendTest;

  /// No description provided for @boEmailTestSubject.
  ///
  /// In en, this message translates to:
  /// **'Test email from Absorb'**
  String get boEmailTestSubject;

  /// No description provided for @boEmailTestBody.
  ///
  /// In en, this message translates to:
  /// **'This is a test from Absorb. If you can read it, books sent to {name} will arrive here too.'**
  String boEmailTestBody(String name);

  /// No description provided for @boEmailTestSent.
  ///
  /// In en, this message translates to:
  /// **'Test email sent to {name}'**
  String boEmailTestSent(String name);

  /// No description provided for @boEmailTestFailed.
  ///
  /// In en, this message translates to:
  /// **'The test email didn\'t go out: {error}'**
  String boEmailTestFailed(String error);

  /// No description provided for @boEmailDeleteDevice.
  ///
  /// In en, this message translates to:
  /// **'Delete device'**
  String get boEmailDeleteDevice;

  /// No description provided for @boEmailDeleteDeviceBody.
  ///
  /// In en, this message translates to:
  /// **'Its send history stays.'**
  String get boEmailDeleteDeviceBody;

  /// No description provided for @boEmailDeviceRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and an email address'**
  String get boEmailDeviceRequired;

  /// No description provided for @boEmailLastSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Last send failed'**
  String get boEmailLastSendFailed;

  /// No description provided for @boEmailGroups.
  ///
  /// In en, this message translates to:
  /// **'Groups'**
  String get boEmailGroups;

  /// No description provided for @boEmailGroupsHint.
  ///
  /// In en, this message translates to:
  /// **'Send to several devices at once.'**
  String get boEmailGroupsHint;

  /// No description provided for @boEmailNewGroup.
  ///
  /// In en, this message translates to:
  /// **'New group'**
  String get boEmailNewGroup;

  /// No description provided for @boEmailGroupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Book club'**
  String get boEmailGroupNameHint;

  /// No description provided for @boEmailGroupMembers.
  ///
  /// In en, this message translates to:
  /// **'Devices in this group'**
  String get boEmailGroupMembers;

  /// No description provided for @boEmailGroupMembersEmpty.
  ///
  /// In en, this message translates to:
  /// **'Add a device first.'**
  String get boEmailGroupMembersEmpty;

  /// No description provided for @boEmailGroupMemberCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No devices} =1{1 device} other{{count} devices}}'**
  String boEmailGroupMemberCount(int count);

  /// No description provided for @boEmailDeleteGroup.
  ///
  /// In en, this message translates to:
  /// **'Delete group'**
  String get boEmailDeleteGroup;

  /// No description provided for @boEmailDeleteGroupBody.
  ///
  /// In en, this message translates to:
  /// **'The devices in it stay.'**
  String get boEmailDeleteGroupBody;

  /// No description provided for @boEmailGroupRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a group name'**
  String get boEmailGroupRequired;

  /// No description provided for @boEmailServersEmptyManage.
  ///
  /// In en, this message translates to:
  /// **'No mail servers yet. Add one to start sending books.'**
  String get boEmailServersEmptyManage;

  /// No description provided for @boEmailServersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No mail servers yet. Ask an admin to add one.'**
  String get boEmailServersEmpty;

  /// No description provided for @boEmailAddServer.
  ///
  /// In en, this message translates to:
  /// **'Add mail server'**
  String get boEmailAddServer;

  /// No description provided for @boEmailNewServer.
  ///
  /// In en, this message translates to:
  /// **'New mail server'**
  String get boEmailNewServer;

  /// No description provided for @boEmailServerPresetOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get boEmailServerPresetOther;

  /// No description provided for @boEmailServerPresetHint.
  ///
  /// In en, this message translates to:
  /// **'A preset fills in the host, port and security. You can still change them.'**
  String get boEmailServerPresetHint;

  /// No description provided for @boEmailServerHost.
  ///
  /// In en, this message translates to:
  /// **'Host'**
  String get boEmailServerHost;

  /// No description provided for @boEmailServerPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get boEmailServerPort;

  /// No description provided for @boEmailServerSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get boEmailServerSecurity;

  /// No description provided for @boEmailServerSecurityNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get boEmailServerSecurityNone;

  /// No description provided for @boEmailServerSecurityHint.
  ///
  /// In en, this message translates to:
  /// **'STARTTLS on port 587, SSL/TLS on 465.'**
  String get boEmailServerSecurityHint;

  /// No description provided for @boEmailServerNeedsPassword.
  ///
  /// In en, this message translates to:
  /// **'Signs in with a password'**
  String get boEmailServerNeedsPassword;

  /// No description provided for @boEmailServerUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get boEmailServerUsername;

  /// No description provided for @boEmailServerPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get boEmailServerPassword;

  /// No description provided for @boEmailServerAppPassword.
  ///
  /// In en, this message translates to:
  /// **'App password'**
  String get boEmailServerAppPassword;

  /// No description provided for @boEmailServerPasswordKeep.
  ///
  /// In en, this message translates to:
  /// **'Saved. Type to replace it'**
  String get boEmailServerPasswordKeep;

  /// No description provided for @boEmailServerAppPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Gmail and iCloud need an app password, not your account password.'**
  String get boEmailServerAppPasswordHint;

  /// No description provided for @boEmailServerFromName.
  ///
  /// In en, this message translates to:
  /// **'From name'**
  String get boEmailServerFromName;

  /// No description provided for @boEmailServerFromAddress.
  ///
  /// In en, this message translates to:
  /// **'From address'**
  String get boEmailServerFromAddress;

  /// No description provided for @boEmailServerFromAddressHint.
  ///
  /// In en, this message translates to:
  /// **'Kindle owners need to approve this address.'**
  String get boEmailServerFromAddressHint;

  /// No description provided for @boEmailServerShare.
  ///
  /// In en, this message translates to:
  /// **'Share with everyone'**
  String get boEmailServerShare;

  /// No description provided for @boEmailServerShareHint.
  ///
  /// In en, this message translates to:
  /// **'Other people can send books through this server without seeing the password.'**
  String get boEmailServerShareHint;

  /// No description provided for @boEmailServerSystem.
  ///
  /// In en, this message translates to:
  /// **'Send password resets and sign-in links'**
  String get boEmailServerSystem;

  /// No description provided for @boEmailServerSystemHint.
  ///
  /// In en, this message translates to:
  /// **'The server BookOrbit uses for its own mail.'**
  String get boEmailServerSystemHint;

  /// No description provided for @boEmailServerVerifyTls.
  ///
  /// In en, this message translates to:
  /// **'Check the server\'s certificate'**
  String get boEmailServerVerifyTls;

  /// No description provided for @boEmailServerVerifyTlsHint.
  ///
  /// In en, this message translates to:
  /// **'Turn this off only for a server on your own network with a self-signed certificate.'**
  String get boEmailServerVerifyTlsHint;

  /// No description provided for @boEmailServerTest.
  ///
  /// In en, this message translates to:
  /// **'Test connection'**
  String get boEmailServerTest;

  /// No description provided for @boEmailServerTestSaveFirst.
  ///
  /// In en, this message translates to:
  /// **'Save first, then test'**
  String get boEmailServerTestSaveFirst;

  /// No description provided for @boEmailServerTestOk.
  ///
  /// In en, this message translates to:
  /// **'Connected'**
  String get boEmailServerTestOk;

  /// No description provided for @boEmailServerTestFailed.
  ///
  /// In en, this message translates to:
  /// **'Can\'t connect: {error}'**
  String boEmailServerTestFailed(String error);

  /// No description provided for @boEmailServerDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete mail server'**
  String get boEmailServerDelete;

  /// No description provided for @boEmailServerDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Everyone it\'s shared with loses it.'**
  String get boEmailServerDeleteBody;

  /// No description provided for @boEmailServerSystemFirst.
  ///
  /// In en, this message translates to:
  /// **'Turn off password resets on this server before deleting it.'**
  String get boEmailServerSystemFirst;

  /// No description provided for @boEmailServerRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and a host'**
  String get boEmailServerRequired;

  /// No description provided for @boEmailServerNotYours.
  ///
  /// In en, this message translates to:
  /// **'Someone else added this server. Only they can change it.'**
  String get boEmailServerNotYours;

  /// No description provided for @boEmailTemplatesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No templates yet.'**
  String get boEmailTemplatesEmpty;

  /// No description provided for @boEmailNewTemplate.
  ///
  /// In en, this message translates to:
  /// **'New template'**
  String get boEmailNewTemplate;

  /// No description provided for @boEmailTemplateSubject.
  ///
  /// In en, this message translates to:
  /// **'Subject'**
  String get boEmailTemplateSubject;

  /// No description provided for @boEmailTemplateMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get boEmailTemplateMessage;

  /// No description provided for @boEmailTemplateInsert.
  ///
  /// In en, this message translates to:
  /// **'Insert'**
  String get boEmailTemplateInsert;

  /// No description provided for @boEmailTemplateInsertHint.
  ///
  /// In en, this message translates to:
  /// **'Goes in where the cursor is. Details a book doesn\'t have print nothing.'**
  String get boEmailTemplateInsertHint;

  /// No description provided for @boEmailVarBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get boEmailVarBook;

  /// No description provided for @boEmailVarFile.
  ///
  /// In en, this message translates to:
  /// **'File'**
  String get boEmailVarFile;

  /// No description provided for @boEmailVarOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get boEmailVarOther;

  /// No description provided for @boEmailTemplatePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get boEmailTemplatePreview;

  /// No description provided for @boEmailTemplatePreviewNone.
  ///
  /// In en, this message translates to:
  /// **'Send a book once to preview a template with it.'**
  String get boEmailTemplatePreviewNone;

  /// No description provided for @boEmailTemplateAttached.
  ///
  /// In en, this message translates to:
  /// **'Attached: {name}'**
  String boEmailTemplateAttached(String name);

  /// No description provided for @boEmailTemplateBuiltIn.
  ///
  /// In en, this message translates to:
  /// **'Built in. Only an admin can change it.'**
  String get boEmailTemplateBuiltIn;

  /// No description provided for @boEmailTemplateKindleNote.
  ///
  /// In en, this message translates to:
  /// **'Kindle never shows a template. It always gets the subject \"convert\".'**
  String get boEmailTemplateKindleNote;

  /// No description provided for @boEmailTemplateDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete template'**
  String get boEmailTemplateDelete;

  /// No description provided for @boEmailTemplateDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'Devices that use it go back to your default template.'**
  String get boEmailTemplateDeleteBody;

  /// No description provided for @boEmailTemplateRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a name and a subject'**
  String get boEmailTemplateRequired;

  /// No description provided for @boEmailHistoryEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing sent yet.'**
  String get boEmailHistoryEmpty;

  /// No description provided for @boEmailHistoryAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get boEmailHistoryAll;

  /// No description provided for @boEmailHistoryEveryone.
  ///
  /// In en, this message translates to:
  /// **'Everyone'**
  String get boEmailHistoryEveryone;

  /// No description provided for @boEmailStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get boEmailStatusSent;

  /// No description provided for @boEmailStatusSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get boEmailStatusSending;

  /// No description provided for @boEmailStatusRetrying.
  ///
  /// In en, this message translates to:
  /// **'Trying again ({attempt})'**
  String boEmailStatusRetrying(int attempt);

  /// No description provided for @boEmailStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get boEmailStatusFailed;

  /// No description provided for @boEmailTo.
  ///
  /// In en, this message translates to:
  /// **'To {name}'**
  String boEmailTo(String name);

  /// No description provided for @boEmailResend.
  ///
  /// In en, this message translates to:
  /// **'Send again'**
  String get boEmailResend;

  /// No description provided for @boEmailResent.
  ///
  /// In en, this message translates to:
  /// **'Sending again'**
  String get boEmailResent;

  /// No description provided for @boEmailForget.
  ///
  /// In en, this message translates to:
  /// **'Remove from history'**
  String get boEmailForget;

  /// No description provided for @boEmailLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get boEmailLoadMore;

  /// No description provided for @boEmailUnknownBook.
  ///
  /// In en, this message translates to:
  /// **'Deleted book'**
  String get boEmailUnknownBook;

  /// No description provided for @boEmailSendNoServer.
  ///
  /// In en, this message translates to:
  /// **'No mail server is set up on this server yet.'**
  String get boEmailSendNoServer;

  /// No description provided for @boEmailSendAskAdmin.
  ///
  /// In en, this message translates to:
  /// **'Ask an admin to add one.'**
  String get boEmailSendAskAdmin;

  /// No description provided for @boEmailSendNoDevices.
  ///
  /// In en, this message translates to:
  /// **'Add a device to send this book to.'**
  String get boEmailSendNoDevices;

  /// No description provided for @boEmailSendOptions.
  ///
  /// In en, this message translates to:
  /// **'Options'**
  String get boEmailSendOptions;

  /// No description provided for @boEmailSendFormatEach.
  ///
  /// In en, this message translates to:
  /// **'Each device\'s own'**
  String get boEmailSendFormatEach;

  /// No description provided for @boEmailSendServer.
  ///
  /// In en, this message translates to:
  /// **'Mail server'**
  String get boEmailSendServer;

  /// No description provided for @boEmailSendButton.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get boEmailSendButton;

  /// No description provided for @boEmailSendGets.
  ///
  /// In en, this message translates to:
  /// **'Gets {format} · {size}'**
  String boEmailSendGets(String format, String size);

  /// No description provided for @boEmailSendMissing.
  ///
  /// In en, this message translates to:
  /// **'No {format}, gets the {got}'**
  String boEmailSendMissing(String format, String got);

  /// No description provided for @boEmailSendKindleRejects.
  ///
  /// In en, this message translates to:
  /// **'Kindle doesn\'t take {format} by email'**
  String boEmailSendKindleRejects(String format);

  /// No description provided for @boEmailSendOverKindle.
  ///
  /// In en, this message translates to:
  /// **'{size}, over Kindle\'s 50 MB limit'**
  String boEmailSendOverKindle(String size);

  /// No description provided for @boEmailSendOverGmail.
  ///
  /// In en, this message translates to:
  /// **'{size}, over Gmail\'s 25 MB limit'**
  String boEmailSendOverGmail(String size);

  /// No description provided for @boEmailSendTextOnly.
  ///
  /// In en, this message translates to:
  /// **'Gets the text only EPUB, narration left out'**
  String get boEmailSendTextOnly;

  /// No description provided for @boEmailSendNarrated.
  ///
  /// In en, this message translates to:
  /// **'Gets the narrated copy · {size}'**
  String boEmailSendNarrated(String size);

  /// No description provided for @boEmailSendHanding.
  ///
  /// In en, this message translates to:
  /// **'Sending through {server}'**
  String boEmailSendHanding(String server);

  /// No description provided for @boEmailSendAccepted.
  ///
  /// In en, this message translates to:
  /// **'Sent through {server}'**
  String boEmailSendAccepted(String server);

  /// No description provided for @boEmailSendFailedLine.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t send: {error}'**
  String boEmailSendFailedLine(String error);

  /// No description provided for @boEmailSendStillGoing.
  ///
  /// In en, this message translates to:
  /// **'Still sending. You\'ll get a notification when it\'s done.'**
  String get boEmailSendStillGoing;

  /// No description provided for @boEmailKindleOriginal.
  ///
  /// In en, this message translates to:
  /// **'A Kindle can\'t take the narrated copy. Set it to text only.'**
  String get boEmailKindleOriginal;

  /// No description provided for @boEmailNoCopy.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make a copy without the narration.'**
  String get boEmailNoCopy;

  /// No description provided for @boForgotLink.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get boForgotLink;

  /// No description provided for @boForgotTitle.
  ///
  /// In en, this message translates to:
  /// **'Reset your password'**
  String get boForgotTitle;

  /// No description provided for @boForgotBody.
  ///
  /// In en, this message translates to:
  /// **'Enter the email on your account and the server will send you a link to choose a new password.'**
  String get boForgotBody;

  /// No description provided for @boForgotSend.
  ///
  /// In en, this message translates to:
  /// **'Send link'**
  String get boForgotSend;

  /// No description provided for @boForgotSent.
  ///
  /// In en, this message translates to:
  /// **'If that email is on an account, a link is on its way. Open it to choose a new password, then sign in here.'**
  String get boForgotSent;

  /// No description provided for @boForgotNotSetUp.
  ///
  /// In en, this message translates to:
  /// **'This server isn\'t set up to send email. Ask whoever runs it for a password link.'**
  String get boForgotNotSetUp;

  /// No description provided for @boForgotTooMany.
  ///
  /// In en, this message translates to:
  /// **'Too many tries. Wait a while and try again.'**
  String get boForgotTooMany;

  /// No description provided for @boActivityTitle.
  ///
  /// In en, this message translates to:
  /// **'Reading activity'**
  String get boActivityTitle;

  /// No description provided for @boActivityPrivate.
  ///
  /// In en, this message translates to:
  /// **'Keeps their reading activity private'**
  String get boActivityPrivate;

  /// No description provided for @boActivitySharesSummary.
  ///
  /// In en, this message translates to:
  /// **'Shares a summary. They can see when you view it.'**
  String get boActivitySharesSummary;

  /// No description provided for @boActivitySharesDetails.
  ///
  /// In en, this message translates to:
  /// **'Shares details, including books. They can see when you view it.'**
  String get boActivitySharesDetails;

  /// No description provided for @boActivityNotice.
  ///
  /// In en, this message translates to:
  /// **'This person can see that you viewed this.'**
  String get boActivityNotice;

  /// No description provided for @boActivityNowPrivate.
  ///
  /// In en, this message translates to:
  /// **'This person isn\'t sharing their reading activity anymore.'**
  String get boActivityNowPrivate;

  /// No description provided for @boActivityLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load reading activity.'**
  String get boActivityLoadFailed;

  /// No description provided for @boActivityEmpty.
  ///
  /// In en, this message translates to:
  /// **'No reading in this period'**
  String get boActivityEmpty;

  /// No description provided for @boActivityReadingTime.
  ///
  /// In en, this message translates to:
  /// **'Reading time'**
  String get boActivityReadingTime;

  /// No description provided for @boActivitySessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions'**
  String get boActivitySessions;

  /// No description provided for @boActivityActiveDays.
  ///
  /// In en, this message translates to:
  /// **'Active days'**
  String get boActivityActiveDays;

  /// No description provided for @boActivityStarted.
  ///
  /// In en, this message translates to:
  /// **'Books started'**
  String get boActivityStarted;

  /// No description provided for @boActivityFinished.
  ///
  /// In en, this message translates to:
  /// **'Books finished'**
  String get boActivityFinished;

  /// No description provided for @boActivityTrend.
  ///
  /// In en, this message translates to:
  /// **'Daily reading'**
  String get boActivityTrend;

  /// No description provided for @boActivitySources.
  ///
  /// In en, this message translates to:
  /// **'Read on'**
  String get boActivitySources;

  /// No description provided for @boActivityFormats.
  ///
  /// In en, this message translates to:
  /// **'Formats'**
  String get boActivityFormats;

  /// No description provided for @boActivityGenres.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get boActivityGenres;

  /// No description provided for @boActivityTopBooks.
  ///
  /// In en, this message translates to:
  /// **'Most read'**
  String get boActivityTopBooks;

  /// No description provided for @boActivityRecentBooks.
  ///
  /// In en, this message translates to:
  /// **'Recently read'**
  String get boActivityRecentBooks;

  /// No description provided for @boActivityTopAuthors.
  ///
  /// In en, this message translates to:
  /// **'Top authors'**
  String get boActivityTopAuthors;

  /// No description provided for @boActivityTopGenres.
  ///
  /// In en, this message translates to:
  /// **'Top genres'**
  String get boActivityTopGenres;

  /// No description provided for @boActivityTopSeries.
  ///
  /// In en, this message translates to:
  /// **'Top series'**
  String get boActivityTopSeries;

  /// No description provided for @boActivityTopNarrators.
  ///
  /// In en, this message translates to:
  /// **'Top narrators'**
  String get boActivityTopNarrators;

  /// No description provided for @boActivityUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled book'**
  String get boActivityUntitled;

  /// No description provided for @boActivitySourceWeb.
  ///
  /// In en, this message translates to:
  /// **'Web reader'**
  String get boActivitySourceWeb;

  /// No description provided for @boActivitySourceIos.
  ///
  /// In en, this message translates to:
  /// **'iOS app'**
  String get boActivitySourceIos;

  /// No description provided for @boActivitySourceWatch.
  ///
  /// In en, this message translates to:
  /// **'Apple Watch'**
  String get boActivitySourceWatch;

  /// No description provided for @boActivitySourceAndroid.
  ///
  /// In en, this message translates to:
  /// **'Android app'**
  String get boActivitySourceAndroid;

  /// No description provided for @boActivitySourceManual.
  ///
  /// In en, this message translates to:
  /// **'Manual'**
  String get boActivitySourceManual;

  /// No description provided for @boActivitySourceUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get boActivitySourceUnknown;

  /// No description provided for @boActivityGenreSciFi.
  ///
  /// In en, this message translates to:
  /// **'Science fiction'**
  String get boActivityGenreSciFi;

  /// No description provided for @boActivityGenreFantasy.
  ///
  /// In en, this message translates to:
  /// **'Fantasy'**
  String get boActivityGenreFantasy;

  /// No description provided for @boActivityGenreMystery.
  ///
  /// In en, this message translates to:
  /// **'Mystery and thriller'**
  String get boActivityGenreMystery;

  /// No description provided for @boActivityGenreRomance.
  ///
  /// In en, this message translates to:
  /// **'Romance'**
  String get boActivityGenreRomance;

  /// No description provided for @boActivityGenreHorror.
  ///
  /// In en, this message translates to:
  /// **'Horror'**
  String get boActivityGenreHorror;

  /// No description provided for @boActivityGenreHistory.
  ///
  /// In en, this message translates to:
  /// **'History and biography'**
  String get boActivityGenreHistory;

  /// No description provided for @boActivityGenreScience.
  ///
  /// In en, this message translates to:
  /// **'Science and technology'**
  String get boActivityGenreScience;

  /// No description provided for @boActivityGenreBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business and economics'**
  String get boActivityGenreBusiness;

  /// No description provided for @boActivityGenreSelf.
  ///
  /// In en, this message translates to:
  /// **'Self-development'**
  String get boActivityGenreSelf;

  /// No description provided for @boActivityGenreSociety.
  ///
  /// In en, this message translates to:
  /// **'Society and culture'**
  String get boActivityGenreSociety;

  /// No description provided for @boActivityGenreChildren.
  ///
  /// In en, this message translates to:
  /// **'Children and young adult'**
  String get boActivityGenreChildren;

  /// No description provided for @boActivityGenreComics.
  ///
  /// In en, this message translates to:
  /// **'Comics and graphic novels'**
  String get boActivityGenreComics;

  /// No description provided for @boActivityGenrePoetry.
  ///
  /// In en, this message translates to:
  /// **'Poetry'**
  String get boActivityGenrePoetry;

  /// No description provided for @boActivityGenreOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get boActivityGenreOther;

  /// No description provided for @boActivityDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String boActivityDays(int count);

  /// No description provided for @boActivityMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} min'**
  String boActivityMinutes(int count);

  /// No description provided for @boActivityHours.
  ///
  /// In en, this message translates to:
  /// **'{count} h'**
  String boActivityHours(double count);

  /// No description provided for @loginBoKeyOrLink.
  ///
  /// In en, this message translates to:
  /// **'API key or magic link'**
  String get loginBoKeyOrLink;

  /// No description provided for @loginBoKeyOrLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Sign in with an API key from BookOrbit, a magic link, or paste a password link to set your password.'**
  String get loginBoKeyOrLinkDescription;

  /// No description provided for @boPermLibraryMergeBooks.
  ///
  /// In en, this message translates to:
  /// **'Merge and link books'**
  String get boPermLibraryMergeBooks;

  /// No description provided for @boPermLibraryGenerateReadAloud.
  ///
  /// In en, this message translates to:
  /// **'Generate read-aloud books'**
  String get boPermLibraryGenerateReadAloud;

  /// No description provided for @boPermLibraryGenerateStoryGuide.
  ///
  /// In en, this message translates to:
  /// **'Build story guides'**
  String get boPermLibraryGenerateStoryGuide;

  /// No description provided for @boPermDiscoverExternal.
  ///
  /// In en, this message translates to:
  /// **'Discover books beyond the library'**
  String get boPermDiscoverExternal;

  /// No description provided for @boPermApiKeys.
  ///
  /// In en, this message translates to:
  /// **'Create API keys'**
  String get boPermApiKeys;

  /// No description provided for @boAdminApiKeysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow keys on this server and cap how long they last'**
  String get boAdminApiKeysSubtitle;

  /// No description provided for @boAccountApiKeysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keys that sign in without your password'**
  String get boAccountApiKeysSubtitle;

  /// No description provided for @boAccountKeySession.
  ///
  /// In en, this message translates to:
  /// **'Signed in with an API key'**
  String get boAccountKeySession;

  /// No description provided for @boAccountKeySessionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Changing your password or keys asks for a password sign-in first'**
  String get boAccountKeySessionSubtitle;

  /// No description provided for @boAccountKeyReadOnly.
  ///
  /// In en, this message translates to:
  /// **'This key is read only, so nothing you do is saved to the server'**
  String get boAccountKeyReadOnly;

  /// No description provided for @boUserApiKeysSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Issue a key that signs this person in to Absorb, or revoke theirs'**
  String get boUserApiKeysSubtitle;

  /// No description provided for @boApiKeysTitle.
  ///
  /// In en, this message translates to:
  /// **'API keys'**
  String get boApiKeysTitle;

  /// No description provided for @boApiKeysForUser.
  ///
  /// In en, this message translates to:
  /// **'API keys for {name}'**
  String boApiKeysForUser(String name);

  /// No description provided for @boApiKeysIntro.
  ///
  /// In en, this message translates to:
  /// **'A key signs in without your password, for a script or another Absorb. It can do no more than you can, and you can narrow it further.'**
  String get boApiKeysIntro;

  /// No description provided for @boApiKeysIntroAdmin.
  ///
  /// In en, this message translates to:
  /// **'A key signs {name} in without their password. It can do no more than they can, and runs as them.'**
  String boApiKeysIntroAdmin(String name);

  /// No description provided for @boApiKeysDisabled.
  ///
  /// In en, this message translates to:
  /// **'API keys are turned off on this server'**
  String get boApiKeysDisabled;

  /// No description provided for @boApiKeysNoPermission.
  ///
  /// In en, this message translates to:
  /// **'Your account is not allowed to create API keys. An administrator can grant that, or issue one for you.'**
  String get boApiKeysNoPermission;

  /// No description provided for @boApiKeysLimit.
  ///
  /// In en, this message translates to:
  /// **'A person can have {count} active keys at most. Revoke one to make room.'**
  String boApiKeysLimit(int count);

  /// No description provided for @boApiKeysEmpty.
  ///
  /// In en, this message translates to:
  /// **'No API keys yet'**
  String get boApiKeysEmpty;

  /// No description provided for @boApiKeyCreate.
  ///
  /// In en, this message translates to:
  /// **'New key'**
  String get boApiKeyCreate;

  /// No description provided for @boApiKeyIssue.
  ///
  /// In en, this message translates to:
  /// **'Issue a key'**
  String get boApiKeyIssue;

  /// No description provided for @boApiKeyIssueFor.
  ///
  /// In en, this message translates to:
  /// **'Issue a key for {name}'**
  String boApiKeyIssueFor(String name);

  /// No description provided for @boApiKeyCreateHint.
  ///
  /// In en, this message translates to:
  /// **'The key is shown once, right after it is made.'**
  String get boApiKeyCreateHint;

  /// No description provided for @boApiKeyName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get boApiKeyName;

  /// No description provided for @boApiKeyNameHint.
  ///
  /// In en, this message translates to:
  /// **'What is this key for?'**
  String get boApiKeyNameHint;

  /// No description provided for @boApiKeyAccess.
  ///
  /// In en, this message translates to:
  /// **'Access'**
  String get boApiKeyAccess;

  /// No description provided for @boApiKeyAccessRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get boApiKeyAccessRead;

  /// No description provided for @boApiKeyAccessWrite.
  ///
  /// In en, this message translates to:
  /// **'Read and write'**
  String get boApiKeyAccessWrite;

  /// No description provided for @boApiKeyAccessReadHint.
  ///
  /// In en, this message translates to:
  /// **'Can look things up but change nothing. Absorb cannot save progress with a read key.'**
  String get boApiKeyAccessReadHint;

  /// No description provided for @boApiKeyAccessWriteHint.
  ///
  /// In en, this message translates to:
  /// **'What Absorb needs to save progress, bookmarks and settings.'**
  String get boApiKeyAccessWriteHint;

  /// No description provided for @boApiKeyExpires.
  ///
  /// In en, this message translates to:
  /// **'Expires'**
  String get boApiKeyExpires;

  /// No description provided for @boApiKeyExpiryNever.
  ///
  /// In en, this message translates to:
  /// **'Never'**
  String get boApiKeyExpiryNever;

  /// No description provided for @boApiKeyExpiryDays.
  ///
  /// In en, this message translates to:
  /// **'{count} days'**
  String boApiKeyExpiryDays(int count);

  /// No description provided for @boApiKeyExpiryCapped.
  ///
  /// In en, this message translates to:
  /// **'This server caps keys at {count} days.'**
  String boApiKeyExpiryCapped(int count);

  /// No description provided for @boApiKeyAdmin.
  ///
  /// In en, this message translates to:
  /// **'Administrator access'**
  String get boApiKeyAdmin;

  /// No description provided for @boApiKeyAdminHint.
  ///
  /// In en, this message translates to:
  /// **'The key can do everything an administrator can. It cannot be limited to libraries.'**
  String get boApiKeyAdminHint;

  /// No description provided for @boApiKeyPermissions.
  ///
  /// In en, this message translates to:
  /// **'Permissions'**
  String get boApiKeyPermissions;

  /// No description provided for @boApiKeyPermissionsHint.
  ///
  /// In en, this message translates to:
  /// **'Pick what the key may use. With none, it can still read the libraries and personal data.'**
  String get boApiKeyPermissionsHint;

  /// No description provided for @boApiKeyAdminHasAll.
  ///
  /// In en, this message translates to:
  /// **'An administrator key has every permission.'**
  String get boApiKeyAdminHasAll;

  /// No description provided for @boApiKeyNoGrantable.
  ///
  /// In en, this message translates to:
  /// **'The account has no permissions a key could carry.'**
  String get boApiKeyNoGrantable;

  /// No description provided for @boApiKeyLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get boApiKeyLibraries;

  /// No description provided for @boApiKeyAllLibraries.
  ///
  /// In en, this message translates to:
  /// **'All libraries'**
  String get boApiKeyAllLibraries;

  /// No description provided for @boApiKeyRename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get boApiKeyRename;

  /// No description provided for @boApiKeyRegenerate.
  ///
  /// In en, this message translates to:
  /// **'Regenerate'**
  String get boApiKeyRegenerate;

  /// No description provided for @boApiKeyRegenerateTitle.
  ///
  /// In en, this message translates to:
  /// **'Regenerate this key?'**
  String get boApiKeyRegenerateTitle;

  /// No description provided for @boApiKeyRegenerateBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" gets a new secret and the old one stops working at once. Anything using the old one has to be updated.'**
  String boApiKeyRegenerateBody(String name);

  /// No description provided for @boApiKeyRevoke.
  ///
  /// In en, this message translates to:
  /// **'Revoke'**
  String get boApiKeyRevoke;

  /// No description provided for @boApiKeyRevokeTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke this key?'**
  String get boApiKeyRevokeTitle;

  /// No description provided for @boApiKeyRevokeBody.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" stops working at once. Anything signed in with it is signed out.'**
  String boApiKeyRevokeBody(String name);

  /// No description provided for @boApiKeyRevoked.
  ///
  /// In en, this message translates to:
  /// **'Key revoked'**
  String get boApiKeyRevoked;

  /// No description provided for @boApiKeyRevokeAll.
  ///
  /// In en, this message translates to:
  /// **'Revoke all'**
  String get boApiKeyRevokeAll;

  /// No description provided for @boApiKeyRevokeAllTitle.
  ///
  /// In en, this message translates to:
  /// **'Revoke every key?'**
  String get boApiKeyRevokeAllTitle;

  /// No description provided for @boApiKeyRevokeAllBody.
  ///
  /// In en, this message translates to:
  /// **'{count} keys stop working at once. Anything signed in with them is signed out.'**
  String boApiKeyRevokeAllBody(int count);

  /// No description provided for @boApiKeyRevokedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} keys revoked'**
  String boApiKeyRevokedCount(int count);

  /// No description provided for @boApiKeyRevokedOn.
  ///
  /// In en, this message translates to:
  /// **'Revoked {date}'**
  String boApiKeyRevokedOn(String date);

  /// No description provided for @boApiKeyExpiredOn.
  ///
  /// In en, this message translates to:
  /// **'Expired {date}'**
  String boApiKeyExpiredOn(String date);

  /// No description provided for @boApiKeyExpiresSoon.
  ///
  /// In en, this message translates to:
  /// **'Expires soon, on {date}'**
  String boApiKeyExpiresSoon(String date);

  /// No description provided for @boApiKeyExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {date}'**
  String boApiKeyExpiresOn(String date);

  /// No description provided for @boApiKeyNeverExpires.
  ///
  /// In en, this message translates to:
  /// **'Never expires'**
  String get boApiKeyNeverExpires;

  /// No description provided for @boApiKeyNeverUsed.
  ///
  /// In en, this message translates to:
  /// **'Never used'**
  String get boApiKeyNeverUsed;

  /// No description provided for @boApiKeyLastUsed.
  ///
  /// In en, this message translates to:
  /// **'Last used {date}'**
  String boApiKeyLastUsed(String date);

  /// No description provided for @boApiKeyLastUsedFrom.
  ///
  /// In en, this message translates to:
  /// **'Last used {date} from {ip}'**
  String boApiKeyLastUsedFrom(String date, String ip);

  /// No description provided for @boApiKeyLibrariesOnly.
  ///
  /// In en, this message translates to:
  /// **'Only {names}'**
  String boApiKeyLibrariesOnly(String names);

  /// No description provided for @boApiKeyIssuedBy.
  ///
  /// In en, this message translates to:
  /// **'Issued by {name}'**
  String boApiKeyIssuedBy(String name);

  /// No description provided for @boApiKeyAdminBadge.
  ///
  /// In en, this message translates to:
  /// **'Admin'**
  String get boApiKeyAdminBadge;

  /// No description provided for @boApiKeyExpiringBadge.
  ///
  /// In en, this message translates to:
  /// **'Expiring'**
  String get boApiKeyExpiringBadge;

  /// No description provided for @boApiKeyExpiredBadge.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get boApiKeyExpiredBadge;

  /// No description provided for @boApiKeyRevokedBadge.
  ///
  /// In en, this message translates to:
  /// **'Revoked'**
  String get boApiKeyRevokedBadge;

  /// No description provided for @boApiKeyRevealHint.
  ///
  /// In en, this message translates to:
  /// **'Copy it now or send it to the other device. It is not shown again.'**
  String get boApiKeyRevealHint;

  /// No description provided for @boApiKeyCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy key'**
  String get boApiKeyCopy;

  /// No description provided for @boApiKeyCopied.
  ///
  /// In en, this message translates to:
  /// **'Key copied'**
  String get boApiKeyCopied;

  /// No description provided for @boApiKeySignInElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Sign in on another device'**
  String get boApiKeySignInElsewhere;

  /// No description provided for @boApiKeyRevealWarning.
  ///
  /// In en, this message translates to:
  /// **'This is the only time the key is shown. If it is lost, regenerate it.'**
  String get boApiKeyRevealWarning;

  /// No description provided for @boApiKeyShareDescription.
  ///
  /// In en, this message translates to:
  /// **'Open this link or scan the QR code on the other device to sign in to Absorb as {username} with this key.'**
  String boApiKeyShareDescription(String username);

  /// No description provided for @boApiKeyShareWarning.
  ///
  /// In en, this message translates to:
  /// **'Anyone with this link can use the key \"{name}\" until it is revoked.'**
  String boApiKeyShareWarning(String name);

  /// No description provided for @boApiKeyErrorExpiryCap.
  ///
  /// In en, this message translates to:
  /// **'That lifetime is longer than this server allows'**
  String get boApiKeyErrorExpiryCap;

  /// No description provided for @boApiKeyErrorOwner.
  ///
  /// In en, this message translates to:
  /// **'This account cannot hold keys right now: it is suspended or not allowed to create them'**
  String get boApiKeyErrorOwner;

  /// No description provided for @boApiKeyErrorAdminLibraries.
  ///
  /// In en, this message translates to:
  /// **'An administrator key cannot be limited to libraries'**
  String get boApiKeyErrorAdminLibraries;

  /// No description provided for @boApiKeyErrorScope.
  ///
  /// In en, this message translates to:
  /// **'The key asked for more than its owner has'**
  String get boApiKeyErrorScope;

  /// No description provided for @boApiKeyErrorKeySession.
  ///
  /// In en, this message translates to:
  /// **'Keys cannot be managed from a session that signed in with a key'**
  String get boApiKeyErrorKeySession;

  /// No description provided for @boPasswordSessionTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get boPasswordSessionTitle;

  /// No description provided for @boPasswordSessionBody.
  ///
  /// In en, this message translates to:
  /// **'BookOrbit doesn\'t let an API key do this. Sign in once and Absorb keeps it for next time.'**
  String get boPasswordSessionBody;

  /// No description provided for @boPasswordSessionSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get boPasswordSessionSignIn;

  /// No description provided for @boPasswordSessionWith.
  ///
  /// In en, this message translates to:
  /// **'Sign in with {provider}'**
  String boPasswordSessionWith(String provider);

  /// No description provided for @boPasswordSessionWrongPassword.
  ///
  /// In en, this message translates to:
  /// **'That password didn\'t work'**
  String get boPasswordSessionWrongPassword;

  /// No description provided for @boPasswordSessionOtherAccount.
  ///
  /// In en, this message translates to:
  /// **'That\'s a different account'**
  String get boPasswordSessionOtherAccount;

  /// No description provided for @boPasswordSessionFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t sign in'**
  String get boPasswordSessionFailed;

  /// No description provided for @boPasswordSessionNoMethods.
  ///
  /// In en, this message translates to:
  /// **'This server has no password or single sign-on to sign in with'**
  String get boPasswordSessionNoMethods;

  /// No description provided for @boPasswordSessionUsed.
  ///
  /// In en, this message translates to:
  /// **'Using your password sign-in'**
  String get boPasswordSessionUsed;

  /// No description provided for @boPasswordSessionUsedWith.
  ///
  /// In en, this message translates to:
  /// **'Using your {provider} sign-in'**
  String boPasswordSessionUsedWith(String provider);

  /// No description provided for @boPasswordSessionNeeded.
  ///
  /// In en, this message translates to:
  /// **'This needs a password sign-in'**
  String get boPasswordSessionNeeded;

  /// No description provided for @coverNotSavedYet.
  ///
  /// In en, this message translates to:
  /// **'Tap Save to use this cover'**
  String get coverNotSavedYet;

  /// No description provided for @boApiKeySettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'API key settings saved'**
  String get boApiKeySettingsSaved;

  /// No description provided for @boApiKeySettingsIntro.
  ///
  /// In en, this message translates to:
  /// **'These apply to every key on the server.'**
  String get boApiKeySettingsIntro;

  /// No description provided for @boApiKeySettingsEnabled.
  ///
  /// In en, this message translates to:
  /// **'Allow API keys'**
  String get boApiKeySettingsEnabled;

  /// No description provided for @boApiKeySettingsEnabledHint.
  ///
  /// In en, this message translates to:
  /// **'Off turns every key away without revoking any, and stops new ones being made'**
  String get boApiKeySettingsEnabledHint;

  /// No description provided for @boApiKeySettingsMaxLifetime.
  ///
  /// In en, this message translates to:
  /// **'Longest lifetime'**
  String get boApiKeySettingsMaxLifetime;

  /// No description provided for @boApiKeySettingsMaxLifetimeHint.
  ///
  /// In en, this message translates to:
  /// **'New and regenerated keys cannot last longer than this. Existing keys keep their expiry.'**
  String get boApiKeySettingsMaxLifetimeHint;

  /// No description provided for @boApiKeySettingsNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get boApiKeySettingsNoLimit;

  /// No description provided for @boApiKeySettingsCustom.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get boApiKeySettingsCustom;

  /// No description provided for @boApiKeySettingsCustomDays.
  ///
  /// In en, this message translates to:
  /// **'Days'**
  String get boApiKeySettingsCustomDays;

  /// No description provided for @boApiKeySettingsCustomRange.
  ///
  /// In en, this message translates to:
  /// **'Between 1 and {max} days'**
  String boApiKeySettingsCustomRange(int max);

  /// No description provided for @boUserKeyLink.
  ///
  /// In en, this message translates to:
  /// **'Sign-in link with an API key'**
  String get boUserKeyLink;

  /// No description provided for @boUserKeyLinkSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Makes a key with everything this person has and shows a QR code that signs them in to Absorb'**
  String get boUserKeyLinkSubtitle;

  /// No description provided for @boApiKeyLinkName.
  ///
  /// In en, this message translates to:
  /// **'Absorb sign-in'**
  String get boApiKeyLinkName;

  /// No description provided for @boApiKeyLinkFor.
  ///
  /// In en, this message translates to:
  /// **'Sign-in link for {name}'**
  String boApiKeyLinkFor(String name);

  /// No description provided for @tvSignInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in from your phone'**
  String get tvSignInTitle;

  /// No description provided for @tvSignInStep1.
  ///
  /// In en, this message translates to:
  /// **'Point your phone\'s camera at this code'**
  String get tvSignInStep1;

  /// No description provided for @tvSignInStep2.
  ///
  /// In en, this message translates to:
  /// **'Tap Open in Absorb, then Sign in TV'**
  String get tvSignInStep2;

  /// No description provided for @tvSignInNeedsPhone.
  ///
  /// In en, this message translates to:
  /// **'Absorb on your phone needs to be signed in, on the same Wi-Fi as this TV.'**
  String get tvSignInNeedsPhone;

  /// No description provided for @tvSignInHere.
  ///
  /// In en, this message translates to:
  /// **'Sign in on the TV instead'**
  String get tvSignInHere;

  /// No description provided for @tvSignInNoNetwork.
  ///
  /// In en, this message translates to:
  /// **'This TV isn\'t on a network. Connect it to Wi-Fi to sign in from your phone.'**
  String get tvSignInNoNetwork;

  /// No description provided for @tvSignInRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get tvSignInRetry;

  /// No description provided for @tvHomeEmpty.
  ///
  /// In en, this message translates to:
  /// **'Nothing to continue yet. Find something in Library or Search, and it shows up here.'**
  String get tvHomeEmpty;

  /// No description provided for @signInTvTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in your TV'**
  String get signInTvTitle;

  /// No description provided for @signInTvKeyNote.
  ///
  /// In en, this message translates to:
  /// **'The TV gets its own API key named Absorb TV. You can remove it later under API Keys.'**
  String get signInTvKeyNote;

  /// No description provided for @signInTvPasswordNote.
  ///
  /// In en, this message translates to:
  /// **'Type your password to sign the TV in. It goes straight to the TV and isn\'t kept on this phone.'**
  String get signInTvPasswordNote;

  /// No description provided for @signInTvSameKeyNote.
  ///
  /// In en, this message translates to:
  /// **'The TV signs in with the same key as this phone.'**
  String get signInTvSameKeyNote;

  /// No description provided for @signInTvButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in TV'**
  String get signInTvButton;

  /// No description provided for @signInTvDone.
  ///
  /// In en, this message translates to:
  /// **'Your TV is signed in'**
  String get signInTvDone;

  /// No description provided for @signInTvNotSignedIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in on this phone first, then scan the code on the TV again.'**
  String get signInTvNotSignedIn;

  /// No description provided for @signInTvRefused.
  ///
  /// In en, this message translates to:
  /// **'The TV turned this down. Scan the code on the TV again.'**
  String get signInTvRefused;

  /// No description provided for @signInTvBusy.
  ///
  /// In en, this message translates to:
  /// **'The TV is already signing in'**
  String get signInTvBusy;

  /// No description provided for @signInTvNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'The TV didn\'t answer'**
  String get signInTvNoAnswer;

  /// No description provided for @signInTvUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can\'t reach the TV. Check that this phone is on the same Wi-Fi.'**
  String get signInTvUnreachable;

  /// No description provided for @signInTvFailed.
  ///
  /// In en, this message translates to:
  /// **'The TV couldn\'t sign in'**
  String get signInTvFailed;

  /// No description provided for @signInTvKeyFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t make a key for the TV'**
  String get signInTvKeyFailed;

  /// No description provided for @signInTvKeyName.
  ///
  /// In en, this message translates to:
  /// **'Absorb TV'**
  String get signInTvKeyName;

  /// No description provided for @signInTvAs.
  ///
  /// In en, this message translates to:
  /// **'{server} as {username}'**
  String signInTvAs(String server, String username);

  /// No description provided for @tvHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get tvHome;

  /// No description provided for @tvLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get tvLibrary;

  /// No description provided for @tvSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get tvSearch;

  /// No description provided for @tvLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get tvLibraries;

  /// No description provided for @tvSortAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently added'**
  String get tvSortAdded;

  /// No description provided for @tvSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get tvSortTitle;

  /// No description provided for @tvSortAuthor.
  ///
  /// In en, this message translates to:
  /// **'Author'**
  String get tvSortAuthor;

  /// No description provided for @tvSortListened.
  ///
  /// In en, this message translates to:
  /// **'Recently listened'**
  String get tvSortListened;

  /// No description provided for @tvNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here'**
  String get tvNothingHere;

  /// No description provided for @tvSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search this library'**
  String get tvSearchHint;

  /// No description provided for @tvPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get tvPlay;

  /// No description provided for @tvContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get tvContinue;

  /// No description provided for @tvNoAudio.
  ///
  /// In en, this message translates to:
  /// **'No audio'**
  String get tvNoAudio;

  /// No description provided for @tvSignedInAs.
  ///
  /// In en, this message translates to:
  /// **'Signed in'**
  String get tvSignedInAs;

  /// No description provided for @tvSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get tvSignOut;

  /// No description provided for @tvBookCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 book} other{{count} books}}'**
  String tvBookCount(int count);

  /// No description provided for @tvNowPlayingHint.
  ///
  /// In en, this message translates to:
  /// **'Hold OK to open'**
  String get tvNowPlayingHint;

  /// No description provided for @tvStartOver.
  ///
  /// In en, this message translates to:
  /// **'Start over'**
  String get tvStartOver;

  /// No description provided for @tvFinished.
  ///
  /// In en, this message translates to:
  /// **'Finished'**
  String get tvFinished;

  /// No description provided for @tvNarratedBy.
  ///
  /// In en, this message translates to:
  /// **'Narrated by {name}'**
  String tvNarratedBy(String name);

  /// No description provided for @tvTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String tvTimeLeft(String time);

  /// No description provided for @tvNightMode.
  ///
  /// In en, this message translates to:
  /// **'Night mode'**
  String get tvNightMode;

  /// No description provided for @tvAccounts.
  ///
  /// In en, this message translates to:
  /// **'Accounts'**
  String get tvAccounts;

  /// No description provided for @tvLayoutHint.
  ///
  /// In en, this message translates to:
  /// **'Hold OK to pick a button up, move it with up and down, then press OK to put it down'**
  String get tvLayoutHint;

  /// No description provided for @tvRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get tvRead;

  /// No description provided for @tvOpenInReader.
  ///
  /// In en, this message translates to:
  /// **'Open in reader'**
  String get tvOpenInReader;

  /// No description provided for @tvRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Up to date with the server'**
  String get tvRefreshed;

  /// No description provided for @tvStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get tvStop;

  /// No description provided for @tvSignOutQuestion.
  ///
  /// In en, this message translates to:
  /// **'Sign {name} out on this TV?'**
  String tvSignOutQuestion(String name);

  /// No description provided for @tvBooks.
  ///
  /// In en, this message translates to:
  /// **'Books'**
  String get tvBooks;

  /// No description provided for @tvLists.
  ///
  /// In en, this message translates to:
  /// **'Lists'**
  String get tvLists;

  /// No description provided for @tvMoreInSeries.
  ///
  /// In en, this message translates to:
  /// **'More in series'**
  String get tvMoreInSeries;

  /// No description provided for @tvPlayback.
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get tvPlayback;

  /// No description provided for @tvSkipBack.
  ///
  /// In en, this message translates to:
  /// **'Back {seconds}s'**
  String tvSkipBack(int seconds);

  /// No description provided for @tvSkipForward.
  ///
  /// In en, this message translates to:
  /// **'Forward {seconds}s'**
  String tvSkipForward(int seconds);

  /// No description provided for @tvSleep.
  ///
  /// In en, this message translates to:
  /// **'Sleep'**
  String get tvSleep;

  /// No description provided for @tvRewindOff.
  ///
  /// In en, this message translates to:
  /// **'No rewind on resume'**
  String get tvRewindOff;

  /// No description provided for @tvAutoSleepOn.
  ///
  /// In en, this message translates to:
  /// **'Auto sleep timer on'**
  String get tvAutoSleepOn;

  /// No description provided for @tvAutoSleepOff.
  ///
  /// In en, this message translates to:
  /// **'Auto sleep timer off'**
  String get tvAutoSleepOff;

  /// No description provided for @tvAutoNightOff.
  ///
  /// In en, this message translates to:
  /// **'No night mode with sleep timer'**
  String get tvAutoNightOff;

  /// No description provided for @tvAutoNightHint.
  ///
  /// In en, this message translates to:
  /// **'With a sleep timer running, night mode comes on once the remote has been still this long.'**
  String get tvAutoNightHint;

  /// No description provided for @tvDefaultSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed {speed}x for new books'**
  String tvDefaultSpeed(String speed);

  /// No description provided for @tvRewindOnResume.
  ///
  /// In en, this message translates to:
  /// **'Rewind {seconds}s on resume'**
  String tvRewindOnResume(int seconds);

  /// No description provided for @tvSleepDefault.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer {minutes} min'**
  String tvSleepDefault(int minutes);

  /// No description provided for @tvAutoSleepFrom.
  ///
  /// In en, this message translates to:
  /// **'From {time}'**
  String tvAutoSleepFrom(String time);

  /// No description provided for @tvAutoSleepUntil.
  ///
  /// In en, this message translates to:
  /// **'Until {time}'**
  String tvAutoSleepUntil(String time);

  /// No description provided for @tvAutoNightAfter.
  ///
  /// In en, this message translates to:
  /// **'Night mode after {minutes} min'**
  String tvAutoNightAfter(int minutes);

  /// No description provided for @tvLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in on this TV'**
  String get tvLoginTitle;

  /// No description provided for @tvLoginServerHint.
  ///
  /// In en, this message translates to:
  /// **'Server address, like 192.168.1.10:13378'**
  String get tvLoginServerHint;

  /// No description provided for @tvLoginUsername.
  ///
  /// In en, this message translates to:
  /// **'Username'**
  String get tvLoginUsername;

  /// No description provided for @tvLoginFillIn.
  ///
  /// In en, this message translates to:
  /// **'Enter the server address and your username'**
  String get tvLoginFillIn;

  /// No description provided for @tvPodcastCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 podcast} other{{count} podcasts}}'**
  String tvPodcastCount(int count);

  /// No description provided for @tvPodcastDetails.
  ///
  /// In en, this message translates to:
  /// **'Podcast Details'**
  String get tvPodcastDetails;

  /// No description provided for @settingsGroupSpeed.
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get settingsGroupSpeed;

  /// No description provided for @settingsGroupSkipping.
  ///
  /// In en, this message translates to:
  /// **'Skipping'**
  String get settingsGroupSkipping;

  /// No description provided for @settingsGroupRewind.
  ///
  /// In en, this message translates to:
  /// **'Rewind on resume'**
  String get settingsGroupRewind;

  /// No description provided for @playbackSummary.
  ///
  /// In en, this message translates to:
  /// **'{speed}x, skip back {back}s, forward {forward}s'**
  String playbackSummary(String speed, int back, int forward);

  /// No description provided for @settingsGroupApp.
  ///
  /// In en, this message translates to:
  /// **'App'**
  String get settingsGroupApp;

  /// No description provided for @settingsGroupLook.
  ///
  /// In en, this message translates to:
  /// **'Look'**
  String get settingsGroupLook;

  /// No description provided for @settingsGroupColor.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get settingsGroupColor;

  /// No description provided for @settingsGroupCoversAndText.
  ///
  /// In en, this message translates to:
  /// **'Covers and text'**
  String get settingsGroupCoversAndText;

  /// No description provided for @settingsGroupGoals.
  ///
  /// In en, this message translates to:
  /// **'Goals'**
  String get settingsGroupGoals;

  /// No description provided for @settingsGroupCharts.
  ///
  /// In en, this message translates to:
  /// **'Charts'**
  String get settingsGroupCharts;

  /// No description provided for @settingsGroupPlayer.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get settingsGroupPlayer;

  /// No description provided for @settingsGroupQueue.
  ///
  /// In en, this message translates to:
  /// **'Queue'**
  String get settingsGroupQueue;

  /// No description provided for @settingsGroupLockScreen.
  ///
  /// In en, this message translates to:
  /// **'Notification and lock screen'**
  String get settingsGroupLockScreen;

  /// No description provided for @settingsGroupSorting.
  ///
  /// In en, this message translates to:
  /// **'Sorting'**
  String get settingsGroupSorting;

  /// No description provided for @settingsGroupSleepTriggers.
  ///
  /// In en, this message translates to:
  /// **'Shake and buttons'**
  String get settingsGroupSleepTriggers;

  /// No description provided for @settingsGroupSleepEnd.
  ///
  /// In en, this message translates to:
  /// **'When the timer ends'**
  String get settingsGroupSleepEnd;

  /// No description provided for @settingsGroupSleepSchedule.
  ///
  /// In en, this message translates to:
  /// **'Schedule'**
  String get settingsGroupSleepSchedule;

  /// No description provided for @settingsGroupDownloading.
  ///
  /// In en, this message translates to:
  /// **'Downloading'**
  String get settingsGroupDownloading;

  /// No description provided for @settingsGroupAutoDownloads.
  ///
  /// In en, this message translates to:
  /// **'Automatic downloads'**
  String get settingsGroupAutoDownloads;

  /// No description provided for @settingsGroupStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsGroupStorage;

  /// No description provided for @settingsGroupBrowsing.
  ///
  /// In en, this message translates to:
  /// **'Browsing'**
  String get settingsGroupBrowsing;

  /// No description provided for @settingsGroupBadges.
  ///
  /// In en, this message translates to:
  /// **'Badges and buttons'**
  String get settingsGroupBadges;

  /// No description provided for @settingsGroupLibraries.
  ///
  /// In en, this message translates to:
  /// **'Libraries'**
  String get settingsGroupLibraries;

  /// No description provided for @settingsGroupHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get settingsGroupHelp;

  /// No description provided for @settingsGroupContact.
  ///
  /// In en, this message translates to:
  /// **'Get in touch'**
  String get settingsGroupContact;

  /// No description provided for @settingsGroupLogs.
  ///
  /// In en, this message translates to:
  /// **'Logs'**
  String get settingsGroupLogs;

  /// No description provided for @settingsGroupConnection.
  ///
  /// In en, this message translates to:
  /// **'Connection'**
  String get settingsGroupConnection;

  /// No description provided for @settingsGroupTools.
  ///
  /// In en, this message translates to:
  /// **'Tools'**
  String get settingsGroupTools;

  /// No description provided for @trueCoverColorsLabel.
  ///
  /// In en, this message translates to:
  /// **'True cover colors'**
  String get trueCoverColorsLabel;

  /// No description provided for @trueCoverColorsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep each book\'s color close to its cover instead of softening it'**
  String get trueCoverColorsSubtitle;

  /// No description provided for @sectionGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get sectionGeneral;

  /// No description provided for @settingsGroupGlow.
  ///
  /// In en, this message translates to:
  /// **'Glow'**
  String get settingsGroupGlow;

  /// No description provided for @settingsGroupStyle.
  ///
  /// In en, this message translates to:
  /// **'Backgrounds'**
  String get settingsGroupStyle;

  /// No description provided for @settingsGroupPlayerCard.
  ///
  /// In en, this message translates to:
  /// **'Player card'**
  String get settingsGroupPlayerCard;

  /// No description provided for @settingsClassicWording.
  ///
  /// In en, this message translates to:
  /// **'Classic wording'**
  String get settingsClassicWording;

  /// No description provided for @settingsClassicWordingOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Using \"Play\", \"Now Playing\", \"Finished\"'**
  String get settingsClassicWordingOnSubtitle;

  /// No description provided for @settingsClassicWordingOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Using \"Absorb\", \"Absorbing\", \"Fully Absorbed\"'**
  String get settingsClassicWordingOffSubtitle;

  /// No description provided for @settingsLockRotation.
  ///
  /// In en, this message translates to:
  /// **'Lock rotation'**
  String get settingsLockRotation;

  /// No description provided for @settingsLockRotationOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Screen stays in portrait'**
  String get settingsLockRotationOnSubtitle;

  /// No description provided for @settingsLockRotationOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Screen can rotate with the device'**
  String get settingsLockRotationOffSubtitle;

  /// No description provided for @settingsDuckInterruptions.
  ///
  /// In en, this message translates to:
  /// **'Duck brief interruptions'**
  String get settingsDuckInterruptions;

  /// No description provided for @settingsDuckInterruptionsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications and prompts lower the volume instead of pausing'**
  String get settingsDuckInterruptionsOnSubtitle;

  /// No description provided for @settingsDuckInterruptionsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications and prompts pause playback'**
  String get settingsDuckInterruptionsOffSubtitle;

  /// No description provided for @settingsAutoDownloadSeries.
  ///
  /// In en, this message translates to:
  /// **'Auto-download series'**
  String get settingsAutoDownloadSeries;

  /// No description provided for @settingsAutoDownloadSeriesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Starting a book in a series keeps the next books downloaded'**
  String get settingsAutoDownloadSeriesOnSubtitle;

  /// No description provided for @settingsAutoDownloadSeriesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on series downloads yourself from the series menu'**
  String get settingsAutoDownloadSeriesOffSubtitle;

  /// No description provided for @settingsAutoDownloadShows.
  ///
  /// In en, this message translates to:
  /// **'Auto-download podcasts'**
  String get settingsAutoDownloadShows;

  /// No description provided for @settingsAutoDownloadShowsOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Starting an episode keeps that podcast\'s next episodes downloaded'**
  String get settingsAutoDownloadShowsOnSubtitle;

  /// No description provided for @settingsAutoDownloadShowsOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Turn on downloads yourself from each podcast\'s episode list'**
  String get settingsAutoDownloadShowsOffSubtitle;

  /// No description provided for @backgroundLabel.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get backgroundLabel;

  /// No description provided for @expressiveShapesLabel.
  ///
  /// In en, this message translates to:
  /// **'Expressive shapes'**
  String get expressiveShapesLabel;

  /// No description provided for @expressiveShapesOnSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Rounder shapes that squish when pressed'**
  String get expressiveShapesOnSubtitle;

  /// No description provided for @expressiveShapesOffSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Standard buttons and shapes'**
  String get expressiveShapesOffSubtitle;

  /// No description provided for @backgroundPlain.
  ///
  /// In en, this message translates to:
  /// **'Plain'**
  String get backgroundPlain;

  /// No description provided for @glowStrengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Glow strength'**
  String get glowStrengthLabel;

  /// No description provided for @appColorLabel.
  ///
  /// In en, this message translates to:
  /// **'App color'**
  String get appColorLabel;

  /// No description provided for @appColorSoftCover.
  ///
  /// In en, this message translates to:
  /// **'Soft cover'**
  String get appColorSoftCover;

  /// No description provided for @appColorTrueCover.
  ///
  /// In en, this message translates to:
  /// **'True cover'**
  String get appColorTrueCover;

  /// No description provided for @appColorMine.
  ///
  /// In en, this message translates to:
  /// **'My color'**
  String get appColorMine;

  /// No description provided for @appColorSoftCoverDescription.
  ///
  /// In en, this message translates to:
  /// **'Follows the cover of the playing book, toned down'**
  String get appColorSoftCoverDescription;

  /// No description provided for @appColorTrueCoverDescription.
  ///
  /// In en, this message translates to:
  /// **'Follows the cover of the playing book, close to its real color'**
  String get appColorTrueCoverDescription;

  /// No description provided for @appColorMineDescription.
  ///
  /// In en, this message translates to:
  /// **'One color you pick, whatever is playing'**
  String get appColorMineDescription;

  /// No description provided for @appColorCover.
  ///
  /// In en, this message translates to:
  /// **'Cover'**
  String get appColorCover;

  /// No description provided for @appColorCoverDescription.
  ///
  /// In en, this message translates to:
  /// **'Follows the cover of the playing book. Tonal strength sets how much of its color shows'**
  String get appColorCoverDescription;

  /// No description provided for @bookDockJoinTitle.
  ///
  /// In en, this message translates to:
  /// **'New book or one you have?'**
  String get bookDockJoinTitle;

  /// No description provided for @bookDockJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Adding to a book you have puts this file in that book\'s folder as another format.'**
  String get bookDockJoinHint;

  /// No description provided for @bookDockJoinNewBook.
  ///
  /// In en, this message translates to:
  /// **'Add as a new book'**
  String get bookDockJoinNewBook;

  /// No description provided for @bookDockJoinSameIsbn.
  ///
  /// In en, this message translates to:
  /// **'Same ISBN'**
  String get bookDockJoinSameIsbn;

  /// No description provided for @bookDockJoinSameTitle.
  ///
  /// In en, this message translates to:
  /// **'Same title and author'**
  String get bookDockJoinSameTitle;

  /// No description provided for @bookDockJoinLooksSame.
  ///
  /// In en, this message translates to:
  /// **'Looks like the same book'**
  String get bookDockJoinLooksSame;

  /// No description provided for @bookDockJoinSearch.
  ///
  /// In en, this message translates to:
  /// **'Search {library}'**
  String bookDockJoinSearch(String library);

  /// No description provided for @bookDockJoinSearchFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t search this library'**
  String get bookDockJoinSearchFailed;

  /// No description provided for @bookDockJoinNoMatch.
  ///
  /// In en, this message translates to:
  /// **'No books match'**
  String get bookDockJoinNoMatch;

  /// No description provided for @bookDockJoined.
  ///
  /// In en, this message translates to:
  /// **'Added to {title} as another format'**
  String bookDockJoined(String title);

  /// No description provided for @breqHoldForReview.
  ///
  /// In en, this message translates to:
  /// **'Hold for review'**
  String get breqHoldForReview;

  /// No description provided for @breqHoldForReviewHint.
  ///
  /// In en, this message translates to:
  /// **'Wait for you to check it instead of going straight to the library'**
  String get breqHoldForReviewHint;

  /// No description provided for @breqGrabbedHeld.
  ///
  /// In en, this message translates to:
  /// **'Download started. It will wait for your check'**
  String get breqGrabbedHeld;

  /// No description provided for @boSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Settings saved'**
  String get boSettingsSaved;

  /// No description provided for @boDestinationNone.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get boDestinationNone;

  /// No description provided for @boDestinationPick.
  ///
  /// In en, this message translates to:
  /// **'Pick a library'**
  String get boDestinationPick;

  /// No description provided for @boReqSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Request settings'**
  String get boReqSettingsTitle;

  /// No description provided for @boReqSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Downloading, checking and where requests go'**
  String get boReqSettingsSubtitle;

  /// No description provided for @boReqAutoSection.
  ///
  /// In en, this message translates to:
  /// **'Downloading without asking'**
  String get boReqAutoSection;

  /// No description provided for @boReqAutoGrab.
  ///
  /// In en, this message translates to:
  /// **'Download without asking'**
  String get boReqAutoGrab;

  /// No description provided for @boReqAutoGrabHint.
  ///
  /// In en, this message translates to:
  /// **'An approved request goes to the best release BookOrbit finds, with nobody picking it'**
  String get boReqAutoGrabHint;

  /// No description provided for @boReqAutoGrabScore.
  ///
  /// In en, this message translates to:
  /// **'Lowest score to download: {score}'**
  String boReqAutoGrabScore(int score);

  /// No description provided for @boReqAutoRetry.
  ///
  /// In en, this message translates to:
  /// **'Try the next release when one fails'**
  String get boReqAutoRetry;

  /// No description provided for @boReqAttempts.
  ///
  /// In en, this message translates to:
  /// **'Tries for each request: {count}'**
  String boReqAttempts(int count);

  /// No description provided for @boReqSearchSection.
  ///
  /// In en, this message translates to:
  /// **'Looking again'**
  String get boReqSearchSection;

  /// No description provided for @boReqAutoSearch.
  ///
  /// In en, this message translates to:
  /// **'Keep looking when nothing is found'**
  String get boReqAutoSearch;

  /// No description provided for @boReqAutoSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Only does anything with Download without asking turned on'**
  String get boReqAutoSearchHint;

  /// No description provided for @boReqSearchInterval.
  ///
  /// In en, this message translates to:
  /// **'Look again every {hours, plural, =1{hour} other{{hours} hours}}'**
  String boReqSearchInterval(int hours);

  /// No description provided for @boReqSearchMaxAge.
  ///
  /// In en, this message translates to:
  /// **'Stop looking after {days, plural, =1{1 day} other{{days} days}}'**
  String boReqSearchMaxAge(int days);

  /// No description provided for @boReqVerifySection.
  ///
  /// In en, this message translates to:
  /// **'Checking a download'**
  String get boReqVerifySection;

  /// No description provided for @boReqVerify.
  ///
  /// In en, this message translates to:
  /// **'Check downloads against the request'**
  String get boReqVerify;

  /// No description provided for @boReqVerifyHint.
  ///
  /// In en, this message translates to:
  /// **'A poor match waits in Book Dock instead of going to the library'**
  String get boReqVerifyHint;

  /// No description provided for @boReqVerifyThreshold.
  ///
  /// In en, this message translates to:
  /// **'Match needed to add it: {percent}%'**
  String boReqVerifyThreshold(int percent);

  /// No description provided for @boReqFormatsSection.
  ///
  /// In en, this message translates to:
  /// **'A download with several formats'**
  String get boReqFormatsSection;

  /// No description provided for @boReqFormatsAll.
  ///
  /// In en, this message translates to:
  /// **'Keep every format'**
  String get boReqFormatsAll;

  /// No description provided for @boReqFormatsPreferred.
  ///
  /// In en, this message translates to:
  /// **'Keep only the preferred format'**
  String get boReqFormatsPreferred;

  /// No description provided for @boReqDestSection.
  ///
  /// In en, this message translates to:
  /// **'Where requests go'**
  String get boReqDestSection;

  /// No description provided for @boReqDestHint.
  ///
  /// In en, this message translates to:
  /// **'Used when nobody picks a library for a request'**
  String get boReqDestHint;

  /// No description provided for @boReqDestEbooks.
  ///
  /// In en, this message translates to:
  /// **'E-books'**
  String get boReqDestEbooks;

  /// No description provided for @boReqDestAudiobooks.
  ///
  /// In en, this message translates to:
  /// **'Audiobooks'**
  String get boReqDestAudiobooks;

  /// No description provided for @boReqProfilesNote.
  ///
  /// In en, this message translates to:
  /// **'Release profiles are set on the BookOrbit web page.'**
  String get boReqProfilesNote;

  /// No description provided for @boDockSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Book Dock settings'**
  String get boDockSettingsTitle;

  /// No description provided for @boDockSettingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'What happens to a file when it lands in Book Dock'**
  String get boDockSettingsSubtitle;

  /// No description provided for @boDockPaused.
  ///
  /// In en, this message translates to:
  /// **'Pause Book Dock'**
  String get boDockPaused;

  /// No description provided for @boDockPausedHint.
  ///
  /// In en, this message translates to:
  /// **'Stops taking in and adding files until you turn this off'**
  String get boDockPausedHint;

  /// No description provided for @boDockFolder.
  ///
  /// In en, this message translates to:
  /// **'Folder on the server'**
  String get boDockFolder;

  /// No description provided for @boDockLookUp.
  ///
  /// In en, this message translates to:
  /// **'Look up details online'**
  String get boDockLookUp;

  /// No description provided for @boDockLookUpHint.
  ///
  /// In en, this message translates to:
  /// **'Searches for a file\'s details when it arrives'**
  String get boDockLookUpHint;

  /// No description provided for @boDockAutoSection.
  ///
  /// In en, this message translates to:
  /// **'Adding to a library without asking'**
  String get boDockAutoSection;

  /// No description provided for @boDockAutoFile.
  ///
  /// In en, this message translates to:
  /// **'Add good matches without asking'**
  String get boDockAutoFile;

  /// No description provided for @boDockAutoFileHint.
  ///
  /// In en, this message translates to:
  /// **'Off, every file waits in Book Dock until you add it'**
  String get boDockAutoFileHint;

  /// No description provided for @boDockAutoThreshold.
  ///
  /// In en, this message translates to:
  /// **'Match needed: {percent}%'**
  String boDockAutoThreshold(int percent);

  /// No description provided for @boDockAutoLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library for files with no destination'**
  String get boDockAutoLibrary;

  /// No description provided for @boDockAutoLibraryNone.
  ///
  /// In en, this message translates to:
  /// **'None, they wait for you'**
  String get boDockAutoLibraryNone;

  /// No description provided for @boDockModeSection.
  ///
  /// In en, this message translates to:
  /// **'Details to use'**
  String get boDockModeSection;

  /// No description provided for @boDockModeSafe.
  ///
  /// In en, this message translates to:
  /// **'Found details first, the file\'s own for the rest'**
  String get boDockModeSafe;

  /// No description provided for @boDockModeFound.
  ///
  /// In en, this message translates to:
  /// **'Only details found online'**
  String get boDockModeFound;

  /// No description provided for @boDockModeFile.
  ///
  /// In en, this message translates to:
  /// **'Only the file\'s own details'**
  String get boDockModeFile;

  /// No description provided for @boDockModeFileHint.
  ///
  /// In en, this message translates to:
  /// **'Adds every ready file, whatever its match'**
  String get boDockModeFileHint;

  /// No description provided for @boDockUnsortedSection.
  ///
  /// In en, this message translates to:
  /// **'Files with no library'**
  String get boDockUnsortedSection;

  /// No description provided for @boDockAutoJoin.
  ///
  /// In en, this message translates to:
  /// **'Add to a matching book'**
  String get boDockAutoJoin;

  /// No description provided for @boDockAutoJoinHint.
  ///
  /// In en, this message translates to:
  /// **'Only when they share an ISBN, ASIN or provider id. Title and author alone never count.'**
  String get boDockAutoJoinHint;

  /// No description provided for @boDockKeepOriginal.
  ///
  /// In en, this message translates to:
  /// **'Keep the original file'**
  String get boDockKeepOriginal;

  /// No description provided for @boDockKeepOriginalHint.
  ///
  /// In en, this message translates to:
  /// **'Leaves the file in Book Dock\'s folder, for a download client that is still sharing it'**
  String get boDockKeepOriginalHint;

  /// No description provided for @upcomingReleasesBulkRescanDates.
  ///
  /// In en, this message translates to:
  /// **'Rescan dates'**
  String get upcomingReleasesBulkRescanDates;

  /// No description provided for @upcomingReleasesBulkDatesChecked.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 date checked} other{{count} dates checked}}'**
  String upcomingReleasesBulkDatesChecked(int count);

  /// No description provided for @upcomingReleasesBulkDatesFailed.
  ///
  /// In en, this message translates to:
  /// **'{count} failed'**
  String upcomingReleasesBulkDatesFailed(int count);

  /// No description provided for @audibleSeriesBulkAddUpcoming.
  ///
  /// In en, this message translates to:
  /// **'Add to upcoming'**
  String get audibleSeriesBulkAddUpcoming;

  /// No description provided for @audibleSeriesBulkAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 added to upcoming releases} other{{count} added to upcoming releases}}'**
  String audibleSeriesBulkAdded(int count);

  /// No description provided for @settingsPodcastListening.
  ///
  /// In en, this message translates to:
  /// **'Count podcast listening'**
  String get settingsPodcastListening;

  /// No description provided for @settingsPodcastListeningDesc.
  ///
  /// In en, this message translates to:
  /// **'Add your podcast time to your stats'**
  String get settingsPodcastListeningDesc;

  /// No description provided for @podcastListeningIntroTitle.
  ///
  /// In en, this message translates to:
  /// **'Count podcast listening?'**
  String get podcastListeningIntroTitle;

  /// No description provided for @podcastListeningIntroBody.
  ///
  /// In en, this message translates to:
  /// **'Your podcast listening will be kept on the Absorb companion and added to your stats in Absorb next to your books: total time, days, recent sessions and each episode\'s history.\n\nBookOrbit\'s own website won\'t show it, because BookOrbit only keeps listening for books in its library. Only listening from now on is counted.'**
  String get podcastListeningIntroBody;

  /// No description provided for @podcastListeningIntroConfirm.
  ///
  /// In en, this message translates to:
  /// **'Turn on'**
  String get podcastListeningIntroConfirm;

  /// No description provided for @podcastListeningChangeFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t change that, try again in a moment'**
  String get podcastListeningChangeFailed;

  /// No description provided for @deleteFinishedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'Also when finished elsewhere'**
  String get deleteFinishedElsewhere;

  /// No description provided for @deleteFinishedElsewhereSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Delete a download when it was finished on the web or another device'**
  String get deleteFinishedElsewhereSubtitle;

  /// No description provided for @lpDeletedFinishedElsewhere.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Deleted 1 download finished elsewhere} other{Deleted {count} downloads finished elsewhere}}'**
  String lpDeletedFinishedElsewhere(int count);

  /// No description provided for @homeScreenWidgets.
  ///
  /// In en, this message translates to:
  /// **'Home screen widgets'**
  String get homeScreenWidgets;

  /// No description provided for @homeScreenWidgetsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose what each widget shows'**
  String get homeScreenWidgetsSubtitle;

  /// No description provided for @homeScreenWidgetsNone.
  ///
  /// In en, this message translates to:
  /// **'No Continue or Stats widget on your home screen yet. Long-press an empty spot on the home screen, tap Widgets and find Absorb.'**
  String get homeScreenWidgetsNone;

  /// No description provided for @widgetSettingsContinueTitle.
  ///
  /// In en, this message translates to:
  /// **'Continue widget'**
  String get widgetSettingsContinueTitle;

  /// No description provided for @widgetSettingsStatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Stats widget'**
  String get widgetSettingsStatsTitle;

  /// No description provided for @widgetSettingsBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get widgetSettingsBook;

  /// No description provided for @widgetSettingsMostRecent.
  ///
  /// In en, this message translates to:
  /// **'Most recent'**
  String get widgetSettingsMostRecent;

  /// No description provided for @widgetSettingsMostRecentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The book you played last'**
  String get widgetSettingsMostRecentSubtitle;

  /// No description provided for @widgetSettingsBookNote.
  ///
  /// In en, this message translates to:
  /// **'A picked book stays in front while you are still on it.'**
  String get widgetSettingsBookNote;

  /// No description provided for @widgetSettingsNoBooks.
  ///
  /// In en, this message translates to:
  /// **'Books you are listening to show up here.'**
  String get widgetSettingsNoBooks;

  /// No description provided for @widgetSettingsShow.
  ///
  /// In en, this message translates to:
  /// **'Show'**
  String get widgetSettingsShow;

  /// No description provided for @widgetSettingsChapterLeft.
  ///
  /// In en, this message translates to:
  /// **'Time left in chapter'**
  String get widgetSettingsChapterLeft;

  /// No description provided for @widgetSettingsLayout.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get widgetSettingsLayout;

  /// No description provided for @widgetLayoutAuto.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get widgetLayoutAuto;

  /// No description provided for @widgetLayoutAutoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Picks one for the widget\'s size'**
  String get widgetLayoutAutoSubtitle;

  /// No description provided for @widgetLayoutSingle.
  ///
  /// In en, this message translates to:
  /// **'One book'**
  String get widgetLayoutSingle;

  /// No description provided for @widgetLayoutFeatured.
  ///
  /// In en, this message translates to:
  /// **'One book and a list'**
  String get widgetLayoutFeatured;

  /// No description provided for @widgetLayoutList.
  ///
  /// In en, this message translates to:
  /// **'List'**
  String get widgetLayoutList;

  /// No description provided for @widgetLayoutRow.
  ///
  /// In en, this message translates to:
  /// **'Row'**
  String get widgetLayoutRow;

  /// No description provided for @widgetContinueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue listening'**
  String get widgetContinueListening;

  /// No description provided for @widgetSettingsPlayButton.
  ///
  /// In en, this message translates to:
  /// **'Play button'**
  String get widgetSettingsPlayButton;

  /// No description provided for @widgetSettingsTopLeft.
  ///
  /// In en, this message translates to:
  /// **'Top left'**
  String get widgetSettingsTopLeft;

  /// No description provided for @widgetSettingsTopRight.
  ///
  /// In en, this message translates to:
  /// **'Top right'**
  String get widgetSettingsTopRight;

  /// No description provided for @widgetSettingsBottomLeft.
  ///
  /// In en, this message translates to:
  /// **'Bottom left'**
  String get widgetSettingsBottomLeft;

  /// No description provided for @widgetSettingsBottomRight.
  ///
  /// In en, this message translates to:
  /// **'Bottom right'**
  String get widgetSettingsBottomRight;

  /// No description provided for @widgetSettingsSmallShows.
  ///
  /// In en, this message translates to:
  /// **'Small size shows'**
  String get widgetSettingsSmallShows;

  /// No description provided for @widgetSettingsSmallNote.
  ///
  /// In en, this message translates to:
  /// **'Larger sizes show your week and your goals.'**
  String get widgetSettingsSmallNote;

  /// No description provided for @widgetSettingsGone.
  ///
  /// In en, this message translates to:
  /// **'This widget is no longer on your home screen'**
  String get widgetSettingsGone;

  /// No description provided for @widgetColorsLabel.
  ///
  /// In en, this message translates to:
  /// **'Colors'**
  String get widgetColorsLabel;

  /// No description provided for @widgetColorsBlack.
  ///
  /// In en, this message translates to:
  /// **'Black'**
  String get widgetColorsBlack;

  /// No description provided for @widgetColorsSystem.
  ///
  /// In en, this message translates to:
  /// **'System colors'**
  String get widgetColorsSystem;

  /// No description provided for @widgetColorsNote.
  ///
  /// In en, this message translates to:
  /// **'For the Now playing, Adjustable cover and Stats widgets. The Player card widget follows your player card, and Continue uses the book\'s cover.'**
  String get widgetColorsNote;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'de',
    'el',
    'en',
    'es',
    'fr',
    'it',
    'ja',
    'no',
    'pl',
    'pt',
    'ro',
    'ru',
    'zh',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de':
      return AppLocalizationsDe();
    case 'el':
      return AppLocalizationsEl();
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'fr':
      return AppLocalizationsFr();
    case 'it':
      return AppLocalizationsIt();
    case 'ja':
      return AppLocalizationsJa();
    case 'no':
      return AppLocalizationsNo();
    case 'pl':
      return AppLocalizationsPl();
    case 'pt':
      return AppLocalizationsPt();
    case 'ro':
      return AppLocalizationsRo();
    case 'ru':
      return AppLocalizationsRu();
    case 'zh':
      return AppLocalizationsZh();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
