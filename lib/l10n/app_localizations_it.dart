// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appTitle => 'A B S O R B';

  @override
  String get audnextServerHint => 'HTTPS site address without /abs';

  @override
  String get audnextTelegram => 'Telegram binding code';

  @override
  String get audnextTelegramHint =>
      'Enter the 12-character code from your site’s bot.';

  @override
  String get audnextVerify => 'Your site requires GeeTest verification';

  @override
  String get audnextVerifyError =>
      'Verification was cancelled or expired. Please try again.';

  @override
  String get audnextConflict => 'Which position should be saved?';

  @override
  String get audnextConflictHint =>
      'Both histories will be kept. Choosing the server position keeps this session in history only until you stop playback.';

  @override
  String get audnextThisDevice => 'This device';

  @override
  String get audnextServerPosition => 'Saved on server';

  @override
  String get audnextFavoriteTracks => 'Favorite tracks';

  @override
  String get audnextSaveTrack => 'Save track';

  @override
  String get audnextRemoveTrack => 'Remove from favorite tracks';

  @override
  String get audnextNoTracks => 'No favorite tracks yet';

  @override
  String get audnextOldTrack =>
      'The audio has changed. Open the book to choose a current track.';

  @override
  String get audnextFavorites => 'Favorites';

  @override
  String get audnextAddFavorite => 'Add to favorites';

  @override
  String get audnextRemoveFavorite => 'Remove from favorites';

  @override
  String get audnextNoPlayback =>
      'This site or account does not allow playback of this book.';

  @override
  String get audnextCompletionHint =>
      'This changes the finished status without moving your saved position.';

  @override
  String get audnextInterrupted => 'Download interrupted. Tap Retry to resume.';

  @override
  String get audnextCheckDownload =>
      'Offline access unavailable. Play online to check access again.';

  @override
  String get audnextDeviceLimit =>
      'Your device limit has been reached. Remove an unused device on your site before signing in.';

  @override
  String get audnextMembershipEnded =>
      'Your membership has ended. Visit your site to renew it.';

  @override
  String get audnextSiteError =>
      'Check the HTTPS address and your site’s certificate.';

  @override
  String get audnextRevoked =>
      'This device was revoked. Sign in again to register it.';

  @override
  String get online => 'Online';

  @override
  String get offline => 'Offline';

  @override
  String get stillOffline => 'Ancora offline. Premi per riprovare';

  @override
  String get retry => 'Riprova';

  @override
  String get listsNone => 'Nessuna raccolta o playlist';

  @override
  String get listsNoneHint =>
      'Le raccolte e le playlist vengono create sul tuo server Audiobookshelf e vengono visualizzate qui.';

  @override
  String get listsLoadFailed => 'Impossibile caricare le tue liste';

  @override
  String get listsLoadFailedHint =>
      'Absorb non è riuscito a connettersi al tuo server per le raccolte e le playlist.';

  @override
  String get listsNoneBookOrbit => 'Nessuna raccolta o Smart Scopes';

  @override
  String get listsNoneHintBookOrbit =>
      'Le raccolte e gli Smart Scope vengono creati sul tuo server BookOrbit e vengono visualizzati qui.';

  @override
  String get listsLoadFailedHintBookOrbit =>
      'Absorb non è riuscito a connettersi al tuo server per le raccolte e gli Smart Scopes.';

  @override
  String get cancel => 'Annulla';

  @override
  String get delete => 'Elimina';

  @override
  String get remove => 'Rimuovi';

  @override
  String get save => 'Salva';

  @override
  String get done => 'Fatto';

  @override
  String get edit => 'Modifica';

  @override
  String get search => 'Cerca';

  @override
  String get apply => 'Applica';

  @override
  String get enable => 'Abilita';

  @override
  String get clear => 'Cancella';

  @override
  String get off => 'Spento';

  @override
  String get disabled => 'Disabilitato';

  @override
  String get later => 'Più tardi';

  @override
  String get whatsNewTitle => 'Absorb è stato aggiornato';

  @override
  String whatsNewContent(String version) {
    return 'Sei alla versione $version.';
  }

  @override
  String get whatsNewButton => 'Scopri le novità';

  @override
  String get whatsNewKeepShowing =>
      'Mostra questo messaggio dopo ogni aggiornamento';

  @override
  String get whatsNewKeepShowingHint => 'Puoi riattivarlo nelle Impostazioni';

  @override
  String get settingsWhatsNew => 'Mostra le novità dopo gli aggiornamenti';

  @override
  String get settingsWhatsNewSubtitle =>
      'Dopo gli aggiornamenti di Absorb, compare una finestra pop-up con un link alle note di rilascio';

  @override
  String get gotIt => 'Capito';

  @override
  String get betaLoggingTitle => 'I log sono attivi';

  @override
  String get betaLoggingContent =>
      'Trattandosi di una versione beta, Absorb ora registra i log per facilitare l\'individuazione dei problemi. Questi rimangono su questo dispositivo a meno che non li condividi.\n\nPuoi inviarli o disattivarli nelle Impostazioni, nella sezione Problemi e assistenza. Se le disattivi, le versioni beta successive le manterranno disattivate.';

  @override
  String get preview => 'Anteprima';

  @override
  String get or => 'oppure';

  @override
  String get file => 'File';

  @override
  String get more => 'Altro';

  @override
  String get unknown => 'Sconosciuto';

  @override
  String get untitled => 'Senza Titolo';

  @override
  String get noThanks => 'No, Grazie';

  @override
  String get stay => 'Resta';

  @override
  String get homeTitle => 'Home';

  @override
  String get continueListening => 'Continua ad Ascoltare';

  @override
  String get continueReading => 'Continua a Leggere';

  @override
  String get continueSeries => 'Continua la Serie';

  @override
  String get recentlyAdded => 'Aggiunti di Recente';

  @override
  String get listenAgain => 'Ascolta di nuovo';

  @override
  String get discover => 'Scopri';

  @override
  String get newEpisodes => 'Nuovi episodi';

  @override
  String get downloads => 'Scaricati';

  @override
  String get noDownloadedBooks => 'Nessun libro scaricato';

  @override
  String get yourLibraryIsEmpty => 'La tua libreria è vuota';

  @override
  String get downloadBooksWhileOnline =>
      'Scarica libri mentre sei online per ascoltarli offline';

  @override
  String get customizeHome => 'Personalizza La Home';

  @override
  String get dragToReorderTapEye =>
      'Trascina per riordinare, tocca l\'occhio per mostrare/nascondere';

  @override
  String get loginTagline => 'Avvia Absorbing';

  @override
  String get loginConnectToServer => 'Connettiti al tuo server';

  @override
  String get loginServerAddress => 'Indirizzo del server';

  @override
  String get loginServerHint => 'mio.server.com';

  @override
  String get loginServerHelper => 'IP:port (ad es. 192.168.1.5:13378)';

  @override
  String get loginCouldNotReachServer => 'Impossibile connettersi al server';

  @override
  String get loginAdvanced => 'Avanzate';

  @override
  String get loginCustomHttpHeaders => 'HTTP Headers Personalizzate';

  @override
  String get loginCustomHeadersDescription =>
      'Per tunnel Cloudflare o reverse proxy che richiedono headers aggiuntive. Aggiungi gli headers prima di inserire l\'URL del server.';

  @override
  String get loginHeaderName => 'Nome intestazione';

  @override
  String get loginHeaderValue => 'Valore';

  @override
  String get loginAddHeader => 'Aggiungi l\'Header';

  @override
  String get loginSelfSignedCertificates => 'Certificato auto-firmato';

  @override
  String get loginTrustAllCertificates =>
      'Fidati di tutti i certificati (per le impostazioni CA auto-firmate / personalizzate)';

  @override
  String get loginApiKey => 'API Key';

  @override
  String get loginApiKeyDescription =>
      'Usa una chiave API generata dall\'amministratore invece di username/password. Utile quando l\'aggiornamento del token fallisce per il tuo account.';

  @override
  String get loginWaitingForSso => 'In attesa dell\'SSO...';

  @override
  String get loginRedirectUri => 'URI di reindirizzamento: absorb://oauth';

  @override
  String get loginOrSignInManually => 'o accedi manualmente';

  @override
  String get loginUsername => 'Nome utente';

  @override
  String get loginUsernameRequired => 'Inserisci il tuo nome utente';

  @override
  String get loginPassword => 'Password';

  @override
  String get loginSignIn => 'Accedi';

  @override
  String loginSignInAs(String username) {
    return 'Accedi come $username?';
  }

  @override
  String get loginSignInToServer => 'Accedere a questo server?';

  @override
  String loginSignedInAs(String username) {
    return 'Connesso come $username.';
  }

  @override
  String get adminCreateSetupFile => 'Condividi l\'accesso';

  @override
  String adminSetupFileDescription(String username) {
    return 'Crea un link di accesso privato per $username che funziona solo nell\'app Assorb.';
  }

  @override
  String get adminSetupFileServerUrl =>
      'URL del server che il nuovo utente userà';

  @override
  String get adminSetupFileNoteWithHeaders =>
      'Una chiave API dedicata e le tue intestazioni personalizzate saranno incluse in modo che possano raggiungere il server. Trattare il link come una password.';

  @override
  String get adminSetupFileNote =>
      'Sarà inclusa una chiave API dedicata. Tratta il link come una password.';

  @override
  String get adminSetupFileCreate => 'Crea Link';

  @override
  String get adminSetupFileSaveTitle => 'Salva il file di configurazione';

  @override
  String get adminSetupFileKeyError =>
      'Impossibile creare una chiave API per questo utente';

  @override
  String adminSetupFileSaved(String username) {
    return 'File di configurazione per $username salvato';
  }

  @override
  String adminSetupFileFailed(String error) {
    return 'Impossibile creare l\'accesso: $error';
  }

  @override
  String get setupLinkShareTitle => 'Condividi l\'accesso';

  @override
  String setupLinkShareDescription(String username) {
    return 'Invia questo link privato o scansiona il codice QR per accedere come $username.';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return 'Chiunque abbia questo link può accedere come $username. Trattalo come una password.';
  }

  @override
  String get setupLinkShare => 'Condividi il link';

  @override
  String get setupLinkCopy => 'Copia il link';

  @override
  String get setupLinkCopied => 'Link di Accesso Copiato';

  @override
  String get setupLinkSaveFile => 'Salva il file di configurazione';

  @override
  String get setupLinkQrError =>
      'Questo link di configurazione è troppo grande per un codice QR. Condividi invece il Link.';

  @override
  String setupLinkShareSubject(String username) {
    return 'Absorb accedi come $username';
  }

  @override
  String get setupLinkConfirmTitle => 'Accedi con questo link?';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return 'Accedi a $server come $username? Continuare solo se ti fidi di chi ha inviato questo link.';
  }

  @override
  String get setupLinkInvalid =>
      'Questo link di accesso non è valido o incompleto';

  @override
  String get setupLinkSigningIn => 'Controllo link di accesso...';

  @override
  String get loginPlayDownloads => 'Riproduci i tuoi download';

  @override
  String signedOutDownloadsNote(String username) {
    return 'Sei disconnesso. Tutto quello che ascolti ora sincronizzerà con $username quando accederai di nuovo.';
  }

  @override
  String get loginPasteLink => 'Incolla Link di accesso';

  @override
  String get loginPasteLinkHelp =>
      'Incolla il link di accesso completo che hai ricevuto. Trattalo come una password.';

  @override
  String get loginFailed => 'Login fallito';

  @override
  String get loginSsoFailed => 'Accesso SSO fallito o è stato annullato';

  @override
  String get loginSsoAuthFailed => 'Autenticazione SSO non riuscita. Riprova.';

  @override
  String get loginRestoreFromBackup => 'Importa';

  @override
  String get loginInvalidBackupFile => 'File di backup non valido';

  @override
  String get loginRestoreBackupTitle => 'Ripristinare il backup?';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return 'Questo ripristinerà tutte le impostazioni e $count account salvati. L\'accesso avverrà automaticamente.';
  }

  @override
  String get loginRestoreBackupNoAccounts =>
      'Questo ripristinerà tutte le impostazioni. Nessun account è stato incluso in questo backup.';

  @override
  String get loginRestore => 'Ripristina';

  @override
  String loginRestoredAndSignedIn(String username) {
    return 'Impostazioni ripristinate ed eseguito l\'accesso come $username';
  }

  @override
  String get loginSessionExpired =>
      'Impostazioni ripristinate. Sessione scaduta - accedi per continuare.';

  @override
  String get loginSettingsRestored => 'Impostazioni ripristinate';

  @override
  String loginRestoreFailed(String error) {
    return 'Ripristino non riuscito: $error';
  }

  @override
  String get loginSavedAccounts => 'account salvati';

  @override
  String get libraryTitle => 'Libreria';

  @override
  String get librarySearchBooksHint =>
      'Cerca libri, serie, autori, narratori...';

  @override
  String get librarySearchShowsHint => 'Cerca spettacoli ed episodi...';

  @override
  String get libraryTabLibrary => 'Libreria';

  @override
  String get libraryTabSeries => 'Serie';

  @override
  String get libraryTabAuthors => 'Autori';

  @override
  String get libraryTabNarrators => 'Narratori';

  @override
  String get libraryNoBooks => 'Nessun libro trovato';

  @override
  String get libraryNoUnfinishedBooks => 'Nessun libro non completato';

  @override
  String get libraryNoBooksInProgress => 'Nessun libro in lettura';

  @override
  String get libraryNoFinishedBooks => 'Nessun libro terminato';

  @override
  String get libraryAllBooksStarted => 'Tutti i libri sono stati cominciati';

  @override
  String get libraryNoDownloadedBooks => 'Nessun libro scaricato';

  @override
  String get libraryNoSeriesFound => 'Nessuna serie trovata';

  @override
  String get libraryNoBooksWithEbooks => 'Nessun libro con gli eBook';

  @override
  String get libraryNoBooksMissingMetadata =>
      'Nessun libro mancante di questo metadati';

  @override
  String get libraryNoItemsMatchingFilter =>
      'Nessun elemento corrisponde a questo filtro';

  @override
  String libraryNoBooksInGenre(String genre) {
    return 'Nessun libro in \"$genre\"';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return 'Nessun libro taggato \"$tag\"';
  }

  @override
  String get libraryClearFilter => 'Rimuovi filtro';

  @override
  String get libraryNoAuthorsFound => 'Nessun autore trovato';

  @override
  String get libraryNoNarratorsFound => 'Nessun narratore trovato';

  @override
  String get libraryNoResults => 'Nessun risultato trovato';

  @override
  String get librarySearchBooks => 'Libri';

  @override
  String get librarySearchShows => 'Spettacoli';

  @override
  String get librarySearchEpisodes => 'Episodi';

  @override
  String get librarySearchSeries => 'Serie';

  @override
  String get librarySearchAuthors => 'Autori';

  @override
  String get librarySearchTags => 'Tag';

  @override
  String get librarySearchGenres => 'Generi';

  @override
  String librarySeriesCount(int count) {
    return '$count serie';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count autori';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count narratori';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '$loaded/$total libri';
  }

  @override
  String get sort => 'Ordina';

  @override
  String get filter => '﻿Filtra';

  @override
  String get libraryViewGrid => 'Grid';

  @override
  String get libraryViewList => 'List';

  @override
  String get filterActive => 'Filtra ●';

  @override
  String get name => 'Nome';

  @override
  String get title => 'Titolo';

  @override
  String get author => 'Autore';

  @override
  String get dateAdded => 'Aggiunto in data';

  @override
  String get numberOfBooks => 'Numero di Libri';

  @override
  String get sortTotalDuration => 'Durata totale';

  @override
  String get sortLastBookAdded => 'Ultimo libro aggiunto';

  @override
  String get sortLastBookUpdated => 'Ultimo libro aggiornato';

  @override
  String get publishedYear => 'Anno di pubblicazione';

  @override
  String get duration => 'Durata';

  @override
  String get random => 'Casuale';

  @override
  String get collapseSeries => 'Raggruppa le serie';

  @override
  String get notFinished => 'Non Finito';

  @override
  String get inProgress => 'In Corso';

  @override
  String get filterFinished => 'Finito';

  @override
  String get notStarted => 'Non ancora iniziato';

  @override
  String get downloaded => 'Scaricato';

  @override
  String get hasEbook => 'Ha l\'eBook';

  @override
  String get noEbook => 'No eBook';

  @override
  String get hasSupplementaryEbook => 'Ha un eBook supplementare';

  @override
  String get noSupplementaryEbook => 'Nessun eBook supplementare';

  @override
  String get noSeries => 'No Serie';

  @override
  String get publishedDecade => 'Decennio Pubblicato';

  @override
  String get tracks => 'Tracce';

  @override
  String get noTracks => 'Nessuna Traccia';

  @override
  String get singleTrack => 'Traccia Singola';

  @override
  String get multipleTracks => 'Tracce Multiple';

  @override
  String get abridged => 'Abbreviato';

  @override
  String get issues => 'Problemi';

  @override
  String get rssFeedOpen => 'Feed RSS Aperto';

  @override
  String get explicitContent => 'Esplicito';

  @override
  String get missingMetadata => 'Metadati mancanti';

  @override
  String get genre => 'Genere';

  @override
  String get tag => 'Tag';

  @override
  String get clearFilter => 'Rimuovi Filtri';

  @override
  String get noGenresFound => 'Nessun genere trovato';

  @override
  String get noTagsFound => 'Nessun tag trovato';

  @override
  String get asc => 'ASC';

  @override
  String get desc => 'DISC';

  @override
  String get fileSize => 'Dimensione File';

  @override
  String get lastUpdated => 'Ultimo aggiornamento';

  @override
  String get fileCreated => 'File Creato';

  @override
  String get lastModified => 'Ultima Modifica';

  @override
  String get authorFirstLast => 'Autore (Primo, Ultimo)';

  @override
  String get authorLastFirst => 'Autore (Ultimo, Primo)';

  @override
  String get progressSort => 'Progresso';

  @override
  String get dateStarted => 'Data D\'Inizio';

  @override
  String get dateFinished => 'Data di Completamento';

  @override
  String get episodeCount => 'Numero Di Episodi';

  @override
  String get sequence => 'Sequenza Della Serie';

  @override
  String get absorbingTitle => 'Assorbimento';

  @override
  String get absorbingStop => 'Stop';

  @override
  String get absorbingManageQueue => 'Gestisci la Coda';

  @override
  String get absorbingPanelPin => 'Keep open beside the player';

  @override
  String get absorbingPanelUnpin => 'Float over the player';

  @override
  String get miniPlayer => 'Mini player';

  @override
  String get fullScreenWindow => 'Full screen';

  @override
  String get fullScreenLeave => 'Leave full screen';

  @override
  String get miniPlayerBack => 'Back to Absorb';

  @override
  String get desktopAbsorbingQueueHint =>
      'Usa Aggiungi ad Assorbimento su un libro o un episodio per metterlo qui. Gli oggetti giocano in questo ordine.';

  @override
  String get desktopUnknownAuthor => 'Unknown author';

  @override
  String get desktopMute => 'Mute';

  @override
  String get desktopUnmute => 'Unmute';

  @override
  String desktopVolumePercent(int percent) {
    return 'Volume $percent percent';
  }

  @override
  String get desktopReplaceCovers => 'Replace covers';

  @override
  String get desktopReplaceDetails => 'Replace details';

  @override
  String get workspaceAccount => 'Account';

  @override
  String get workspaceDeselect => 'Deselect';

  @override
  String get workspaceSmallerCovers => 'Smaller covers';

  @override
  String get workspaceBiggerCovers => 'Bigger covers';

  @override
  String get workspaceKeepSidebarOpen => 'Keep sidebar expanded';

  @override
  String get workspaceUnpinSidebar => 'Unpin sidebar';

  @override
  String get workspaceSmartScope => 'Smart Scope';

  @override
  String get absorbingDone => 'Fatto';

  @override
  String get absorbingNoDownloadedEpisodes => 'Nessun episodio scaricato';

  @override
  String get absorbingNoDownloadedBooks => 'Nessun libro scaricato';

  @override
  String get absorbingNothingPlayingYet => 'Ancora niente in riproduzione';

  @override
  String get absorbingNothingAbsorbingYet => 'Ancora nulla di assorbimento';

  @override
  String get absorbingDownloadEpisodesToListen =>
      'Scarica episodi per ascoltare offline';

  @override
  String get absorbingDownloadBooksToListen =>
      'Scarica libri per ascoltarli offline';

  @override
  String get absorbingStartEpisodeFromShows =>
      'Avvia un episodio dalla scheda Spettacoli';

  @override
  String get absorbingStartBookFromLibrary =>
      'Avvia un libro dalla scheda Libreria';

  @override
  String get carModeTitle => 'Modalità Auto';

  @override
  String get carModeNoBookLoaded => 'Nessun libro caricato';

  @override
  String get carModeBookLabel => 'Libro';

  @override
  String get carModeChapterLabel => 'Capitolo';

  @override
  String get carModeBookmarkDefault => 'Segnalibro';

  @override
  String get carModeBookmarkAdded => 'Segnalibro aggiunto';

  @override
  String get downloadsTitle => 'Downloads';

  @override
  String get downloadsCancelSelection => 'Annulla selezione';

  @override
  String get downloadsSelect => 'Seleziona';

  @override
  String get downloadsNoDownloads => 'Nessun download';

  @override
  String get downloadsDownloading => 'Download in corso';

  @override
  String get downloadsQueued => 'Coda';

  @override
  String get downloadsCompleted => 'Completato';

  @override
  String get downloadsEbooks => 'Ebook';

  @override
  String get downloadsWaiting => 'Attendere...';

  @override
  String get downloadsCancel => 'Annulla';

  @override
  String get downloadsDelete => 'Elimina';

  @override
  String downloadsDeleteCount(int count) {
    return 'Eliminare $count download?';
  }

  @override
  String get downloadsFreeUpSpace => 'Free up space';

  @override
  String get downloadsPickFinished => 'Finished';

  @override
  String get downloadsPickUnopened => 'Not opened in a month';

  @override
  String get downloadsPickLarge => 'Over 500 MB';

  @override
  String get downloadsDeleteContent =>
      'I file scaricati verranno rimossi da questo dispositivo.';

  @override
  String downloadsDeletedCount(int count) {
    return 'Eliminati $count download';
  }

  @override
  String get downloadsRemoveTitle => 'Rimuovere il download?';

  @override
  String downloadsRemoveContent(String title) {
    return 'Eliminare \"$title\" da questo dispositivo?';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '\"$title\" rimosso';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return 'Impossibile scaricare \"$title\" - uno dei suoi file non è sul server. Una scansione della libreria potrebbe risolvere.';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return 'Impossibile scaricare \"$title\" - non c\'è abbastanza spazio di archiviazione';
  }

  @override
  String downloadFailedPermission(String title) {
    return 'Impossibile scaricare \"$title\" - controllare la posizione di download in Impostazioni';
  }

  @override
  String downloadFailedGeneric(String title) {
    return 'Impossibile scaricare \"$title\"';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '$count selezionati';
  }

  @override
  String get bookmarksTitle => 'Tutti i segnalibri';

  @override
  String get bookmarksTabBookmarks => 'Segnalibri';

  @override
  String get bookmarksTabHighlights => 'In Evidenza';

  @override
  String get highlightOpenInBook => 'Apri nel libro';

  @override
  String get bookmarksTabWords => 'Words';

  @override
  String get wordsEmpty => 'Words you look up while reading are kept here.';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Review $count words',
      one: 'Review 1 word',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => 'Review words';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words left',
      one: '1 word left',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => 'All caught up';

  @override
  String get wordsShowMeaning => 'Show meaning';

  @override
  String get wordsForgot => 'Forgot';

  @override
  String get wordsGotIt => 'Got it';

  @override
  String get wordsSave => 'Save word';

  @override
  String get wordsRemoveFromSaved => 'Remove from saved words';

  @override
  String wordsRemoved(String word) {
    return 'Removed \"$word\"';
  }

  @override
  String get highlightDeleteAction => 'Elimina contenuto in evidenza';

  @override
  String get highlightDeleted => 'Evidenziazione eliminata';

  @override
  String highlightsDeleteCount(int count) {
    return 'Eliminare $count contenuti in evidenza ?';
  }

  @override
  String highlightsDeletedCount(int count) {
    return 'Eliminati  $count contenuti in evidenza';
  }

  @override
  String get quoteShareTitle => 'Condividi citazione';

  @override
  String get quoteShareAction => 'Condividi';

  @override
  String get quoteShareFailed => 'Impossibile creare l\'immagine di citazione';

  @override
  String get quoteShapePortrait => 'Ritratto';

  @override
  String get quoteShapeSquare => 'Quadrato';

  @override
  String get quoteShapeStory => 'Storia';

  @override
  String get quoteStyleBlur => 'Blurred';

  @override
  String get quoteStyleDim => 'Dimmed';

  @override
  String get quoteStyleNone => 'Plain cover';

  @override
  String get quoteTextLight => 'Light text';

  @override
  String get quoteTextDark => 'Dark text';

  @override
  String get quoteFieldTitle => 'Title';

  @override
  String get quoteFieldDetail => 'Details';

  @override
  String get quoteFieldDetailHint => 'Author, chapter, page, who said it';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => 'Cancel selection';

  @override
  String get bookmarksSortedByNewest => 'Sorted by newest';

  @override
  String get bookmarksSortedByPosition => 'Sorted by position';

  @override
  String get bookmarksSelect => 'Select';

  @override
  String get bookmarksNoBookmarks => 'No bookmarks yet';

  @override
  String get bookmarksSearchHint => 'Search bookmarks';

  @override
  String get bookmarksNoMatches => 'No bookmarks match your search';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloading $count books',
      one: 'Downloading 1 book',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => 'Already downloaded';

  @override
  String bookmarksDeleteCount(int count) {
    return 'Delete $count bookmark(s)?';
  }

  @override
  String get bookmarksDeleteContent => 'This cannot be undone.';

  @override
  String bookmarksDeletedCount(int count) {
    return 'Deleted $count bookmark(s)';
  }

  @override
  String get bookmarksJumpTitle => 'Jump to bookmark?';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '\"$title\" at $position\nin $bookTitle';
  }

  @override
  String get bookmarksJump => 'Jump';

  @override
  String get bookmarksNotConnected => 'Not connected to server';

  @override
  String get bookmarksCouldNotLoad => 'Could not load book';

  @override
  String bookmarksSelectedCount(int count) {
    return '$count selected';
  }

  @override
  String get statsTitle => 'Your Stats';

  @override
  String get statsCouldNotLoad => 'Couldn\'t load stats';

  @override
  String get statsTotalListeningTime => 'TOTAL LISTENING TIME';

  @override
  String get statsHoursUnit => 'h';

  @override
  String get statsMinutesUnit => 'm';

  @override
  String get statsSecondsUnit => 's';

  @override
  String statsDaysOfAudio(String days) {
    return 'Questi $days giorni in audio';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return 'That\'s $hours hours of audio';
  }

  @override
  String get statsToday => 'Today';

  @override
  String get statsThisWeek => 'This Week';

  @override
  String get statsThisMonth => 'This Month';

  @override
  String get statsActivity => 'Activity';

  @override
  String get statsCurrentStreak => 'Current Streak';

  @override
  String get statsBestStreak => 'Best Streak';

  @override
  String get statsFinished => 'Finito';

  @override
  String get statsBooksFinished => 'Libri';

  @override
  String get statsEpisodesFinished => 'Episodi';

  @override
  String get statsBooksThisYear => 'Libri di quest\'anno';

  @override
  String get statsEpisodesThisYear => 'Episodi di quest\'anno';

  @override
  String get statsRemoveFromYearTitle => 'Rimuovi da quest\'anno';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return 'La data finale sarà ancora $date sul server. Questo rimuove solo \"$title\" ';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return 'La data finale rimane sul server. Questo rimuove solo \"$title\" dalla tua lista dei Libri di quest\'anno  Absorb.';
  }

  @override
  String get statsRemovedFromYear => 'Rimosso da quest\'anno';

  @override
  String get statsAddBackToYearTitle => 'Aggiungi a questo anno';

  @override
  String statsAddBackToYearBody(String title) {
    return 'Aggiungi \"$title\" di nuovo alla lista dei Libri di quest\'anno Absorb?';
  }

  @override
  String get statsAddBack => 'Aggiungi di nuovo';

  @override
  String get statsAddedBackToYear => 'Aggiunto di nuovo a quest\'anno';

  @override
  String get statsHiddenFromYear => 'Nascosto da quest\'anno';

  @override
  String get statsNothingHidden => 'Niente di nascosto';

  @override
  String get settingsCustomizeStats => 'Personalizza le statistiche';

  @override
  String get statsGoalTitle => 'Obiettivo di ascolto';

  @override
  String get statsGoalOff => 'Spento';

  @override
  String get statsGoalDaily => 'Giornaliero';

  @override
  String get statsGoalWeekly => 'Settimanale';

  @override
  String get statsGoalMonthly => 'Mensile';

  @override
  String get statsGoalTarget => 'Target';

  @override
  String get statsGoalEnterTitle => 'Imposta target';

  @override
  String get statsGoalEnterTimeHint => 'Minuti o h:mm';

  @override
  String statsBooksShort(int count) {
    return '$count libri';
  }

  @override
  String get statsBookChallengeTitle => 'Sfida di lettura';

  @override
  String get statsBookChallengeDesc => 'Libri da finire quest\'anno';

  @override
  String get statsBookChallengeOnServer => 'Saved on your server';

  @override
  String statsServerBookGoalRange(int max) {
    return 'Enter a number from 1 to $max';
  }

  @override
  String get statsServerBookGoalLoadFailed => 'Couldn\'t load the goal';

  @override
  String get statsServerBookGoalOffline =>
      'Couldn\'t reach the server, so the goal wasn\'t saved';

  @override
  String get statsServerBookGoalTimeout =>
      'The server took too long, so the goal wasn\'t saved';

  @override
  String get statsServerBookGoalServerError =>
      'The server had a problem, so the goal wasn\'t saved';

  @override
  String get statsServerBookGoalNotSaved => 'The goal wasn\'t saved';

  @override
  String get titleOrderTitle => 'Title order';

  @override
  String get titleOrderSkipArticles => 'Skip A, An and The';

  @override
  String get titleOrderAsWritten => 'As written';

  @override
  String get titleOrderLoadFailed => 'Couldn\'t load the title order';

  @override
  String get titleOrderOffline =>
      'Couldn\'t reach the server, so the title order wasn\'t saved';

  @override
  String get titleOrderNotSaved => 'The title order wasn\'t saved';

  @override
  String statsServerBookGoalRefused(String reason) {
    return 'The goal wasn\'t saved: $reason';
  }

  @override
  String get statsDailyGoal => 'Obiettivo giornaliero';

  @override
  String get statsWeeklyGoal => 'Obiettivo settimanale';

  @override
  String get statsMonthlyGoal => 'Obiettivo mensile';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done di $target libri';
  }

  @override
  String get statsGoalReached => 'Obiettivo raggiunto';

  @override
  String widgetTimeLeft(String time) {
    return '$time left';
  }

  @override
  String widgetChapterTimeLeft(String time) {
    return '$time left in chapter';
  }

  @override
  String get widgetNothingToContinue => 'Nothing to continue';

  @override
  String get widgetDayStreak => 'Day streak';

  @override
  String widgetChangeOnLastWeek(String percent) {
    return '$percent on last week';
  }

  @override
  String get statsChartTitle => 'Grafico di ascolto';

  @override
  String get statsChartBar => 'Barra';

  @override
  String get statsChartLine => 'Linea';

  @override
  String get statsChartHeatmap => 'Heatmap';

  @override
  String get statsChartDays7 => '7 giorni';

  @override
  String get statsChartDays30 => '30 giorni';

  @override
  String get statsLast30Days => 'Ultimi 30 giorni';

  @override
  String get statsThisYearTitle => 'Quest\'anno';

  @override
  String get statsSectionsTitle => 'Sezioni';

  @override
  String get statsSectionTimePeriods => 'Periodi di tempo';

  @override
  String get statsHeatmapLess => 'Di meno';

  @override
  String get statsHeatmapMore => 'Di più';

  @override
  String get statsDayOfWeek => 'Media per giorno della settimana';

  @override
  String get statsTimeSavedLabel => 'Risparmiato grazie alla velocità';

  @override
  String statsTimeSavedSince(String date) {
    return 'dal $date';
  }

  @override
  String get statsTimeSavedReset => 'Reimposta tempo risparmiato';

  @override
  String get statsTimeSavedResetConfirm =>
      'Il tempo risparmiato inizierà il conteggio di nuovo da oggi.';

  @override
  String get statsTimeSavedResetDone => 'Tempo risparmiato salvato';

  @override
  String statsOnPaceFor(int count) {
    return 'In linea con l\'obiettivo di $count libri';
  }

  @override
  String get statsDaysActive => 'Giorni Attivi';

  @override
  String get statsDailyAverage => 'Media giornaliera';

  @override
  String get statsLast7Days => 'Ultimi 7 Giorni';

  @override
  String get statsMostListened => 'Più ascoltati';

  @override
  String get statsRecentSessions => 'Sessioni Recenti';

  @override
  String get appShellHomeTab => 'Home';

  @override
  String get appShellLibraryTab => 'Libreria';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Finished on another device';

  @override
  String get appShellAbsorbingTab => 'Assorbimento';

  @override
  String get appShellStatsTab => 'Statistiche';

  @override
  String get appShellSettingsTab => 'Impostazioni';

  @override
  String get appShellDiscoverTab => 'Scopri';

  @override
  String get appShellShowsTab => 'Spettacoli';

  @override
  String get appShellPodcastsTab => 'Podcast';

  @override
  String get libraryTabEpisodes => 'Episodi';

  @override
  String get filterAllEpisodes => 'Tutti';

  @override
  String get filterUnplayed => 'Non Riprodotti';

  @override
  String get episodeFeedEmpty => 'Nessun episodio corrisponde a questo filtro';

  @override
  String get podcastFilterUpNext => 'Successivo';

  @override
  String get podcastFilterNew => 'Nuovo ';

  @override
  String get settingsPodcastTab => 'Scheda Podcast';

  @override
  String get settingsPodcastTabDesc =>
      'Assegna a una libreria podcast la sua scheda nella barra in basso';

  @override
  String get settingsPodcastTabLibrary => 'Libreria schede Podcast';

  @override
  String get settingsStatsTab => 'Scheda delle statistiche';

  @override
  String get settingsStatsTabDesc =>
      'Mantieni le statistiche nella barra inferiore. Disattivalo per avere più spazio su un schermo piccolo';

  @override
  String get settingsOpenStats => 'Apri Le Statistiche';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle =>
      'iOS glass per la barra delle schede, le pillole della libreria e i toast';

  @override
  String get materialExpressiveLabel => 'Materiale 3 Espressivo';

  @override
  String get materialExpressiveSubtitle =>
      'Forme giocose nella barra delle schede, tasto play e switch';

  @override
  String get settingsMergeImpliedByPodcastTab =>
      'Sempre acceso mentre la scheda Podcast è abilitata';

  @override
  String get settingsEpisodeNotifs => 'Impostazioni delle notifiche';

  @override
  String get settingsEpisodeNotifsDesc =>
      'Nuovi episodi podcast, prossime uscite di libri e notifiche BookOrbit, controllati in background';

  @override
  String get notifIntervalOff => 'Off';

  @override
  String notifIntervalMinutes(int n) {
    return 'Ogni $n minuti';
  }

  @override
  String get notifIntervalHour => 'Ogni ora';

  @override
  String notifIntervalHours(int n) {
    return 'Ogni $n ore';
  }

  @override
  String get settingsBatteryUnrestricted =>
      'Consenti l\'uso senza restrizioni della batteria';

  @override
  String get settingsBatteryUnrestrictedDesc =>
      'Mantiene il sistema dal mettere in pausa i controlli in background su alcuni telefoni';

  @override
  String get appShellPressBackToExit => 'Premi ancora indietro per uscire';

  @override
  String get settingsTitle => 'Impostazioni';

  @override
  String get sectionAppearance => 'Aspetto';

  @override
  String get appIconLabel => 'Icona dell\'app';

  @override
  String get appIconClassic => 'Classica';

  @override
  String get appIconAurora => 'Aurora';

  @override
  String get appIconLight => 'Light';

  @override
  String get appIconTeal => 'Teal';

  @override
  String get appIconBlue => 'Blu';

  @override
  String get appIconSky => 'Sky';

  @override
  String get appIconPurple => 'Viola';

  @override
  String get appIconPink => 'Rosa';

  @override
  String get appIconRed => 'Rosso';

  @override
  String get appIconOrange => 'Arancione';

  @override
  String get appIconYellow => 'Giallo';

  @override
  String get appIconGreen => 'Verde';

  @override
  String get appIconFailed => 'Impossibile cambiare l\'icona dell\'app';

  @override
  String get appIconAndroidNote =>
      'Il launcher può impiegare un momento per mostrare la nuova icona, e potrebbe essere necessario aggiungere una scorciatoia Absorb sulla schermata iniziale.';

  @override
  String get languageLabel => 'Lingua';

  @override
  String get languageSystemDefault => 'Predefinito del sistema';

  @override
  String get languageHelpTranslateInvite =>
      'Vuoi aiutare a tradurre Absorb nella tua lingua?';

  @override
  String get themeLabel => 'Tema';

  @override
  String get themeDark => 'Scuro';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => 'Chiaro';

  @override
  String get themeAuto => 'Automatico';

  @override
  String get colorSourceLabel => 'Sorgente colore';

  @override
  String get colorSourceCoverDescription =>
      'I colori dell\'app seguono la copertina del libro in riproduzione';

  @override
  String get colorSourceWallpaperDescription =>
      'I colori delle app seguono lo sfondo del sistema';

  @override
  String get colorSourceWallpaper => 'Sfondo';

  @override
  String get colorSourceNowPlaying => 'In Riproduzione';

  @override
  String get colorSourceDynamic => 'Dinamico';

  @override
  String get colorSourceManual => 'Manuale';

  @override
  String get colorSourceManualDescription =>
      'Usa un colore fisso dell\'app che scegli qui sotto';

  @override
  String get colorSourceCustom => 'Personalizzato';

  @override
  String get useColorEverywhereLabel => 'Usa questo colore ovunque';

  @override
  String get useColorEverywhereSubtitle =>
      'Colora anche le pagine di dettaglio del libro e la carta del player con il colore del set invece della copertina di ogni libro';

  @override
  String get flatBackgroundLabel => 'Sfondo piatto';

  @override
  String get flatBackgroundSubtitle =>
      'Nessun bagliore dietro le pagine. Nero puro in modalità scura per gli schermi OLED.';

  @override
  String get appStyleLabel => 'App pages';

  @override
  String get appStyleGlow => 'Glow';

  @override
  String get appStyleTonal => 'Tonal';

  @override
  String get appStyleFlat => 'Flat';

  @override
  String get appStyleGlowDescription =>
      'Gray pages with a soft glow of color at the top';

  @override
  String get appStyleTonalDescription =>
      'Pages, bars and sheets all take the color';

  @override
  String get tonalStrengthLabel => 'Tonal strength';

  @override
  String get windowBackground => 'Window background';

  @override
  String get windowBackgroundSubtitle =>
      'What shows behind the sidebar, the title bar and the playing bar';

  @override
  String get windowBackgroundSolid => 'Solid';

  @override
  String get windowBackgroundMica => 'Mica';

  @override
  String get windowBackgroundFrosted => 'Frosted';

  @override
  String get popupLook => 'Pop-ups and panels';

  @override
  String get popupLookSubtitle =>
      'Frosted blurs what is behind pop-ups, the sidebar and the library header';

  @override
  String get einkModeLabel => 'Modalità E-ink';

  @override
  String get einkModeSubtitle =>
      'Ad alto contrasto in bianco e nero senza animazioni, realizzato per schermi e-ink';

  @override
  String get einkModeIntroBody =>
      'Realizzato per schermi E-ink. L\'app passa a un look bianco e nero piatto con alto contrasto, le animazioni sono disattivate, la scheda riproduzione perde lo sfondo, e la connessione live server rimane spenta per risparmiare batteria. La riproduzione e i progressi continuano a sincronizzare normalmente. Le tue impostazioni di aspetto sono mantenute e tornano quando lo disattivi.';

  @override
  String get einkModeIntroConfirm => 'Attiva';

  @override
  String get backgroundIntensityLabel => 'Opacità dello sfondo';

  @override
  String get startScreenLabel => 'Schermata iniziale';

  @override
  String get startScreenSubtitle => 'Quale scheda aprire all\'avvio dell\'app';

  @override
  String get startScreenHome => 'Home';

  @override
  String get startScreenLibrary => 'Libreria';

  @override
  String get startScreenAbsorb => 'Absorb';

  @override
  String get startScreenStats => 'Statistiche';

  @override
  String get animationsLabel => 'Animations';

  @override
  String get animationsDefault => 'Default';

  @override
  String get animationsFaster => 'Faster';

  @override
  String get animationsOff => 'Off';

  @override
  String get animationsDefaultSubtitle => 'Pages slide and cards grow and flip';

  @override
  String get animationsFasterSubtitle =>
      'The same moves in about half the time';

  @override
  String get animationsOffSubtitle => 'Everything opens and switches instantly';

  @override
  String get hapticFeedback => 'Haptic feedback';

  @override
  String get hapticFeedbackOnSubtitle =>
      'A light tap back when you press or drag';

  @override
  String get hapticFeedbackOffSubtitle => 'No vibration when you press or drag';

  @override
  String get rectangleBookCovers => 'Copertine rettangolari';

  @override
  String get progressTextSize => 'Dimensione del testo in avanzamento';

  @override
  String get rectangleBookCoversOnSubtitle =>
      'Le copertine sono visualizzate in proporzione 2:3 del libro';

  @override
  String get rectangleBookCoversOffSubtitle => 'Le copertine sono quadrate';

  @override
  String get coverSize => 'Dimensione copertina';

  @override
  String get coverSizeSubtitle =>
      'Quante copertine si adattano alla griglia della libreria';

  @override
  String get coverSizeSmall => 'Piccolo';

  @override
  String get coverSizeMedium => 'Medio';

  @override
  String get coverSizeLarge => 'Grande';

  @override
  String get sectionAbsorbingCards => 'Carte Di Assorbimento';

  @override
  String get fullScreenPlayer => 'Lettore a schermo intero';

  @override
  String get fullScreenPlayerOnSubtitle =>
      'On - i libri si aprono a schermo intero quando riprodotti';

  @override
  String get fullScreenPlayerOffSubtitle =>
      'Off - riproduci nella visualizzazione a schede';

  @override
  String get fullBookScrubber => 'Scrubber completo del libro';

  @override
  String get fullBookScrubberOnSubtitle =>
      'On - slider ricercabile su tutto il libro';

  @override
  String get fullBookScrubberOffSubtitle =>
      'Off - solo la barra di avanzamento';

  @override
  String get cardScrubbers => 'Barra di avanzamento';

  @override
  String get cardScrubbersBoth => 'Entrambi';

  @override
  String get cardScrubbersChapter => 'Capitolo';

  @override
  String get cardScrubbersLocked => 'Locked';

  @override
  String get cardScrubbersBothSubtitle => 'Full book and chapter bars can seek';

  @override
  String get cardScrubbersChapterSubtitle => 'Only the chapter bar can seek';

  @override
  String get cardScrubbersLockedSubtitle => 'Progress is shown without seeking';

  @override
  String get bookBarChapterMarks => 'Chapter marks';

  @override
  String get bookBarChapterMarksSubtitle =>
      'Show where each chapter ends on the book progress bar';

  @override
  String get cardControlShapes => 'Shapes around the controls';

  @override
  String get cardControlShapesSubtitle =>
      'Put a shape behind the skip and chapter buttons on the card';

  @override
  String get cardTitleUnderCover => 'Title under the cover';

  @override
  String get cardTitleUnderCoverSubtitle =>
      'Show the title and author on the card, below the cover';

  @override
  String get chapterButtonsOnBar => 'Chapter buttons on the chapter bar';

  @override
  String get chapterButtonsOnBarSubtitle =>
      'Put previous and next chapter at the ends of the chapter bar';

  @override
  String get chapterButtonsOnBarHint => 'Make room for the skip buttons';

  @override
  String get chapterButtonsOnBarHintSubtitle =>
      'The chapter buttons can sit at the ends of the chapter bar instead';

  @override
  String get chapterButtonsOnBarHintAction => 'Move them';

  @override
  String get speedAdjustedTime => 'Speed-adjusted time';

  @override
  String get speedAdjustedTimeOnSubtitle =>
      'On - all times reflect your playback speed';

  @override
  String get speedAdjustedTimeOffSubtitle => 'Off - showing raw audio duration';

  @override
  String get buttonLayout => 'Button layout';

  @override
  String get buttonLayoutSubtitle =>
      'How action buttons are arranged on the card';

  @override
  String get whenAbsorbed => 'When absorbed';

  @override
  String get whenAbsorbedInfoTitle => 'When Absorbed';

  @override
  String get whenAbsorbedInfoContent =>
      'Controls what happens to an absorbing card when you finish a book or episode.\n\nFinished cards are automatically removed from your Absorbing screen.';

  @override
  String get whenAbsorbedSubtitle =>
      'What happens to the absorbing card when a book or episode finishes';

  @override
  String get whenAbsorbedShowOverlay => 'Show Overlay';

  @override
  String get whenAbsorbedAutoRelease => 'Auto-release';

  @override
  String get mergeLibraries => 'Unified Absorbing';

  @override
  String get mergeLibrariesInfoTitle => 'Unified Absorbing';

  @override
  String get mergeLibrariesInfoContent =>
      'When enabled, Absorbing shows and queues books and podcast episodes from every library together. When disabled, the page and Manual queue stay within the current library or media type.';

  @override
  String get mergeLibrariesOnSubtitle =>
      'Show and queue items from all libraries together';

  @override
  String get mergeLibrariesOffSubtitle =>
      'Keep the page and Manual queue in the current library';

  @override
  String get queueMode => 'Queue mode';

  @override
  String get queueModeInfoTitle => 'Queue Mode';

  @override
  String get queueModeInfoOff => 'Off';

  @override
  String get queueModeInfoOffDesc =>
      'Playback stops when the current book or episode finishes.';

  @override
  String get queueModeInfoManual => 'Manual Queue';

  @override
  String get queueModeInfoManualDesc =>
      'Items in Absorbing are your manual queue. When one finishes, the next unfinished item plays. Use Add to Absorbing on a book or episode, then reorder it in the Queue panel.';

  @override
  String get queueModeOff => 'Off';

  @override
  String get queueModeManual => 'Manual';

  @override
  String get queueModeAuto => 'Auto';

  @override
  String get queueModePlaylist => 'Playlist';

  @override
  String get queueModeCollection => 'Collection';

  @override
  String get queueModeInfoPlaylist => 'Playlist Queue';

  @override
  String get queueModeInfoPlaylistDesc =>
      'Plays items in order from a chosen playlist, skipping anything already finished. Stops at the end of the list.';

  @override
  String get queuePlaylistPickerTitle => 'Choose a playlist';

  @override
  String get queuePlaylistNone => 'No playlist selected';

  @override
  String queuePlaylistActiveLabel(String name) {
    return 'Playlist: $name';
  }

  @override
  String get queueModePlaylistHint =>
      'Start a playlist queue by opening a playlist on the home page.';

  @override
  String get exit => 'Exit';

  @override
  String upNext(String label) {
    return 'Up next: $label';
  }

  @override
  String get nothingUpNext => 'Nothing up next';

  @override
  String get showUpNextLabel => 'Show Up next on the absorbing page';

  @override
  String get openSeries => 'Open series';

  @override
  String get openPlaylist => 'Open playlist';

  @override
  String get openCollection => 'Open collection';

  @override
  String get playlistPlayAction => 'Play playlist';

  @override
  String get playlistAllFinished => 'All finished';

  @override
  String get queueModeBooks => 'Books';

  @override
  String get queueModePodcasts => 'Podcasts';

  @override
  String get autoDownloadQueue => 'Auto-download queue';

  @override
  String get autoDownloadThisSeriesLabel => 'Auto-download this series';

  @override
  String get autoDownloadThisShowLabel => 'Auto-download this podcast';

  @override
  String get autoDownloadThisPlaylistLabel => 'Auto-download this playlist';

  @override
  String get autoDownloadThisCollectionLabel => 'Auto-download this collection';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return 'Keep next $count items downloaded';
  }

  @override
  String get autoDownloadQueueOffSubtitle => 'Off - manual downloads only';

  @override
  String get sectionPlayback => 'Playback';

  @override
  String get sectionMediaControls => 'Media Controls';

  @override
  String get defaultSpeed => 'Default speed';

  @override
  String get defaultSpeedSubtitle =>
      'New books start at this speed - each book remembers its own';

  @override
  String get skipBack => 'Skip back';

  @override
  String get skipForward => 'Skip forward';

  @override
  String get iosLockScreenSkipHint =>
      'The lock screen only draws the numbers iOS has icons for (5, 10, 15, 30, 45, 60, 75, 90). Other amounts show + on the button but still skip by your setting.';

  @override
  String get longSkipButtons => 'Long skip buttons';

  @override
  String get longSkipButtonsOnSubtitle =>
      'On - the player shows a second, bigger skip pair';

  @override
  String get longSkipButtonsOffSubtitle =>
      'Off - just the regular skip buttons';

  @override
  String get longSkipBack => 'Long skip back';

  @override
  String get longSkipForward => 'Long skip forward';

  @override
  String get coverShapeDefault => 'Default';

  @override
  String get coverShapeSquare => 'Square';

  @override
  String get coverShapeRectangle => 'Rectangle';

  @override
  String get coverShapeLabel => 'Cover shape';

  @override
  String get showSubtitles => 'Show subtitles';

  @override
  String get showSubtitlesOnSubtitle =>
      'Subtitles show under book titles in the library and on home';

  @override
  String get showSubtitlesOffSubtitle =>
      'Off - subtitles only on the book details sheet';

  @override
  String get subtitleVisibilityLabel => 'Subtitles';

  @override
  String get subtitleVisibilityDefault => 'Default';

  @override
  String get subtitleVisibilityShow => 'Show';

  @override
  String get subtitleVisibilityHide => 'Hide';

  @override
  String currentLibrarySettingsTitle(String name) {
    return 'Current library: $name';
  }

  @override
  String get currentLibrarySkipOverride => 'Custom skip amounts';

  @override
  String get currentLibrarySkipOverrideOnSubtitle =>
      'On - this library uses its own skip amounts';

  @override
  String get currentLibrarySkipOverrideOffSubtitle =>
      'Off - this library uses the global skip amounts';

  @override
  String get currentLibrarySpeedOverride => 'Custom default speed';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      'On - new items in this library start at their own speed';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      'Off - new items in this library start at the global default speed';

  @override
  String get currentLibrarySpeed => 'Default speed';

  @override
  String get currentLibrarySkipBack => 'Skip back';

  @override
  String get currentLibrarySkipForward => 'Skip forward';

  @override
  String get chapterProgressInNotification =>
      'Chapter progress in notification & Android Auto';

  @override
  String get chapterProgressOnSubtitle =>
      'On - notification & Android Auto show chapter progress';

  @override
  String get chapterProgressOffSubtitle => 'Off - they show full book progress';

  @override
  String get chapterProgressInNotificationIos =>
      'Chapter progress on lock screen & CarPlay';

  @override
  String get chapterProgressOnSubtitleIos =>
      'On - lock screen & CarPlay show chapter progress';

  @override
  String get chapterProgressInNowPlayingBar =>
      'Chapter progress in now playing bar';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle =>
      'On - the bottom player shows current chapter progress';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle =>
      'Off - the bottom player shows full book progress';

  @override
  String get nowPlayingText => 'Now playing text';

  @override
  String get nowPlayingTextSubtitle =>
      'Choose what the media controls show on each line';

  @override
  String get nowPlayingTopLine => 'Top line';

  @override
  String get nowPlayingSecondLine => 'Second line';

  @override
  String get nowPlayingNotShown => 'Not shown';

  @override
  String get nowPlayingTopLineRequired =>
      'The top line needs at least one item';

  @override
  String get nowPlayingPieceChapter => 'Chapter';

  @override
  String get nowPlayingPieceTitle => 'Book title';

  @override
  String get nowPlayingPieceNarrator => 'Narrator';

  @override
  String get nowPlayingPieceSeries => 'Series';

  @override
  String get nowPlayingPiecePercent => 'Book percentage';

  @override
  String get nowPlayingPieceChapterNumber => 'Chapter number';

  @override
  String get nowPlayingPieceTimeLeft => 'Time left';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return 'Ch. $number/$total';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get bookDockBadgePending => 'Pending';

  @override
  String get bookDockBadgeExtracting => 'Reading file';

  @override
  String get bookDockBadgeFetching => 'Looking up';

  @override
  String get bookDockBadgeError => 'Error';

  @override
  String get bookDockNeedsReview => 'Needs review';

  @override
  String get bookDockNoMatch => 'No match';

  @override
  String get bookDockApplied => 'Applied';

  @override
  String get bookDockNotApplied => 'Found details not used';

  @override
  String get bookDockNoDestination => 'No destination set';

  @override
  String get bookDockNoAuthor => 'No author yet';

  @override
  String get bookDockLookUpAgain => 'Look up again';

  @override
  String get bookDockLookingUp => 'Looking up details again';

  @override
  String get bookDockLookUpFailed => 'Couldn\'t look up details';

  @override
  String get bookDockProposedChanges => 'Proposed changes';

  @override
  String get bookDockNoChanges => 'No details found online yet';

  @override
  String get bookDockStillReading => 'The server is still reading this file';

  @override
  String get bookDockRoleBook => 'Book';

  @override
  String get bookDockRoleCover => 'Cover';

  @override
  String get bookDockRoleMetadata => 'Metadata';

  @override
  String get bookDockRoleExtra => 'Extra';

  @override
  String get bookDockFieldTitle => 'Title';

  @override
  String get bookDockFieldSubtitle => 'Subtitle';

  @override
  String get bookDockFieldAuthors => 'Authors';

  @override
  String get bookDockFieldSeries => 'Series';

  @override
  String get bookDockFieldPublisher => 'Publisher';

  @override
  String get bookDockFieldYear => 'Year';

  @override
  String get bookDockFieldLanguage => 'Language';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '$percent% match';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return 'Goes to $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fields',
      one: '1 field',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files in this entry',
      one: 'File in this entry',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return 'Added $date';
  }

  @override
  String get bookDockAddToLibrary => 'Add to library';

  @override
  String bookDockBulkFiled(int count, String library) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count files to $library',
      one: 'Added 1 file to $library',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkFiledSome(int added, int total, String library) {
    return 'Added $added of $total to $library';
  }

  @override
  String bookDockBulkUsedFound(int used, int total) {
    return 'Used the found details on $used of $total';
  }

  @override
  String bookDockBulkLookingUp(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Looking up details for $count files',
      one: 'Looking up details for 1 file',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemoveBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This deletes $count files from the server.',
      one: 'This deletes 1 file from the server.',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed $count files from Book Dock',
      one: 'Removed 1 file from Book Dock',
    );
    return '$_temp0';
  }

  @override
  String bookDockBulkRemovedSome(int removed, int total) {
    return 'Removed $removed of $total from Book Dock';
  }

  @override
  String get bookDockUseFound => 'Use found details';

  @override
  String get bookDockRemoveTitle => 'Remove from Book Dock?';

  @override
  String get bookDockRemoveFailed => 'Couldn\'t remove this file';

  @override
  String get bookDockPickLibrary => 'Add to which library?';

  @override
  String get bookDockNoLibraries =>
      'Your account can\'t add books to a library';

  @override
  String get bookDockFileFailed => 'Couldn\'t add this file to the library';

  @override
  String get bookDockDuplicateBody =>
      'A file with this name is already in that library. Remove it from Book Dock?';

  @override
  String get bookDockDetailsUpdated => 'Details updated';

  @override
  String get bookDockUseFoundFailed => 'No found details to use';

  @override
  String bookDockRemoveBody(String title) {
    return 'This deletes $title from the server.';
  }

  @override
  String bookDockRemoved(String title) {
    return 'Removed $title from Book Dock';
  }

  @override
  String bookDockFiled(String title, String library) {
    return 'Added $title to $library';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return 'Couldn\'t add this file: $reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return 'Already in $library';
  }

  @override
  String get bomatchSearchAll => 'Search all sources';

  @override
  String get bomatchSearching => 'Searching...';

  @override
  String get bomatchSearchFailed =>
      'Couldn\'t search for matches. Check your connection and try again.';

  @override
  String get bomatchNoResults => 'No matches found';

  @override
  String get bomatchStrong => 'Strong matches';

  @override
  String get bomatchPossible => 'Possible matches';

  @override
  String get bomatchSourceTimeout => 'timed out';

  @override
  String get bomatchSourceBusy => 'busy';

  @override
  String get bomatchSourceFailed => 'failed';

  @override
  String get bomatchLinked => 'Linked';

  @override
  String get bomatchSameIsbn => 'Same ISBN';

  @override
  String get bomatchFewDetails => 'Few details';

  @override
  String get bomatchBack => 'All results';

  @override
  String get bomatchFillEmpty => 'Fill empty';

  @override
  String get bomatchTakeAll => 'Take all';

  @override
  String get bomatchOnlyDifferences => 'Only differences';

  @override
  String get bomatchNow => 'Now';

  @override
  String get bomatchEmpty => 'Empty';

  @override
  String get bomatchKindNew => 'New';

  @override
  String get bomatchKindChange => 'Change';

  @override
  String get bomatchKindSmall => 'Small change';

  @override
  String get bomatchKindSame => 'Same';

  @override
  String get bomatchKindNone => 'Not in result';

  @override
  String get bomatchKeep => 'Keep';

  @override
  String get bomatchUse => 'Use';

  @override
  String get bomatchMerge => 'Merge';

  @override
  String get bomatchReplace => 'Replace';

  @override
  String get bomatchUseThis => 'Use this';

  @override
  String get bomatchChosen => 'Chosen';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other books',
      one: '1 other book',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count changes',
      one: '1 change',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Apply $count changes',
      one: 'Apply 1 change',
      zero: 'Apply',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other sources',
      one: '1 other source',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return 'From $source';
  }

  @override
  String get breqTitle => 'Book requests';

  @override
  String get breqTabRequest => 'Request a book';

  @override
  String get breqTabMine => 'My requests';

  @override
  String get breqTabAll => 'All requests';

  @override
  String get breqNoAccess =>
      'Your account can\'t request books on this server.';

  @override
  String get breqTitleHint => 'Book title';

  @override
  String get breqAuthorHint => 'Author';

  @override
  String get breqKindAudiobook => 'Audiobook';

  @override
  String get breqKindEbook => 'E-book';

  @override
  String get breqKindComic => 'Comic';

  @override
  String get breqSearch => 'Search';

  @override
  String get breqSearching => 'Searching...';

  @override
  String get breqSearchFailed =>
      'Couldn\'t search. Check your connection and try again.';

  @override
  String get breqSearchPrompt =>
      'Search for a book the library does not have yet to request it.';

  @override
  String get breqNoResults => 'No matching books found';

  @override
  String get breqInLibrary => 'In your library';

  @override
  String get breqYouAsked => 'You requested this';

  @override
  String get breqSomeoneAsked => 'Already requested by someone else';

  @override
  String get breqView => 'View';

  @override
  String get breqRequest => 'Request';

  @override
  String get breqRequested => 'Requested';

  @override
  String get breqAddMeToo => 'Add me too';

  @override
  String get breqLibrary => 'Library';

  @override
  String get breqLibraryApprover => 'Let the approver decide';

  @override
  String get breqLibraryChoose => 'Choose a library';

  @override
  String get breqNote => 'Note for the approver';

  @override
  String get breqNoteHint => 'Anything worth knowing about this request';

  @override
  String get breqAutoApproved => 'Your requests are approved right away.';

  @override
  String get breqSubmitted => 'Request submitted';

  @override
  String get breqJoined => 'Added you to the existing request';

  @override
  String get breqFailed => 'Couldn\'t send the request';

  @override
  String get breqStatusPending => 'Pending';

  @override
  String get breqStatusApproved => 'Approved';

  @override
  String get breqStatusRejected => 'Rejected';

  @override
  String get breqStatusCancelled => 'Cancelled';

  @override
  String get breqStatusSearching => 'Searching';

  @override
  String get breqStatusGrabbed => 'Release found';

  @override
  String get breqStatusDownloading => 'Downloading';

  @override
  String get breqStatusImporting => 'Importing';

  @override
  String get breqStatusNeedsReview => 'Needs review';

  @override
  String get breqStatusAvailable => 'Available';

  @override
  String get breqStatusFailed => 'Failed';

  @override
  String get breqWaitingApproval => 'Waiting for approval';

  @override
  String get breqWaitingRelease => 'Waiting for a release to be picked';

  @override
  String get breqLookingForRelease => 'Looking for a release';

  @override
  String get breqStartingDownload => 'Starting the download';

  @override
  String get breqAddingToLibrary => 'Adding to the library';

  @override
  String get breqWaitingCheck => 'Waiting for a manual check';

  @override
  String get breqReady => 'Ready in your library';

  @override
  String get breqSomethingWrong => 'Something went wrong';

  @override
  String get breqShowHidden => 'Show hidden';

  @override
  String get yirShareWeek => 'Share your week';

  @override
  String get yirShareMonth => 'Share your month';

  @override
  String get yirShareYear => 'Share your year';

  @override
  String get yirTotalTime => 'Total time';

  @override
  String get yirDailyAverage => 'Daily average';

  @override
  String get yirSessions => 'Sessions';

  @override
  String get yirParts => 'What\'s on it';

  @override
  String get yirPartsHint => 'Drag to change the order';

  @override
  String get yirNumbers => 'Numbers';

  @override
  String get yirChart => 'Chart';

  @override
  String get yirHowManyBooks => 'How many books';

  @override
  String get yirBackground => 'Background';

  @override
  String get yirBackgroundColor => 'Color';

  @override
  String get yirBackgroundCover => 'Book cover';

  @override
  String get yirBackgroundPlain => 'Plain';

  @override
  String get yirOwnTitle => 'Your own title';

  @override
  String get yirBookOrder => 'Book order';

  @override
  String get yirOrderTime => 'Most time';

  @override
  String get yirOrderRating => 'Your rating';

  @override
  String get yirOrderMine => 'My order';

  @override
  String get yirArrangeBooks => 'Arrange books';

  @override
  String get yirArrangeHint => 'Drag your favorites to the top';

  @override
  String get yirMoveToTop => 'Move to top';

  @override
  String get yirShareStats => 'Share your stats';

  @override
  String get yirWeek => 'Week';

  @override
  String get yirMonth => 'Month';

  @override
  String get yirYear => 'Year';

  @override
  String get yirPastWeek => 'Past 7 days';

  @override
  String get yirPastMonth => 'Past 30 days';

  @override
  String get yirPastYear => 'Past 12 months';

  @override
  String get yirWeekInReview => 'Week in Review';

  @override
  String get yirMonthInReview => 'Month in Review';

  @override
  String get yirLayoutDays => 'Days';

  @override
  String get yirTopDay => 'Busiest day';

  @override
  String get yirBooks => 'Books';

  @override
  String get yirLoadFailedHere => 'Couldn\'t load your stats';

  @override
  String get yirNothingHere => 'Nothing in these dates yet';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes listened',
      one: 'minute listened',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes read',
      one: 'minute read',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes listening and reading',
      one: 'minute listening and reading',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => 'Layout';

  @override
  String get yirLayoutHighlights => 'Highlights';

  @override
  String get yirLayoutCovers => 'Covers';

  @override
  String get yirLayoutTopBooks => 'Top books';

  @override
  String get yirLayoutMonths => 'Months';

  @override
  String get yirShape => 'Shape';

  @override
  String get yirShapeSquare => 'Square';

  @override
  String get yirShapeTall => 'Tall';

  @override
  String get yirColor => 'Color';

  @override
  String get yirColorApp => 'App color';

  @override
  String get yirLightBackground => 'Light background';

  @override
  String get yirShow => 'Show';

  @override
  String get yirShowSplit => 'Listening and reading split';

  @override
  String get yirShowMark => 'Absorb name';

  @override
  String get yirCount => 'Count';

  @override
  String get yirCountAll => 'Everything';

  @override
  String get yirCountListening => 'Listening';

  @override
  String get yirCountReading => 'Reading';

  @override
  String get yirCountPodcasts => 'Count podcasts';

  @override
  String get yirShortBooks => 'Leave out short books';

  @override
  String get yirShortBooksHelp =>
      'Books with less time than this are left out.';

  @override
  String get yirShortOff => 'Keep all';

  @override
  String get yirHoursListened => 'hours listened';

  @override
  String get yirHoursRead => 'hours read';

  @override
  String get yirHoursBoth => 'hours listening and reading';

  @override
  String get yirBooksFinished => 'Books finished';

  @override
  String get yirDaysActive => 'Days active';

  @override
  String get yirLongestStreak => 'Longest streak';

  @override
  String get yirTopMonth => 'Top month';

  @override
  String get yirListened => 'Listened';

  @override
  String get yirTopAuthors => 'Top authors';

  @override
  String get yirTopBook => 'Top book';

  @override
  String get yirBooksListened => 'Books listened';

  @override
  String get yirTopNarrator => 'Top narrator';

  @override
  String get yirLongestFinished => 'Longest finished';

  @override
  String get yirShare => 'Share';

  @override
  String get yirSavePicture => 'Save picture';

  @override
  String get yirSaved => 'Saved to Downloads';

  @override
  String get yirPictureFailed => 'Couldn\'t make the picture';

  @override
  String get yirMissingWeeks =>
      'Some weeks didn\'t load, so the times may be short.';

  @override
  String yirUnderMinutes(int n) {
    return 'Under $n min';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Under $n hours',
      one: 'Under 1 hour',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n books finished',
      one: '1 book finished',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '${h}h';
  }

  @override
  String yirDurHM(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String yirDurM(int m) {
    return '${m}m';
  }

  @override
  String get breqSort => 'Sort';

  @override
  String get breqSortStatus => 'By status';

  @override
  String get breqSortDate => 'By date';

  @override
  String get breqHidden => 'Hidden';

  @override
  String get breqMineEmpty => 'You haven\'t requested any books yet.';

  @override
  String get breqAllEmpty => 'No requests yet.';

  @override
  String get breqLoadFailed => 'Couldn\'t load requests.';

  @override
  String get breqLoadMore => 'Load more';

  @override
  String get breqApprove => 'Approve';

  @override
  String get breqReject => 'Reject';

  @override
  String get breqCancel => 'Cancel request';

  @override
  String get breqHide => 'Hide from my list';

  @override
  String get breqUnhide => 'Show in my list';

  @override
  String get breqLeave => 'Leave request';

  @override
  String get breqDelete => 'Delete request';

  @override
  String get breqOpenBook => 'Open book';

  @override
  String get breqInLibraryAction => 'Already in the library';

  @override
  String get breqInLibraryTitle => 'Already in the library';

  @override
  String get breqInLibraryBody =>
      'Pick the book that fills this request. The request is closed and any download for it is stopped.';

  @override
  String get breqInLibraryNothing => 'No books found';

  @override
  String get breqInLibraryConfirm => 'Close request';

  @override
  String get breqInLibraryToast => 'Request closed';

  @override
  String get breqCancelConfirm =>
      'Cancel this request? A download in progress stops too.';

  @override
  String get breqDeleteConfirm => 'Delete this request? This can\'t be undone.';

  @override
  String get breqRejectTitle => 'Reject request';

  @override
  String get breqRejectReason => 'Reason (optional)';

  @override
  String get breqApproveTitle => 'Approve request';

  @override
  String get breqApproveLibraryNeeded =>
      'Choose the library this book goes into.';

  @override
  String get breqApprovedToast => 'Request approved';

  @override
  String get breqRejectedToast => 'Request rejected';

  @override
  String get breqCancelledToast => 'Request cancelled';

  @override
  String get breqHiddenToast => 'Hidden from your list';

  @override
  String get breqRestoredToast => 'Back on your list';

  @override
  String get breqDeletedToast => 'Request deleted';

  @override
  String get breqLeftToast => 'You left this request';

  @override
  String get breqActionFailed => 'Couldn\'t update the request';

  @override
  String get breqFactRequestedBy => 'Requested by';

  @override
  String get breqFactRequestedOn => 'Requested on';

  @override
  String get breqFactLibrary => 'Library';

  @override
  String get breqFactDecidedBy => 'Decided by';

  @override
  String get breqFactNote => 'Note from the requester';

  @override
  String get breqFactDecisionNote => 'Decision note';

  @override
  String get breqFactAlsoWanted => 'Also wanted by';

  @override
  String get breqLibraryCta => 'Request a book';

  @override
  String get breqSettingsSubtitle =>
      'Ask for books the library does not have yet';

  @override
  String get navHoldBookRequests => 'Book requests';

  @override
  String breqLibraryDefault(String library) {
    return 'Default ($library)';
  }

  @override
  String breqFailedReason(String reason) {
    return 'Couldn\'t send the request: $reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return 'Downloading, $percent%';
  }

  @override
  String breqAddedTo(String library) {
    return 'Added to $library';
  }

  @override
  String breqRejectedWithNote(String note) {
    return 'Rejected: $note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return 'Failed: $reason';
  }

  @override
  String breqRequestedBy(String name) {
    return 'Requested by $name';
  }

  @override
  String breqActionFailedReason(String reason) {
    return 'Couldn\'t update the request: $reason';
  }

  @override
  String breqFooterCta(String query) {
    return 'Request \"$query\"';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests',
      one: '1 request',
      zero: 'No requests',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => 'Find a release';

  @override
  String get breqTryAnotherRelease => 'Try another release';

  @override
  String get breqApproveAndFind => 'Approve and find a release';

  @override
  String get breqReviewButton => 'Review download';

  @override
  String get breqStopDownload => 'Stop download';

  @override
  String get breqStopDownloadConfirm =>
      'Stop this download? The request goes back to approved so another release can be picked.';

  @override
  String get breqDiscardImport => 'Discard download';

  @override
  String get breqDiscardConfirm =>
      'Discard this download? The request is marked failed and can be tried again with another release.';

  @override
  String get breqFileAnyway => 'Add to library';

  @override
  String get breqFiledToast => 'Added to the library';

  @override
  String get breqDiscardedToast => 'Download discarded';

  @override
  String get breqStoppedToast => 'Download stopped';

  @override
  String get breqGrabTitle => 'Download this release?';

  @override
  String get breqGrab => 'Download';

  @override
  String get breqGrabbed => 'Download started';

  @override
  String get breqGrabFailed => 'Couldn\'t start that download';

  @override
  String get breqReleaseVipWarning =>
      'This tracker only lets VIP accounts download it.';

  @override
  String get breqReleaseNoBookFile =>
      'This release has no book file BookOrbit can add to a library.';

  @override
  String get breqReleaseCheckFailed =>
      'Couldn\'t check what\'s in this release. Try again or pick another one.';

  @override
  String get breqCheckingRelease => 'Checking the files...';

  @override
  String get breqSearchAgain => 'Search again';

  @override
  String get breqSearchTerms => 'Search terms';

  @override
  String get breqIsbnHint => 'Leave empty to search by title and author';

  @override
  String get breqSearchingIndexers =>
      'Searching your indexers. This can take up to a minute.';

  @override
  String get breqReleasesFailed => 'Couldn\'t search for releases.';

  @override
  String get breqNoSourcesSetUp => 'No search sources are set up in BookOrbit.';

  @override
  String get breqNoSourcesOn =>
      'Every search source is switched off in BookOrbit.';

  @override
  String get breqNoSourceCarries =>
      'None of your search sources carry this kind of book.';

  @override
  String get breqNoReleases => 'No releases found. Try different search terms.';

  @override
  String get breqFromCache => 'from a recent search';

  @override
  String get breqIndexerUnauthorized => 'sign-in failed';

  @override
  String get breqIndexerThrottled => 'busy';

  @override
  String get breqIndexerTimeout => 'timed out';

  @override
  String get breqIndexerUnreachable => 'unreachable';

  @override
  String get breqIndexerNoMedium => 'does not carry this';

  @override
  String get breqIndexerError => 'failed';

  @override
  String get breqSortBest => 'Best match';

  @override
  String get breqSortSeeders => 'Seeders';

  @override
  String get breqSortSize => 'Size';

  @override
  String get breqSortNewest => 'Newest';

  @override
  String get breqFreeleech => 'Freeleech';

  @override
  String get breqVipOnly => 'VIP only';

  @override
  String get breqAlreadyGrabbed => 'Downloaded before';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => 'Title';

  @override
  String get breqReasonAuthor => 'Author';

  @override
  String get breqReasonUnknownFormat => 'Unknown format';

  @override
  String get breqReasonExpectedSize => 'Size';

  @override
  String get breqReasonSuspiciousSize => 'Unusual size';

  @override
  String get breqReasonFreeleech => 'Freeleech';

  @override
  String get breqReasonSeveralBooks => 'Several books';

  @override
  String get breqReviewTitle => 'Download waiting for a check';

  @override
  String get breqReviewFailed => 'Couldn\'t load the download details.';

  @override
  String get breqReviewDockGone =>
      'The downloaded files are no longer in the Book Dock.';

  @override
  String get breqReviewNoLibrary =>
      'This request has no library to add the book to.';

  @override
  String breqGrabFailedReason(String reason) {
    return 'Couldn\'t start that download: $reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return 'Couldn\'t check what\'s in this release: $reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return 'Couldn\'t search for releases: $reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return 'Couldn\'t load the download details: $reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count releases',
      one: '1 release',
      zero: 'No releases',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String breqSeeders(int seeders, int leechers) {
    return '$seeders seeders, $leechers leechers';
  }

  @override
  String breqScore(int score) {
    return 'Score $score';
  }

  @override
  String breqReasonPreferredFormat(String format) {
    return 'Preferred $format';
  }

  @override
  String breqReasonFormat(String format) {
    return '$format';
  }

  @override
  String breqReasonSeeders(String count) {
    return '$count seeders';
  }

  @override
  String breqReviewScore(int score, int threshold) {
    return 'Match score $score. Downloads scoring $threshold or more are added on their own.';
  }

  @override
  String breqReviewRequested(String value) {
    return 'Requested: $value';
  }

  @override
  String breqReviewImported(String value) {
    return 'Downloaded: $value';
  }

  @override
  String get breqKindBoth => 'Both';

  @override
  String get breqEbookLibrary => 'E-book library';

  @override
  String get breqAudiobookLibrary => 'Audiobook library';

  @override
  String get breqRequestBoth => 'Request both';

  @override
  String get breqAddMeToBoth => 'Add me to both';

  @override
  String get breqRequestEbook => 'Request e-book';

  @override
  String get breqRequestAudiobook => 'Request audiobook';

  @override
  String get breqAddMeEbook => 'Add me to the e-book request';

  @override
  String get breqAddMeAudiobook => 'Add me to the audiobook request';

  @override
  String get breqPairSubmitted => 'Requested the e-book and the audiobook';

  @override
  String get breqPairOneJoined =>
      'Requested both. One was already on its way, so you were added to that request';

  @override
  String get breqJoinedBoth => 'Added you to both requests';

  @override
  String get breqJoinsOwned =>
      'Requested. It will join the copy already in your library';

  @override
  String get speedBookmarkInControls => 'Speed & bookmark in media controls';

  @override
  String get speedBookmarkOnSubtitle =>
      'On - notification shows speed & bookmark; chapter skip stays in Android Auto';

  @override
  String get speedBookmarkOffSubtitle =>
      'Off - notification shows chapter skip; speed & bookmark stay in Android Auto';

  @override
  String get lockSeekBar => 'Lock the seek bar';

  @override
  String get lockSeekBarOnSubtitle =>
      'On - the scrubber in the notification, lockscreen and car shows progress but can\'t be dragged';

  @override
  String get lockSeekBarOffSubtitle =>
      'Off - drag the scrubber in the notification, lockscreen and car to jump around';

  @override
  String get autoRewindOnResume => 'Auto-rewind on resume';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return 'On - ${min}s to ${max}s based on pause length';
  }

  @override
  String get autoRewindOffSubtitle => 'Off';

  @override
  String get rewindRange => 'Rewind range';

  @override
  String get rewindAfterPausedFor => 'Rewind after paused for';

  @override
  String get rewindAnyPause => 'Any pause';

  @override
  String get rewindAlwaysLabel => 'Always';

  @override
  String get rewindAlwaysDescription =>
      'Rewinds every time you resume, even after quick interruptions';

  @override
  String rewindAfterDescription(String seconds) {
    return 'Only rewinds if paused for $seconds+ seconds';
  }

  @override
  String get chapterBarrier => 'Chapter barrier';

  @override
  String get chapterBarrierSubtitle =>
      'Don\'t auto-rewind past the start of the current chapter';

  @override
  String get rewindInstant => 'Instant';

  @override
  String rewindPause(String duration) {
    return '$duration pause';
  }

  @override
  String get rewindNoRewind => 'no rewind';

  @override
  String rewindSeconds(String seconds) {
    return '${seconds}s rewind';
  }

  @override
  String get sectionSleepTimer => 'Sleep Timer';

  @override
  String get sleep => 'Sleep';

  @override
  String get sleepTimer => 'Sleep Timer';

  @override
  String get shakeDuringSleepTimer => 'Shake during sleep timer';

  @override
  String get shakeOff => 'Off';

  @override
  String get shakeAddTime => 'Add Time';

  @override
  String get shakeReset => 'Reset';

  @override
  String get shakeAdds => 'Shake adds';

  @override
  String get sleepAddAmount => 'Add time amount';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get shakeSensitivity => 'Shake sensitivity';

  @override
  String get shakeSensitivityVeryLow => 'Very low';

  @override
  String get shakeSensitivityLow => 'Low';

  @override
  String get shakeSensitivityMedium => 'Medium';

  @override
  String get shakeSensitivityHigh => 'High';

  @override
  String get shakeSensitivityVeryHigh => 'Very high';

  @override
  String get buttonDuringSleepTimer => 'Headphone button during wind-down';

  @override
  String get buttonDuringSleepTimerHint =>
      'In the final wind-down moments, one press resets the timer instead of pausing. Double press still skips.';

  @override
  String get resetTimerOnPause => 'Reset timer on pause';

  @override
  String get resetTimerOnPauseOnSubtitle =>
      'Timer restarts from full duration when you resume';

  @override
  String get resetTimerOnPauseOffSubtitle =>
      'Timer continues from where it left off';

  @override
  String get fadeVolumeBeforeSleep => 'Fade volume before sleep';

  @override
  String get fadeVolumeOnSubtitle =>
      'Gradually lowers volume during the last 30 seconds';

  @override
  String get fadeVolumeOffSubtitle =>
      'Playback stops immediately when timer ends';

  @override
  String get autoSleepTimer => 'Auto sleep timer';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start - $end - $duration min';
  }

  @override
  String get autoSleepTimerOffSubtitle =>
      'Automatically start a sleep timer during a time window';

  @override
  String get windowStart => 'Window start';

  @override
  String get windowEnd => 'Window end';

  @override
  String get timerDuration => 'Timer duration';

  @override
  String get timer => 'Timer';

  @override
  String get endOfChapter => 'End of Chapter';

  @override
  String startMinTimer(int minutes) {
    return 'Start $minutes min timer';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return 'Sleep after $count $label';
  }

  @override
  String get addMoreTime => 'Add more time';

  @override
  String get cancelTimer => 'Cancel timer';

  @override
  String chaptersLeftCount(int count) {
    return '$count ch left';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count ch';
  }

  @override
  String get sectionDownloadsAndStorage => 'Downloads & Storage';

  @override
  String get downloadOverWifiOnly => 'Download network';

  @override
  String get downloadOverWifiOnSubtitle => 'Wi-Fi only';

  @override
  String get downloadOverWifiOffSubtitle => 'Any connection';

  @override
  String get autoDownloadOnWifi => 'Auto-download books you start';

  @override
  String get autoDownloadOnWifiInfoTitle => 'Auto-Download Books You Start';

  @override
  String get autoDownloadOnWifiInfoContent =>
      'When you start streaming a book, the full book downloads in the background so you\'ll have it offline without starting the download yourself. These downloads follow your Download network setting above, so set it to Any connection if you want them to run on mobile data too.';

  @override
  String get autoDownloadOnWifiOnSubtitle =>
      'Streamed books download in the background automatically';

  @override
  String get autoDownloadOnWifiOffSubtitle => 'Off';

  @override
  String get concurrentDownloads => 'Concurrent downloads';

  @override
  String get autoDownload => 'Auto-download';

  @override
  String get autoDownloadSubtitle =>
      'Enable per series, podcast, playlist or collection from their detail pages';

  @override
  String get autoDownloadEnabledFor => 'Turned on for';

  @override
  String get autoDownloadEnabledForNone => 'Nothing yet';

  @override
  String get autoDownloadSourceUnnamed => 'Not loaded yet';

  @override
  String get keepNext => 'Keep next';

  @override
  String get keepNextInfoTitle => 'Keep Next';

  @override
  String get keepNextInfoContent =>
      'The number of items to keep downloaded, including the one you\'re currently listening to. For example, \"Keep next 3\" means the current book plus the next 2 in that series, podcast, playlist or collection will stay downloaded. This applies to every auto-download you turn on.';

  @override
  String get deleteAbsorbedDownloads => 'Delete absorbed downloads';

  @override
  String get deleteAbsorbedDownloadsInfoTitle => 'Delete Absorbed Downloads';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      'When enabled, downloaded books or episodes are automatically deleted from this device after you finish them in Absorb. Finishing an item on the web or another device won’t delete its download here, unless Also when finished elsewhere is turned on.';

  @override
  String get deleteAbsorbedOnSubtitle =>
      'Finished items are removed to save space';

  @override
  String get deleteAbsorbedOffSubtitle => 'Off - finished downloads kept';

  @override
  String get downloadLocation => 'Download location';

  @override
  String get storageUsed => 'Storage used';

  @override
  String storageUsedByDownloads(String size) {
    return '$size used by downloads';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '$free free of $total';
  }

  @override
  String get manageDownloads => 'Manage downloads';

  @override
  String get streamingCache => 'Streaming cache';

  @override
  String get streamingCacheInfoTitle => 'Streaming Cache';

  @override
  String get streamingCacheInfoContent =>
      'Caches streamed audio to disk so it doesn\'t need to be re-downloaded if you seek back or re-listen to sections. The cache is automatically managed - oldest files are removed when the size limit is reached. This is separate from fully downloaded books.';

  @override
  String get streamingCacheOff => 'Off';

  @override
  String get streamingCacheOffSubtitle =>
      'Off - audio is streamed without caching';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size MB - recently streamed audio is cached to disk';
  }

  @override
  String get clearCache => 'Clear cache';

  @override
  String get streamingCacheCleared => 'Streaming cache cleared';

  @override
  String get sectionLibrary => 'Library';

  @override
  String get hideEbookOnlyTitles => 'Hide eBook-only titles';

  @override
  String get hideEbookOnlyOnSubtitle => 'Books with no audio files are hidden';

  @override
  String get hideEbookOnlyOffSubtitle => 'Off - all library items shown';

  @override
  String get audibleRatings => 'Audible ratings';

  @override
  String get audibleRatingsOnSubtitle =>
      'On - book details show the Audible rating';

  @override
  String get audibleRatingsOffSubtitle => 'Off - no Audible lookup or stars';

  @override
  String get homeCardsOpenDetails => 'Open details from Home';

  @override
  String get homeCardsOpenDetailsOnSubtitle =>
      'Tapping a Continue Listening or Continue Reading card opens its details';

  @override
  String get homeCardsOpenDetailsOffSubtitle =>
      'Tapping a Continue Listening or Continue Reading card picks up where you left off';

  @override
  String get showGoodreadsButton => 'Show Goodreads button';

  @override
  String get showGoodreadsOnSubtitle =>
      'Book detail sheet shows a link to Goodreads';

  @override
  String get showGoodreadsOffSubtitle => 'Off - Goodreads button hidden';

  @override
  String get sectionPermissions => 'Permissions';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'For download progress and playback controls';

  @override
  String get notificationsAlreadyEnabled => 'Notifications already enabled';

  @override
  String get unrestrictedBattery => 'Unrestricted battery';

  @override
  String get unrestrictedBatterySubtitle =>
      'Prevents Android from killing background playback';

  @override
  String get batteryAlreadyUnrestricted => 'Battery already unrestricted';

  @override
  String get sectionIssuesAndSupport => 'Issues & Support';

  @override
  String get bugsAndFeatureRequests => 'Bugs & Feature Requests';

  @override
  String get bugsAndFeatureRequestsSubtitle => 'Open an issue on GitHub';

  @override
  String get joinDiscord => 'Join Discord';

  @override
  String get joinDiscordSubtitle => 'Community, support, and updates';

  @override
  String get contact => 'Contact';

  @override
  String get contactSubtitle => 'Send device info via email';

  @override
  String get enableLogging => 'Enable logging';

  @override
  String get enableLoggingOnSubtitle =>
      'On - logs are being captured (restart to apply)';

  @override
  String get enableLoggingOffSubtitle => 'Off - no logs captured';

  @override
  String get loggingEnabledSnackbar =>
      'Logging enabled - restart app to start capturing';

  @override
  String get loggingDisabledSnackbar =>
      'Logging disabled - restart app to stop capturing';

  @override
  String get sendLogs => 'Export logs';

  @override
  String get sendLogsSubtitle => 'Download or share the .txt log file';

  @override
  String failedToShare(String error) {
    return 'Failed to export: $error';
  }

  @override
  String get clearLogs => 'Clear logs';

  @override
  String get logsCleared => 'Logs cleared';

  @override
  String get clearLogsQuestion => 'Clear logs?';

  @override
  String get clearLogsContent =>
      'This can\'t be undone. Send them first if you might want them.';

  @override
  String get appLogsView => 'View log';

  @override
  String get appLogsViewSubtitle => 'Watch what the app is doing as it happens';

  @override
  String get appLogsTitle => 'App log';

  @override
  String get appLogsOffNote =>
      'Lines are only kept while the app is open. Turn on logging to also save them to a file.';

  @override
  String get appLogsEmpty => 'Nothing logged yet';

  @override
  String get appLogsSave => 'Save to file';

  @override
  String get logsNoMatch => 'No lines match';

  @override
  String get logsBackToNewest => 'Back to newest';

  @override
  String get sectionAdvanced => 'Advanced';

  @override
  String get localServer => 'Local server';

  @override
  String get localServerInfoTitle => 'Local Server';

  @override
  String get localServerInfoContent =>
      'If you run your Audiobookshelf server at home, you can set a local/LAN URL here. Absorb will automatically switch to the faster local connection when it detects you\'re on your home network, and fall back to your remote URL when you\'re away.';

  @override
  String get localServerOnConnectedSubtitle => 'Connected via local server';

  @override
  String get localServerOnRemoteSubtitle => 'Enabled - using remote server';

  @override
  String get localServerOffSubtitle =>
      'Auto-switch to a LAN server on your home WiFi';

  @override
  String get localServerUrlLabel => 'Local server URL';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar =>
      'Local server URL set - will connect automatically when on your home network';

  @override
  String get disableAudioFocus => 'Disable audio focus';

  @override
  String get disableAudioFocusInfoTitle => 'Audio Focus';

  @override
  String get disableAudioFocusInfoContent =>
      'By default, Android gives audio \"focus\" to one app at a time - when Absorb plays, other audio (music, videos) will pause. Disabling audio focus lets Absorb play alongside other apps. Phone calls will still pause playback regardless of this setting.';

  @override
  String get disableAudioFocusOnSubtitle =>
      'On - plays alongside other audio (still pauses for calls)';

  @override
  String get disableAudioFocusOffSubtitle =>
      'Off - other audio pauses when Absorb plays';

  @override
  String get restartRequired => 'Restart Required';

  @override
  String get restartRequiredContent =>
      'Audio focus change requires a full restart to take effect. Close the app now?';

  @override
  String get closeApp => 'Close App';

  @override
  String get trustAllCertificates => 'Trust all certificates';

  @override
  String get trustAllCertificatesInfoTitle => 'Self-signed Certificates';

  @override
  String get mp3IndexSeeking => 'MP3 index seeking';

  @override
  String get mp3IndexSeekingInfoTitle => 'MP3 Index Seeking';

  @override
  String get mp3IndexSeekingInfoContent =>
      'Only enable this if you have MP3 files that don\'t seek to the right position. Inaccurate seeking usually comes from variable bitrate (VBR) MP3s. Index seeking builds an exact time map as the file is read, so jumping near the end of a large MP3 can take a moment - especially when streaming, since the file has to be read up to that point. Takes effect the next time a book or podcast episode starts.';

  @override
  String get mp3IndexSeekingOnSubtitle =>
      'On - exact seeking for VBR MP3 files';

  @override
  String get mp3IndexSeekingOffSubtitle => 'Off - normal seeking';

  @override
  String get trustAllCertificatesInfoContent =>
      'Enable this if your Audiobookshelf server uses a self-signed certificate or a custom root CA. When enabled, Absorb will skip TLS certificate verification for all connections. Only enable this if you trust your network.';

  @override
  String get trustAllCertificatesOnSubtitle =>
      'On - accepting all certificates';

  @override
  String get trustAllCertificatesOffSubtitle =>
      'Off - only trusted certificates accepted';

  @override
  String get supportTheDev => 'Support the Dev';

  @override
  String get buyMeACoffee => 'Buy me a book';

  @override
  String appVersionFormat(String version) {
    return 'Absorb v$version';
  }

  @override
  String betaLabel(int number) {
    return 'Beta $number';
  }

  @override
  String appVersionWithServerFormat(String version, String serverVersion) {
    return 'Absorb v$version  -  Server $serverVersion';
  }

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get backupAndRestoreSubtitle =>
      'Save or restore all your settings to a file';

  @override
  String get backUp => 'Back up';

  @override
  String get restore => 'Restore';

  @override
  String get allBookmarks => 'All Bookmarks';

  @override
  String get allBookmarksSubtitle => 'View bookmarks across all books';

  @override
  String get switchAccount => 'Switch Account';

  @override
  String get addAccount => 'Add Account';

  @override
  String get logOut => 'Log out';

  @override
  String get includeLoginInfoTitle => 'Include login info?';

  @override
  String get includeLoginInfoContent =>
      'Would you like to include login credentials for all your saved accounts in the backup?\n\nThis makes it easy to restore on a new device, but the file will contain your auth tokens.';

  @override
  String get noSettingsOnly => 'No, settings only';

  @override
  String get yesIncludeAccounts => 'Yes, include accounts';

  @override
  String get backupSavedWithAccounts => 'Backup saved (with accounts)';

  @override
  String get backupSavedSettingsOnly => 'Backup saved (settings only)';

  @override
  String backupFailed(String error) {
    return 'Backup failed: $error';
  }

  @override
  String get restoreBackupTitle => 'Restore backup?';

  @override
  String get restoreBackupContent =>
      'This will replace all your current settings with the backup values.';

  @override
  String fromAbsorbVersion(String version) {
    return 'From Absorb v$version';
  }

  @override
  String restoreAccountsChip(int count) {
    return '$count account(s)';
  }

  @override
  String restoreBookmarksChip(int count) {
    return 'Bookmarks for $count book(s)';
  }

  @override
  String get restoreCustomHeadersChip => 'Custom headers';

  @override
  String get invalidBackupFile => 'Invalid backup file';

  @override
  String get settingsRestoredSuccessfully => 'Settings restored successfully';

  @override
  String restoreFailed(String error) {
    return 'Restore failed: $error';
  }

  @override
  String get logOutTitle => 'Log out?';

  @override
  String get logOutContent =>
      'This will sign you out. Your downloads will stay on this device.';

  @override
  String get signOut => 'Sign Out';

  @override
  String get changePasswordTitle => 'Change Password';

  @override
  String get changePasswordSubtitle =>
      'Update your Audiobookshelf password safely';

  @override
  String get currentPassword => 'Current password';

  @override
  String get newPassword => 'New password';

  @override
  String get confirmNewPassword => 'Confirm new password';

  @override
  String get passwordChangeEffect =>
      'Changing your password signs out your other Audiobookshelf sessions. This device stays signed in.';

  @override
  String get passwordFieldsRequired => 'Fill in all password fields';

  @override
  String get passwordsDoNotMatch => 'New passwords do not match';

  @override
  String get passwordChanged =>
      'Password changed. Other signed-in devices were disconnected.';

  @override
  String get passwordInvalid => 'The current password is incorrect';

  @override
  String get passwordChangeUnsupported =>
      'This server version does not support safe password changes in Absorb';

  @override
  String get passwordChangeFailed => 'Could not change your password';

  @override
  String get otherUserPasswordResetWarning =>
      'Changing this password signs the user out on every device.';

  @override
  String get manageSessionsTitle => 'Signed-in Devices';

  @override
  String get manageSessionsSubtitle =>
      'Review and remove Audiobookshelf sessions';

  @override
  String get sessionsCurrent => 'Current device';

  @override
  String get sessionsUnknownDevice => 'Unknown device';

  @override
  String sessionsLastActive(String date) {
    return 'Last active $date';
  }

  @override
  String get sessionsNone => 'No active sessions';

  @override
  String get sessionsLoadMore => 'Load more';

  @override
  String get sessionsUnsupported =>
      'Session management requires Audiobookshelf 2.36 or newer.';

  @override
  String get sessionsLoadFailed => 'Could not load signed-in devices';

  @override
  String get sessionsLegacyNotice =>
      'This login does not have a refresh session, so Absorb cannot identify this device in the list.';

  @override
  String get sessionsRemove => 'Sign out device';

  @override
  String get sessionsRemoveTitle => 'Sign out this device?';

  @override
  String get sessionsRemoveContent =>
      'This removes its refresh session. Its current access may keep working until that short-lived token expires.';

  @override
  String get sessionsRemoved => 'Device signed out';

  @override
  String get sessionsRemoveFailed => 'Could not sign out that device';

  @override
  String get sessionsSignOutAll => 'Sign out all devices';

  @override
  String get sessionsSignOutAllTitle => 'Sign out everywhere?';

  @override
  String get sessionsSignOutAllContent =>
      'This removes every refresh session, including this device. Existing access tokens may work until they expire.';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return 'Schedule uses server time ($timeZone)';
  }

  @override
  String get podcastScheduleServerTimeUnknown => 'Schedule uses server time';

  @override
  String get editServerAddressTitle => 'Edit Server Address';

  @override
  String editServerAddressSubtitle(String username) {
    return 'Update the address for $username. Use this if your server\'s address changed - it\'s still the same server, just a new URL. Your stats and downloads are kept.';
  }

  @override
  String get editServerAddressField => 'Server Address';

  @override
  String get editServerAddressUpdated => 'Server address updated';

  @override
  String get editServerAddressFailed => 'Couldn\'t update server address';

  @override
  String get editServerAddressAction => 'Edit server address';

  @override
  String get editServerConnectionTitle => 'Edit Server Connection';

  @override
  String editServerConnectionSubtitle(String username) {
    return 'Update the server address and custom headers for $username. Your stats and downloads are kept.';
  }

  @override
  String get editServerConnectionAction => 'Edit server connection';

  @override
  String get editServerConnectionUpdated => 'Server connection updated';

  @override
  String get editServerConnectionFailed => 'Couldn\'t update server connection';

  @override
  String get editCustomHeadersDescription =>
      'Used for Cloudflare tunnels or reverse proxies. These headers apply only to this saved account.';

  @override
  String get removeAccountAction => 'Remove account';

  @override
  String get removeAccountTitle => 'Remove Account?';

  @override
  String removeAccountContent(String username, String server) {
    return 'Remove $username on $server from saved accounts?\n\nYou can always add it back later by signing in again.';
  }

  @override
  String get switchAccountTitle => 'Switch Account?';

  @override
  String switchAccountContent(String username, String server) {
    return 'Switch to $username on $server?\n\nYour current playback will be stopped and the app will reload with the other account\'s data.';
  }

  @override
  String get switchButton => 'Switch';

  @override
  String get downloadLocationSheetTitle => 'Download Location';

  @override
  String get downloadLocationSheetSubtitle =>
      'Choose where audiobooks are saved';

  @override
  String get currentLocation => 'Current location';

  @override
  String get existingDownloadsWarning =>
      'Existing downloads stay in their current location. Only new downloads use the new path.';

  @override
  String get chooseFolder => 'Choose folder';

  @override
  String get openFolder => 'Open folder';

  @override
  String get chooseDownloadFolder => 'Choose download folder';

  @override
  String get storagePermissionDenied =>
      'Storage permission permanently denied - enable it in app settings';

  @override
  String get openSettings => 'Open Settings';

  @override
  String get storagePermissionRequired =>
      'Storage permission is required for custom download locations';

  @override
  String get cannotWriteToFolder =>
      'Cannot write to that folder - choose another location or grant file access in system settings';

  @override
  String downloadLocationSetTo(String label) {
    return 'Download location set to $label';
  }

  @override
  String get resetToDefault => 'Reset to default';

  @override
  String get resetToDefaultStorage => 'Reset to default storage';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count downloads are in an old custom folder that can no longer be opened. Re-download them or dismiss this notice.',
      one:
          '1 download is in an old custom folder that can no longer be opened. Re-download it or dismiss this notice.',
    );
    return '$_temp0';
  }

  @override
  String get redownload => 'Re-download';

  @override
  String get redownloadStarted => 'Re-downloading';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get tipsAndHiddenFeatures => 'Tips & Hidden Features';

  @override
  String get tipsSubtitle => 'Get the most out of Absorb';

  @override
  String get adminTitle => 'Server Admin';

  @override
  String get adminTasksTitle => 'Server activity';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks running',
      one: '1 task running',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => 'Recent server activity';

  @override
  String get adminTasksEmpty => 'No server tasks are running';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '$added added - $updated updated - $missing missing';
  }

  @override
  String get adminServer => 'Server';

  @override
  String get adminVersion => 'Version';

  @override
  String get adminUsers => 'Users';

  @override
  String get adminOnline => 'Online';

  @override
  String get adminBackup => 'Backup';

  @override
  String get adminPurgeCache => 'Purge Cache';

  @override
  String get adminManage => 'Manage';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount accounts - $onlineCount online';
  }

  @override
  String get adminPodcasts => 'Podcasts';

  @override
  String get adminPodcastsSubtitle => 'Search, add & manage shows';

  @override
  String get adminScan => 'Scan';

  @override
  String get adminScanning => 'Scanning...';

  @override
  String get adminMatchAll => 'Match All';

  @override
  String get adminMatching => 'Matching...';

  @override
  String get adminMatchAllTitle => 'Match All Items?';

  @override
  String adminMatchAllContent(String name) {
    return 'Match metadata for all items in $name? This can take a while.';
  }

  @override
  String adminScanStarted(String name) {
    return 'Scan started for $name';
  }

  @override
  String get adminBackupCreated => 'Backup created';

  @override
  String get adminBackupFailed => 'Backup failed';

  @override
  String get adminCachePurged => 'Cache purged';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => 'Open in app';

  @override
  String get adminRmabAdd => 'Add ReadMeABook integration';

  @override
  String get adminRmabUrlTitle => 'ReadMeABook URL';

  @override
  String get adminRmabUrlHelp =>
      'Paste your URL with login token. Generate one in RMAB, Admin, Users.';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get adminRmabInvalidUrl => 'Enter a valid http(s) URL';

  @override
  String get adminRmabSaved => 'ReadMeABook saved';

  @override
  String get adminRmabRemoved => 'ReadMeABook removed';

  @override
  String get adminRmabReload => 'Reload';

  @override
  String get adminRmabLoadFailed =>
      'Couldn\'t load ReadMeABook. Check your URL.';

  @override
  String get adminRmabConnected => 'Connected';

  @override
  String get adminRmabAskAdmin => 'Get a login URL from your server admin';

  @override
  String get adminRmabUrlHelpUser =>
      'Get a login URL from your server admin. They generate one in RMAB > Admin > Users.';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABook is a self-hosted service for requesting and downloading audiobooks. It must be installed and set up by your server admin.';

  @override
  String get rmabConfigTitle => 'Connect ReadMeABook';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABook is a self-hosted service for requesting audiobooks. Generate an API token in RMAB under Admin Dashboard > Settings > API, then paste the server URL and token below. Absorb doesn\'t host or download any content, it just sends requests to your server.';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABook is a self-hosted service for requesting audiobooks. Ask your server admin for the RMAB URL and an API token. Absorb doesn\'t host or download any content, it just sends requests to your server.';

  @override
  String get rmabConfigLearnMore => 'Learn more about ReadMeABook';

  @override
  String get rmabConfigBaseUrlLabel => 'RMAB server URL';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.example.com';

  @override
  String get rmabConfigTokenLabel => 'API token';

  @override
  String get rmabConfigTokenHint => 'rmab_...';

  @override
  String get rmabConfigLegacyUrlLabel => 'Web UI login URL (optional)';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get rmabConfigLegacyUrlHelp =>
      'Paste your auto-login URL so \'Open in browser view\' lands you signed in. Leave blank to use a regular login.';

  @override
  String get rmabConfigHeadersHelp =>
      'Extra headers sent with every ReadMeABook request, for reverse proxies like Cloudflare Access.';

  @override
  String get rmabConfigConnect => 'Connect';

  @override
  String get rmabConfigDisconnect => 'Disconnect';

  @override
  String get rmabConfigOpenWebView => 'Open in browser view';

  @override
  String rmabConfigConnectedAs(String name) {
    return 'Connected as $name';
  }

  @override
  String get rmabConfigErrorInvalidUrl => 'Enter a valid http(s) URL';

  @override
  String get rmabConfigErrorMissingToken => 'Enter your API token';

  @override
  String get rmabConfigErrorUnauthorized => 'Token rejected by server';

  @override
  String get rmabConfigErrorForbidden =>
      'This token isn\'t allowed for that action';

  @override
  String get rmabConfigErrorNetwork => 'Couldn\'t reach RMAB. Check the URL.';

  @override
  String get rmabConfigErrorGeneric => 'Couldn\'t connect';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABook connected';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABook disconnected';

  @override
  String get rmabRequestCta => 'Request via ReadMeABook';

  @override
  String get rmabSearchHeader => 'Request via ReadMeABook';

  @override
  String get rmabSearchHint => 'Search by title or author';

  @override
  String get rmabSearchEmpty => 'No matches on your ReadMeABook server';

  @override
  String get rmabSearchError => 'Couldn\'t search ReadMeABook';

  @override
  String get rmabSearchPrompt => 'Type a title or author to search';

  @override
  String get rmabSearchFooterPrompt => 'Looking for something else?';

  @override
  String rmabSearchFooterCta(String query) {
    return 'Search ReadMeABook for \"$query\"';
  }

  @override
  String get rmabBookDetailExplainer =>
      'This request will be sent through your ReadMeABook server. The admin will review and process it. You can track it under My Requests on the ReadMeABook tile.';

  @override
  String get rmabBookAlreadyAvailable => 'Already in your library';

  @override
  String get rmabBookAlreadyRequested => 'Already requested';

  @override
  String get rmabRequestSubmitting => 'Submitting…';

  @override
  String get rmabRequestSent => 'Request sent';

  @override
  String get rmabRequestErrorAlreadyAvailable => 'Already in your library';

  @override
  String get rmabRequestErrorBeingProcessed => 'Already being processed';

  @override
  String get rmabRequestErrorDuplicate => 'You\'ve already requested this';

  @override
  String get rmabRequestErrorValidation => 'Couldn\'t send the request';

  @override
  String get rmabRequestErrorUserNotFound =>
      'Token user no longer exists. Reconnect ReadMeABook.';

  @override
  String get rmabRequestErrorIgnored => 'This book is on your ignore list';

  @override
  String get rmabRequestErrorGeneric => 'Couldn\'t send the request';

  @override
  String get rmabRequestErrorTokenRejected =>
      'Token rejected by server. Reconnect ReadMeABook.';

  @override
  String get rmabMyRequestsTab => 'My Requests';

  @override
  String get rmabSetupTab => 'Setup';

  @override
  String get rmabMyRequestsEmpty => 'You haven\'t requested any books yet';

  @override
  String get rmabMyRequestsError => 'Couldn\'t load requests';

  @override
  String get rmabMyRequestsRefresh => 'Refresh';

  @override
  String get rmabRequestDetailTitle => 'Request details';

  @override
  String get rmabRequestDetailStatus => 'Status';

  @override
  String get rmabRequestDetailRequestedOn => 'Requested on';

  @override
  String get rmabRequestDetailCompletedOn => 'Completed on';

  @override
  String get rmabRequestDetailProgress => 'Progress';

  @override
  String get rmabStatusActive => 'In progress';

  @override
  String get rmabStatusWaiting => 'Waiting';

  @override
  String get rmabStatusAvailable => 'Available';

  @override
  String get rmabStatusDownloaded => 'Downloaded';

  @override
  String get rmabStatusFailed => 'Failed';

  @override
  String get rmabStatusCancelled => 'Cancelled';

  @override
  String get rmabStatusDenied => 'Denied';

  @override
  String get rmabStatusUnknown => 'Unknown';

  @override
  String narratedBy(String narrator) {
    return 'Narrated by $narrator';
  }

  @override
  String get onAudible => 'on Audible';

  @override
  String percentComplete(String percent) {
    return '$percent% complete';
  }

  @override
  String get absorbing => 'Absorbing...';

  @override
  String get absorbAgain => 'Absorb Again';

  @override
  String get absorb => 'Absorb';

  @override
  String get ebookOnlyNoAudio => 'eBook Only - No Audio';

  @override
  String get absorbAudioNotDownloaded => 'Audio not downloaded';

  @override
  String get absorbAudioNotDownloadedEbookOnly =>
      'Audio not downloaded, ebook only';

  @override
  String get fullyAbsorbed => 'Fully Absorbed';

  @override
  String get fullyAbsorbAction => 'Fully Absorb';

  @override
  String get fullyAbsorbAllAction => 'Fully Absorb All';

  @override
  String get removeFromAbsorbing => 'Remove from Absorbing';

  @override
  String get addToAbsorbing => 'Add to Absorbing';

  @override
  String get absorbNext => 'Absorb Next';

  @override
  String get absorbNextAdded => 'Up next in Absorbing';

  @override
  String get absorbLast => 'Absorb Last';

  @override
  String get absorbNextHint => 'Right after what\'s playing now';

  @override
  String get absorbLastHint => 'At the end of the list';

  @override
  String get removedFromAbsorbing => 'Removed from Absorbing';

  @override
  String get addedToAbsorbing => 'Added to Absorbing';

  @override
  String get removeFromContinueListening => 'Remove from Continue Listening';

  @override
  String get removedFromContinueListening => 'Removed from Continue Listening';

  @override
  String get removeFromContinueReading => 'Remove from Continue Reading';

  @override
  String get removedFromContinueReading => 'Removed from Continue Reading';

  @override
  String get sessionAdd => 'Add session';

  @override
  String sessionListenedFor(String duration) {
    return 'Listened $duration';
  }

  @override
  String sessionReadFor(String duration) {
    return 'Read $duration';
  }

  @override
  String get sessionStartLabel => 'Started at';

  @override
  String get sessionAdded => 'Session added';

  @override
  String get sessionAddFailed => 'Could not add the session';

  @override
  String get removeSeriesFromContinueSeries => 'Remove from Continue Series';

  @override
  String get removedSeriesFromContinueSeries => 'Removed from Continue Series';

  @override
  String get couldNotUpdate => 'Could not update, try again';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String get addToCollection => 'Add to Collection';

  @override
  String get downloadEbook => 'Download eBook';

  @override
  String get downloadEbookAgain => 'Download eBook Again';

  @override
  String get resetProgress => 'Reset Progress';

  @override
  String get lookupLocalMetadata => 'Lookup Local Metadata';

  @override
  String get reLookupLocalMetadata => 'Re-Lookup Local Metadata';

  @override
  String get clearLocalMetadata => 'Clear Local Metadata';

  @override
  String get searchOnGoodreads => 'Search on Goodreads';

  @override
  String get editServerDetails => 'Edit Server Details';

  @override
  String get encodeTab => 'Encode';

  @override
  String get codec => 'Codec';

  @override
  String get bitrate => 'Bitrate';

  @override
  String get channels => 'Channels';

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stereo';

  @override
  String get startM4bEncode => 'Start M4B Encode';

  @override
  String get encodeStarted => 'M4B encode started';

  @override
  String get encodeFailed => 'Failed to start encode';

  @override
  String get encodeFinished => 'M4B encode finished';

  @override
  String get currentlyLabel => 'Currently:';

  @override
  String encodeOutputPathNote(String path) {
    return 'Finished M4B will be put into your audiobook folder at: $path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return 'A backup of your original audio files will be stored in: /metadata/cache/items/$itemId/. Make sure to periodically purge items cache.';
  }

  @override
  String get encodeTimeNote => 'Encoding can take up to 30 minutes.';

  @override
  String get encodeRescanNote =>
      'If you have the watcher disabled you will need to re-scan this audiobook afterwards.';

  @override
  String get aboutSection => 'About';

  @override
  String chaptersCount(int count) {
    return 'Chapters ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return 'Audio Tracks ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return 'Library Files ($count)';
  }

  @override
  String get chapters => 'Chapters';

  @override
  String get noChaptersBook => 'This book has no chapters';

  @override
  String get noChaptersPodcast => 'This podcast has no chapters';

  @override
  String get failedToLoad => 'Failed to load';

  @override
  String startedDate(String date) {
    return 'Started $date';
  }

  @override
  String finishedDate(String date) {
    return 'Finished $date';
  }

  @override
  String andCountMore(int count) {
    return 'and $count more';
  }

  @override
  String get markAsFullyAbsorbedQuestion => 'Mark as Fully Absorbed?';

  @override
  String get markAsFullyAbsorbedContent =>
      'This will set your progress to 100% and stop playback if this book is playing.';

  @override
  String get markedAsFinishedNiceWork => 'Marked as finished - nice work!';

  @override
  String get failedToUpdateCheckConnection =>
      'Failed to update - check your connection';

  @override
  String get markedFinishedWillSync =>
      'Marked as finished - will sync when you\'re back online';

  @override
  String get markAsNotFinishedQuestion => 'Mark as Not Finished?';

  @override
  String get markAsNotFinishedContent =>
      'This will clear the finished status and put your position back at the start.';

  @override
  String get unmark => 'Unmark';

  @override
  String get markedAsNotFinishedBackAtIt =>
      'Marked as not finished - back at it!';

  @override
  String get resetProgressQuestion => 'Reset Progress?';

  @override
  String get resetProgressListeningAndReading =>
      'Your listening and reading progress will both go back to 0%.';

  @override
  String get resetProgressListening =>
      'Your listening progress will go back to 0%.';

  @override
  String get resetProgressReading =>
      'Your reading progress will go back to 0%.';

  @override
  String get resetProgressMarksUnread =>
      'The book will also be marked as unread.';

  @override
  String get resetProgressCantUndo => 'This can\'t be undone.';

  @override
  String get progressResetFreshStart => 'Progress reset - fresh start!';

  @override
  String get clearLocalMetadataQuestion => 'Clear Local Metadata?';

  @override
  String get clearLocalMetadataContent =>
      'This will remove the locally stored metadata and revert to whatever the server has.';

  @override
  String get localMetadataCleared => 'Local metadata cleared';

  @override
  String get saveEbook => 'Save eBook';

  @override
  String get noEbookFileFound => 'No ebook file found';

  @override
  String get bookmark => 'Bookmark';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String bookmarksWithCount(int count) {
    return 'Bookmarks ($count)';
  }

  @override
  String get playbackSpeed => 'Playback Speed';

  @override
  String get noBookmarksYet => 'No bookmarks yet';

  @override
  String get longPressBookmarkHint =>
      'Long-press the bookmark button to quick save';

  @override
  String get addBookmark => 'Add Bookmark';

  @override
  String get editBookmark => 'Edit Bookmark';

  @override
  String get titleLabel => 'Title';

  @override
  String get noteOptionalLabel => 'Note (optional)';

  @override
  String get editLayout => 'Edit Layout';

  @override
  String get inMenu => 'In menu';

  @override
  String get bookmarkAdded => 'Bookmark added';

  @override
  String get startPlayingSomethingFirst => 'Start playing something first';

  @override
  String get playbackHistory => 'Playback History';

  @override
  String get historyLocalTab => 'History';

  @override
  String get historyServerTab => 'Sessions';

  @override
  String get historyNoServerSessions => 'No server sessions for this item yet';

  @override
  String get historyServerLoadFailed => 'Could not load server sessions';

  @override
  String get clearHistoryTooltip => 'Clear history';

  @override
  String get tapEventToJump => 'Tap an event to jump to that position';

  @override
  String get noHistoryYet => 'No history yet';

  @override
  String jumpedToPosition(String position) {
    return 'Jumped to $position';
  }

  @override
  String get jumpUndoMessage => 'Moved your spot';

  @override
  String get jumpUndoAction => 'Undo';

  @override
  String booksInSeriesCount(int count) {
    return '$count books in this series';
  }

  @override
  String bookNumber(String number) {
    return 'Book $number';
  }

  @override
  String downloadRemainingCount(int count) {
    return 'Download Remaining ($count)';
  }

  @override
  String get downloadAll => 'Download All';

  @override
  String get markAllNotFinished => 'Mark All Not Finished';

  @override
  String get markAllFinished => 'Mark All Finished';

  @override
  String get markAllNotFinishedQuestion => 'Mark All Not Finished?';

  @override
  String get fullyAbsorbSeries => 'Fully Absorb Series?';

  @override
  String get turnAutoDownloadOff => 'Turn Auto-Download Off';

  @override
  String get turnAutoDownloadOn => 'Turn Auto-Download On';

  @override
  String get autoDownloadThisSeries => 'Auto-Download This Series?';

  @override
  String get autoDownloadSeriesContent =>
      'Automatically download the next books as you listen.';

  @override
  String get standalone => 'Standalone';

  @override
  String get episodes => 'Episodes';

  @override
  String get noEpisodesFound => 'No episodes found';

  @override
  String get markFinished => 'Mark Finished';

  @override
  String get markUnfinished => 'Mark Unfinished';

  @override
  String get allEpisodes => 'All Episodes';

  @override
  String get aboutThisEpisode => 'About This Episode';

  @override
  String get reversePlayOrder => 'Reverse play order';

  @override
  String selectedCount(int count) {
    return '$count selected';
  }

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get autoDownloadThisPodcast => 'Auto-Download This Podcast?';

  @override
  String get autoDownloadPodcastContent =>
      'Automatically download the next episodes as you listen.';

  @override
  String get download => 'Download';

  @override
  String get deleteDownload => 'Delete Download';

  @override
  String get casting => 'Casting';

  @override
  String get castingTo => 'Casting to';

  @override
  String get editDetails => 'Edit Details';

  @override
  String get quickMatch => 'Quick Match';

  @override
  String get quickMatchNoUpdates => 'No updates necessary';

  @override
  String get custom => 'Custom';

  @override
  String get authorOptionalLabel => 'Author (optional)';

  @override
  String get noResultsFound =>
      'No results found.\nTry adjusting your search or provider.';

  @override
  String get searchForMetadataAbove => 'Search for metadata above';

  @override
  String get applyThisMatch => 'Apply This Match?';

  @override
  String get metadataUpdated => 'Metadata updated';

  @override
  String get failedToUpdateMetadata => 'Failed to update metadata';

  @override
  String get subtitleLabel => 'Subtitle';

  @override
  String get authorLabel => 'Author';

  @override
  String get narratorLabel => 'Narrator';

  @override
  String get seriesLabel => 'Series';

  @override
  String get addSeries => 'Add series';

  @override
  String get removeSeries => 'Remove series';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get publisherLabel => 'Publisher';

  @override
  String get yearLabel => 'Year';

  @override
  String get genresLabel => 'Genres';

  @override
  String get tagsLabel => 'Tags';

  @override
  String get commaSeparated => 'Comma separated';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => 'Cover Image';

  @override
  String get coverRemove => 'Remove cover';

  @override
  String get coverRemoveConfirm =>
      'Remove this book\'s cover? It will show the generated title card instead.';

  @override
  String get coverRemoved => 'Cover removed';

  @override
  String get coverRemoveFailed => 'Could not remove the cover';

  @override
  String get coverUrlLabel => 'Cover URL';

  @override
  String get coverUrlHint => 'https://...';

  @override
  String get localMetadata => 'Local Metadata';

  @override
  String get overrideLocalDisplay => 'Override local display';

  @override
  String get metadataSavedLocally => 'Metadata saved locally';

  @override
  String get notes => 'Notes';

  @override
  String get newNote => 'New Note';

  @override
  String get editNote => 'Edit Note';

  @override
  String get noNotesYet => 'No notes yet';

  @override
  String get markdownIsSupported => 'Markdown is supported';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => 'Keeps formatting intact';

  @override
  String get plainTextTxt => 'Plain Text (.txt)';

  @override
  String get simpleTextNoFormatting => 'Simple text, no formatting';

  @override
  String get untitledNote => 'Untitled note';

  @override
  String get titleHint => 'Title';

  @override
  String get noteBodyHint => 'Write your note... (supports markdown)';

  @override
  String get nothingToPreview => 'Nothing to preview';

  @override
  String get audioEnhancements => 'Audio Enhancements';

  @override
  String get presets => 'PRESETS';

  @override
  String get equalizer => 'EQUALIZER';

  @override
  String get effects => 'EFFECTS';

  @override
  String get bassBoost => 'Bass Boost';

  @override
  String get surround => 'Surround';

  @override
  String get loudness => 'Loudness';

  @override
  String get pitch => 'Pitch';

  @override
  String get monoAudio => 'Mono Audio';

  @override
  String get skipSilence => 'Skip Silence';

  @override
  String get resetAll => 'Reset All';

  @override
  String get collectionNotFound => 'Collection not found';

  @override
  String get deleteCollection => 'Delete Collection';

  @override
  String get deleteCollectionContent =>
      'Are you sure you want to delete this collection?';

  @override
  String get deleteCollectionFailed => 'Couldn\'t delete the collection';

  @override
  String get deletePermissionRequired =>
      'Delete permission required. Ask the root admin to grant you the delete permission.';

  @override
  String get deleteFilesCheckbox => 'Also delete the files on the server';

  @override
  String get deleteFilesCheckedHint =>
      'The files are deleted from the server for good.';

  @override
  String get deleteFilesUncheckedHint =>
      'The files stay on the server, so the next library scan can add this back.';

  @override
  String get deleteFromServerAction => 'Delete from Server';

  @override
  String get deleteFromServerTitle => 'Delete from server';

  @override
  String deleteFromServerContent(String title) {
    return 'Delete \"$title\" from Audiobookshelf?';
  }

  @override
  String deletedFromServer(String title) {
    return 'Deleted \"$title\"';
  }

  @override
  String get deleteFromServerFailed =>
      'Couldn\'t delete that. Check the server logs.';

  @override
  String get playlistNotFound => 'Playlist not found';

  @override
  String get deletePlaylist => 'Delete Playlist';

  @override
  String get deletePlaylistContent =>
      'Are you sure you want to delete this playlist?';

  @override
  String get newPlaylist => 'New Playlist';

  @override
  String get playlistNameHint => 'Playlist name';

  @override
  String addedToName(String name) {
    return 'Added to \"$name\"';
  }

  @override
  String get failedToAdd => 'Failed to add';

  @override
  String get newCollection => 'New Collection';

  @override
  String get collectionNameHint => 'Collection name';

  @override
  String get listsNewCollectionSubtitle => 'Group books into a list you keep';

  @override
  String get listsNewCollectionNeedsBookSubtitle =>
      'Start it with at least one book';

  @override
  String get listsNewPlaylistSubtitle => 'Line up books to listen to in order';

  @override
  String get listsAddBooksNow => 'Add books now';

  @override
  String get listsPickBooksNext =>
      'You\'ll pick books next. A collection on this server needs at least one.';

  @override
  String get listsCreate => 'Create';

  @override
  String get listsCollectionNeedsBook =>
      'A collection needs at least one book, so nothing was created.';

  @override
  String get listsCreateFailed => 'Couldn\'t create it';

  @override
  String get castToDevice => 'Cast to Device';

  @override
  String get settingsGroupCasting => 'Casting';

  @override
  String get castThroughPhoneLabel => 'Cast through this phone';

  @override
  String get castThroughPhoneSubtitle =>
      'For a server your cast device can\'t reach on its own. The phone has to stay on the same Wi-Fi while casting';

  @override
  String get castNarratedUnavailable =>
      'A book narrated from its ebook can\'t be cast';

  @override
  String get searchingForCastDevices => 'Searching for Cast devices...';

  @override
  String get castDevice => 'Cast Device';

  @override
  String get stopCasting => 'Stop Casting';

  @override
  String get disconnect => 'Disconnect';

  @override
  String get audioOutput => 'Audio Output';

  @override
  String get noOutputDevicesFound => 'No output devices found';

  @override
  String get welcomeToAbsorb => 'Welcome to Absorb';

  @override
  String get welcomeTagline => 'An Audiobookshelf client.';

  @override
  String get welcomeAbsorbingTitle => 'Absorbing';

  @override
  String get welcomeAbsorbingIntro =>
      'We use \"absorb\" in place of \"play\" and \"listen\". Prefer the classic wording? Switch it in Settings.';

  @override
  String get welcomeAbsorbingTabBullet =>
      'Absorbing tab - what you\'re currently listening to';

  @override
  String get welcomeAbsorbButtonBullet => 'Absorb button - start playback';

  @override
  String get welcomeFullyAbsorbBullet => 'Fully Absorb - mark as finished';

  @override
  String get welcomeGettingAroundTitle => 'Getting around';

  @override
  String get welcomeGettingAroundBody =>
      'Tap any cover to open its details. Continue Listening cards are different - tap to play right away, press and hold to open details.';

  @override
  String get welcomeMakeItYoursTitle => 'Make it yours';

  @override
  String get welcomeMakeItYoursBody =>
      'Mess around in Settings to tune Absorb to your taste. The Tips & Hidden Features section in there is worth a look.';

  @override
  String get getStarted => 'Get Started';

  @override
  String get showMore => 'Show more';

  @override
  String get showLess => 'Show less';

  @override
  String get readMore => 'Read more';

  @override
  String get removeDownloadQuestion => 'Remove download?';

  @override
  String get removeDownloadContent => 'This will be removed from your device.';

  @override
  String get removeWhichDownload =>
      'The audiobook and the ebook are both on this device. Choose what to remove.';

  @override
  String get downloadRemoved => 'Download removed';

  @override
  String get finished => 'Finished';

  @override
  String get saved => 'Downloaded';

  @override
  String get selectLibrary => 'Select Library';

  @override
  String get switchLibraryTooltip => 'Switch library';

  @override
  String get refreshTooltip => 'Refresh';

  @override
  String get openNowPlayingTooltip => 'Open Now Playing';

  @override
  String get previousChapterTooltip => 'Previous chapter';

  @override
  String get nextChapterTooltip => 'Next chapter';

  @override
  String get noBooksFound => 'No books found';

  @override
  String get userFallback => 'User';

  @override
  String get rootAdmin => 'Root Admin';

  @override
  String get admin => 'Admin';

  @override
  String get serverAdmin => 'Server Admin';

  @override
  String get serverAdminSubtitle => 'Manage users, libraries & server settings';

  @override
  String serverUpdateAvailable(String version) {
    return 'Server update $version available';
  }

  @override
  String companionUpdateAvailable(String version) {
    return 'Companion update $version available';
  }

  @override
  String webUpdateAvailable(String version) {
    return 'Web update $version available';
  }

  @override
  String get justNow => 'Just now';

  @override
  String minutesAgo(int count) {
    return '${count}m ago';
  }

  @override
  String hoursAgo(int count) {
    return '${count}h ago';
  }

  @override
  String daysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String get audible => 'Audible';

  @override
  String get iTunes => 'iTunes';

  @override
  String get openLibrary => 'Open Library';

  @override
  String get root => 'Root';

  @override
  String get coverPlayPause => 'Cover play/pause';

  @override
  String get coverPlayPauseOnSubtitle => 'On - tap cover art to play/pause';

  @override
  String get coverPlayPauseOffSubtitle =>
      'Off - dedicated play/pause button in controls';

  @override
  String get cardBackground => 'Card background';

  @override
  String get bookCardsBackground => 'Book cards';

  @override
  String get bookCardsBackgroundSubtitle =>
      'Behind the player card and book details';

  @override
  String get cardBackgroundBlurred => 'Blurred';

  @override
  String get cardBackgroundGradient => 'Gradient';

  @override
  String get cardBackgroundSolid => 'Solid';

  @override
  String get cardMotionTitle => 'While playing';

  @override
  String get cardMotionSubtitle => 'On the card of the book that is playing';

  @override
  String get cardMotionGlow => 'Glow';

  @override
  String get cardMotionFireflies => 'Fireflies';

  @override
  String get cardBackgroundTonal => 'Tonal';

  @override
  String get watchVersionMismatchTitle => 'Watch and phone don\'t match';

  @override
  String get keyboardShortcuts => 'Keyboard shortcuts';

  @override
  String get startWithWindowsLabel => 'Start with Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Open the app when you sign in to this computer';

  @override
  String get startWithWindowsFailed => 'Could not change this in Windows';

  @override
  String get shortcutPlayPause => 'Play or pause';

  @override
  String get shortcutSkip => 'Skip back or forward';

  @override
  String get shortcutChapter => 'Previous or next chapter';

  @override
  String get shortcutTabs => 'Switch tabs';

  @override
  String get shortcutSearch => 'Search';

  @override
  String get shortcutBack => 'Go back';

  @override
  String get shortcutKeysPlayPause => 'Space';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + Left or Right';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Shift + Left or Right';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + 1 to 5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + comma';
  }

  @override
  String get shortcutKeysBack => 'Alt + Left, or the mouse\'s back button';

  @override
  String get watchVersionOlderBody =>
      'Absorb on your watch is older than on this phone. Turn on Auto update in the watch app\'s settings, or install the new watch app.';

  @override
  String get watchVersionNewerBody =>
      'Absorb on your watch is newer than on this phone. Update Absorb on this phone so the two match.';

  @override
  String get cardBackgroundHydroDip => 'Hydro dip';

  @override
  String get cardBackgroundSoak => 'Soak';

  @override
  String get cardBackgroundSoakIn => 'Soak in';

  @override
  String get cardSwipeStyle => 'Card swipe style';

  @override
  String get cardSwipeStyleClassic => 'Classic';

  @override
  String get cardSwipeStyleCarousel => 'Carousel';

  @override
  String get cardSwipeStyleStack => 'Stack';

  @override
  String get queueModeMergedSubtitle =>
      'Playback stops, manual queue, or auto-plays next item';

  @override
  String get queueModeSeriesLabel => 'Series';

  @override
  String get queueModeShowLabel => 'Show';

  @override
  String get queueModeInfoSeries => 'Series';

  @override
  String get queueModeInfoSeriesDesc =>
      'Automatically plays the next book in a series or the next episode in a podcast show.';

  @override
  String get resetButtonGridQuestion => 'Reset button grid?';

  @override
  String get resetButtonGridContent =>
      'This will restore the default button layout, order, and toggle settings.';

  @override
  String get reset => 'Reset';

  @override
  String get buttonGridReset => 'Button grid reset';

  @override
  String get resetButtonGrid => 'Reset button grid';

  @override
  String get chapterBarrierOnRewind => 'Chapter barrier on rewind';

  @override
  String get chapterBarrierInfoTitle => 'Chapter barrier';

  @override
  String get chapterBarrierInfoContent =>
      'When skipping back, the playback will snap to the start of the current chapter instead of crossing into the previous one.\n\nDouble-tap the skip back button within 2 seconds to break through the barrier.';

  @override
  String get chapterBarrierOnRewindOnSubtitle =>
      'On - rewind snaps to chapter start';

  @override
  String get chapterBarrierOnRewindOffSubtitle =>
      'Off - rewind crosses chapter boundaries';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return 'On -${min}s to ${max}s based on pause length';
  }

  @override
  String get rewindOnSessionStart => 'Rewind on session start';

  @override
  String get rewindOnSessionStartInfoContent =>
      'Normal auto-rewind triggers when you resume from a pause within an active session. This setting adds a rewind when starting a completely new session - for example after the app was closed, playback was stopped, or you open the app fresh.\n\nWhen enabled, playback rewinds by the full max rewind amount at the start of every new session so you can re-hear where you left off.';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return 'On - rewinds ${seconds}s when starting a new session';
  }

  @override
  String rewindActivationDelayValue(String seconds) {
    return '${seconds}s+';
  }

  @override
  String rewindRangeValue(String min, String max) {
    return '${min}s – ${max}s';
  }

  @override
  String rewindSecondsPause(String seconds) {
    return '${seconds}s pause';
  }

  @override
  String rewindMinPause(String minutes) {
    return '$minutes min pause';
  }

  @override
  String rewindHrPause(String hours) {
    return '$hours hr pause';
  }

  @override
  String get rewindOneHrPause => '1 hr pause';

  @override
  String speedValue(String speed) {
    return '${speed}x';
  }

  @override
  String secondsValue(String seconds) {
    return '${seconds}s';
  }

  @override
  String minutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get chimeBeforeSleep => 'Chime before sleep';

  @override
  String get chimeBeforeSleepOnSubtitle =>
      'Plays a gentle bell when the timer is about to end';

  @override
  String get chimeBeforeSleepOffSubtitle => 'No sound warning before sleep';

  @override
  String get windDownDuration => 'Wind-down duration';

  @override
  String windDownDurationSubtitle(int seconds) {
    return 'Fade and chime start ${seconds}s before sleep';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return 'Gradually lowers volume over the last ${seconds}s';
  }

  @override
  String autoSleepTimerEnabledSubtitle(
    String start,
    String end,
    String duration,
  ) {
    return '$start – $end · $duration';
  }

  @override
  String get endOfChapterShort => 'End of chapter';

  @override
  String get endOfChapterOnSubtitle => 'Stop at the end of the current chapter';

  @override
  String get endOfChapterOffSubtitle => 'Use a timed sleep timer';

  @override
  String get showExplicitBadge => 'Show explicit badge';

  @override
  String get showExplicitBadgeOnSubtitle =>
      'Explicit items show an \"E\" badge';

  @override
  String get showExplicitBadgeOffSubtitle => 'Off - explicit badge hidden';

  @override
  String get showEbookBadge => 'Show ebook badge';

  @override
  String get showEbookBadgeOnSubtitle =>
      'Books with an ebook show a book icon on the cover';

  @override
  String get showEbookBadgeOffSubtitle => 'Off - ebook badge hidden';

  @override
  String get libraryFallback => 'Library';

  @override
  String get preReleaseUpdatesInfoTitle => 'Pre-release Updates';

  @override
  String get preReleaseUpdatesInfoContent =>
      'When enabled, the update checker will also notify you about alpha and pre-release builds from GitHub. These may be less stable but include the latest features and fixes.';

  @override
  String get includePreReleases => 'Include pre-releases';

  @override
  String get includePreReleasesOnSubtitle =>
      'On - checking for alpha & pre-release builds';

  @override
  String get includePreReleasesOffSubtitle => 'Off - stable releases only';

  @override
  String get setTooltip => 'Set';

  @override
  String get saveAbsorbBackup => 'Save Absorb backup';

  @override
  String get checkForUpdate => 'Check for update';

  @override
  String get onLatestVersion => 'You\'re on the latest version';

  @override
  String get updateAvailable => 'Update available';

  @override
  String get preReleaseAvailable => 'Pre-release available';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'A new $kind of Absorb is available: $latest\n\nYou are on $current.';
  }

  @override
  String get updateKindPreRelease => 'pre-release';

  @override
  String get updateKindVersion => 'version';

  @override
  String get downloadButton => 'Download';

  @override
  String get updateDownloading => 'Downloading update...';

  @override
  String get updateInstallPermissionDenied =>
      'Install permission denied. Enable \"Install unknown apps\" for Absorb in system settings.';

  @override
  String get updateOpeningInBrowser => 'In-app update failed, opening browser';

  @override
  String get sendToEreader => 'Send to E-Reader';

  @override
  String sendingToEreader(String device) {
    return 'Sending to $device...';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return 'Sent to $device';
  }

  @override
  String get sendToEreaderFailed => 'Couldn\'t send the ebook';

  @override
  String get pickEreaderDevice => 'Pick a device';

  @override
  String get adminEmail => 'Email';

  @override
  String get adminEmailSubtitle => 'SMTP and e-reader devices';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => 'Setup guide';

  @override
  String get smtpHost => 'Host';

  @override
  String get smtpPort => 'Port';

  @override
  String get smtpSecure => 'Secure';

  @override
  String get smtpRejectUnauthorized => 'Reject unauthorized TLS';

  @override
  String get smtpUser => 'Username';

  @override
  String get smtpPass => 'Password';

  @override
  String get smtpFromAddress => 'From address';

  @override
  String get smtpTestAddress => 'Test address';

  @override
  String get smtpSendTest => 'Send test';

  @override
  String get smtpSaveSettings => 'Save';

  @override
  String get smtpSaved => 'Email settings saved';

  @override
  String get smtpSaveFailed => 'Couldn\'t save email settings';

  @override
  String get smtpTestSent => 'Test email sent';

  @override
  String get smtpTestFailed => 'Test email failed';

  @override
  String get ereaderDevicesTitle => 'E-Reader devices';

  @override
  String get ereaderDevicesEmpty => 'No devices yet. Add one below.';

  @override
  String get addEreaderDevice => 'Add device';

  @override
  String get editEreaderDevice => 'Edit device';

  @override
  String get deleteEreaderDevice => 'Delete';

  @override
  String get ereaderDeviceName => 'Name';

  @override
  String get ereaderDeviceEmail => 'Email';

  @override
  String get ereaderAvailability => 'Who can use this device';

  @override
  String get ereaderAvailAdminOrUp => 'Admins only';

  @override
  String get ereaderAvailUserOrUp => 'All users';

  @override
  String get ereaderAvailGuestOrUp => 'Everyone';

  @override
  String get ereaderAvailSpecificUsers => 'Specific users';

  @override
  String ereaderSpecificUsersN(int count) {
    return 'Specific users ($count)';
  }

  @override
  String get ereaderDevicesSaved => 'Devices saved';

  @override
  String get ereaderDevicesSaveFailed => 'Couldn\'t save devices';

  @override
  String libraryCountOne(int count) {
    return '$count library';
  }

  @override
  String libraryCountOther(int count) {
    return '$count libraries';
  }

  @override
  String serverVersionLabel(String version) {
    return 'Server $version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  Server $version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$month/$day/$year';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed =>
      'Sorted by position (reversed)';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '\"$title\" at $position';
  }

  @override
  String get deleteBookmarkQuestion => 'Delete bookmark?';

  @override
  String get cardIconsOnlyChip => 'Icons only';

  @override
  String get cardMoreInGridChip => '\"More\" in grid';

  @override
  String get cardLayoutHidden => 'Hidden';

  @override
  String get roundNameWake => 'Screen on';

  @override
  String get roundNameFind => 'Find';

  @override
  String get roundNameTranscript => 'Transcript';

  @override
  String cardLayoutLimit(int count) {
    return 'Up to $count buttons on the card';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return 'Up to $count buttons in the bar, counting More';
  }

  @override
  String get speed => 'Speed';

  @override
  String get details => 'Details';

  @override
  String get episodeDetailsLabel => 'Episode Details';

  @override
  String get bookDetailsLabel => 'Book Details';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => 'Equalizer';

  @override
  String get cast => 'Cast';

  @override
  String castingToDevice(String device) {
    return 'Casting to $device';
  }

  @override
  String castToDeviceNamed(String device) {
    return 'Cast to $device';
  }

  @override
  String get historyShort => 'History';

  @override
  String atPosition(String position) {
    return 'at $position';
  }

  @override
  String chaptersChip(int count) {
    return '$count chapters';
  }

  @override
  String chapterNumber(int number) {
    return 'Chapter $number';
  }

  @override
  String kbpsValue(int value) {
    return '$value kbps';
  }

  @override
  String get fileInfoTitle => 'File info';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => 'This book has no file details.';

  @override
  String get fileInfoAudio => 'Audio';

  @override
  String get fileInfoEbook => 'Ebook';

  @override
  String get fileInfoOther => 'Other files';

  @override
  String get fileInfoBookOrbitNote =>
      'BookOrbit doesn\'t report codec or bitrate.';

  @override
  String fileInfoChannels(int count) {
    return '$count channels';
  }

  @override
  String get fileInfoCover => 'Cover';

  @override
  String get fileInfoMetadata => 'Metadata';

  @override
  String get fileInfoSupplement => 'Extra';

  @override
  String get fileInfoPathCopied => 'Path copied';

  @override
  String get resetMayNotHaveSynced =>
      'Reset may not have synced - check your server';

  @override
  String failedToDownloadEbook(int code) {
    return 'Failed to download ebook ($code)';
  }

  @override
  String get serverReturnedErrorPage =>
      'Server returned an error page instead of the ebook file';

  @override
  String ebookSaved(String filename) {
    return 'Saved: $filename';
  }

  @override
  String errorSavingEbook(String error) {
    return 'Error saving ebook: $error';
  }

  @override
  String failedToSaveError(String error) {
    return 'Failed to save: $error';
  }

  @override
  String get adminBackupsLabel => 'Backups';

  @override
  String get adminListeningNow => 'Listening Now';

  @override
  String get adminLibraries => 'Libraries';

  @override
  String get adminLibraryShows => 'shows';

  @override
  String get adminLibraryBooks => 'books';

  @override
  String get adminLibraryFolders => 'folders';

  @override
  String get adminLibrarySize => 'size';

  @override
  String get adminLibraryDuration => 'duration';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing or invalid items',
      one: '1 missing or invalid item',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => 'Review';

  @override
  String get adminMissingTitle => 'Missing Items';

  @override
  String adminMissingSubtitle(String library) {
    return 'Entries in $library whose files are missing or unreadable';
  }

  @override
  String get adminMissingNone => 'No missing or invalid items';

  @override
  String get adminMissingBadge => 'Missing';

  @override
  String get adminInvalidBadge => 'Invalid';

  @override
  String get adminMissingDeleteTitle => 'Remove entry';

  @override
  String adminMissingDeleteOneContent(String title) {
    return 'Remove \"$title\" from Audiobookshelf?';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return 'Remove $count entries from Audiobookshelf?';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return 'Delete $count';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return 'Removed $title';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Removed $count entries',
      one: 'Removed 1 entry',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => 'Failed to delete entry';

  @override
  String get adminMatchAction => 'Match';

  @override
  String adminMatchingStarted(String name) {
    return 'Matching started for $name';
  }

  @override
  String get adminMatchFailed => 'Failed';

  @override
  String adminScanFailed(String name) {
    return 'Failed to scan $name';
  }

  @override
  String get adminPurgeCacheFailed => 'Failed';

  @override
  String get adminUsersRootBadge => 'root';

  @override
  String get adminUsersAdminBadge => 'admin';

  @override
  String get adminUsersDisabledBadge => 'disabled';

  @override
  String get adminUsersEditUserTooltip => 'Edit user';

  @override
  String get adminUsersOnlineNow => 'Online now';

  @override
  String adminUsersLastSeen(String time) {
    return 'Last seen $time';
  }

  @override
  String get adminUsersNever => 'Never';

  @override
  String get adminUsersTotal => 'Total';

  @override
  String get adminUsersNoReadingActivity => 'No reading activity';

  @override
  String get adminUsersLoadingDots => 'Loading...';

  @override
  String get adminUsersLoadMoreSessions => 'Load more sessions';

  @override
  String get adminUsersNoRecentSessions => 'No recent sessions';

  @override
  String get adminUsersLibraryProgress => 'Library Progress';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return 'Load More ($count remaining)';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return '${count}mo ago';
  }

  @override
  String get adminUsersNewUser => 'New User';

  @override
  String get adminUsersEditUser => 'Edit User';

  @override
  String get adminUsersUsername => 'Username';

  @override
  String get adminUsersEnterUsername => 'Enter username';

  @override
  String get adminUsersPassword => 'Password';

  @override
  String get adminUsersNewPassword => 'New Password';

  @override
  String get adminUsersEnterPassword => 'Enter password';

  @override
  String get adminUsersLeaveBlankToKeep => 'Leave blank to keep current';

  @override
  String get adminUsersAccountType => 'Account Type';

  @override
  String get adminUsersTypeGuest => 'Guest';

  @override
  String get adminUsersTypeUser => 'User';

  @override
  String get adminUsersTypeAdmin => 'Admin';

  @override
  String get adminUsersStatus => 'Status';

  @override
  String get adminUsersAccountActive => 'Account Active';

  @override
  String get adminUsersAccountActiveSub => 'Disabled accounts cannot log in';

  @override
  String get adminUsersLocked => 'Locked';

  @override
  String get adminUsersLockedSub => 'Prevents password changes';

  @override
  String get adminUsersPermissions => 'Permissions';

  @override
  String get adminUsersPermDownload => 'Download';

  @override
  String get adminUsersPermUpdate => 'Update';

  @override
  String get adminUsersPermUpdateSub => 'Edit metadata and library items';

  @override
  String get adminUsersPermDelete => 'Delete';

  @override
  String get adminUsersPermUpload => 'Upload';

  @override
  String get adminUsersPermExplicit => 'Explicit Content';

  @override
  String get adminUsersLibraryAccess => 'Library Access';

  @override
  String get adminUsersAccessAllLibraries => 'Access All Libraries';

  @override
  String get adminUsersCreateUser => 'Create User';

  @override
  String get adminUsersSaveChanges => 'Save Changes';

  @override
  String get adminUsersUsernameRequired => 'Username is required';

  @override
  String get adminUsersPickLibrary =>
      'Pick at least one library, or turn on access to all libraries';

  @override
  String get adminUsersPasswordRequired => 'Password is required';

  @override
  String get adminUsersUserCreated => 'User created';

  @override
  String get adminUsersUserUpdated => 'User updated';

  @override
  String get adminUsersFailedCreate => 'Failed to create user';

  @override
  String get adminUsersFailedUpdate => 'Failed to update user';

  @override
  String get adminUsersThisUser => 'this user';

  @override
  String get adminUsersDeleteUserTitle => 'Delete User?';

  @override
  String adminUsersDeleteUserContent(String name) {
    return 'Permanently delete $name?';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$name deleted';
  }

  @override
  String get adminUsersFailedDelete => 'Failed to delete user';

  @override
  String get adminUsersUnlinkOpenId => 'Unlink OpenID';

  @override
  String get adminUsersUnlinkOpenIdTitle => 'Unlink OpenID?';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return 'Remove the OpenID connection for $name? They\'ll need to sign in with OpenID again to re-link.';
  }

  @override
  String get adminUsersOpenIdUnlinked => 'OpenID unlinked';

  @override
  String get adminUsersFailedUnlinkOpenId => 'Failed to unlink OpenID';

  @override
  String adminUsersByAuthor(String author) {
    return 'by $author';
  }

  @override
  String get adminUsersListened => 'Listened';

  @override
  String get adminUsersStartedAtPosition => 'Started at position';

  @override
  String get adminUsersEndedAtPosition => 'Ended at position';

  @override
  String get adminUsersTotalDuration => 'Total duration';

  @override
  String get adminUsersStarted => 'Started';

  @override
  String get adminUsersUpdated => 'Updated';

  @override
  String get adminUsersClient => 'Client';

  @override
  String get adminUsersDevice => 'Device';

  @override
  String get adminUsersOs => 'OS';

  @override
  String get adminUsersPlayMethod => 'Play method';

  @override
  String get adminUsersPlayDirect => 'Direct play';

  @override
  String get adminUsersPlayDirectStream => 'Direct stream';

  @override
  String get adminUsersPlayTranscode => 'Transcode';

  @override
  String get adminUsersPlayLocal => 'Local';

  @override
  String get adminPodcastsCheckNewEpisodesTitle => 'Check for New Episodes';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      'This will check RSS feeds for all podcasts and download any new episodes found (if auto-download is enabled).';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle =>
      'Scan RSS feed and download new episodes';

  @override
  String get adminPodcastsCheck => 'Check';

  @override
  String get adminPodcastsCheckingForNew => 'Checking for new episodes…';

  @override
  String get adminPodcastsCheckingForNewDots => 'Checking for new episodes...';

  @override
  String get adminPodcastsFailedCheckEpisodes => 'Failed to check episodes';

  @override
  String get adminPodcastsCheckFeedsTooltip => 'Check feeds for new episodes';

  @override
  String get adminPodcastsNoPodcastsYet => 'No podcasts yet';

  @override
  String get adminPodcastsTapPlusHint => 'Tap + to search and add shows';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return '$count episodes';
  }

  @override
  String get adminPodcastsAddPodcast => 'Add Podcast';

  @override
  String get adminPodcastsCouldNotFindFeed => 'Could not find podcast feed';

  @override
  String get adminPodcastsSearchHint => 'Search for podcasts…';

  @override
  String get adminPodcastsSearchItunesHint => 'Search iTunes...';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return 'Search iTunes for \"$query\"';
  }

  @override
  String get adminPodcastsNoPodcastsFound => 'No podcasts found';

  @override
  String get adminPodcastsRelToday => 'Today';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return '${count}w ago';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return '${count}mo ago';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return '${count}y ago';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return 'Updated $when';
  }

  @override
  String get adminPodcastsGenreAll => 'All';

  @override
  String get adminPodcastsGenreTrending => 'Trending';

  @override
  String get adminPodcastsGenreArts => 'Arts';

  @override
  String get adminPodcastsGenreComedy => 'Comedy';

  @override
  String get adminPodcastsGenreEducation => 'Education';

  @override
  String get adminPodcastsGenreTvFilm => 'TV & Film';

  @override
  String get adminPodcastsGenreMusic => 'Music';

  @override
  String get adminPodcastsGenreNews => 'News';

  @override
  String get adminPodcastsGenreReligion => 'Religion';

  @override
  String get adminPodcastsGenreScience => 'Science';

  @override
  String get adminPodcastsGenreSports => 'Sports';

  @override
  String get adminPodcastsGenreTechnology => 'Technology';

  @override
  String get adminPodcastsGenreBusiness => 'Business';

  @override
  String get adminPodcastsGenreFiction => 'Fiction';

  @override
  String get adminPodcastsGenreSocietyCulture => 'Society & Culture';

  @override
  String get adminPodcastsGenreHealthFitness => 'Health & Fitness';

  @override
  String get adminPodcastsGenreTrueCrime => 'True Crime';

  @override
  String get adminPodcastsGenreHistory => 'History';

  @override
  String get adminPodcastsGenreKidsFamily => 'Kids & Family';

  @override
  String get adminPodcastsPodcastFallback => 'Podcast';

  @override
  String get adminPodcastsEpisodeFallback => 'Episode';

  @override
  String get adminPodcastsNoFeedFound => 'No feed URL found';

  @override
  String get adminPodcastsNoFeedAvailable => 'No feed URL available';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return '$title added to library';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return 'Failed to add $title';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return '$count episodes in feed';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '+ $count more episodes';
  }

  @override
  String get adminPodcastsAdding => 'Adding…';

  @override
  String get adminPodcastsAddToLibrary => 'Add to Library';

  @override
  String get adminPodcastsRemoveShowTitle => 'Remove Show?';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return 'Remove \"$title\" and all its episodes from the server? This cannot be undone.';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return 'Removed \"$title\"';
  }

  @override
  String get adminPodcastsFailedRemoveShow => 'Failed to remove show';

  @override
  String get adminPodcastsRemoveShowTooltip => 'Remove show';

  @override
  String get adminPodcastsSelectMultipleTooltip => 'Select multiple';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return '$count downloaded';
  }

  @override
  String get adminPodcastsTabDownloaded => 'Downloaded';

  @override
  String get adminPodcastsTabFeed => 'Feed';

  @override
  String get adminPodcastsTabSettings => 'Settings';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return 'Downloading \"$title\"';
  }

  @override
  String get adminPodcastsFailedDownload => 'Failed to download';

  @override
  String get adminPodcastsDeleteEpisodeTitle => 'Delete Episode?';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get adminPodcastsDeleted => 'Deleted';

  @override
  String get adminPodcastsFailed => 'Failed';

  @override
  String get adminPodcastsDeleteEpisodesTitle => 'Delete Episodes?';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return 'Delete $count episode(s) from the server?';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return 'Deleted $count episode(s)';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload => 'Browse feed to download';

  @override
  String get adminPodcastsDownloadingDots => 'Downloading...';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return 'Delete $count episode(s)';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return 'Downloading $count episode(s)';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return 'Download $count episode(s)';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter => 'Look for episodes after';

  @override
  String get adminPodcastsSelectDate => 'Select date';

  @override
  String get adminPodcastsMaxEpisodes => 'Max episodes to download';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return 'No new episodes found after $date';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return 'Found $count new episode(s) - downloading';
  }

  @override
  String get adminPodcastsFailedToCheckNew =>
      'Failed to check for new episodes';

  @override
  String get adminPodcastsCheckAndDownload => 'Check & Download';

  @override
  String get adminPodcastsMatchPodcast => 'Match Podcast';

  @override
  String get adminPodcastsMatchPodcastSubtitle =>
      'Search iTunes to update cover and metadata';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes =>
      'Auto-Download New Episodes';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle =>
      'Server downloads new episodes automatically';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle =>
      'New episodes are not auto-downloaded';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate =>
      'Failed to update auto-download setting';

  @override
  String get adminPodcastsMaxEpisodesToKeep => 'Max episodes to keep';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      '0 keeps every episode. After a new episode is auto-downloaded, Audiobookshelf removes the oldest episode when the show is over this limit.';

  @override
  String get adminPodcastsNoEpisodeLimit => 'No limit';

  @override
  String get adminPodcastsEpisodeLimitInvalid => 'Enter 0 or a whole number';

  @override
  String get adminPodcastsCheckSchedule => 'Check Schedule';

  @override
  String get adminPodcastsFrequency => 'Frequency';

  @override
  String get adminPodcastsFreqHourly => 'Hourly';

  @override
  String get adminPodcastsFreqDaily => 'Daily';

  @override
  String get adminPodcastsFreqWeekly => 'Weekly';

  @override
  String get adminPodcastsDay => 'Day';

  @override
  String get adminPodcastsTime => 'Time';

  @override
  String get adminPodcastsDaySun => 'Sun';

  @override
  String get adminPodcastsDayMon => 'Mon';

  @override
  String get adminPodcastsDayTue => 'Tue';

  @override
  String get adminPodcastsDayWed => 'Wed';

  @override
  String get adminPodcastsDayThu => 'Thu';

  @override
  String get adminPodcastsDayFri => 'Fri';

  @override
  String get adminPodcastsDaySat => 'Sat';

  @override
  String get adminPodcastsFeedUrl => 'Feed URL';

  @override
  String get adminPodcastsBack => 'Back';

  @override
  String get adminPodcastsRootOnly => 'Root Only';

  @override
  String get adminPodcastsDeleting => 'Deleting...';

  @override
  String get adminPodcastsDeleteEpisode => 'Delete Episode';

  @override
  String adminPodcastsSeasonChip(String season) {
    return 'Season $season';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return 'Ep. $number';
  }

  @override
  String get adminPodcastsApplyingMatch => 'Applying match...';

  @override
  String get adminPodcastsNoResults => 'No results';

  @override
  String get adminPodcastsPodcastMatched => 'Podcast matched and updated';

  @override
  String get adminPodcastsFailedMatch => 'Failed to match podcast';

  @override
  String get adminPodcastsSelectAll => 'Select all';

  @override
  String get adminPodcastsSelectAllNew => 'New only';

  @override
  String get adminPodcastsSortNewestFirst => 'Newest first';

  @override
  String get adminPodcastsSortOldestFirst => 'Oldest first';

  @override
  String get adminPodcastsEditInfo => 'Edit Info';

  @override
  String get adminPodcastsEditInfoSubtitle =>
      'Change title, description, cover and more';

  @override
  String get adminPodcastsEditTitle => 'Edit Podcast';

  @override
  String get adminPodcastsReleaseDate => 'Release date';

  @override
  String get adminPodcastsExplicit => 'Explicit';

  @override
  String get adminPodcastsExplicitSubtitle => 'Mark this podcast as explicit';

  @override
  String get episodeListEpisodeFallback => 'Episode';

  @override
  String get episodeListUnknownPodcast => 'Unknown Podcast';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes marked as finished',
      one: '1 episode marked as finished',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes marked as unfinished',
      one: '1 episode marked as unfinished',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes =>
      'Unsubscribe from New Episodes';

  @override
  String get episodeListSubscribeToNewEpisodes => 'Subscribe to New Episodes';

  @override
  String get episodeListSubscribeTitle => 'Subscribe to this podcast?';

  @override
  String get episodeListSubscribeContent =>
      'New episodes will be automatically downloaded and added to your absorbing queue when they appear on the server.';

  @override
  String get episodeListSubscribe => 'Subscribe';

  @override
  String get episodeListShowFinishedEpisodes => 'Show Finished Episodes';

  @override
  String get episodeListHideFinishedEpisodes => 'Hide Finished Episodes';

  @override
  String get episodeListHideFinished => 'Hide finished';

  @override
  String get episodeListShowSettings => 'Show Settings';

  @override
  String get episodeListPlaysNewerToOlder => 'Plays newer to older episodes';

  @override
  String get episodeListPlaysOlderToNewer => 'Plays older to newer episodes';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count episodes',
      one: '1 episode',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unfinished',
      one: '1 unfinished',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => 'Auto-Download';

  @override
  String get episodeListSubscribedChip => 'Subscribed';

  @override
  String get episodeListExplicitChip => 'Explicit';

  @override
  String get episodeListSortNewest => 'Newest';

  @override
  String get episodeListSortOldest => 'Oldest';

  @override
  String get episodeListSortBy => 'Sort episodes';

  @override
  String get episodeListSortPubDate => 'Publish date';

  @override
  String get episodeListSortTitle => 'Title';

  @override
  String get episodeListSortSeason => 'Season';

  @override
  String get episodeListSortEpisode => 'Episode number';

  @override
  String get episodeListSortFileName => 'File name';

  @override
  String get episodeListSortReverseHint => 'Tap again to reverse the order';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return 'Added \"$title\" to Absorbing';
  }

  @override
  String get episodeDetailEpisodeFallback => 'Episode';

  @override
  String get episodeDetailMarkedNotFinished => 'Marked as not finished';

  @override
  String get episodeDetailMarkedFinishedNice => 'Marked as finished - nice!';

  @override
  String get episodeDetailMarkAbsorbedContent =>
      'This will set your progress to 100% for this episode.';

  @override
  String get episodeDetailResetProgressContent =>
      'This will erase all progress for this episode and set it back to the beginning. This can\'t be undone.';

  @override
  String get episodeDetailToday => 'Today';

  @override
  String get episodeDetailYesterday => 'Yesterday';

  @override
  String episodeDetailDaysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return '${count}w ago';
  }

  @override
  String episodeDetailDurationHm(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String episodeDetailDurationM(int minutes) {
    return '${minutes}m';
  }

  @override
  String get episodeDetailResume => 'Resume';

  @override
  String get episodeDetailPlayEpisode => 'Play Episode';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return 'Episode $number';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return 'Season $number';
  }

  @override
  String get editMetadataUpdatedFromMatch => 'Metadata updated from match';

  @override
  String editMetadataConfirmMatch(String title) {
    return 'This will update the server metadata for this book using:\n\n\"$title\"\n\nAll fields and the cover will be overwritten on the server.';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return 'This will update the server metadata for this book using:\n\n\"$title\" by $author\n\nAll fields and the cover will be overwritten on the server.';
  }

  @override
  String get seriesBooksFindMissingTitle => 'Find Missing Books';

  @override
  String get seriesBooksFindMissingContent =>
      'This searches Audible to find books in this series that may be missing from your library.\n\nBooks are matched by ASIN first (depending on whether your server has ASINs for its books), then falls back to title matching. Results may not be perfectly accurate.';

  @override
  String get seriesBooksCouldNotFindOnAudible =>
      'Could not find this series on Audible';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This will clear the finished status for all $count books in this series.',
      one: 'This will clear the finished status for the 1 book in this series.',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This will mark all $count books in this series as finished.',
      one: 'This will mark the 1 book in this series as finished.',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => 'Unmark All';

  @override
  String get seriesBooksShowAllBooks => 'Show all books';

  @override
  String get seriesBooksGroupBySubSeries => 'Group by sub-series';

  @override
  String get seriesBooksLoadingSubSeries => 'Loading sub-series...';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => 'Done';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => 'Streaming';

  @override
  String get expandedCardDeviceFallback => 'Device';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '$position in $bookTitle';
  }

  @override
  String get bookmarksScreenClose => 'Close';

  @override
  String get bookmarksScreenSortNewest => 'Newest';

  @override
  String get bookmarksScreenSortPosition => 'Position';

  @override
  String statsScreenStreakDays(int count) {
    return '${count}d';
  }

  @override
  String statsScreenSessionCountOne(int count) {
    return '$count session';
  }

  @override
  String statsScreenSessionCountOther(int count) {
    return '$count sessions';
  }

  @override
  String get statsScreenDayMon => 'Mon';

  @override
  String get statsScreenDayTue => 'Tue';

  @override
  String get statsScreenDayWed => 'Wed';

  @override
  String get statsScreenDayThu => 'Thu';

  @override
  String get statsScreenDayFri => 'Fri';

  @override
  String get statsScreenDaySat => 'Sat';

  @override
  String get statsScreenDaySun => 'Sun';

  @override
  String statsScreenDurationHm(int h, int m) {
    return '${h}h ${m}m';
  }

  @override
  String statsScreenDurationM(int m) {
    return '${m}m';
  }

  @override
  String get statsScreenDurationLessThanMin => '<1m';

  @override
  String get statsScreenDurationZero => '0m';

  @override
  String statsScreenDurationShortH(int h) {
    return '${h}h';
  }

  @override
  String statsScreenDurationShortM(int m) {
    return '${m}m';
  }

  @override
  String get statsScreenCouldNotLoadItem => 'Could not load item';

  @override
  String get statsScreenCouldNotFindEpisode => 'Could not find episode';

  @override
  String statsScreenByAuthor(String author) {
    return 'by $author';
  }

  @override
  String get statsScreenListened => 'Listened';

  @override
  String get sessionEditTitle => 'Edit session';

  @override
  String get sessionDayLabel => 'Day';

  @override
  String get sessionEndPosition => 'Ending position';

  @override
  String get sessionEndPositionHint =>
      'Changing this may also update your current progress.';

  @override
  String get statsViewSessions => 'View sessions';

  @override
  String statsSessionsForDate(String date) {
    return 'Sessions for $date';
  }

  @override
  String get statsNoSessionsForDate =>
      'No listening sessions found for this day';

  @override
  String get statsSearchSessions => 'Search sessions';

  @override
  String get statsNoSessionSearchResults => 'No sessions match your search';

  @override
  String get statsSessionsLoadFailed => 'Could not load sessions for this day';

  @override
  String get sessionDeleteConfirmTitle => 'Delete session?';

  @override
  String get sessionDeleteConfirmBody =>
      'This removes the session and lowers your listening totals by its time. It cannot be undone.';

  @override
  String get sessionSaved => 'Session updated';

  @override
  String get sessionDeleted => 'Session deleted';

  @override
  String get sessionSaveFailed => 'Could not save changes';

  @override
  String get sessionDeleteFailed => 'Could not delete this session';

  @override
  String get statsScreenStartedAtPosition => 'Started at position';

  @override
  String get statsScreenEndedAtPosition => 'Ended at position';

  @override
  String get statsScreenTotalDuration => 'Total duration';

  @override
  String get statsScreenStarted => 'Started';

  @override
  String get statsScreenUpdated => 'Updated';

  @override
  String get statsScreenClient => 'Client';

  @override
  String get statsScreenDevice => 'Device';

  @override
  String get statsScreenOs => 'OS';

  @override
  String get statsScreenPlayMethod => 'Play method';

  @override
  String get statsScreenLoading => 'Loading...';

  @override
  String get statsScreenJumpToStart => 'Jump to start';

  @override
  String get statsScreenJumpToEnd => 'Jump to end';

  @override
  String get statsScreenPlayMethodDirect => 'Direct play';

  @override
  String get statsScreenPlayMethodDirectStream => 'Direct stream';

  @override
  String get statsScreenPlayMethodTranscode => 'Transcode';

  @override
  String get statsScreenPlayMethodLocal => 'Local';

  @override
  String get statsScreenAmLabel => 'AM';

  @override
  String get statsScreenPmLabel => 'PM';

  @override
  String statsScreenDateAtTime(
    String month,
    int day,
    int year,
    int hour,
    String minute,
    String ampm,
  ) {
    return '$month $day, $year at $hour:$minute $ampm';
  }

  @override
  String get statsScreenMonthJan => 'Jan';

  @override
  String get statsScreenMonthFeb => 'Feb';

  @override
  String get statsScreenMonthMar => 'Mar';

  @override
  String get statsScreenMonthApr => 'Apr';

  @override
  String get statsScreenMonthMay => 'May';

  @override
  String get statsScreenMonthJun => 'Jun';

  @override
  String get statsScreenMonthJul => 'Jul';

  @override
  String get statsScreenMonthAug => 'Aug';

  @override
  String get statsScreenMonthSep => 'Sep';

  @override
  String get statsScreenMonthOct => 'Oct';

  @override
  String get statsScreenMonthNov => 'Nov';

  @override
  String get statsScreenMonthDec => 'Dec';

  @override
  String get upcomingReleasesTitle => 'Upcoming Releases';

  @override
  String get upcomingReleasesRescanTitle => 'Rescan?';

  @override
  String upcomingReleasesRescanContent(int days) {
    return 'These results are $days days old. Release dates may have changed - would you like to rescan?';
  }

  @override
  String get upcomingReleasesNotNow => 'Not now';

  @override
  String get upcomingReleasesRescan => 'Rescan';

  @override
  String get upcomingReleasesRescanReleaseDate => 'Rescan Release Date';

  @override
  String get upcomingReleasesRescanning => 'Rescanning...';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return 'Updated - $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound => 'No release date found';

  @override
  String get upcomingReleasesRescanFailed => 'Rescan failed';

  @override
  String get upcomingReleasesRemoveFromList => 'Remove from list';

  @override
  String get upcomingReleasesRemovedFromList => 'Removed from list';

  @override
  String get upcomingReleasesDateChip => 'Date';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return 'Checking $name... ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => 'Loading series...';

  @override
  String get upcomingReleasesScannedToday => '(scanned today)';

  @override
  String get upcomingReleasesServerScan => 'Server scan';

  @override
  String get upcomingReleasesServerInfoTitle => 'Scanned by the server';

  @override
  String get upcomingReleasesServerInfoBody =>
      'An admin set this scan up to run on the server, so it stays up to date for everyone. You can still check one book or one series again from its menu.';

  @override
  String get upcomingReleasesServerNeedsKey =>
      'Add a server key in Absorb companion first';

  @override
  String get upcomingReleasesServerNotStarted => 'Could not start the scan';

  @override
  String get upcomingReleasesServerNotSaved =>
      'Could not save that to the server';

  @override
  String get upcomingReleasesServerSettings => 'Server scan settings';

  @override
  String get upcomingReleasesServerSettingsDesc => 'Schedule and Audible store';

  @override
  String get upcomingReleasesServerScanNote =>
      'This scan runs on the server and covers every library, for everyone.';

  @override
  String get upcomingReleasesServerScanning => 'The server is starting a scan';

  @override
  String get upcomingReleasesServerNoScanYet =>
      'The server has not scanned yet';

  @override
  String get upcomingReleasesServerNoScanAdmin =>
      'Tap Scan series to start the first one.';

  @override
  String get upcomingReleasesScannedYesterday => '(scanned yesterday)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '(scanned $days days ago)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return '$count upcoming';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return '$count recent';
  }

  @override
  String get upcomingReleasesNoneFound =>
      'No upcoming or recent releases found';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$summary across $count series';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return 'Checked $count series on Audible';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$month $day, $year';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return '#$sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => 'UPCOMING';

  @override
  String get upcomingReleasesBadgeAdded => 'ADDED';

  @override
  String get upcomingReleasesBadgeMissing => 'MISSING';

  @override
  String get upcomingReleasesScanSettingsTitle => 'Scan settings';

  @override
  String get upcomingReleasesFinishedAfterTitle =>
      'Consider a series finished after';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      'Series whose last book is older than this are skipped during scans and only re-checked every month or two.';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => 'Never';

  @override
  String get upcomingReleasesSkippedTitle => 'Skipped series';

  @override
  String get upcomingReleasesSkippedNone => 'Nothing skipped yet';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count skipped',
      one: '1 skipped',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Last book $count years ago',
      one: 'Last book 1 year ago',
      zero: 'Last book under a year ago',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched =>
      'Couldn\'t match this series on Audible';

  @override
  String get upcomingReleasesSkippedScanNow => 'Scan now';

  @override
  String get upcomingReleasesSkippedAlwaysScan => 'Always scan';

  @override
  String get upcomingReleasesSkippedNeverScan => 'Never scan';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return 'Found new releases in $name';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return 'Nothing new in $name';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary =>
      'This list came from a different library. Run a rescan to refresh it.';

  @override
  String get upcomingReleasesChipUpcoming => 'Upcoming';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missing',
      one: '1 missing',
      zero: 'Missing',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => 'No missing books found';

  @override
  String get upcomingReleasesScanSeries => 'Scan series';

  @override
  String get upcomingReleasesScanUpcomingOption => 'Upcoming releases';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc =>
      'Quick scan for new and upcoming books';

  @override
  String get upcomingReleasesScanDeepOption => 'Deep scan';

  @override
  String get upcomingReleasesScanDeepOptionDesc =>
      'Also finds missing books in every series - takes longer';

  @override
  String get upcomingReleasesFirstScanNote =>
      'The first scan checks every series on Audible and can take a few minutes. Later scans get much quicker once your series are sorted.';

  @override
  String get upcomingReleasesLastScanReport => 'Last scan report';

  @override
  String upcomingReleasesReportChecked(int count) {
    return 'Checked on Audible: $count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return 'Skipped: $count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return 'Couldn\'t match on Audible: $count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return 'Failed to check: $count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return 'Found $upcoming upcoming, $recent recent';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return 'Found $upcoming upcoming, $recent recent, $missing missing';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '+$count more';
  }

  @override
  String get upcomingReleasesBadgeNew => 'NEW';

  @override
  String get upcomingReleasesOpenSeries => 'Open series on Audible';

  @override
  String get upcomingReleasesOpenLibrarySeries => 'Open series in library';

  @override
  String get upcomingReleasesAsinCopied => 'Series ASIN copied';

  @override
  String get upcomingReleasesSetSeriesAsin => 'Set series ASIN';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      'Find the series on audible.com and copy the page link - the ASIN is the 10-character code starting with B0 (like B08S2YN3YS). Pasting the whole link works too.';

  @override
  String get upcomingReleasesSetAsinHint => 'B0… or audible.com link';

  @override
  String get upcomingReleasesSetAsinSave => 'Save';

  @override
  String get upcomingReleasesSetAsinInvalid => 'No ASIN found in that text';

  @override
  String get upcomingReleasesSetAsinSaved => 'Series linked - scanning now';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Remove $count books',
      one: 'Remove book',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => 'Remove from this scan';

  @override
  String get upcomingReleasesRemoveThisScanDesc =>
      'Can come back on a future scan';

  @override
  String get upcomingReleasesRemoveForever =>
      'Remove from this and future scans';

  @override
  String get upcomingReleasesRemoveForeverDesc =>
      'Goes to the removed list, restore any time';

  @override
  String get upcomingReleasesRemovedForeverToast =>
      'Removed - won\'t show on future scans';

  @override
  String get upcomingReleasesRemovedBooksTitle => 'Removed books';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => 'No removed books';

  @override
  String get upcomingReleasesRestore => 'Restore';

  @override
  String get upcomingReleasesRestoredToast => 'Restored';

  @override
  String get upcomingReleasesRestoredNextScan =>
      'Restored - it will show after the next scan';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count selected',
      one: '1 selected',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => 'Request';

  @override
  String get upcomingReleasesBulkRemove => 'Remove';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count removed',
      one: '1 removed',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count requests sent',
      one: '1 request sent',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return '$count skipped';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count series rescanned',
      one: '1 series rescanned',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return '$count with new books';
  }

  @override
  String get seriesExcludeFromScan => 'Exclude from series scan';

  @override
  String get seriesIncludeInScan => 'Include in series scan';

  @override
  String get homeScreenEpisodeFallback => 'Episode';

  @override
  String get libraryScreenUnknownTitle => 'Unknown Title';

  @override
  String get playlistDetailDefaultName => 'Playlist';

  @override
  String playlistDetailItemCount(int count) {
    return '$count items';
  }

  @override
  String get playlistDetailUnfinished => 'Unfinished';

  @override
  String get playlistDetailRemoveFromPlaylist => 'Remove from playlist';

  @override
  String get playlistDetailDone => 'Done';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return '$count items marked finished';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return '$count items marked unfinished';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return '$count items removed';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return 'Added \"$title\" to Absorbing';
  }

  @override
  String get collectionDetailDefaultName => 'Collection';

  @override
  String smartScopeBookCount(int count) {
    return 'Smart Scope · $count books';
  }

  @override
  String get smartScopeNew => 'New Smart Scope';

  @override
  String get smartScopeNewSubtitle =>
      'Save a set of filters as a list that keeps itself up to date';

  @override
  String get smartScopeEditTitle => 'Edit Smart Scope';

  @override
  String get smartScopeIcon => 'Icon';

  @override
  String get smartScopePublic => 'Visible to all users';

  @override
  String get smartScopeKobo => 'Sync to Kobo';

  @override
  String get smartScopeRules => 'Rules';

  @override
  String get smartScopeMatchAll => 'Match all';

  @override
  String get smartScopeMatchAny => 'Match any';

  @override
  String get smartScopeAddRule => 'Add rule';

  @override
  String get smartScopeAddGroup => 'Add group';

  @override
  String get smartScopeGroup => 'Group';

  @override
  String get smartScopeStartFrom => 'Start from';

  @override
  String get smartScopeFromScratch => 'Build from scratch';

  @override
  String get smartScopeTplHasSeries => 'Has a series';

  @override
  String get smartScopeTplRecent => 'Added recently';

  @override
  String get smartScopeTplPdf => 'PDF only';

  @override
  String get smartScopeTplNoGenres => 'No genres';

  @override
  String get smartScopeTplEpub => 'EPUB only';

  @override
  String get smartScopeCounting => 'Counting...';

  @override
  String get smartScopeSort => 'Default sort';

  @override
  String get smartScopeAddSort => 'Add sort level';

  @override
  String get smartScopeSortNone => 'No sort set, so books sort by title.';

  @override
  String get smartScopeAscending => 'Ascending';

  @override
  String get smartScopeDescending => 'Descending';

  @override
  String get smartScopeDelete => 'Delete Smart Scope';

  @override
  String get smartScopeSaveFailed => 'Couldn\'t save the Smart Scope';

  @override
  String get smartScopeDeleteFailed => 'Couldn\'t delete the Smart Scope';

  @override
  String get smartScopeLoadFailed => 'Couldn\'t load the Smart Scope';

  @override
  String get smartScopeUnsupportedRule =>
      'This rule can only be changed on the BookOrbit web. It\'s kept as it is.';

  @override
  String get smartScopeAnd => 'and';

  @override
  String get smartScopeDays => 'days';

  @override
  String get smartScopeWeeks => 'weeks';

  @override
  String get smartScopeMonths => 'months';

  @override
  String get smartScopePickDate => 'Pick a date';

  @override
  String get smartScopeAddValue => 'Add a value';

  @override
  String get smartScopeValue => 'Value';

  @override
  String get smartScopeCustomFields => 'Custom fields';

  @override
  String get smartScopeAnyProvider => 'Any provider';

  @override
  String get smartScopeScoreOutstanding => 'Outstanding';

  @override
  String get smartScopeScoreGood => 'Good';

  @override
  String get smartScopeScoreFair => 'Fair';

  @override
  String get smartScopeScorePoor => 'Poor';

  @override
  String get smartScopeMb => 'MB';

  @override
  String get smartScopeMaxValues => 'Up to 20 values';

  @override
  String get scopeFieldTitle => 'Title';

  @override
  String get scopeFieldAuthor => 'Author';

  @override
  String get scopeFieldSeries => 'Series';

  @override
  String get scopeFieldSeriesIndex => 'Series number';

  @override
  String get scopeFieldGenre => 'Genre';

  @override
  String get scopeFieldTag => 'Tag';

  @override
  String get scopeFieldReadStatus => 'Read status';

  @override
  String get scopeFieldReadProgress => 'Reading progress';

  @override
  String get scopeFieldRating => 'Your rating';

  @override
  String get scopeFieldFormat => 'Format';

  @override
  String get scopeFieldLibrary => 'Library';

  @override
  String get scopeFieldCollection => 'Collection';

  @override
  String get scopeFieldPublisher => 'Publisher';

  @override
  String get scopeFieldLanguage => 'Language';

  @override
  String get scopeFieldPublishedDate => 'Published date';

  @override
  String get scopeFieldPublishedYear => 'Published year';

  @override
  String get scopeFieldAddedAt => 'Date added';

  @override
  String get scopeFieldStartedAt => 'Date started';

  @override
  String get scopeFieldFinishedAt => 'Date finished';

  @override
  String get scopeFieldPageCount => 'Page count';

  @override
  String get scopeFieldFileSize => 'File size';

  @override
  String get scopeFieldCommunityRating => 'Community rating';

  @override
  String get scopeFieldCommunityRatingCount => 'Community review count';

  @override
  String get scopeFieldMetadataScore => 'Metadata score';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => 'Description';

  @override
  String get scopeFieldCover => 'Cover';

  @override
  String get scopeFieldAudioCover => 'Audiobook cover';

  @override
  String get scopeFieldFileAvailability => 'File availability';

  @override
  String get scopeFieldLockStatus => 'Lock status';

  @override
  String get scopeFieldSeriesStatus => 'Series status';

  @override
  String get scopeSortUpdatedAt => 'Date updated';

  @override
  String get scopeSortLastReadAt => 'Last read';

  @override
  String get scopeSortRandom => 'Random';

  @override
  String get scopeOpContains => 'contains';

  @override
  String get scopeOpNotContains => 'does not contain';

  @override
  String get scopeOpStartsWith => 'starts with';

  @override
  String get scopeOpEndsWith => 'ends with';

  @override
  String get scopeOpEq => 'is';

  @override
  String get scopeOpNotEq => 'is not';

  @override
  String get scopeOpIsEmpty => 'is empty';

  @override
  String get scopeOpIsNotEmpty => 'is not empty';

  @override
  String get scopeOpGt => 'greater than';

  @override
  String get scopeOpGte => 'at least';

  @override
  String get scopeOpLt => 'less than';

  @override
  String get scopeOpLte => 'at most';

  @override
  String get scopeOpBetween => 'between';

  @override
  String get scopeOpIncludesAny => 'includes any of';

  @override
  String get scopeOpIncludesAll => 'includes all of';

  @override
  String get scopeOpExcludesAll => 'excludes all of';

  @override
  String get scopeOpBefore => 'before';

  @override
  String get scopeOpAfter => 'after';

  @override
  String get scopeOpWithinLast => 'within the last';

  @override
  String get scopeOpIsMissing => 'is missing';

  @override
  String get scopeOpIsPresent => 'is present';

  @override
  String get scopeOpIsUnread => 'is unread';

  @override
  String get scopeOpIsInProgress => 'is in progress';

  @override
  String get scopeOpIsFinished => 'is finished';

  @override
  String get scopeOpIsLocked => 'is locked';

  @override
  String get scopeOpIsUnlocked => 'is unlocked';

  @override
  String get scopeOpIsUpNext => 'is up next';

  @override
  String get scopeOpIsTrue => 'is yes';

  @override
  String get scopeOpIsFalse => 'is no';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books match',
      one: '1 book matches',
      zero: 'No books match',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return 'Delete \"$name\"? This can\'t be undone.';
  }

  @override
  String collectionDetailBookCount(int count) {
    return '$count books';
  }

  @override
  String get collectionDetailDone => 'Done';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return 'Added \"$title\" to Absorbing';
  }

  @override
  String get audibleSeriesNoBooksFound => 'No books found on Audible';

  @override
  String get audibleSeriesFailedToLoad => 'Failed to load series from Audible';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return '$total on Audible · $missing missing';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return '$total on Audible · $missing missing · $upcoming upcoming';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return 'Missing ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return 'Upcoming ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return 'All ($count)';
  }

  @override
  String get audibleSeriesSearching => 'Searching Audible...';

  @override
  String get audibleSeriesCompleteSeries => 'You have the complete series!';

  @override
  String get audibleSeriesNoUpcoming => 'No upcoming releases found';

  @override
  String get audibleSeriesUpcomingBadge => 'UPCOMING';

  @override
  String get audibleSeriesAbridged => 'Abridged';

  @override
  String get audibleSeriesRegionTitle => 'Audible Region';

  @override
  String get audibleSeriesOpenOnAudible => 'Open on Audible';

  @override
  String get audibleSeriesAddToCalendar => 'Add to Calendar';

  @override
  String get audibleSeriesAddToUpcoming => 'Add to upcoming releases';

  @override
  String get audibleSeriesAddedToUpcoming => 'Added to upcoming releases';

  @override
  String get audibleSeriesAlreadyInUpcoming => 'Already on the upcoming page';

  @override
  String get audibleSeriesCouldNotOpenAudible => 'Could not open Audible';

  @override
  String get audibleSeriesCouldNotOpenCalendar => 'Could not open calendar';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return 'New audiobook release in the $seriesName series';
  }

  @override
  String get authorBooksGroupBySeries => 'Group by series';

  @override
  String get authorBooksList => 'List';

  @override
  String get authorBooksGrid => 'Grid';

  @override
  String authorBooksBookCount(int count) {
    return '$count books';
  }

  @override
  String get metadataLookupCover => 'Cover';

  @override
  String get metadataLookupChooseFields => 'Choose Fields to Apply';

  @override
  String metadataLookupApplyFields(int count) {
    return 'Apply $count fields';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return '$count fields saved locally';
  }

  @override
  String get metadataLookupOverrideLocalDisplay => 'Override local display';

  @override
  String get equalizerPresetFlat => 'Flat';

  @override
  String get equalizerPresetVoiceBoost => 'Voice Boost';

  @override
  String get equalizerPresetBassBoost => 'Bass Boost';

  @override
  String get equalizerPresetTrebleBoost => 'Treble Boost';

  @override
  String get equalizerPresetPodcast => 'Podcast';

  @override
  String get equalizerPresetAudiobook => 'Audiobook';

  @override
  String get equalizerPresetReduceNoise => 'Reduce Noise';

  @override
  String get equalizerPresetLoudness => 'Loudness';

  @override
  String equalizerEditingSavedNamed(String title) {
    return 'Editing saved EQ for \"$title\"';
  }

  @override
  String get equalizerEditingSavedGeneric => 'Editing saved EQ';

  @override
  String get equalizerPerBookEq => 'Per-book EQ';

  @override
  String get notesDeleteNoteQuestion => 'Delete note?';

  @override
  String notesDeleteNoteContent(String title) {
    return 'Delete \"$title\"?';
  }

  @override
  String get notesExport => 'Export';

  @override
  String get notesNewNote => 'New note';

  @override
  String get librarySortFilterUpcomingReleases => 'Scan Series';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle =>
      'Fetch a photo and bio for every author from the metadata provider';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle =>
      'Check Audible for upcoming and missing books in your series';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters left',
      one: '1 chapter left',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetAddMinutesChip(int minutes) {
    return '+${minutes}m';
  }

  @override
  String sleepTimerSheetAddChaptersChip(int count) {
    return '+$count ch';
  }

  @override
  String sleepTimerSheetMinShort(int minutes) {
    return '${minutes}m';
  }

  @override
  String sleepTimerSheetSecondsShort(int seconds) {
    return '${seconds}s';
  }

  @override
  String sleepTimerSheetMinSecShort(int minutes, int seconds) {
    return '${minutes}m ${seconds}s';
  }

  @override
  String sleepTimerSheetChaptersValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters',
      one: '1 chapter',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetChaptersChip(int count) {
    return '$count ch';
  }

  @override
  String sleepTimerSheetStartChapterSleep(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sleep after $count chapters',
      one: 'Sleep after 1 chapter',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => 'Rewind on sleep';

  @override
  String get sleepTimerSheetShake => 'Shake';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return 'Adds $minutes min';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => 'Adds 1 chapter';

  @override
  String get sleepTimerSheetResetsToFull => 'Resets to full duration';

  @override
  String get sleepTimerSheetTabSpecificChapter => 'Chapter';

  @override
  String get sleepTimerSheetSpecificNoChapters => 'No chapters available';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return 'Chapter $number';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => 'passed';

  @override
  String get sleepTimerSheetSpecificStart => 'Chapter Start';

  @override
  String get sleepTimerSheetSpecificEnd => 'Chapter End';

  @override
  String get sleepTimerSheetSpecificEndsAt => 'Sleep timer will end at';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return 'in $countdown';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed =>
      'This point has already passed';

  @override
  String get sleepTimerSheetSpecificStartButton => 'Start timer';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => 'Already passed';

  @override
  String get timeAm => 'AM';

  @override
  String get timePm => 'PM';

  @override
  String get collectionPickerCollectionFallback => 'Collection';

  @override
  String collectionPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get playlistPickerPlaylistFallback => 'Playlist';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle => 'Play from chapter?';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return 'Start playing from \"$title\"?';
  }

  @override
  String get cardChaptersPlay => 'Play';

  @override
  String get absorbingSharedToday => 'Today';

  @override
  String get absorbingSharedYesterday => 'Yesterday';

  @override
  String get absorbingSharedMonday => 'Monday';

  @override
  String get absorbingSharedTuesday => 'Tuesday';

  @override
  String get absorbingSharedWednesday => 'Wednesday';

  @override
  String get absorbingSharedThursday => 'Thursday';

  @override
  String get absorbingSharedFriday => 'Friday';

  @override
  String get absorbingSharedSaturday => 'Saturday';

  @override
  String get absorbingSharedSunday => 'Sunday';

  @override
  String get absorbingSharedAm => 'AM';

  @override
  String get absorbingSharedPm => 'PM';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return 'Added \"$title\" to Absorbing';
  }

  @override
  String get sectionDetailDoneBadge => 'Done';

  @override
  String get homeCustomizeAddGenreTitle => 'Add Genre Section';

  @override
  String get homeCustomizeAddGenreSubtitle =>
      'Pick a genre to show on your home screen';

  @override
  String get homeSectionDoneBadge => 'Done';

  @override
  String get tipsSheetQuickBookmarksTitle => 'Quick Bookmarks';

  @override
  String get tipsSheetQuickBookmarksDesc =>
      'Long-press the bookmark button on any card to instantly drop a bookmark at your current position without opening the bookmark sheet.';

  @override
  String get tipsSheetCoverPlayPauseTitle => 'Cover Play/Pause';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      'Turn on Cover play/pause in Settings under Playback, then tap the cover on any card to play or pause. The controls below lose their play button to make room.';

  @override
  String get tipsSheetFullScreenPlayerTitle => 'Full Screen Player';

  @override
  String get tipsSheetFullScreenPlayerDesc =>
      'Swipe up on any absorbing card to open the full screen player. Swipe down to dismiss it.';

  @override
  String get tipsSheetQuickAddAbsorbingTitle => 'Quick Add to Absorbing';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      'Swipe right on any book in a list sheet (series, author, search results) to instantly add it to your absorbing queue.';

  @override
  String get tipsSheetShakeExtendSleepTitle => 'Shake to Extend Sleep';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      'If you have a sleep timer running and shake your phone, it\'ll add extra minutes. Configure the amount in Settings under Sleep Timer.';

  @override
  String get tipsSheetSeriesNavigationTitle => 'Series Navigation';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      'Tap the series name in a book\'s details to see every book in the series, in reading order.';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => 'Swipe Between Books';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      'Swipe left and right on the Absorbing screen to switch between your in-progress books. With Manual queue mode on, the cards also act as your queue, so the next one auto-plays when the current one finishes.';

  @override
  String get tipsSheetTapToSeekTitle => 'Tap to Seek';

  @override
  String get tipsSheetTapToSeekDesc =>
      'Tap anywhere on the chapter or book progress bar to jump directly to that position. You can also drag the bars for fine-grained control.';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => 'Speed-Adjusted Time';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      'Every time shown - position, remaining, chapters, bookmarks - adjusts to your playback speed. Listening at 1.5x? The times shown reflect how long they\'ll actually take you.';

  @override
  String get tipsSheetPlaybackHistoryTitle => 'Playback History';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      'Tap the History button on any card to see a timeline of every play, pause, seek, and speed change. Tap any event to jump back to that position.';

  @override
  String get tipsSheetAutoRewindTitle => 'Auto-Rewind';

  @override
  String get tipsSheetAutoRewindDesc =>
      'When you resume after a pause, Absorb automatically rewinds a few seconds so you don\'t lose your place. The rewind amount scales with how long you were away. Configure it in Settings.';

  @override
  String get tipsSheetSeriesQueueModeTitle => 'Series Queue Mode';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      'When you finish a book that\'s part of a series, Absorb can automatically play the next book. Set queue mode to \"Series\" in Settings.';

  @override
  String get tipsSheetOfflineModeTitle => 'Offline Mode';

  @override
  String get tipsSheetOfflineModeDesc =>
      'Tap the green cloud at the top of Home, Library or Absorbing to go offline. Syncing stops, nothing uses data and only your downloads show. The cloud goes orange while you\'re offline, and tapping it again reconnects. A red cloud means you\'ve been signed out: your downloads still play, and what you listen to syncs once you sign back in.';

  @override
  String get tipsSheetUpcomingReleasesTitle => 'Upcoming Releases';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      'On the Series tab, tap the tab again to open its sort and filter sheet, then choose Upcoming Releases to see new and upcoming books across your series, sorted by release date.';

  @override
  String get tipsSheetPerBookEqTitle => 'Per-Book Equalizer';

  @override
  String get tipsSheetPerBookEqDesc =>
      'Each book remembers its own equalizer settings. Tweak EQ once for a sci-fi epic and the next time you play it, it sounds the same.';

  @override
  String get tipsSheetPerBookSpeedTitle => 'Per-Book Speed';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      'Playback speed is saved per book. Run nonfiction at 1.5x and dramatic fiction at 1.0x without setting it every time.';

  @override
  String get tipsSheetAutoSleepWindowTitle => 'Auto Sleep Window';

  @override
  String get tipsSheetAutoSleepWindowDesc =>
      'Turn on Auto sleep timer in Settings under Sleep Timer and pick the hours you usually fall asleep. The timer starts itself when you listen in that window.';

  @override
  String get tipsSheetSleepFadeChimeTitle => 'Sleep Fade and Chime';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      'When the sleep timer ends, audio gradually fades out and an optional chime plays so it doesn\'t cut off mid-sentence.';

  @override
  String get tipsSheetCarModeTitle => 'Car Mode';

  @override
  String get tipsSheetCarModeDesc =>
      'Tap the car icon to switch to giant-button mode designed for safer use while driving.';

  @override
  String get tipsSheetAudibleSeriesTitle => 'Find Missing Books';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      'Open a series and tap Find Missing Books to compare it with the full list on Audible and see what you don\'t have yet.';

  @override
  String get tipsSheetTranscribeBookmarkTitle => 'Transcribe Bookmarks';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      'Turn the audio at any bookmark into text, fully on your device. Enable it in Settings under Advanced > Transcription and download a model, then tap Transcribe on a bookmark - the text lands in its note, ready to fix up or share.';

  @override
  String get tipsSheetFindBetweenFormatsTitle =>
      'Jump Between Audiobook and Ebook';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      'Tap Find in ebook on a card to open the ebook where you\'re listening. In the reader, select some text and tap the headphones to start the audiobook right there. Most books need Transcription turned on in Settings under Advanced. A read aloud EPUB works without it.';

  @override
  String get tipsSheetShareQuoteTitle => 'Share Quotes';

  @override
  String get tipsSheetShareQuoteDesc =>
      'Share an ebook highlight or a bookmark note as an image with the quote over the book cover. Look for the share option on highlights and in the bookmark sheet.';

  @override
  String get tipsSheetClipExportTitle => 'Export Audio Clips';

  @override
  String get tipsSheetClipExportDesc =>
      'Open a bookmark and tap Export clip to trim and save a short audio snippet of the book, cover art included - great for sharing a favorite scene.';

  @override
  String get tipsSheetAllHighlightsTitle => 'All Highlights in One Place';

  @override
  String get tipsSheetAllHighlightsDesc =>
      'The All Bookmarks page has a Highlights tab collecting every ebook highlight from every book. Tap one to share it or jump back into the book.';

  @override
  String get tipsSheetVolumeKeyPagesTitle => 'Volume-Key Page Turns';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      'Turn ebook pages with the volume keys. Enable it in the reader\'s settings - normal or mirrored direction, and it can stay on even while audio is playing.';

  @override
  String get tipsSheetSettingsSyncTitle => 'Settings Sync';

  @override
  String get tipsSheetSettingsSyncDesc =>
      'Keep your settings, per-book speeds and Absorbing order in step across devices through your own WebDAV server. Set it up in Settings under Backup and sync.';

  @override
  String get tipsSheetNavLongPressTitle => 'Long-Press the Bottom Tabs';

  @override
  String get tipsSheetNavLongPressDesc =>
      'Hold any tab at the bottom and pick what holding it does, like play or pause, search or your current book\'s details. Change it later in Settings under Advanced, in Tab hold shortcuts.';

  @override
  String get tipsSheetReadAlongTitle => 'Read Along on the Card';

  @override
  String get tipsSheetReadAlongDesc =>
      'Tap Read along on a card and the cover makes way for the words as they\'re read. A read aloud EPUB works right away, and other audiobooks need Transcription turned on. Size, color and where it opens are in Settings under Advanced.';

  @override
  String get tipsSheetJumpUndoTitle => 'Undo a Jump';

  @override
  String get tipsSheetJumpUndoDesc =>
      'Bumped the progress bar? Tap Undo on the card right after and you\'re back where you were.';

  @override
  String get tipsSheetReaderSwipeTitle => 'Swipe the Reader\'s Player';

  @override
  String get tipsSheetReaderSwipeDesc =>
      'While a book plays in the reader, swipe the small player right or left to skip. Swipe it up for the rest of the controls.';

  @override
  String get tipsSheetSentenceModeTitle => 'Sentence Mode';

  @override
  String get tipsSheetSentenceModeDesc =>
      'Read one sentence at a time, with nothing else on the page. Turn it on in the reader\'s settings.';

  @override
  String get tipsSheetTapZonesTitle => 'Your Own Tap Zones';

  @override
  String get tipsSheetTapZonesDesc =>
      'Choose what tapping each part of a page does, and drag the lines to resize the squares. Look for Tap zones in the reader\'s settings.';

  @override
  String get tipsSheetAutoScrollTitle => 'Auto Scroll';

  @override
  String get tipsSheetAutoScrollDesc =>
      'Tap Auto scroll in the reader and the pages move on their own. Drag the middle of the screen to change the speed and tap to stop. Hold the button to set a sleep timer for it.';

  @override
  String get tipsSheetQuickMenuTitle => 'Hold a Book';

  @override
  String get tipsSheetQuickMenuDesc =>
      'Press and hold a book on Home or in the Library for quick actions, without opening its details.';

  @override
  String get tipsSheetShareStatsTitle => 'Share Your Stats';

  @override
  String get tipsSheetShareStatsDesc =>
      'Tap the share button on the Stats page to turn your week, month or year of listening and reading into pictures. You choose what goes in them.';

  @override
  String get tipsSheetLibrarySpeedTitle => 'A Speed for Each Library';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      'Give each library its own default speed and skip times, so podcasts can start faster than audiobooks. It\'s in Settings under Library.';

  @override
  String get tipsSheetEditLayoutTitle => 'Arrange the Card\'s Buttons';

  @override
  String get tipsSheetEditLayoutDesc =>
      'Open More on a card and tap the pencil to pick which buttons show on the card and in what order.';

  @override
  String get tipsSheetAppLookTitle => 'Color From the Cover';

  @override
  String get tipsSheetAppLookDesc =>
      'In Settings under Appearance, let the app take its color from the book you\'re playing. The Tonal background carries that color through every page.';

  @override
  String get tipsSectionListening => 'Listening';

  @override
  String get tipsSectionReading => 'Reading';

  @override
  String get tipsSectionFinding => 'Finding books';

  @override
  String get tipsSectionSaving => 'Bookmarks and sharing';

  @override
  String get tipsSectionYours => 'Make it yours';

  @override
  String get bookCardUnknownTitle => 'Unknown Title';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => 'Done';

  @override
  String get bookCardSaved => 'Saved';

  @override
  String get episodeRowEpisode => 'Episode';

  @override
  String get episodeRowToday => 'Today';

  @override
  String get episodeRowYesterday => 'Yesterday';

  @override
  String episodeRowDaysAgo(int count) {
    return '${count}d ago';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return '${count}w ago';
  }

  @override
  String episodeRowDurationHm(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String episodeRowDurationM(int minutes) {
    return '${minutes}m';
  }

  @override
  String episodeRowSeasonShort(String number) {
    return 'S$number';
  }

  @override
  String episodeRowEpisodeShort(String number) {
    return 'E$number';
  }

  @override
  String get librarySearchResultsExplicitBadge => 'E';

  @override
  String get librarySearchResultsDone => 'Done';

  @override
  String get librarySearchResultsSaved => 'Saved';

  @override
  String librarySearchResultsSequence(String number) {
    return '#$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => 'Unknown Series';

  @override
  String get librarySearchResultsUnknownEpisode => 'Unknown Episode';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => 'Done';

  @override
  String get libraryGridTilesSaved => 'Saved';

  @override
  String libraryGridTilesSequence(String number) {
    return '#$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => 'Unknown Series';

  @override
  String get seriesCardUnknownSeries => 'Unknown Series';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => 'Fine Scrubbing';

  @override
  String get cardProgressQuarterSpeed => 'Quarter Speed';

  @override
  String get cardProgressHalfSpeed => 'Half Speed';

  @override
  String cardProgressChapterPrefix(String number) {
    return 'Chapter $number';
  }

  @override
  String get cardEdgeProgressFineScrubbing => 'Fine Scrubbing';

  @override
  String get cardEdgeProgressQuarterSpeed => 'Quarter Speed';

  @override
  String get cardEdgeProgressHalfSpeed => 'Half Speed';

  @override
  String get authSessionExpired => 'Session expired. Please log in again.';

  @override
  String authCannotReachServer(String url) {
    return 'Cannot reach server at $url';
  }

  @override
  String get authInvalidUsernameOrPassword => 'Invalid username or password';

  @override
  String get authTooManyTries =>
      'Too many sign-in tries. Wait a few minutes and try again.';

  @override
  String get authInvalidApiKey => 'Invalid API key';

  @override
  String get authLoginFailedDetail =>
      'Login failed - check your server address and credentials';

  @override
  String get authUnexpectedServerResponse => 'Unexpected server response';

  @override
  String get authSsoUnexpectedResponse => 'SSO returned an unexpected response';

  @override
  String get authSwitchedToLocalServer => 'Switched to local server';

  @override
  String get authSwitchedToRemoteServer => 'Switched to remote server';

  @override
  String get lpDeletedFinishedDownload => 'Deleted finished download';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new episodes downloading',
      one: '1 new episode downloading',
    );
    return '$showTitle: $_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return '$showTitle added to the top of your queue';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return '$showTitle added 2nd in your queue';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return '$showTitle added to the end of your queue';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return 'New $showTitle episode downloaded';
  }

  @override
  String get statsWeekStartsOn => 'Week starts on';

  @override
  String get episodeListNewEpisodePosition => 'New episode position';

  @override
  String get episodeListPositionTop => 'Top of queue';

  @override
  String get episodeListPositionSecond => 'Second in queue';

  @override
  String get episodeListPositionEnd => 'End of queue';

  @override
  String get episodeListPositionNone => 'Don\'t add to queue';

  @override
  String get episodeListPositionNoneDesc => 'Still notified and downloaded';

  @override
  String sleepRewindUndoNote(int minutes) {
    return 'Hit play within $minutes minutes and the rewind is undone';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Queue: downloading $count items',
      one: 'Queue: downloading 1 item',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloading $count books',
      one: 'Downloading 1 book',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Downloading $count episodes',
      one: 'Downloading 1 episode',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName => 'Download Progress';

  @override
  String get downloadNotifProgressChannelDesc =>
      'Shows progress during audiobook downloads';

  @override
  String get downloadNotifAlertChannelName => 'Download Alerts';

  @override
  String get downloadNotifAlertChannelDesc =>
      'Notifications when downloads finish or fail';

  @override
  String get downloadNotifDownloadingTitle => 'Downloading…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count downloads active',
      one: '1 download active',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return 'Downloading: $title';
  }

  @override
  String get downloadNotifStartingLabel => 'Starting…';

  @override
  String get downloadNotifCompleteTitle => 'Download Complete';

  @override
  String downloadNotifCompleteBody(String title) {
    return '$title is ready to listen offline';
  }

  @override
  String get downloadNotifFailedTitle => 'Download Failed';

  @override
  String get upcomingNotifChannelName => 'Upcoming Release Scan';

  @override
  String get upcomingNotifChannelDesc =>
      'Shows progress while scanning for upcoming releases';

  @override
  String get upcomingNotifScanTitle => 'Scanning for upcoming releases';

  @override
  String get upcomingNotifStartingScan => 'Starting scan…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return 'Checking $seriesName… ($current/$total)';
  }

  @override
  String get upcomingNotifFoundTitle => 'Upcoming releases found!';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$series series',
      one: '1 series',
    );
    return '$books upcoming across $_temp0';
  }

  @override
  String get androidAutoTabContinue => 'Continue';

  @override
  String get androidAutoTabLibrary => 'Library';

  @override
  String get androidAutoTabDownloads => 'Downloads';

  @override
  String get settingsSearchHint => 'Search settings...';

  @override
  String get settingsSearchNoResults => 'No matching settings';

  @override
  String get carConnectAutoplay => 'Start playback when Android Auto connects';

  @override
  String get carConnectAutoplayIos => 'Start playback when CarPlay connects';

  @override
  String get carConnectAutoplayOnSubtitle =>
      'The last book you were listening to starts by itself when the car connects';

  @override
  String get carConnectAutoplayOffSubtitle =>
      'Playback waits for you to press play';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => 'Use with Siri';

  @override
  String get siriStatusOn =>
      'On. Siri can find and play your books and podcasts by name.';

  @override
  String get siriStatusAsk =>
      'Let Siri find and play your books and podcasts by name.';

  @override
  String get siriStatusOff =>
      'Siri is turned off for Absorb. Turn it on in iOS Settings.';

  @override
  String get siriAllow => 'Allow';

  @override
  String get siriOpenSettings => 'Open Settings';

  @override
  String get siriThingsToSay => 'Things to say';

  @override
  String get siriExamples =>
      '\"Play [book title] on Absorb\"\n\"Play [series name] on Absorb\"\n\"Play something by [author] on Absorb\"\n\"Play the latest episode of [podcast] on Absorb\"\n\"Resume Absorb\"\n\"Skip back in Absorb\"\n\"Next chapter in Absorb\"\n\"Set a sleep timer in Absorb\"\n\"Add a bookmark in Absorb\"\n\"What am I listening to in Absorb\"';

  @override
  String get siriShortcutsNote =>
      'Resume, pause, skips, chapters, the sleep timer, bookmarks and what\'s playing work even without this permission. They are also in the Shortcuts app for automations and the Action button.';

  @override
  String get carBookOrder => 'Book order in the car';

  @override
  String get carBookOrderReverse => 'Reverse book order';

  @override
  String get carBookOrderReverseSubtitle => 'Z to A, or oldest added first';

  @override
  String get carPodcastOrder => 'Podcast order in the car';

  @override
  String get carEpisodesOldestFirst => 'Oldest episodes first';

  @override
  String get carEpisodesOldestFirstSubtitle =>
      'For shows you listen to from the start';

  @override
  String get carGroupContinue => 'Group Continue by library';

  @override
  String get carGroupContinueSubtitle =>
      'A folder for each library, then your 10 most recent';

  @override
  String get androidAutoCatBooks => 'Books';

  @override
  String get androidAutoCatSeries => 'Series';

  @override
  String get androidAutoCatAuthors => 'Authors';

  @override
  String get androidAutoCatCollections => 'Collections';

  @override
  String get androidAutoCatPlaylists => 'Playlists';

  @override
  String get showTipsAgain => 'Show tips again';

  @override
  String get showTipsAgainSubtitle =>
      'Bring back feature tips you\'ve dismissed';

  @override
  String get tipsRestored => 'Tips restored';

  @override
  String get resetSpeedPresets => 'Reset speed presets';

  @override
  String get resetSpeedPresetsSubtitle =>
      'Restore the default playback speed chips';

  @override
  String get speedPresetsReset => 'Speed presets reset';

  @override
  String get editAuthor => 'Edit author';

  @override
  String get authorName => 'Name';

  @override
  String get authorImage => 'Author image';

  @override
  String get authorRemoveImage => 'Remove image';

  @override
  String get authorRemoveImageTitle => 'Remove author image?';

  @override
  String get authorRemoveImageConfirm =>
      'This deletes the image on the server.';

  @override
  String get authorImageRemoved => 'Image removed';

  @override
  String get authorImageFailed => 'Couldn\'t update author image';

  @override
  String get authorUpdated => 'Author updated';

  @override
  String get authorUpdateFailed => 'Couldn\'t update author';

  @override
  String get authorMatched => 'Author updated from match';

  @override
  String get authorNoMatchFound => 'No match found';

  @override
  String authorMergedInto(String name) {
    return 'Merged into $name';
  }

  @override
  String get authorQuickMatchHint =>
      'Pull name, ASIN, description and image from Audible for the chosen region.';

  @override
  String get region => 'Region';

  @override
  String get editTabDetails => 'Details';

  @override
  String get editTabCover => 'Cover';

  @override
  String get editTabMatch => 'Match';

  @override
  String get editTabEmbed => 'Embed';

  @override
  String get chapterEditorTitle => 'Edit Chapters';

  @override
  String get chapterNotConnected => 'Not connected to a server';

  @override
  String get chapterErrorFirstNotZero => 'First chapter must start at 0:00';

  @override
  String get chapterErrorStartAfterPrevious =>
      'Start must come after the previous chapter';

  @override
  String get chapterErrorStartBeforeEnd => 'Start must be before the book ends';

  @override
  String get chapterErrorTitleRequired => 'Title required';

  @override
  String get chapterEditStartTitle => 'Edit start time';

  @override
  String get chapterTimeHintSeconds => 'Seconds';

  @override
  String get chapterTimeHintFull => 'HH:MM:SS or seconds';

  @override
  String get chapterInvalidTime => 'Invalid time';

  @override
  String get chapterLocked => 'Chapter is locked';

  @override
  String get chapterAllLocked => 'All chapters are locked';

  @override
  String chapterTrackTitle(int number) {
    return 'Track $number';
  }

  @override
  String get chapterNoAudioForPosition => 'No audio for this position';

  @override
  String get chapterCouldNotPlayPreview => 'Could not play preview';

  @override
  String chapterStartSetTo(String time) {
    return 'Start set to $time';
  }

  @override
  String get chapterAddNumberedTitle => 'Add numbered chapters';

  @override
  String chapterNextPreview(String first, String second) {
    return 'Next: \"$first\", \"$second\", ...';
  }

  @override
  String get chapterHowMany => 'How many chapters';

  @override
  String get add => 'Add';

  @override
  String get chapterCountRange => 'Enter a count between 1 and 150';

  @override
  String get chapterTitlesUpdated => 'Chapter titles updated';

  @override
  String get chaptersApplied => 'Chapters applied';

  @override
  String get chapterDiscardTitle => 'Discard changes?';

  @override
  String get chapterDiscardMessage => 'Revert to the saved chapters.';

  @override
  String get chapterRemoveAllTitle => 'Remove all chapters?';

  @override
  String get chapterRemoveAllMessage =>
      'This removes every chapter from this book.';

  @override
  String get chapterAllRemoved => 'All chapters removed';

  @override
  String get chapterFixHighlighted => 'Fix the highlighted chapters first';

  @override
  String get chaptersUpdated => 'Chapters updated';

  @override
  String get chapterReadAlongOnly =>
      'This book\'s chapters come from its read along ebook and can\'t be edited';

  @override
  String get ok => 'OK';

  @override
  String get chapterSaveButton => 'Save chapters';

  @override
  String get chapterAddHint => 'Add chapter (e.g. \"Chapter 01\")';

  @override
  String get chapterAddTooltip => 'Add chapter(s)';

  @override
  String get chapterRemoveAll => 'Remove All';

  @override
  String get chapterShiftTimes => 'Shift Times';

  @override
  String get chapterFromTracks => 'From Tracks';

  @override
  String get chapterLookup => 'Lookup';

  @override
  String get chapterShowSeconds => 'Show seconds';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get chapterLoopCut => 'Loop the cut';

  @override
  String get chapterFindStart => 'Find the start';

  @override
  String get chapterFindStartListening => 'Listening around the marker';

  @override
  String get chapterFindStartNone => 'Nothing here sounds like a chapter start';

  @override
  String get chapterFindStartWider => 'Search wider';

  @override
  String get chapterFindStartCeiling =>
      'Searched half an hour around the marker. The start is further off than that, or there\'s no chapter announcement to hear.';

  @override
  String get chapterFindStartStrong => 'Sounds like this chapter';

  @override
  String get chapterFindStartMaybe => 'Chapter-like words';

  @override
  String chapterFindStartGap(String seconds) {
    return '${seconds}s gap';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return 'Searched $from to $to';
  }

  @override
  String get chapterFindStartNeedsModel =>
      'Turn on transcription in Settings and download a model first';

  @override
  String get chapterFindStartUseThis => 'Use this';

  @override
  String chapterFindStartTitle(String title) {
    return 'Title: $title';
  }

  @override
  String get chapterShiftBySeconds => 'Shift by (seconds)';

  @override
  String get chapterShiftHint =>
      'Shifts every unlocked chapter. Use a negative value to move them earlier.';

  @override
  String get chapterTitleHint => 'Chapter title';

  @override
  String get chapterStopPreview => 'Stop preview';

  @override
  String get chapterPreviewFromHere => 'Preview from here';

  @override
  String get chapterScrubHint => 'Drag or nudge to move the start';

  @override
  String chapterStartAt(String time) {
    return 'Start at $time';
  }

  @override
  String get chapterUnlock => 'Unlock';

  @override
  String get chapterLock => 'Lock';

  @override
  String get chapterInsertBelow => 'Insert below';

  @override
  String get chapterFindTitle => 'Find chapters';

  @override
  String get chapterFindSubtitle =>
      'Looks up chapters from Audible/Audnexus by ASIN.';

  @override
  String get chapterEnterAsin => 'Enter an ASIN';

  @override
  String get chapterLookupFailed => 'Lookup failed - check the ASIN';

  @override
  String get chapterNoChaptersFound => 'No chapters found for that ASIN';

  @override
  String get chapterRemoveBranding => 'Remove Audible branding (intro/outro)';

  @override
  String chapterFoundCount(int count) {
    return '$count chapters found';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible $audible  -  Book $book';
  }

  @override
  String get chapterAudibleLonger =>
      'The Audible version is longer than your file - later chapters may not line up.';

  @override
  String get chapterAudibleShorter =>
      'The Audible version is shorter than your file - chapters may not line up.';

  @override
  String get chapterTitlesOnly => 'Titles only';

  @override
  String get chapterApplyChapters => 'Apply chapters';

  @override
  String get coverSearchTitle => 'Search for a cover';

  @override
  String get coverSearchRefineHint =>
      'Refine the title/author to clean up results - this does not change the book.';

  @override
  String get coverNoneFound => 'No covers found';

  @override
  String get coverEnterTitleFirst => 'Enter a title first';

  @override
  String get coverUpdated => 'Cover updated';

  @override
  String get coverCouldNotUpdate => 'Could not update cover';

  @override
  String get coverApply => 'Apply cover';

  @override
  String get coverUnknownResolution => 'Unknown resolution';

  @override
  String get embedIntro =>
      'Embed metadata into audio files including cover image and chapters.';

  @override
  String get embedBackupOption => 'Back up audio files first';

  @override
  String get embedNoteInFolder =>
      'Metadata will be embedded in the audio tracks inside your audiobook folder.';

  @override
  String get embedNoteMultiTrack =>
      'Chapters are not embedded in multi-track audiobooks.';

  @override
  String get embedNoteNavigateAway =>
      'Once the task is started you can navigate away from this page.';

  @override
  String get embedStartButton => 'Start Metadata Embed';

  @override
  String embedProgress(String percent) {
    return 'Embedding $percent%';
  }

  @override
  String get embedProgressIndeterminate => 'Embedding...';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent% - keeps running if you leave this page';
  }

  @override
  String get taskStarting => 'Starting...';

  @override
  String get embedBackupNoteIntro =>
      'A backup of your original audio files will be stored on the server in ';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro =>
      '. Make sure to periodically purge the items cache.';

  @override
  String get embedDialogTitle => 'Embed metadata';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# audio files',
      one: '# audio file',
    );
    return 'Embed metadata into $_temp0? Your audio files will be rewritten$backup.';
  }

  @override
  String get embedConfirmBackupClause => ' (originals backed up first)';

  @override
  String get embedConfirmAction => 'Embed';

  @override
  String get embedCouldNotStart => 'Could not start embed';

  @override
  String get embedStarted => 'Embed started';

  @override
  String get embedComplete => 'Embed complete';

  @override
  String get embedFailed => 'Embed failed';

  @override
  String get encodeComplete => 'Encode complete';

  @override
  String get encodeFailedTask => 'Encode failed';

  @override
  String encodeProgress(String percent) {
    return 'Encoding $percent%';
  }

  @override
  String get encodeProgressIndeterminate => 'Encoding...';

  @override
  String get adminApiKeys => 'API Keys';

  @override
  String get adminApiKeysSubtitle => 'Programmatic access tokens';

  @override
  String get adminApiKeysNewTitle => 'New API Key';

  @override
  String get adminApiKeysName => 'Name';

  @override
  String get adminApiKeysNameHint => 'e.g. Home Assistant';

  @override
  String get adminApiKeysOwner => 'User';

  @override
  String get adminApiKeysExpiration => 'Expiration';

  @override
  String get adminApiKeysActive => 'Active';

  @override
  String get adminApiKeysActiveSub => 'Key works as soon as it\'s created';

  @override
  String get adminApiKeysInactive => 'Inactive';

  @override
  String get adminApiKeysExpired => 'Expired';

  @override
  String get adminApiKeysCreate => 'Create Key';

  @override
  String get adminApiKeysCreated => 'API key created';

  @override
  String get adminApiKeysTokenLabel => 'Your new API key';

  @override
  String get adminApiKeysCopyWarning =>
      'Copy this key now. For security it won\'t be shown again.';

  @override
  String get adminApiKeysCopy => 'Copy';

  @override
  String get adminApiKeysCopied => 'Copied to clipboard';

  @override
  String get adminApiKeysDone => 'Done';

  @override
  String get adminApiKeysDeleteTitle => 'Revoke API key?';

  @override
  String get adminApiKeysDeleted => 'API key revoked';

  @override
  String get adminApiKeysRevoke => 'Revoke';

  @override
  String get adminApiKeysSetActive => 'Set active';

  @override
  String get adminApiKeysSetInactive => 'Set inactive';

  @override
  String get adminApiKeysFailedCreate => 'Couldn\'t create API key';

  @override
  String get adminApiKeysFailedDelete => 'Couldn\'t revoke API key';

  @override
  String get adminApiKeysFailedUpdate => 'Couldn\'t update API key';

  @override
  String get adminApiKeysEmpty => 'No API keys yet';

  @override
  String get adminApiKeysEmptySub =>
      'Create one to let apps and scripts reach your server';

  @override
  String get adminApiKeysNeverUsed => 'Never used';

  @override
  String get adminApiKeysNeverExpires => 'No expiration';

  @override
  String get adminApiKeysNameRequired => 'Enter a name';

  @override
  String get adminApiKeysUserRequired => 'Pick a user';

  @override
  String get adminApiKeysExpNever => 'Never';

  @override
  String get adminApiKeysExp7d => '7 days';

  @override
  String get adminApiKeysExp30d => '30 days';

  @override
  String get adminApiKeysExp90d => '90 days';

  @override
  String get adminApiKeysExp1y => '1 year';

  @override
  String adminApiKeysLastUsed(String time) {
    return 'Last used $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return 'Revoke \"$name\"? Apps using this key will lose access immediately.';
  }

  @override
  String get endOfEpisode => 'End of Episode';

  @override
  String get sleepTimerSheetEpisodeSleepStart => 'Sleep at end of episode';

  @override
  String get bookmarkListen => 'Listen';

  @override
  String get bookmarkPause => 'Pause';

  @override
  String get bookmarkPreviewFailed => 'Couldn\'t play this spot.';

  @override
  String get clipExport => 'Export clip';

  @override
  String get clipJumpToStart => 'Jump to start';

  @override
  String get clipJumpToEnd => 'Jump to end';

  @override
  String get clipSetStart => 'Set start';

  @override
  String get clipSetEnd => 'Set end';

  @override
  String get clipInLabel => 'In';

  @override
  String get clipOutLabel => 'Out';

  @override
  String get clipSave => 'Save clip';

  @override
  String clipExportSaved(String filename) {
    return 'Saved $filename';
  }

  @override
  String get clipExportClamped =>
      'Clip saved, shortened to the end of this track';

  @override
  String get clipExportFailed => 'Couldn\'t export the clip.';

  @override
  String get clipDownloadToExport =>
      'Download this book first to export a clip on iPhone.';

  @override
  String get fsPickerTitle => 'Select folder';

  @override
  String get fsServerRoot => 'Server root';

  @override
  String get fsEmptyFolder => 'No subfolders here';

  @override
  String get fsUseThisFolder => 'Use this folder';

  @override
  String get adminLibrariesManage => 'Libraries';

  @override
  String get adminLibrariesManageSubtitle => 'Create, edit and reorder';

  @override
  String get adminUploadTitle => 'Upload media';

  @override
  String get adminUploadSubtitle => 'Add books and podcasts from files';

  @override
  String get adminUploadNoLibraries =>
      'Create a library before uploading media.';

  @override
  String get adminUploadDestination => 'Destination';

  @override
  String get adminUploadFolder => 'Library folder';

  @override
  String get adminUploadDetails => 'Item details';

  @override
  String get adminUploadOptional => 'Optional';

  @override
  String get adminUploadAutoMetadata => 'Auto-fetch metadata';

  @override
  String get adminUploadAutoMetadataSubtitle =>
      'Fill title, author and series from the best match';

  @override
  String get adminUploadMetadataProvider => 'Metadata provider';

  @override
  String get adminUploadMetadataSearching => 'Searching for metadata...';

  @override
  String get adminUploadMetadataNoResults =>
      'No metadata match found. You can still upload this item.';

  @override
  String get adminUploadMetadataFailed =>
      'Couldn\'t search for metadata. You can still upload this item.';

  @override
  String get adminUploadDestinationPreview => 'Server destination';

  @override
  String get adminUploadFiles => 'Files';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => 'Choose files';

  @override
  String get adminUploadAddFiles => 'Add files';

  @override
  String get adminUploadBookFilesHint =>
      'Choose audio or ebook files. You can also include covers and metadata files.';

  @override
  String get adminUploadPodcastFilesHint =>
      'Choose one or more audio files. You can also include covers and metadata files.';

  @override
  String get adminUploadUnsupportedFiles =>
      'Some selected files are not supported by Audiobookshelf.';

  @override
  String get adminUploadFilePickerFailed =>
      'Couldn\'t open the selected files.';

  @override
  String get adminUploadTitleRequired => 'Enter a title';

  @override
  String get adminUploadLibraryRequired => 'Choose a library';

  @override
  String get adminUploadFolderRequired => 'Choose a library folder';

  @override
  String get adminUploadFilesRequired => 'Choose at least one file';

  @override
  String get adminUploadPodcastFileRequired =>
      'Choose at least one audio file for this podcast.';

  @override
  String get adminUploadBookFileRequired =>
      'Choose at least one audio or ebook file for this book.';

  @override
  String get adminUploadPathCheckFailed =>
      'Couldn\'t check the destination folder. Nothing was uploaded.';

  @override
  String get adminUploadDestinationExists =>
      'That destination folder already exists on the server.';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return 'That destination is already used by \"$title\".';
  }

  @override
  String get adminUploadAddToExistingTitle => 'Folder already exists';

  @override
  String adminUploadAddToExisting(String title) {
    return 'That folder belongs to \"$title\". Add the files to it? The server picks them up on its next scan.';
  }

  @override
  String get adminUploadAddToExistingNoItem =>
      'That folder already exists on the server. Add the files to it?';

  @override
  String get adminUploadAddToBook => 'Add to an existing book';

  @override
  String get adminUploadAddToBookHint => 'Search this library';

  @override
  String get adminUploadNoBooksFound => 'No books found';

  @override
  String adminUploadAddingTo(String title) {
    return 'Adding files to \"$title\"';
  }

  @override
  String adminUploadAddedTo(String title) {
    return 'Added files to \"$title\"';
  }

  @override
  String get adminUploadTargetNoFolder =>
      'Couldn\'t find that book\'s folder on the server.';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return 'The server would put these files in \"$preview\", not in that book\'s folder \"$folder\". Nothing was uploaded.';
  }

  @override
  String get adminUploadUploading => 'Uploading...';

  @override
  String adminUploadProgress(int percent) {
    return 'Uploading $percent%';
  }

  @override
  String get adminUploadButton => 'Upload';

  @override
  String adminUploadComplete(String title) {
    return 'Uploaded \"$title\"';
  }

  @override
  String get adminUploadFailed => 'Upload failed';

  @override
  String adminUploadFailedReason(String error) {
    return 'Upload failed: $error';
  }

  @override
  String get adminUploadReselectFiles =>
      'Choose the files again before retrying.';

  @override
  String get adminServerSettings => 'Server settings';

  @override
  String get adminServerSettingsSubtitle => 'Scanner, storage and sorting';

  @override
  String get adminAuthentication => 'Authentication';

  @override
  String get adminAuthenticationSubtitle =>
      'Password and OpenID Connect sign-in';

  @override
  String get adminStats => 'Statistics';

  @override
  String get adminStatsSubtitle => 'Library and listening totals';

  @override
  String get adminAllSessions => 'All sessions';

  @override
  String get adminAllSessionsSubtitle =>
      'View and manage all listening sessions';

  @override
  String get adminSessionsAllUsers => 'All users';

  @override
  String get adminSessionsEmpty => 'No sessions';

  @override
  String get statsLibraryTotals => 'Library totals';

  @override
  String get statsTotalItems => 'Items';

  @override
  String get statsAudioFiles => 'Audio files';

  @override
  String get statsTotalSize => 'Total size';

  @override
  String get statsBooks => 'Books';

  @override
  String get statsPodcasts => 'Podcasts';

  @override
  String get statsBooksSize => 'Books size';

  @override
  String get statsYearReview => 'Year in Review';

  @override
  String get statsNoYearData => 'No data for this year';

  @override
  String get statsListeningTime => 'Listening time';

  @override
  String get statsSessions => 'Sessions';

  @override
  String get statsBooksAdded => 'Books added';

  @override
  String get statsAuthorsAdded => 'Authors added';

  @override
  String get statsTopAuthors => 'Top authors';

  @override
  String get statsTopNarrators => 'Top narrators';

  @override
  String get statsTopGenres => 'Top genres';

  @override
  String get srvScannerSection => 'Scanner';

  @override
  String get srvFindCovers => 'Find covers';

  @override
  String get srvCoverProvider => 'Cover provider';

  @override
  String get srvParseSubtitles => 'Parse subtitles from filename';

  @override
  String get srvPreferMatched => 'Prefer matched metadata';

  @override
  String get srvDisableWatcher => 'Disable folder watcher';

  @override
  String get srvStorageSection => 'Storage';

  @override
  String get srvStoreCover => 'Store cover with item';

  @override
  String get srvStoreMetadata => 'Store metadata with item';

  @override
  String get srvMetadataFormat => 'Metadata file format';

  @override
  String get srvFormatSection => 'Display and format';

  @override
  String get srvDateFormat => 'Date format';

  @override
  String get srvTimeFormat => 'Time format';

  @override
  String get srvLanguage => 'Server language';

  @override
  String get srvChromecast => 'Chromecast support';

  @override
  String get srvAllowIframe => 'Allow iframe embedding';

  @override
  String get srvSortingSection => 'Sorting';

  @override
  String get srvIgnorePrefixes => 'Ignore prefixes when sorting';

  @override
  String get srvSortingPrefixes => 'Sorting prefixes';

  @override
  String get srvAddPrefix => 'Add prefix';

  @override
  String get srvSave => 'Save settings';

  @override
  String get srvSavePrefixes => 'Save prefixes';

  @override
  String get srvSaved => 'Settings saved';

  @override
  String get srvSaveFailed => 'Couldn\'t save settings';

  @override
  String get srvPrefixesSaved => 'Sorting prefixes updated';

  @override
  String get authSetLoadFailed => 'Couldn\'t load authentication settings';

  @override
  String get authSetCustomMessage => 'Custom message on login';

  @override
  String get authSetMessage => 'Message';

  @override
  String get authSetPasswordAuth => 'Password authentication';

  @override
  String get authSetOpenId => 'OpenID Connect authentication';

  @override
  String get authSetGuide => 'Setup guide';

  @override
  String get authSetIssuerUrl => 'Issuer URL';

  @override
  String get authSetAutoPopulate => 'Auto-populate';

  @override
  String get authSetAuthorizeUrl => 'Authorize URL';

  @override
  String get authSetTokenUrl => 'Token URL';

  @override
  String get authSetUserinfoUrl => 'Userinfo URL';

  @override
  String get authSetJwksUrl => 'JWKS URL';

  @override
  String get authSetLogoutUrl => 'Logout URL';

  @override
  String get authSetClientId => 'Client ID';

  @override
  String get authSetClientSecret => 'Client secret';

  @override
  String get authSetSigningAlgorithm => 'Signing algorithm';

  @override
  String get authSetRedirectUris => 'Allowed mobile redirect URIs';

  @override
  String get authSetRedirectUrisInfo =>
      'Apps can only return to these addresses after sign-in. Absorb uses absorb://oauth. An asterisk (*) as the only entry allows any address.';

  @override
  String get authSetAddRedirectUri => 'Add URI';

  @override
  String get authSetAddAbsorbRedirect => 'Add absorb://oauth';

  @override
  String get authSetSubfolder => 'Subfolder for redirect URLs';

  @override
  String get authSetSubfolderNone => 'None';

  @override
  String get authSetWebRedirectInfo =>
      'Allow these URLs in your OAuth provider so sign-in can return to the web app:';

  @override
  String get authSetButtonText => 'Button text';

  @override
  String get authSetMatchExisting => 'Match existing users by';

  @override
  String get authSetMatchNone => 'Do not match';

  @override
  String get authSetMatchEmail => 'Email';

  @override
  String get authSetMatchUsername => 'Username';

  @override
  String get authSetMatchExistingInfo =>
      'Used to link existing users. Once linked, users are matched by their unique ID from the provider.';

  @override
  String get authSetAutoLaunch => 'Auto launch';

  @override
  String get authSetAutoLaunchInfo =>
      'Open the provider automatically from the web login page. /login?autoLaunch=0 skips it.';

  @override
  String get authSetAutoRegister => 'Auto register';

  @override
  String get authSetAutoRegisterInfo =>
      'Create new users automatically after they sign in';

  @override
  String get authSetClaimsInfo =>
      'Leave these empty to turn off group and permission assignment. New users then get the User role.';

  @override
  String get authSetGroupClaim => 'Group claim';

  @override
  String get authSetGroupClaimInfo =>
      'Claim that lists the user\'s groups, usually groups. Groups named admin, user or guest set the role, and the highest one wins. If no group matches, sign-in is refused.';

  @override
  String get authSetPermsClaim => 'Advanced permission claim';

  @override
  String get authSetPermsClaimInfo =>
      'Claim with permissions for non-admin users. If the claim is missing, sign-in is refused, and a missing option counts as off. Expected format:';

  @override
  String get authSetRestartNote =>
      'Restart the server after saving to apply OpenID Connect changes.';

  @override
  String get authSetNoChanges => 'No changes to save';

  @override
  String get authSetNeedOneMethod => 'Turn on at least one sign-in method';

  @override
  String authSetFieldRequired(String field) {
    return '$field is required';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return 'Invalid redirect URI: $uri';
  }

  @override
  String get authSetAsteriskAlone =>
      'An asterisk (*) must be the only redirect URI';

  @override
  String authSetInvalidClaim(String field) {
    return '$field is not a valid claim name';
  }

  @override
  String authSetIssuerFailed(String error) {
    return 'Couldn\'t read the issuer: $error';
  }

  @override
  String get libNoneYet => 'No libraries yet';

  @override
  String get libReorderFailed => 'Couldn\'t save the new order';

  @override
  String get libDeleteTitle => 'Delete library?';

  @override
  String get libDeleteBody =>
      'This permanently removes the library and all of its items from the server.';

  @override
  String get libDeleted => 'Library deleted';

  @override
  String get libDeleteFailed => 'Couldn\'t delete library';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count folders',
      one: '1 folder',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => 'New library';

  @override
  String get libEditTitle => 'Edit library';

  @override
  String get libName => 'Library name';

  @override
  String get libMediaType => 'Media type';

  @override
  String get libMediaBook => 'Books';

  @override
  String get libMediaPodcast => 'Podcasts';

  @override
  String get libProvider => 'Metadata provider';

  @override
  String get libIcon => 'Icon';

  @override
  String get libFolders => 'Folders';

  @override
  String get libAddFolder => 'Add folder';

  @override
  String get libNoFolders => 'Add at least one folder';

  @override
  String get libAdvanced => 'Advanced settings';

  @override
  String get libCoverShape => 'Cover shape';

  @override
  String get libCoverSquare => 'Square';

  @override
  String get libCoverStandard => 'Standard';

  @override
  String get libDisableWatcher => 'Disable folder watcher';

  @override
  String get libSkipAsin => 'Skip matching books that have an ASIN';

  @override
  String get libSkipIsbn => 'Skip matching books that have an ISBN';

  @override
  String get libHideSingleSeries => 'Hide single-book series';

  @override
  String get libAudiobooksOnly => 'Audiobooks only';

  @override
  String get libEpubScripted => 'Allow scripted ePub content';

  @override
  String get libLaterBooksOnly => 'Only show later books in Continue Series';

  @override
  String get libPodcastRegion => 'Podcast search region';

  @override
  String get libMarkPercent => 'Finished at % complete';

  @override
  String get libMarkTime => 'Finished with seconds left';

  @override
  String get libAutoScan => 'Auto-scan schedule (cron)';

  @override
  String get libCreate => 'Create library';

  @override
  String get libUpdate => 'Save changes';

  @override
  String get libNameRequired => 'Enter a library name';

  @override
  String get libCreated => 'Library created';

  @override
  String get libCreateFailed => 'Couldn\'t create library';

  @override
  String get libUpdated => 'Library updated';

  @override
  String get libUpdateFailed => 'Couldn\'t update library';

  @override
  String get libRemoveFoldersTitle => 'Remove folders?';

  @override
  String get libRemoveFoldersBody =>
      'Removing a folder deletes its items from the library. This can\'t be undone.';

  @override
  String get readEbook => 'Read';

  @override
  String get ebookDownload => 'Download';

  @override
  String get ebookDownloaded => 'Downloaded';

  @override
  String get ebookSavedOffline => 'Saved for offline reading';

  @override
  String get ebookRemovedOffline => 'Removed from offline';

  @override
  String get ebookOfflineFailed => 'Couldn\'t download the ebook';

  @override
  String get ebookSaveToDevice => 'Save to device';

  @override
  String get ebookSaveToDeviceTitle => 'Save to device?';

  @override
  String get ebookSaveToDeviceBody =>
      'This saves a copy of the ebook file somewhere on your device (you pick where). It won\'t make the book available offline in the reader - use Download for that.';

  @override
  String get ebookSaveNarratedBody =>
      'This EPUB has its narration built in, so the full file is large. Text only saves just the book\'s text and pictures, which is much smaller.';

  @override
  String get ebookSaveTextOnly => 'Text only';

  @override
  String get ebookSaveWithNarration => 'With narration';

  @override
  String get readerFormatUnsupported =>
      'This ebook format can\'t be opened in the reader yet';

  @override
  String get readerCouldNotOpen =>
      'This ebook couldn\'t be opened. The file may be damaged.';

  @override
  String get moreActions => 'More';

  @override
  String get readerChapters => 'Chapters';

  @override
  String get readerAudioChapters => 'Audio chapters';

  @override
  String get readerSettings => 'Reader Settings';

  @override
  String get readerFontSize => 'Font Size';

  @override
  String get readerLineSpacing => 'Line Spacing';

  @override
  String get readerTextAlignment => 'Alignment';

  @override
  String get readerAlignJustified => 'Justified';

  @override
  String get readerAlignLeft => 'Left';

  @override
  String get readerSideMargins => 'Side margins';

  @override
  String get readerTopBottom => 'Top & bottom';

  @override
  String get readerPageLayout => 'Page layout';

  @override
  String get readerPinTopBar => 'Keep the title and progress bar on screen';

  @override
  String get readerPinTopBarHint =>
      'Pins them above the page instead of showing them on tap. The page gets a little shorter so no text is covered.';

  @override
  String get readerTopBarProgress => 'Top bar progress';

  @override
  String get readerTopBarProgressBook => 'Book';

  @override
  String get readerTopBarProgressChapter => 'Chapter';

  @override
  String get readerTopBarProgressBoth => 'Both';

  @override
  String get readerSectionText => 'Text';

  @override
  String get readerSectionPage => 'Page';

  @override
  String get readerSectionTopBar => 'Top bar and screen';

  @override
  String get readerSectionControls => 'Controls';

  @override
  String get readerSectionStats => 'Stats';

  @override
  String get readerSectionReading => 'Reading';

  @override
  String get readerSectionScreen => 'Screen';

  @override
  String get readerParagraphSpacing => 'Paragraph spacing';

  @override
  String get readerParagraphSpacingBook => 'Book\'s own';

  @override
  String get readerTapZones => 'Tap zones';

  @override
  String get readerTapZonesHint =>
      'Drag the lines to resize the squares. Tap a square to change what it does, or start from a layout.';

  @override
  String get readerTapZonesCardTop => 'Move to the top';

  @override
  String get readerTapZonesCardBottom => 'Move to the bottom';

  @override
  String get readerTapZonesCardHide => 'Shrink the card';

  @override
  String get readerTapZonesCardShow => 'Show the card';

  @override
  String get readerTapPrev => 'Previous page';

  @override
  String get readerTapNext => 'Next page';

  @override
  String get readerTapMenu => 'Show controls';

  @override
  String get readerTapNothing => 'Nothing';

  @override
  String get readerTapKeepMenu => 'One square has to show the controls';

  @override
  String get readerHideControls => 'Hide controls after';

  @override
  String get readerHideControlsNever => 'Never';

  @override
  String get readerBarNotes => 'Notes and highlights';

  @override
  String readerHideControlsAfter(int seconds) {
    return '${seconds}s';
  }

  @override
  String get playerDownloadStreamingInstead =>
      'This download couldn\'t be played, so it\'s streaming from the server. Downloading it again may fix it.';

  @override
  String get readerPageTurn => 'Page turn';

  @override
  String get readerTurnInput => 'Turn pages with';

  @override
  String get readerTurnInputBoth => 'Taps and swipes';

  @override
  String get readerTurnInputTap => 'Taps';

  @override
  String get readerTurnInputSwipe => 'Swipes';

  @override
  String get readerPageTurnNone => 'None';

  @override
  String get readerPageTurnSlide => 'Slide';

  @override
  String get readerPageTurnCurl => 'Curl';

  @override
  String get readerPageTurnRipple => 'Ripple';

  @override
  String get readerScrollMode => 'Scroll mode';

  @override
  String get readerSentenceMode => 'Sentence mode';

  @override
  String get readerSentenceModeHint =>
      'One sentence at a time, tap or swipe to move on. Applies to every book.';

  @override
  String get readerSentencesAtATime => 'Sentences at a time';

  @override
  String get readerSentenceTransition => 'Transition';

  @override
  String get readerSentenceTransitionFade => 'Fade';

  @override
  String get readerSentenceTransitionBurst => 'Burst';

  @override
  String get readerSentenceSpeed => 'Speed';

  @override
  String get readerSentenceAutoAdvance => 'Auto advance';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '$wpm words per minute';
  }

  @override
  String get readerSentencePreparing => 'Preparing sentences';

  @override
  String get readerSentenceEnd => 'That\'s the end of the book';

  @override
  String get readerScrollModeHint =>
      'Scroll down through the book instead of turning pages. Applies to every book.';

  @override
  String get readerKeepAwake => 'Keep the screen on';

  @override
  String get readerKeepAwakeHint =>
      'Stops the screen timing out while you read at your own pace. Auto scroll and read along always keep it on.';

  @override
  String get readerLayoutAuto => 'Auto';

  @override
  String get readerLayoutSingle => 'Single';

  @override
  String get readerLayoutTwoPage => 'Two-page';

  @override
  String get readerTheme => 'Theme';

  @override
  String get readerFont => 'Font';

  @override
  String get readerVolumeNav => 'Volume keys turn pages';

  @override
  String get readerVolumeNavOff => 'Off';

  @override
  String get readerVolumeNavNormal => 'Normal';

  @override
  String get readerVolumeNavMirrored => 'Mirrored';

  @override
  String get readerAutoScroll => 'Auto scroll';

  @override
  String get readerAutoScrollSubtitle =>
      'The next page paints over this one from the top down - drag the middle of the screen to change speed, tap to stop';

  @override
  String get readerAutoScrollStarted => 'Auto scroll started';

  @override
  String get readerAutoScrollLook => 'Auto scroll look';

  @override
  String get readerAutoScrollLookHint =>
      'Rolling blind paints the next page over this one from the top down. Disappearing Ink writes the page in at your reading speed and fades it out behind.';

  @override
  String get readerAutoScrollLookBlind => 'Rolling blind';

  @override
  String get readerAutoScrollPaused => 'Paused - press and hold to stop';

  @override
  String get readerAutoScrollResumed => 'Auto scroll resumed';

  @override
  String get readerAutoScrollStopped => 'Auto scroll off';

  @override
  String get readerAutoScrollEndOfBook => 'End of book - auto scroll off';

  @override
  String get readerMoreControls => 'More controls';

  @override
  String get readerTuckPlayer => 'Tuck the player away';

  @override
  String get readerShowPlayer => 'Show the player';

  @override
  String get readerSwipeToSkip =>
      'Swipe the player right or left to skip. Swipe up for the rest of the controls.';

  @override
  String get readerAutoScrollSleep => 'Auto scroll sleep timer';

  @override
  String get readerAutoScrollSleepHint =>
      'Stops the scrolling after a while and lets the screen go dark.';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return '$minutes min left';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return 'Auto scroll stops in $minutes min';
  }

  @override
  String get readerAutoScrollSleepOff => 'Auto scroll sleep timer off';

  @override
  String get readerAutoScrollSleepEnded => 'Sleep timer - auto scroll off';

  @override
  String get readerDownloadStarted => 'Download started';

  @override
  String get detailChaptersJumpTitle => 'Jump to this chapter?';

  @override
  String detailChaptersJumpContent(String title) {
    return 'Playback moves to \"$title\".';
  }

  @override
  String get detailChaptersJump => 'Jump';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapters finished',
      one: '1 chapter finished',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other listeners',
      one: '1 other listener',
      zero: 'No other listeners',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => 'Up next';

  @override
  String get seriesJumpToUpNext => 'Jump to up next';

  @override
  String get seriesStatsFinished => 'Finished';

  @override
  String get seriesStatsListened => 'Listened';

  @override
  String get seriesStatsLeft => 'Left';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done of $total';
  }

  @override
  String get detailSessionsNone => 'No listening sessions yet';

  @override
  String detailSessionsAll(int count) {
    return 'All $count sessions';
  }

  @override
  String get readerVolumeNavWhilePlaying => 'Even while audio is playing';

  @override
  String get readerTranslateWith => 'Translate with';

  @override
  String get readerTranslateApp => 'App on this device';

  @override
  String get readerTranslateApple => 'Built into iOS';

  @override
  String get readerTranslateWeb => 'Opens in your browser';

  @override
  String get readerTranslateHint =>
      'Selected text is sent to the translator you pick.';

  @override
  String get readerMoreFonts => 'Download more fonts';

  @override
  String get readerFontRemove => 'Remove download';

  @override
  String get readerServerFonts => 'From your server';

  @override
  String readerFontNewerVersion(String name) {
    return 'A newer version is out: $name';
  }

  @override
  String get readerFontGetNewer => 'Get the newer version';

  @override
  String get readerFontTooLarge => 'Too large to use in the reader';

  @override
  String readerFontDownloadFailed(String font) {
    return 'Couldn\'t download $font';
  }

  @override
  String get readerAnnotations => 'Annotations';

  @override
  String readerHighlights(int count) {
    return 'Highlights ($count)';
  }

  @override
  String readerBookmarks(int count) {
    return 'Bookmarks ($count)';
  }

  @override
  String get readerNoHighlights => 'No highlights yet';

  @override
  String readerWords(int count) {
    return 'Words ($count)';
  }

  @override
  String get readerHistory => 'History';

  @override
  String get sessionReading => 'Reading';

  @override
  String get readerHistoryEmpty =>
      'Pages you leave are listed here, so you can always get back to them.';

  @override
  String get readerHistoryClosed => 'Closed the book';

  @override
  String get readerHistoryBeforeJump => 'Before a jump';

  @override
  String get readerHistoryBeforeSync => 'Before matching the audio';

  @override
  String get readerLogReading => 'Count reading time in stats';

  @override
  String get readerLogReadingHint =>
      'Logs your time in the reader as a session so it shows in your stats. On Audiobookshelf it counts as listening time.';

  @override
  String get readerNoBookmarks => 'No bookmarks yet';

  @override
  String get readerBookmarkDefault => 'Bookmark';

  @override
  String get readerNoteTitle => 'Note';

  @override
  String get readerNoteHint => 'Add a note...';

  @override
  String get backupAndSync => 'Backup and sync';

  @override
  String get backupAndSyncSubtitle =>
      'Save a backup file, or keep settings in step across devices';

  @override
  String get syncSettingsNeedServer => 'Need a server?';

  @override
  String get syncSettingsNeedServerSub =>
      'Any WebDAV server works. Nextcloud is a free self-hosted one.';

  @override
  String get syncSettingsConnection => 'Connection';

  @override
  String get syncSettingsConnectionNotSet => 'Not set up yet';

  @override
  String get syncSettingsBackupFile => 'Backup file';

  @override
  String get syncSettingsBackupFilePlain =>
      'Save everything to a file you keep.';

  @override
  String get syncSettingsBackupFileWithSync =>
      'Save everything to a file you keep. Include login info and restoring it on another phone turns sync on there too.';

  @override
  String get syncSettingsStatusOff => 'Not syncing';

  @override
  String get syncSettingsStatusProblem => 'Could not reach your server';

  @override
  String get syncSettings => 'Sync settings between devices';

  @override
  String get syncSettingsExtras => 'Also sync';

  @override
  String get syncSettingsIncludeLook => 'Theme and look';

  @override
  String get syncSettingsIncludeLookSub =>
      'Turn off to keep this device\'s own theme, colors and card background';

  @override
  String get syncSettingsIncludeRmab => 'ReadMeABook settings';

  @override
  String get syncSettingsIncludeRmabSub =>
      'Puts your ReadMeABook API token in the synced file';

  @override
  String get syncSettingsSubtitle =>
      'Keep your settings in step through your own WebDAV server';

  @override
  String get syncSettingsSubtitleCompanion =>
      'Keep your settings in step through this server\'s Absorb companion or your own WebDAV server';

  @override
  String get syncSettingsKeptOn => 'Keep them on';

  @override
  String get syncSettingsOnCompanion => 'Absorb companion';

  @override
  String get syncSettingsOnWebdav => 'WebDAV';

  @override
  String get syncSettingsCompanionDescription =>
      'Kept on your server, under your account. Nothing to set up.';

  @override
  String get syncSettingsNoCompanion =>
      'No Absorb companion answered on this server';

  @override
  String get syncSettingsCompanionAuthFailed =>
      'The server did not accept your sign-in';

  @override
  String get companionAdmin => 'Absorb companion';

  @override
  String get companionAdminSubtitle =>
      'Choose what the companion offers everyone on this server';

  @override
  String get companionAdminIntro =>
      'The companion runs beside your server and keeps things the server has no place for. Whatever is switched on here is there for every account.';

  @override
  String get companionGroupPersonal => 'Personal';

  @override
  String get companionGroupShared => 'Shared';

  @override
  String get companionGroupCompanion => 'Companion';

  @override
  String get companionFeatureSync => 'Settings sync';

  @override
  String get companionFeatureSyncSubtitle =>
      'Each person can keep their Absorb settings in step between their devices';

  @override
  String get companionFeatureLocked =>
      'Left out in the container\'s own settings';

  @override
  String get companionAdminLoadFailed =>
      'Could not read the companion\'s settings';

  @override
  String get companionAdminSaveFailed => 'Could not save that';

  @override
  String companionVersion(String version) {
    return 'Version $version';
  }

  @override
  String get companionLogs => 'Logs';

  @override
  String get companionLogsSubtitle => 'What the companion has been doing';

  @override
  String get companionLogsEmpty => 'Nothing logged yet';

  @override
  String get companionLogsFailed => 'Could not load the log';

  @override
  String get companionLogsTooOld => 'Update the companion to see its log here';

  @override
  String get companionLogsNotAdmin =>
      'Only an admin of the server can read this';

  @override
  String get companionLogsSignIn => 'The server did not accept this sign-in';

  @override
  String get companionLogsUnreachable => 'Could not reach the companion';

  @override
  String companionLogsAnswered(int status) {
    return 'The companion answered $status';
  }

  @override
  String get companionLogsSave => 'Save to file';

  @override
  String get companionFeatureSeries => 'Series scan';

  @override
  String get companionFeatureSeriesSubtitle =>
      'The companion checks every series for upcoming and missing books, so nobody\'s phone has to. Needs a server key';

  @override
  String get companionFeaturePodcasts => 'Podcasts';

  @override
  String get companionFeaturePodcastsSubtitle =>
      'A Podcasts library for BookOrbit. Episodes download to the companion\'s data folder';

  @override
  String get companionPodcastsWho => 'Who sees podcasts';

  @override
  String get companionPodcastsOnlyAdmins => 'Only admins';

  @override
  String get companionPodcastsPickHint =>
      'Admins always see podcasts. People show up here once they have opened Absorb on this server.';

  @override
  String get seriesScanSchedule => 'How often';

  @override
  String get seriesScanOff => 'Off';

  @override
  String get seriesScanDaily => 'Daily';

  @override
  String get seriesScanWeekly => 'Weekly';

  @override
  String get seriesScanMonthly => 'Monthly';

  @override
  String get seriesScanDayOfMonth => 'Day of the month';

  @override
  String get seriesScanShortMonths => 'Shorter months use their last day';

  @override
  String seriesScanStartsAt(String time) {
    return 'Scheduled scans start around $time';
  }

  @override
  String get seriesScanScheduleDeep => 'Deep scan on the schedule';

  @override
  String get seriesScanScheduleDeepDesc =>
      'Checks every series, even finished ones, and finds missing books. Takes longer.';

  @override
  String get seriesScanStore => 'Audible store';

  @override
  String get seriesScanNow => 'Scan now';

  @override
  String get seriesScanStop => 'Stop';

  @override
  String get seriesScanNeedsKey => 'Add a server key below first';

  @override
  String get seriesScanStarting => 'Starting the scan';

  @override
  String seriesScanChecking(String name, int done, int total) {
    return 'Checking $name ($done of $total)';
  }

  @override
  String seriesScanLast(String date, int upcoming, int recent, int missing) {
    return 'Last scan $date: $upcoming upcoming, $recent new, $missing missing';
  }

  @override
  String get seriesScanNever => 'No scan yet';

  @override
  String get seriesScanDidNotFinish => 'The last scan did not finish';

  @override
  String get companionKeyTitle => 'Server key';

  @override
  String get companionKeyIntro =>
      'With an API key, the companion can do work on the server by itself, with nobody\'s app open. It reads shared listening progress on Audiobookshelf and runs the series scan.';

  @override
  String get companionKeyCreate => 'Create a key';

  @override
  String get companionKeyPaste => 'Paste a key';

  @override
  String get companionKeyCreateConfirmTitle => 'Create a server key?';

  @override
  String get companionKeyCreateConfirmBody =>
      'This makes an API key named Absorb companion on the server, with your admin access, and hands it to the companion. The companion keeps it in its data folder and never shows it again.';

  @override
  String get companionKeyPasteHint => 'An API key with admin access';

  @override
  String companionKeyAddedBy(String name, String date) {
    return 'Added by $name on $date';
  }

  @override
  String companionKeyAddedOn(String date) {
    return 'Added on $date';
  }

  @override
  String get companionKeyWorking => 'The server accepts it';

  @override
  String get companionKeyNotWorking => 'The server no longer accepts this key';

  @override
  String get companionKeyUnchecked =>
      'Could not check it with the server just now';

  @override
  String get companionKeyRemove => 'Remove';

  @override
  String get companionKeyRemoveConfirmTitle => 'Remove the server key?';

  @override
  String get companionKeyRemoveConfirmBody =>
      'The companion forgets the key. The key stays on the server until you delete it there.';

  @override
  String get companionKeyRemoveConfirmBodyBoth =>
      'The companion forgets the key, and the key is deleted from the server.';

  @override
  String get companionKeyCreateFailed => 'The server did not make a key';

  @override
  String get companionKeyNotAKey => 'That is not an API key of this server';

  @override
  String get companionKeyRefused => 'The server did not accept that key';

  @override
  String get companionKeyNotAdmin => 'That key does not have admin access';

  @override
  String get companionKeyAddFailed => 'Could not hand the key to the companion';

  @override
  String get companionKeyReadOnly =>
      'That key can only read. Use an API key that can make changes';

  @override
  String get companionKeyUnconfirmed =>
      'Could not check what that key can do. Sign in with your password, not an API key, and try again';

  @override
  String get companionSignInKeyReadOnly =>
      'Your API key can only read, so the companion cannot save your changes. Sign in with a key that can make changes, or with your password';

  @override
  String get companionSignInKeyUnchecked =>
      'The companion could not check your API key. Try again later';

  @override
  String get companionKeyRemoveFailed => 'Could not remove the key';

  @override
  String get companionKeyStillOnServer =>
      'Removed here, but the key is still on the server. Delete it there.';

  @override
  String get companionFeatureRatings => 'Ratings';

  @override
  String get companionFeatureRatingsSubtitle =>
      'People can rate books and see what others on this server gave them';

  @override
  String get companionFeatureRatingNames => 'Show names on ratings';

  @override
  String get companionFeatureRatingNamesSubtitle =>
      'When off, people see the average and their own rating only';

  @override
  String get companionFeatureAnnouncements => 'Announcements';

  @override
  String get companionFeatureAnnouncementsSubtitle =>
      'Send a short note to everyone on this server, or only to the people you pick';

  @override
  String get ratingsTitle => 'Ratings';

  @override
  String get ratingsSubtitle => 'What people on this server rated';

  @override
  String get ratingsYours => 'Your rating';

  @override
  String get ratingsTapOrDrag => 'Tap or drag the stars';

  @override
  String get ratingsClear => 'Clear';

  @override
  String get ratingsEveryone => 'Everyone on this server';

  @override
  String get ratingsOnServer => 'on this server';

  @override
  String get ratingsWriteReview => 'Write a review';

  @override
  String get ratingsYourReview => 'Your review';

  @override
  String get ratingsReviewHint => 'What did you think?';

  @override
  String get ratingsRemoveReview => 'Remove review';

  @override
  String get ratingsRemoveReviewConfirm =>
      'Remove this review? The stars stay.';

  @override
  String get ratingsRemoveReviewFailed => 'Could not remove that';

  @override
  String get companionFeatureRecommendations => 'Recommendations';

  @override
  String get companionFeatureRecommendationsSubtitle =>
      'People can recommend a book to others on this server, and see who else uses Absorb here';

  @override
  String get companionFeatureNotes => 'Private notes';

  @override
  String get companionFeatureNotesSubtitle =>
      'Each person can keep their own note on a book';

  @override
  String get companionFeatureReading => 'Reading now';

  @override
  String get companionFeatureReadingSubtitle =>
      'People who choose to can share what they are reading and how far along they are';

  @override
  String get readingNowTitle => 'Reading now';

  @override
  String get readingNowSubtitle => 'What people on this server are reading';

  @override
  String get readingShareMine => 'Share what I\'m reading';

  @override
  String get readingShareMineSubtitle =>
      'People on this server see the books you are part way through and how far along you are. Turning this off removes them.';

  @override
  String get readingShareFailed => 'Could not change that';

  @override
  String get readingNobody => 'Nobody is sharing yet';

  @override
  String get readingLoadFailed => 'Couldn\'t load this';

  @override
  String get readingAlsoOnBook => 'Also on this book';

  @override
  String get readingPin => 'Pin to the top';

  @override
  String get readingUnpin => 'Unpin';

  @override
  String get readingListenFromHere => 'Listen from here';

  @override
  String readingListenConfirmTitle(String name) {
    return 'Listen from $name\'s spot?';
  }

  @override
  String readingListenConfirmBody(String spot) {
    return 'Starts at $spot. Your own place in this book moves there.';
  }

  @override
  String get readingListen => 'Listen';

  @override
  String get readingListenFailed => 'Couldn\'t start that book';

  @override
  String get recommendBook => 'Recommend';

  @override
  String get recommendTo => 'Recommend to';

  @override
  String get recommendNoteHint => 'Add a note (optional)';

  @override
  String get recommendSend => 'Send';

  @override
  String get recommendSent => 'Recommendation sent';

  @override
  String get recommendFailed => 'Could not send that';

  @override
  String get recommendNoPeople =>
      'Nobody else has opened Absorb on this server yet.';

  @override
  String get recommendationsTitle => 'Recommendations';

  @override
  String get recommendationsSubtitle => 'Books people here picked for you';

  @override
  String get recommendationsForYou => 'For you';

  @override
  String get recommendationsFromYou => 'From you';

  @override
  String get recommendationsPopupTitle => 'Recommended for you';

  @override
  String get seriesArrivalsPopupTitle => 'New in your series';

  @override
  String get seriesArrivalsTurnOff => 'Turn these off';

  @override
  String get seriesArrivalsOffToast =>
      'Turned off. You can turn it back on in Scan Series settings.';

  @override
  String get seriesArrivalsSetting => 'New books in my series';

  @override
  String get seriesArrivalsSettingDesc =>
      'Show a note when a book is added to a series I finished';

  @override
  String recommendationFrom(String name) {
    return 'From $name';
  }

  @override
  String recommendationTo(String names) {
    return 'To $names';
  }

  @override
  String get recommendationOpen => 'Open book';

  @override
  String get recommendationsNoneForYou => 'Nothing recommended to you yet';

  @override
  String get recommendationsNoneFromYou =>
      'You have not recommended anything yet';

  @override
  String get recommendationsLoadFailed => 'Couldn\'t load recommendations';

  @override
  String get recommendationRemoveFailed => 'Could not remove that';

  @override
  String get ratingsNone => 'No one has rated this yet';

  @override
  String get ratingsYou => 'You';

  @override
  String get ratingsSeeAll => 'All ratings';

  @override
  String get ratingsSaveFailed => 'Could not save your rating';

  @override
  String get ratingsLoadFailed => 'Could not load ratings';

  @override
  String get ratingsTabMine => 'Mine';

  @override
  String get ratingsTabEveryone => 'Everyone';

  @override
  String get ratingsSortRating => 'Highest rated';

  @override
  String get ratingsSortCount => 'Most rated';

  @override
  String get ratingsSortRecent => 'Most recent';

  @override
  String get ratingsEmptyMine => 'You have not rated anything yet';

  @override
  String get ratingsEmptyEveryone =>
      'Nothing has been rated on this server yet';

  @override
  String ratingsYouGave(String value) {
    return 'You gave it $value';
  }

  @override
  String get announcementsTitle => 'Announcements';

  @override
  String get announcementTitle => 'Announcement';

  @override
  String announcementFrom(String name) {
    return 'From $name';
  }

  @override
  String get announcementHint => 'Write a short note';

  @override
  String get announcementPost => 'Post';

  @override
  String get announcementPostFailed => 'Could not post that';

  @override
  String get announcementDeleteFailed => 'Could not delete that';

  @override
  String get announcementDeleteConfirm => 'Delete this announcement?';

  @override
  String get announcementNone => 'Nothing posted';

  @override
  String get announcementTo => 'To';

  @override
  String get announcementEveryone => 'Everyone';

  @override
  String announcementForNames(String names) {
    return 'For $names';
  }

  @override
  String announcementPeopleCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String get announcementPickTitle => 'Who is this for';

  @override
  String get announcementPickHint =>
      'People show up here once they have opened Absorb on this server.';

  @override
  String get announcementsSubtitle => 'Notes from this server\'s admins';

  @override
  String get announcementsLoadFailed => 'Couldn\'t load announcements';

  @override
  String get announcementNew => 'New';

  @override
  String get syncSettingsEnable => 'Sync settings';

  @override
  String get syncSettingsServerUrl => 'WebDAV folder URL';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => 'Username';

  @override
  String get syncSettingsPassword => 'Password';

  @override
  String get syncSettingsHeaders => 'Custom headers (optional)';

  @override
  String get syncSettingsHeadersHint =>
      'One per line, like CF-Access-Client-Id: abc123';

  @override
  String get syncSettingsTest => 'Test connection';

  @override
  String get syncSettingsHoldToUpload => 'Hold to upload now';

  @override
  String get syncSettingsUploadNow => 'Upload now';

  @override
  String get syncSettingsDownloadNow => 'Download now';

  @override
  String get syncSettingsOk => 'Connected';

  @override
  String get syncSettingsNoRemote => 'Connected - nothing synced yet';

  @override
  String get syncSettingsAuthFailed => 'Wrong username or password';

  @override
  String get syncSettingsNetworkError => 'Could not reach that address';

  @override
  String get syncSettingsNotConfigured =>
      'Fill in the address, username and password first';

  @override
  String get syncSettingsTooLarge => 'Your settings are too big to sync';

  @override
  String get syncSettingsUploaded => 'Settings uploaded';

  @override
  String get syncSettingsApplied => 'Settings updated from your other device';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settings updated from your other device',
      one: '1 setting updated from your other device',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => 'Already up to date';

  @override
  String syncSettingsLastSynced(String when) {
    return 'Last synced $when';
  }

  @override
  String get syncSettingsNever => 'Not synced yet';

  @override
  String navHoldPickTitle(String tab) {
    return 'Holding $tab will...';
  }

  @override
  String get navHoldPickBody =>
      'Choose what a long press on this tab does. You can change it later in Settings.';

  @override
  String get navHoldSettingTitle => 'Tab hold shortcuts';

  @override
  String get navHoldSettingSubtitle => 'What holding each tab does';

  @override
  String get navHoldAskNextTime => 'Ask next time';

  @override
  String get navHoldNothing => 'Nothing';

  @override
  String get navHoldPlayPause => 'Play / pause';

  @override
  String get navHoldOfflineMode => 'Offline mode';

  @override
  String get navHoldOfflineOn => 'Offline mode on';

  @override
  String get navHoldOfflineOff => 'Offline mode off';

  @override
  String get navHoldMenu => 'Always show menu';

  @override
  String get navHoldStop => 'Stop playback';

  @override
  String get navHoldRmabSearch => 'ReadMeABook search';

  @override
  String get navHoldRmabRequests => 'My book requests';

  @override
  String get navHoldRmabWeb => 'ReadMeABook site';

  @override
  String get navHoldAdd => 'Add';

  @override
  String get navHoldMoveLeft => 'Move left';

  @override
  String get navHoldMoveRight => 'Move right';

  @override
  String get navHoldRemoveFromMenu => 'Remove from menu';

  @override
  String get navHoldEditHint => 'Hold an item to move or remove it';

  @override
  String get navHoldResetMenu => 'Reset the hold menu items';

  @override
  String get navHoldMenuReset => 'Menu items reset';

  @override
  String get bookStatsAction => 'Listening stats';

  @override
  String get bookStatsYou => 'You';

  @override
  String get bookStatsEveryone => 'Everyone';

  @override
  String get bookStatsListened => 'Time listened';

  @override
  String get bookStatsSessions => 'Sessions';

  @override
  String get bookStatsFirst => 'First listened';

  @override
  String get bookStatsLast => 'Last listened';

  @override
  String get bookStatsListeners => 'People who started it';

  @override
  String get bookStatsFinishedCount => 'People who finished it';

  @override
  String get bookStatsTotalTime => 'Time listened by everyone';

  @override
  String get bookStatsNobody => 'Nobody has started this yet';

  @override
  String get bookStatsScanning =>
      'Scanning through sessions, this could take a while...';

  @override
  String bookStatsScanningCount(int done, int total) {
    return 'Scanning through sessions, $done of $total people...';
  }

  @override
  String bookStatsLastChecked(String when) {
    return 'Checked $when';
  }

  @override
  String get activityYourReading => 'Your reading';

  @override
  String get activityYourListening => 'Your listening';

  @override
  String activityLastRead(String when) {
    return 'Last read $when';
  }

  @override
  String activityLastListened(String when) {
    return 'Last listened $when';
  }

  @override
  String get activityNotStarted => 'Not started';

  @override
  String get activityNoReading => 'No reading sessions yet';

  @override
  String get activityTime => 'Time';

  @override
  String get activityAverage => 'Avg';

  @override
  String get activityProgress => 'Progress';

  @override
  String activityReached(String percent) {
    return '$percent reached';
  }

  @override
  String get readingLogTitle => 'Reading log';

  @override
  String get readingLogTotalTime => 'Total time';

  @override
  String get readingLogAverageSession => 'Average session';

  @override
  String get readingLogActiveDays => 'Active days';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active of $total';
  }

  @override
  String get readingLogPace => 'Pace';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent%/h';
  }

  @override
  String get readingLogLastRead => 'Last read';

  @override
  String get readingLogStarted => 'Started';

  @override
  String get readingLogFinished => 'Finished';

  @override
  String get readingLogNotSet => 'Not set';

  @override
  String readingLogLeftMinutes(int m) {
    return 'About ${m}m to finish';
  }

  @override
  String readingLogLeftHours(int h) {
    return 'About ${h}h to finish';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return 'About ${h}h ${m}m to finish';
  }

  @override
  String get readingLogLeftMax => 'Over 99h to finish';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return 'Up $percent% on the week before';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return 'Down $percent% on the week before';
  }

  @override
  String get readingLogNewThisWeek => 'New this week';

  @override
  String get readingLogSameAsLastWeek => 'Same as the week before';

  @override
  String get readingLogQuietTwoWeeks => 'Nothing in the last two weeks';

  @override
  String get readingLogWhereYouRead => 'Where you read it';

  @override
  String get readingLogSourceIos => 'iOS app';

  @override
  String get readingLogSourceAndroid => 'Android app';

  @override
  String get readingLogChartTitle => 'Progress over time';

  @override
  String get readingLogChartPosition => 'Position reached';

  @override
  String get readingLogChartMinutes => 'Minutes';

  @override
  String get readingLogRecords => 'Records';

  @override
  String get readingLogLongestSession => 'Longest session';

  @override
  String get readingLogBestDay => 'Best day';

  @override
  String get readingLogLongestStreak => 'Longest streak';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => 'Jumped back';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count times',
      one: '1 time',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => 'First opened';

  @override
  String get readingLogAttempts => 'Attempts';

  @override
  String readingLogAttempt(int index) {
    return 'Attempt $index';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return 'Attempt $index began';
  }

  @override
  String get readingLogOutcomeCompleted => 'Completed';

  @override
  String get readingLogOutcomeSkimmed => 'Skimmed';

  @override
  String get readingLogOutcomeAbandoned => 'Abandoned';

  @override
  String get readingLogOutcomeInProgress => 'In progress';

  @override
  String readingLogSpanRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String readingLogSpanSince(String from) {
    return 'Since $from';
  }

  @override
  String readingLogSpanEnded(String to) {
    return 'Ended $to';
  }

  @override
  String get readingLogSpanUnknown => 'No dates recorded';

  @override
  String readingLogSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sessions',
      one: '1 session',
    );
    return '$_temp0';
  }

  @override
  String readingLogShowing(int shown, int total) {
    return '$shown of $total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days without reading',
      one: '1 day without reading',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => 'No sessions recorded yet';

  @override
  String get readingLogEmptyHint =>
      'Sessions show up here as you read or listen, from any app or device that syncs with BookOrbit.';

  @override
  String get readingLogNoMatches => 'No sessions in this range';

  @override
  String get readingLogAllTime => 'All time';

  @override
  String get readingLogLast30 => 'Last 30 days';

  @override
  String get readingLogLast90 => 'Last 90 days';

  @override
  String get readingLogThisYear => 'This year';

  @override
  String get readingLogAllFormats => 'All formats';

  @override
  String get readingLogSortBy => 'Sort by';

  @override
  String get readingLogSortDay => 'Day';

  @override
  String get readingLogSortLength => 'Length';

  @override
  String get readingLogSortChange => 'Change';

  @override
  String get readingLogSortReached => 'Reached';

  @override
  String get readingLogNewestFirst => 'Newest first';

  @override
  String get readingLogOldestFirst => 'Oldest first';

  @override
  String get readingLogMostFirst => 'Most first';

  @override
  String get readingLogLeastFirst => 'Least first';

  @override
  String get readingLogDeleteTitle => 'Delete this session?';

  @override
  String get readingLogDeleteBody =>
      'It comes off the book\'s reading log and your stats on BookOrbit.';

  @override
  String get readingLogDeleteFailed => 'Couldn\'t delete the session';

  @override
  String get readingLogMergeAttempt => 'Merge with the attempt before';

  @override
  String readingLogMergeTitle(int later, int earlier) {
    return 'Merge attempt $later with attempt $earlier?';
  }

  @override
  String readingLogMergeBody(int later, int earlier) {
    return 'They become one attempt with the sessions of both. It starts when attempt $earlier did and ends the way attempt $later did. This can\'t be undone.';
  }

  @override
  String get readingLogMerge => 'Merge';

  @override
  String get readingLogMergeFailed =>
      'Couldn\'t merge the attempts. Check the list and try again.';

  @override
  String get readingLogLoadFailed => 'Couldn\'t load the reading log';

  @override
  String get navHoldServerScan => 'Server scan';

  @override
  String get navHoldScanAll => 'Scan all libraries';

  @override
  String navHoldScanLibrary(String name) {
    return 'Scan $name';
  }

  @override
  String get navHoldScanStarted => 'Scan started';

  @override
  String get navHoldScanFailed => 'Could not start the scan';

  @override
  String get navHoldAdminLogs => 'Server logs';

  @override
  String navHoldAdminPage(String page) {
    return 'Admin: $page';
  }

  @override
  String get navHoldNothingPlaying => 'Nothing to play yet';

  @override
  String get navHoldReadBook => 'Read current book';

  @override
  String get navHoldBookDetails => 'Current book details';

  @override
  String get syncSourceTitle => 'Which copy should sync keep?';

  @override
  String get syncSourceBody =>
      'This backup turned settings sync on. Use the server\'s last sync, or make this backup the source of truth? Choosing the backup replaces the copy on the server for all your synced devices.';

  @override
  String get syncSourceUseServer => 'Server\'s last sync';

  @override
  String get syncSourceUseBackup => 'This backup';

  @override
  String get syncSettingsWhatTravels =>
      'Your preferences, per-book speeds, home layout, Absorbing order, notes and ebook highlights travel. Logins, download folders, auto-download switches, reader looks and anything not yet sent to your server stay on this device.';

  @override
  String get syncSettingsDownloadWarnTitle =>
      'Replace this device\'s settings?';

  @override
  String get syncSettingsDownloadWarnBody =>
      'The synced copy will overwrite the settings on this device.';

  @override
  String get syncSettingsDownloadWarnConfirm => 'Replace';

  @override
  String get syncFirstTitle => 'Your server already has settings';

  @override
  String get syncFirstBody =>
      'Another device has synced settings for this account. Download them to this device, or replace them with the settings on this device? Replacing changes them on every synced device.';

  @override
  String get syncFirstDownload => 'Download';

  @override
  String get syncFirstUseDevice => 'Use this device';

  @override
  String get syncHistoryTitle => 'Earlier settings';

  @override
  String get syncHistoryBody =>
      'This device keeps its settings from before a sync changed them, so you can go back. Lists, notes and highlights are not included.';

  @override
  String get syncHistoryKeep => 'Copies to keep';

  @override
  String get syncHistoryEmpty => 'Nothing kept yet';

  @override
  String get syncHistoryBeforeSync => 'Before a sync';

  @override
  String get syncHistoryBeforeDownload => 'Before a download';

  @override
  String get syncHistoryBeforeGoBack => 'Before going back';

  @override
  String get syncHistoryGoBack => 'Go back';

  @override
  String get syncHistoryGoBackTitle => 'Go back to these settings?';

  @override
  String syncHistoryGoBackBody(String when) {
    return 'This device goes back to its settings from $when. Your other devices get them on their next sync.';
  }

  @override
  String get syncHistoryRestored => 'Settings restored';

  @override
  String get readerCopied => 'Copied to clipboard';

  @override
  String get dictionaryNotFound => 'No definition found for this word.';

  @override
  String get dictionaryError =>
      'Couldn\'t reach the dictionary. Check your connection.';

  @override
  String get dictionaryRetry => 'Retry';

  @override
  String get dictionarySearchWeb => 'Search the web';

  @override
  String get readerTooltipCopy => 'Copy';

  @override
  String get readerTooltipSearch => 'Search';

  @override
  String get readerTooltipDefine => 'Define';

  @override
  String get readerTooltipTranslate => 'Translate';

  @override
  String get readerSearchHint => 'Search this book…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count matches for \"$query\"',
      one: '$count match for \"$query\"',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty => 'Type a word or phrase and tap search.';

  @override
  String readerSearchNoResults(String query) {
    return 'No matches for \"$query\".';
  }

  @override
  String get transcriptionTitle => 'Transcription';

  @override
  String get transcriptionAdvancedSubtitle =>
      'For transcribing bookmarks and finding your spot between audiobook and ebook';

  @override
  String get transcriptionEnable => 'Enable transcription';

  @override
  String get transcriptionEnableSubtitle =>
      'Adds Transcribe to bookmarks, Find position in ebook to the player, and Find in audiobook to the reader';

  @override
  String get transcriptionDisclaimer =>
      'Runs entirely on your device, nothing is sent anywhere. It uses extra battery and processing while it works, and only downloaded books can be transcribed.';

  @override
  String get transcriptionNeedModelHint =>
      'Download a model below to start transcribing.';

  @override
  String get transcriptionModelSection => 'Models';

  @override
  String get transcriptionModelTiny => 'Tiny';

  @override
  String get transcriptionModelTinyDesc =>
      'Quickest, less accurate. About 31 MB.';

  @override
  String get transcriptionModelBase => 'Base';

  @override
  String get transcriptionModelBaseDesc => 'A good middle ground. About 57 MB.';

  @override
  String get transcriptionModelSmall => 'Small';

  @override
  String get transcriptionModelSmallDesc =>
      'Slower but most accurate - best on a high-end phone. About 182 MB.';

  @override
  String get transcriptionAutoHint =>
      'With more than one downloaded, each job picks between them. Books with an ebook get the quickest one, since the exact words come from the ebook anyway. Books without one get the most accurate - except read along, which stays below Small so it can keep up with the narration.';

  @override
  String get transcriptionDownload => 'Download';

  @override
  String get transcriptionDownloadFailed =>
      'Download failed. Check your connection and try again.';

  @override
  String get transcribe => 'Transcribe';

  @override
  String get transcribing => 'Transcribing...';

  @override
  String get transcriptionResultTitle => 'Transcript';

  @override
  String get transcriptionSaveToNote => 'Save to note';

  @override
  String get transcriptionSavedToNote => 'Saved to bookmark note';

  @override
  String get transcriptionDisabledHint =>
      'Turn on bookmark transcription in Settings, under Advanced.';

  @override
  String get transcriptionNoModelDownloaded =>
      'Download a transcription model in Settings first.';

  @override
  String get transcriptionNotDownloadedBook =>
      'Download this book or connect to your server to transcribe it.';

  @override
  String get transcriptionNoMetadataMsg =>
      'Can\'t locate this spot in the download. Try re-downloading the book.';

  @override
  String get transcriptionBusyMsg =>
      'Already transcribing something. Give it a moment.';

  @override
  String get transcriptionEmptyMsg => 'No speech was found at this spot.';

  @override
  String get transcriptionFailedMsg =>
      'Couldn\'t transcribe this spot. Please try again.';

  @override
  String get transcriptionPlaySnippet => 'Listen';

  @override
  String get transcriptionPauseSnippet => 'Pause';

  @override
  String get transcriptionIntroBody =>
      'This listens to the chosen amount of audio, starting just before the bookmark, and turns it into text on your device. Longer clips take longer, and transcription isn\'t 100% accurate. The text is saved into the bookmark\'s note when it\'s done, ready to fix up or share.';

  @override
  String get transcriptionUseEbookText =>
      'Use the ebook\'s exact text when it can be matched';

  @override
  String get lyricsMode => 'Live transcript';

  @override
  String get lyricsListeningAhead => 'Listening ahead...';

  @override
  String get lyricsFindingWords => 'Opening the book...';

  @override
  String get lyricsAudioUnreadable =>
      'Live transcript stopped. Couldn\'t load this book\'s audio.';

  @override
  String get lyricsNoWords => 'Couldn\'t load the words for this book';

  @override
  String get cardShowCover => 'Cover';

  @override
  String get lyricsDisplaySection => 'Live transcript';

  @override
  String get lyricsFontSize => 'Line size';

  @override
  String get readAlongSettingsSubtitle =>
      'What it needs, and how the words look';

  @override
  String get readAlongNeedsOne => 'Read along needs one of these';

  @override
  String get readAlongNeedsThis => 'Read along needs this';

  @override
  String get readAlongNeedsEpub => 'A read aloud EPUB';

  @override
  String get readAlongNeedsEpubHint =>
      'The narration and its timing are already in the book, so there is nothing to set up.';

  @override
  String get readAlongNeedsWhisper => 'Transcription';

  @override
  String get readAlongNeedsWhisperHint =>
      'For other audiobooks, Whisper listens along and writes out the words on this device.';

  @override
  String get readAlongWhisperReady => 'Ready';

  @override
  String get readAlongWhisperSetUp => 'Set up';

  @override
  String get readAlongOpens => 'Read along opens';

  @override
  String get readAlongOpensHint =>
      'The card shows the words in place of the cover while you listen. The reader opens the whole ebook.';

  @override
  String get readAlongOpensCard => 'On the card';

  @override
  String get readAlongOpensReader => 'In the reader';

  @override
  String get lyricsBatteryInfo =>
      'Transcribing while you listen uses extra battery and processing. On phones with slower processors, lines can take longer to appear.';

  @override
  String get lyricsClearCache => 'Clear transcript cache';

  @override
  String lyricsClearCacheHint(String size) {
    return '$size of saved transcript lines. Cleared books and episodes are transcribed again as you listen.';
  }

  @override
  String get lyricsClearCacheConfirm =>
      'Delete the saved transcripts for every book and episode? They rebuild automatically as you listen.';

  @override
  String get lyricsCacheCleared => 'Transcript cache cleared';

  @override
  String get lyricsIntroBody =>
      'This listens a little ahead of the narration and shows each line as it is spoken, transcribed on your phone - nothing leaves the device. After turning it on, hold off on pressing play for a few seconds while it gets ahead. The transcript appears once its head start is ready, and starting paused gives it the smoothest run. It uses extra battery and processing while it runs.';

  @override
  String lyricsBuildingLead(String percent) {
    return 'Getting ahead of the narration... $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return 'Can\'t transcribe as fast as you\'re listening at $speed';
  }

  @override
  String get lyricsTurnOn => 'Turn on';

  @override
  String get readAlong => 'Read along';

  @override
  String get readAlongNeedsPlaying => 'Play this book\'s audiobook first';

  @override
  String get narrationListen => 'Listen';

  @override
  String get narrationPlayFromHere => 'Play from here';

  @override
  String get narrationPreparing => 'Getting the narration ready';

  @override
  String get narrationNone => 'This ebook has no narration to play';

  @override
  String get narrationDownloadTitle => 'Download to listen';

  @override
  String get narrationDownloadBody =>
      'This book is an EPUB3 that reads itself aloud. Audiobookshelf can\'t stream its narration, so the audio needs to be downloaded before it plays.';

  @override
  String get narrationDownloadStarted =>
      'Downloading the narration. Tap Absorb when it finishes.';

  @override
  String get narrationTextBody =>
      'This book\'s EPUB has its own words for every moment of the audio, so the text is copied straight from the book. Pick how much to add to the bookmark\'s note.';

  @override
  String get narrationTextLoading => 'Getting the words from the book';

  @override
  String get downloadToAbsorb => 'Download to Absorb';

  @override
  String get narrationUpNextTitle => 'Download what\'s up next';

  @override
  String narrationUpNextBody(String title) {
    return '$title is next in your queue. It\'s an EPUB3 that reads itself aloud, so it needs to be downloaded before it can play.';
  }

  @override
  String narrationQueueStopped(String title) {
    return 'Stopped before $title. Download it to keep going.';
  }

  @override
  String get transcriptionNeedsDownload =>
      'This needs the audio on your phone. Download it now?';

  @override
  String get transcriptionDownloadStarted =>
      'Downloading. Turn this on again when it finishes';

  @override
  String get readAlongFollow => 'Read along follows';

  @override
  String get syncReadingListening => 'Keep reading and listening in sync';

  @override
  String get syncReadingListeningHint =>
      'For books with an audiobook and an ebook. When you stop listening, the ebook moves to where you stopped. When you leave the reader, the audiobook moves to your page. Only moves forward.';

  @override
  String get syncEbookMoved => 'Ebook moved to where you stopped listening';

  @override
  String get syncAudioMoved => 'Audiobook moved to where you stopped reading';

  @override
  String get syncAudioOffer => 'Tap to jump to where you stopped reading';

  @override
  String get syncFindingAudio => 'Finding your page in the audiobook';

  @override
  String get syncFindingEbook => 'Finding your spot in the ebook';

  @override
  String get syncFailed => 'Couldn\'t sync your place';

  @override
  String get syncAlreadyTogether => 'Already in sync';

  @override
  String get syncPosition => 'Sync position';

  @override
  String get readAlongFollowHint =>
      'Most read aloud EPUBs only have timing for whole sentences. With transcription, word timing is worked out and can drift slightly.';

  @override
  String get readAlongFollowWord => 'Word';

  @override
  String get readAlongFollowSentence => 'Sentence';

  @override
  String get readAlongStyle => 'Highlight style';

  @override
  String get readAlongStyleHint =>
      'Classic colors the words as they are read. Disappearing Ink writes them onto the page as they are read and fades them out behind. Only used in the reader.';

  @override
  String get readAlongStyleClassic => 'Classic';

  @override
  String get readAlongStyleInk => 'Disappearing Ink';

  @override
  String get readAlongAsReading => 'Count read along as reading time';

  @override
  String get readAlongAsReadingHint =>
      'When this is off, it counts as listening time in your stats.';

  @override
  String get readAlongColor => 'Read along color';

  @override
  String get readAlongLost => 'Can\'t find the narration on the page';

  @override
  String get readAlongBackToNarration => 'Back to narration';

  @override
  String get findInEbook => 'Find in ebook';

  @override
  String get findInEbookSearching => 'Finding this spot in the ebook...';

  @override
  String get findInEbookNotFound => 'Couldn\'t find this spot in the ebook.';

  @override
  String get findInEbookNeedsEpub => 'Find in ebook needs an EPUB ebook.';

  @override
  String get findInEbookNoEbook => 'This book doesn\'t have an ebook.';

  @override
  String get findInAudiobook => 'Find in audiobook';

  @override
  String get findInAudiobookSearching =>
      'Finding this spot in the audiobook...';

  @override
  String get findInAudiobookStillSearching =>
      'Still searching the audio for this spot...';

  @override
  String get findInAudiobookSearchingLong =>
      'Long chapter, still searching. This can take a minute or two...';

  @override
  String get findInAudiobookNotFound =>
      'Couldn\'t find this spot in the audiobook.';

  @override
  String get transcriptionWhisperInfo =>
      'Transcription is powered by Whisper, an open speech recognition model that listens to the narration and writes out the words - all on this device.';

  @override
  String get transcriptionWhisperLearnMore => 'Learn more about Whisper';

  @override
  String get findInAudiobookIntroBody =>
      'This listens to the audiobook near where you\'re reading and matches it to this passage, all on your device. It can take up to a minute. If the spot can\'t be matched confidently, nothing moves.';

  @override
  String get findInAudiobookAfterLabel => 'When the spot is found';

  @override
  String get findInAudiobookStay => 'Keep reading';

  @override
  String get findInAudiobookGoPlayer => 'Open the player';

  @override
  String get findInAudiobookPlaying => 'Playing this passage in the audiobook';

  @override
  String get catchUpAudioAhead =>
      'The audiobook is further along. Tap to go there.';

  @override
  String get catchUpPageAhead =>
      'This page is ahead of the audiobook. Tap to move the audiobook here.';

  @override
  String get readerShortcutButton => 'Shortcut button';

  @override
  String get keepScreenOn => 'Keep screen on';

  @override
  String get keepScreenOnActive => 'Screen stays on';

  @override
  String get keepScreenOnUntilClosed =>
      'Screen stays on until you close the app';

  @override
  String get keepScreenOnOff => 'Screen can turn off again';

  @override
  String get keepScreenOnOffUntilRestart =>
      'Off until the app restarts. The Settings switch stays on';

  @override
  String get keepScreenOnPlayer => 'Keep the screen on in the player';

  @override
  String get keepScreenOnPlayerSubtitle =>
      'The screen stays on while the player is open';

  @override
  String get keepScreenOnCarMode => 'Keep the screen on in car mode';

  @override
  String get keepScreenOnCarModeSubtitle =>
      'The screen stays on while car mode is open';

  @override
  String get loginServerType => 'Server type';

  @override
  String get authBookOrbitDefaultPassword =>
      'This account still has its default password. Change it in BookOrbit, then sign in again.';

  @override
  String get authBookOrbitPasswordOff =>
      'Password sign-in is turned off on this server. Sign in with a magic link or single sign-on.';

  @override
  String get authBookOrbitMagicLinkBrowserOnly =>
      'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';

  @override
  String get authServerIsBookOrbit =>
      'This is a BookOrbit server. Choose BookOrbit above the server address.';

  @override
  String get authServerIsAudiobookshelf =>
      'This is an Audiobookshelf server. Choose Audiobookshelf above the server address.';

  @override
  String get castNotAvailableBookOrbit =>
      'Casting is not available with BookOrbit servers';

  @override
  String get loginMagicLink => 'Magic link';

  @override
  String get loginMagicLinkDescription =>
      'Sign in with a BookOrbit magic link, or paste a password link to set your password.';

  @override
  String get collectionPublicTitle => 'Public';

  @override
  String get collectionPublicSubtitle =>
      'Everyone on this server can see this collection';

  @override
  String loginSignInWithProvider(String provider) {
    return 'Sign in with $provider';
  }

  @override
  String get loginSignInWithSso => 'Sign in with SSO';

  @override
  String get loginChooseSsoProvider => 'Choose how to sign in';

  @override
  String get loginRedirectUriBookOrbit =>
      'Redirect URI: bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => 'Reading status';

  @override
  String get readStatusHint =>
      'Listening to or reading the book can change this again.';

  @override
  String get readStatusUnread => 'Unread';

  @override
  String get readStatusWantToRead => 'Want to read';

  @override
  String get readStatusReading => 'Reading';

  @override
  String get readStatusOnHold => 'On hold';

  @override
  String get readStatusRereading => 'Rereading';

  @override
  String get readStatusRead => 'Read';

  @override
  String get readStatusSkimmed => 'Skimmed';

  @override
  String get readStatusAbandoned => 'Abandoned';

  @override
  String get personalNoteTitle => 'Your note';

  @override
  String get personalNoteAdd => 'Add a private note';

  @override
  String get personalNoteHint => 'Only you can see this note.';

  @override
  String get moreLikeThis => 'More like this';

  @override
  String get coverSlotAudiobook => 'Audiobook cover';

  @override
  String get coverSlotBook => 'Book cover';

  @override
  String get cardButtonShape => 'Button shape';

  @override
  String get cardButtonShapeSubtitle =>
      'Wide pills in a grid, round buttons with their names under them, or one bar of icons';

  @override
  String get cardButtonShapePills => 'Pills';

  @override
  String get cardButtonShapeRound => 'Round';

  @override
  String get cardButtonShapeBar => 'Bar';

  @override
  String get cardButtonFill => 'Button background';

  @override
  String get cardButtonFillSubtitle =>
      'How the buttons on the player card are filled';

  @override
  String get cardButtonFillClear => 'Clear';

  @override
  String get cardButtonFillSubtle => 'Subtle';

  @override
  String get cardButtonFillSolid => 'Solid';

  @override
  String get signedOutTapToSignIn => 'Signed out. Tap to sign in again.';

  @override
  String get authSignedOutKeepListening =>
      'You\'ve been signed out. Downloads still play. Tap the red cloud to sign in again.';

  @override
  String signedOutSyncNote(String username, String server) {
    return 'What you listen to while signed out is kept on this phone and syncs when you sign back in as $username on $server. Any way of signing in to that account works.';
  }

  @override
  String get comicReadingDirection => 'Reading direction';

  @override
  String comicPageNumber(int page) {
    return 'Page $page';
  }

  @override
  String get comicBookmarkRemoveFailed =>
      'Couldn\'t remove the bookmark from the server. Try again when you\'re online.';

  @override
  String get comicLeftToRight => 'Left to right';

  @override
  String get comicRightToLeft => 'Right to left (manga)';

  @override
  String get readerDirection => 'Direction';

  @override
  String get comicNeedsConnection =>
      'This comic opens page by page from your server, so it needs a connection.';

  @override
  String get comicNoPages => 'No pages found in this comic.';

  @override
  String get boAdminTitle => 'Server admin';

  @override
  String get boAdminSubtitle => 'Users and libraries on this BookOrbit server';

  @override
  String get boAdminUsers => 'Users';

  @override
  String get boAdminLibraries => 'Libraries';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count people',
      one: '1 person',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count libraries',
      one: '1 library',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => 'Saved';

  @override
  String get boAdminFailed => 'That didn\'t work. Try again.';

  @override
  String get boAdminOffline => 'Couldn\'t reach the server.';

  @override
  String get boUsersSearch => 'Search users';

  @override
  String get boUsersNone => 'No users here';

  @override
  String get boUsersFilterAll => 'All';

  @override
  String get boUsersFilterAdmins => 'Admins';

  @override
  String get boUsersFilterActive => 'Active';

  @override
  String get boUsersFilterInactive => 'Inactive';

  @override
  String get boUsersFilterAttention => 'Needs attention';

  @override
  String get boUserBadgeAdmin => 'Admin';

  @override
  String get boUserBadgeInactive => 'Inactive';

  @override
  String get boUserBadgeLocked => 'Locked';

  @override
  String get boUserBadgeNoPassword => 'No password yet';

  @override
  String boUserLastActive(String date) {
    return 'Last active $date';
  }

  @override
  String get boUserNeverSignedIn => 'Never signed in';

  @override
  String get boUserNew => 'New user';

  @override
  String get boUserCreate => 'Create';

  @override
  String get boUserUsername => 'Username';

  @override
  String get boUserUsernameHint =>
      'At least 3 characters. It cannot be changed later.';

  @override
  String get boUserName => 'Name';

  @override
  String get boUserEmail => 'Email';

  @override
  String get boUserEmailInvalid => 'Enter a valid email address';

  @override
  String get boUserActive => 'Active';

  @override
  String get boUserActiveSubtitle => 'Inactive users can\'t sign in';

  @override
  String get boUserAdmin => 'Administrator';

  @override
  String get boUserAdminSubtitle => 'Full access to everything on the server';

  @override
  String get boUserAdminHasAll =>
      'Administrators have every permission and see every library.';

  @override
  String get boUserPermissions => 'Permissions';

  @override
  String get boUserPresetNone => 'None';

  @override
  String get boUserPresetStandard => 'Standard';

  @override
  String get boUserPresetEverything => 'Everything';

  @override
  String get boUserLibraries => 'Libraries';

  @override
  String get boUserLibrariesHint => 'The libraries this person can see.';

  @override
  String get boUserRestrictions => 'Restrictions';

  @override
  String get boUserLimitBooks => 'Limit which books they see';

  @override
  String get boUserLimitBooksSubtitle => 'Show or hide books by tag or genre';

  @override
  String get boUserLimitOff => 'They can see every book in their libraries.';

  @override
  String get boUserLimitAdmin =>
      'Administrators see every book, so book limits don\'t apply to them.';

  @override
  String get boUserLimitAfterCreate =>
      'Book limits can be set once the user is created.';

  @override
  String get boUserLimitLoadFailed =>
      'Couldn\'t load this user\'s book limits.';

  @override
  String get boUserLimitOnlyTags => 'Only show books with these tags';

  @override
  String get boUserLimitHideTags => 'Hide books with these tags';

  @override
  String get boUserLimitOnlyGenres => 'Only show books with these genres';

  @override
  String get boUserLimitHideGenres => 'Hide books with these genres';

  @override
  String get boUserLimitHowTo =>
      'Type in a box to search this server\'s tags or genres, then tap one to add it. Add as many as you need.';

  @override
  String get boPickerNoMatch => 'Nothing on the server matches that.';

  @override
  String get boPickerAllAdded => 'Every match is already added.';

  @override
  String get boPickerSearchFailed =>
      'Couldn\'t search. Check the connection and try again.';

  @override
  String get boUserLimitSearchTags => 'Search tags';

  @override
  String get boUserLimitSearchGenres => 'Search genres';

  @override
  String get boUserLimitSeeRequested => 'Let them see books they asked for';

  @override
  String get boUserLimitSeeRequestedSubtitle =>
      'A book added from their own request shows up even if these limits would hide it.';

  @override
  String boUserLimitsPartlySaved(String reason) {
    return 'Your other changes saved, but the book limits didn\'t. $reason';
  }

  @override
  String get boUserDemo => 'Demo account';

  @override
  String get boUserDemoSubtitle =>
      'Keeps this account to BookOrbit\'s limited demo mode';

  @override
  String get boUserBadgeLimited => 'Limited books';

  @override
  String get boUserBadgeDemo => 'Demo';

  @override
  String get boUserPasswordLink => 'Send password link';

  @override
  String get boUserPasswordLinkSubtitle => 'A link to set a new password';

  @override
  String get boUserExternal =>
      'Signs in through single sign-on, so the password is managed there.';

  @override
  String get boUserUnlock => 'Unlock account';

  @override
  String get boUserUnlocked => 'Account unlocked';

  @override
  String get boUserDelete => 'Delete user';

  @override
  String boUserDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get boUserDeleteBody =>
      'Their account and everything they have on this server are removed. This cannot be undone.';

  @override
  String get boUserDeleted => 'User deleted';

  @override
  String get boUserLinkTitle => 'Password link';

  @override
  String boUserLinkBody(String name) {
    return 'Share this link with $name. It lets them set a password and works for 15 minutes.';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return 'Share this link with $name. It lets them set a password and works until $time.';
  }

  @override
  String get boPasswordRules =>
      'At least 8 characters, with an uppercase letter, a lowercase letter and a number.';

  @override
  String get boSetPasswordTitle => 'Set your password';

  @override
  String get boSetPasswordSubmit => 'Set password and sign in';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return 'Choose a password for $username on $server.';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return 'Choose a password for your account on $server.';
  }

  @override
  String get boSetPasswordStartingBody =>
      'This account still has the password it was created with. Choose a new one to finish signing in.';

  @override
  String get boSetPasswordTrust =>
      'Only continue if you trust who sent this link.';

  @override
  String get boPasswordLinkExpired =>
      'This link has expired or was already used. Ask your server admin for a new one.';

  @override
  String boPasswordSetSignInFailed(String error) {
    return 'Your password is set, but signing in failed: $error';
  }

  @override
  String get boChangePasswordSubtitle => 'Update your BookOrbit password';

  @override
  String get boPasswordChangeEffect =>
      'Changing your password signs out your other BookOrbit sessions. This device stays signed in.';

  @override
  String get boPasswordChanged =>
      'Password changed. Other signed-in devices were signed out.';

  @override
  String boPasswordShareDescription(String username) {
    return 'Send this link or have $username scan the QR code to choose a password and sign in to Absorb. It works for 15 minutes.';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return 'Send this link or have $username scan the QR code to choose a password and sign in to Absorb. It works until $time.';
  }

  @override
  String boPasswordShareWarning(String username) {
    return 'Anyone with this link can choose the password for $username until it is used or expires.';
  }

  @override
  String get setupLinkCopyWebLink => 'Copy web link';

  @override
  String get boUserLinkCopy => 'Copy link';

  @override
  String get boUserLinkCopied => 'Link copied';

  @override
  String get boUserLinkShare => 'Share';

  @override
  String get boUserNoLink =>
      'The user was added, but the server sent no password link. Send one from their page.';

  @override
  String get boPermGroupLibrary => 'Library and books';

  @override
  String get boPermGroupRequests => 'Book requests';

  @override
  String get boPermGroupDevices => 'Devices';

  @override
  String get boPermGroupIntegrations => 'Reading integrations';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => 'Email and notifications';

  @override
  String get boPermGroupAdmin => 'Administration';

  @override
  String get boPermLibraryDownload => 'Download books';

  @override
  String get boPermLibraryUpload => 'Upload books';

  @override
  String get boPermLibraryEditMetadata => 'Edit metadata';

  @override
  String get boPermLibraryDeleteBooks => 'Delete books';

  @override
  String get boPermBookRequestAccess => 'Request books';

  @override
  String get boPermBookRequestAutoApprove => 'Requests approved automatically';

  @override
  String get boPermBookRequestSelfFulfill =>
      'Download requested books directly';

  @override
  String get boPermManageBookRequests => 'Manage book requests';

  @override
  String get boPermKoboSync => 'Kobo sync';

  @override
  String get boPermKoreaderSync => 'KOReader sync';

  @override
  String get boPermOpdsAccess => 'OPDS access';

  @override
  String get boPermHardcoverSync => 'Hardcover sync';

  @override
  String get boPermReadwiseSync => 'Readwise sync';

  @override
  String get boPermStorygraphSync => 'StoryGraph sync';

  @override
  String get boPermBookDockAccess => 'Use the Book Dock';

  @override
  String get boPermManageBookDock => 'Manage the Book Dock';

  @override
  String get boPermEmailSend => 'Send books by email';

  @override
  String get boPermNotificationAccess => 'Notifications';

  @override
  String get boPermManageEmail => 'Manage email';

  @override
  String get boPermManageLibraries => 'Manage libraries';

  @override
  String get boPermManageMetadataConfig => 'Metadata settings';

  @override
  String get boPermManageIcons => 'Manage icons';

  @override
  String get boPermManageUsers => 'Manage users';

  @override
  String get boPermViewUserActivity => 'View user activity';

  @override
  String get boPermViewAuditLog => 'View the audit log';

  @override
  String get boPermManageAppSettings => 'App settings';

  @override
  String get boLibsNone => 'No libraries yet';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => 'Scan now';

  @override
  String get boLibScanStarted => 'Scan started';

  @override
  String get boLibScanning => 'Scanning';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return 'Scanned $date: $added added, $updated updated, $missing missing';
  }

  @override
  String get boLibScanFailed => 'The last scan failed';

  @override
  String get boLibNeverScanned => 'Not scanned yet';

  @override
  String get boLibNew => 'New library';

  @override
  String get boLibName => 'Name';

  @override
  String get boLibNeedName => 'Give the library a name';

  @override
  String get boLibIcon => 'Icon';

  @override
  String get boLibFolders => 'Folders';

  @override
  String get boLibFoldersHint =>
      'Folders on the server where this library\'s books live.';

  @override
  String get boLibNeedFolder => 'Add at least one folder';

  @override
  String get boLibAddFolder => 'Add folder';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count files',
      one: '1 file',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return 'Already in $library';
  }

  @override
  String get boLibFolderUnreadable => 'The server can\'t read this folder';

  @override
  String get boLibFolderRescan => 'Changing the folders rescans the library.';

  @override
  String get boLibOrganization => 'Books are stored as';

  @override
  String get boLibPerFolder => 'One book per folder';

  @override
  String get boLibPerFile => 'One book per file';

  @override
  String get boLibOrganizationFixed =>
      'This cannot be changed after the library is created.';

  @override
  String get boLibWatch => 'Watch for changes';

  @override
  String get boLibWatchSubtitle =>
      'Pick up new and changed files as they appear';

  @override
  String get boLibSchedule => 'Scheduled scan';

  @override
  String get boLibScheduleOff => 'Off';

  @override
  String get boLibScheduleDaily => 'Daily';

  @override
  String get boLibScheduleWeekly => 'Weekly';

  @override
  String boLibScheduleCustom(String cron) {
    return 'Custom ($cron)';
  }

  @override
  String get boLibScheduleHint => 'Runs at 3 AM server time.';

  @override
  String get boLibCovers => 'Cover shape';

  @override
  String get boLibCoverBook => 'Book (2:3)';

  @override
  String get boLibCoverSquare => 'Square (1:1)';

  @override
  String get boLibAccess => 'Who can see it';

  @override
  String get boLibAccessHint =>
      'Administrators see every library. Others need access here.';

  @override
  String get boLibAccessNone => 'Only administrators so far';

  @override
  String get boLibAccessAdd => 'Add person';

  @override
  String get boLibAccessEveryoneHas => 'Everyone already has access';

  @override
  String get boLibLevelViewer => 'Viewer';

  @override
  String get boLibLevelEditor => 'Editor';

  @override
  String get boLibLevelOwner => 'Owner';

  @override
  String get boLibAccessRemove => 'Remove access';

  @override
  String get boLibDelete => 'Delete library';

  @override
  String boLibDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get boLibDeleteBody =>
      'The library is removed from BookOrbit, with its books\' progress and highlights. The files on the server stay where they are.';

  @override
  String get boLibDeleted => 'Library deleted';

  @override
  String get boFolderPickTitle => 'Choose a folder';

  @override
  String get boFolderUseThis => 'Use this folder';

  @override
  String get boFolderEmpty => 'No folders inside';

  @override
  String get statsTotalTime => 'TOTAL TIME';

  @override
  String get statsTotalReadingTime => 'TOTAL READING TIME';

  @override
  String statsDaysOfTime(String days) {
    return 'That\'s $days days';
  }

  @override
  String statsHoursOfTime(String hours) {
    return 'That\'s $hours hours';
  }

  @override
  String get statsMediaAll => 'All';

  @override
  String get statsMediaListening => 'Listening';

  @override
  String get statsMediaReading => 'Reading';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbit counts your days in $server, but this phone is set to $phone. Time late in the day can land on the wrong day.';
  }

  @override
  String statsZoneUse(String zone) {
    return 'Use $zone';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'BookOrbit now uses $zone. Older days can take a few minutes to catch up.';
  }

  @override
  String get statsZoneFailed => 'Couldn\'t change the time zone on BookOrbit';

  @override
  String get statsTimeOfDay => 'Time of day';

  @override
  String statsBusiestAround(String time) {
    return 'Busiest around $time';
  }

  @override
  String get statsFinishedByMonth => 'Books finished by month';

  @override
  String statsFinishedLast12(int count) {
    return '$count in the last 12 months';
  }

  @override
  String get statsWhereTitle => 'Where you listen and read';

  @override
  String get statsLast12Months => 'Last 12 months';

  @override
  String get statsHabits => 'Habits';

  @override
  String get statsTypicalSession => 'Typical session';

  @override
  String get statsProgressPerSession => 'Progress per session';

  @override
  String get statsTimeToFinish => 'Time to finish';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => 'Books started';

  @override
  String get statsBooksInProgress => 'In progress';

  @override
  String get statsAverageProgress => 'Average progress';

  @override
  String get statsTopBooks => 'Top books';

  @override
  String get statsYearRead => 'Read';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      one: '1 unread',
      zero: 'Nothing new',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => 'Mark all read';

  @override
  String get boNotificationsClearAll => 'Clear all';

  @override
  String get boNotificationsClearTitle => 'Clear all notifications?';

  @override
  String get boNotificationsClearBody =>
      'This removes every notification from your BookOrbit account.';

  @override
  String get boNotificationsEmpty => 'No notifications yet';

  @override
  String get boNotificationsLoadFailed => 'Couldn\'t load notifications';

  @override
  String get boNotificationsUpdateFailed =>
      'Couldn\'t update notifications on BookOrbit';

  @override
  String boNotificationsOccurrences(int count) {
    return 'Happened $count times';
  }

  @override
  String get boNotificationsSettings => 'Notification settings';

  @override
  String get boNotificationsSettingsIntro =>
      'Choose which notifications BookOrbit keeps for you.';

  @override
  String get boNotificationsProblemsHint =>
      'Problems only notifies you when something fails or needs attention.';

  @override
  String get boNotificationLevelOff => 'Off';

  @override
  String get boNotificationLevelProblems => 'Problems';

  @override
  String get boNotificationLevelAll => 'All';

  @override
  String get boNotificationsSaved => 'Notification settings saved';

  @override
  String get boNotificationsSaveFailed =>
      'Couldn\'t save notification settings';

  @override
  String get boNotificationGroupLibrary => 'Library';

  @override
  String get boNotificationGroupFiles => 'Files';

  @override
  String get boNotificationGroupIntegrations => 'Integrations';

  @override
  String get boNotificationGroupPersonal => 'Personal';

  @override
  String get boNotifyScanning => 'Library scanning';

  @override
  String get boNotifyScanningDesc =>
      'When a library scan finishes, fails, or finds missing books.';

  @override
  String get boNotifyMetadata => 'Metadata fetching';

  @override
  String get boNotifyMetadataDesc =>
      'When metadata lookups for your books finish or fail.';

  @override
  String get boNotifyAuthorEnrichment => 'Author details';

  @override
  String get boNotifyAuthorEnrichmentDesc =>
      'When author biographies and photos finish downloading.';

  @override
  String get boNotifyFileWriteBack => 'Saving to files';

  @override
  String get boNotifyFileWriteBackDesc =>
      'When edited details are saved into the book files on disk.';

  @override
  String get boNotifyFileRename => 'File renaming';

  @override
  String get boNotifyFileRenameDesc =>
      'When a book file is renamed to match your naming pattern.';

  @override
  String get boNotifyBulkRename => 'Bulk renaming';

  @override
  String get boNotifyBulkRenameDesc =>
      'When renaming many books, or moving books between libraries, finishes or fails.';

  @override
  String get boNotifyMigration => 'Imports';

  @override
  String get boNotifyMigrationDesc =>
      'When an import from another library app finishes or fails.';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc =>
      'When Book Dock finishes adding books or runs into problems.';

  @override
  String get boNotifyBookRequests => 'Book requests';

  @override
  String get boNotifyBookRequestsDesc =>
      'When a book request is submitted or decided, or the book becomes available.';

  @override
  String get boNotifyEmail => 'Email delivery';

  @override
  String get boNotifyEmailDesc =>
      'When sending a book by email works or fails.';

  @override
  String get boNotifyAchievements => 'Achievements';

  @override
  String get boNotifyAchievementsDesc => 'When you unlock a new achievement.';

  @override
  String get achievementsTitle => 'Achievements';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return '$earned of $total earned';
  }

  @override
  String get achievementsFilterAll => 'All';

  @override
  String get achievementsFilterEarned => 'Earned';

  @override
  String get achievementsFilterInProgress => 'In progress';

  @override
  String get achievementsFilterLocked => 'Locked';

  @override
  String get achievementsCategoryReading => 'Reading';

  @override
  String get achievementsCategoryLibrary => 'Library';

  @override
  String get achievementsCategoryExploration => 'Exploration';

  @override
  String get achievementsCategoryDedication => 'Dedication';

  @override
  String get achievementsCategoryDevices => 'Devices';

  @override
  String get achievementsRarityCommon => 'Common';

  @override
  String get achievementsRarityRare => 'Rare';

  @override
  String get achievementsRarityEpic => 'Epic';

  @override
  String get achievementsRarityLegendary => 'Legendary';

  @override
  String get achievementsLoadFailed => 'Couldn\'t load achievements';

  @override
  String get achievementsNoneMatch => 'No achievements match this filter';

  @override
  String get achievementsSecretName => 'Secret achievement';

  @override
  String get achievementsSecretHint => 'Keep reading to reveal this one.';

  @override
  String achievementsEarnedOn(String date) {
    return 'Earned $date';
  }

  @override
  String achievementsWhileReading(String title) {
    return 'While reading $title';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return 'Tier $earned of $total';
  }

  @override
  String get achievementsTiers => 'Tiers';

  @override
  String get achievementsAllTiers => 'Every tier earned';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return '$current / $threshold books';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return '$current / $threshold pages';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return '$current / $threshold hours';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return '$current / $threshold highlights and notes';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return '$current / $threshold ratings';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return '$current / $threshold genres';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return '$current / $threshold languages';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return '$current / $threshold days';
  }

  @override
  String get achievementsHowToGetIt => 'How to get it';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You read $count hours in the last $days days.',
      one: 'You read 1 hour in the last $days days.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $count days at this pace.',
      one: 'About 1 day at this pace.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $count weeks at this pace.',
      one: 'About 1 week at this pace.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'About $count months at this pace.',
      one: 'About 1 month at this pace.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books from the ${decade}s are waiting on your shelves.',
      one: '1 book from the ${decade}s is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books from the ${century}s are waiting on your shelves.',
      one: '1 book from the ${century}s is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return '$title is $percent read and was started on $date.';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return '$title was started on $date.';
  }

  @override
  String get achievementsHintUntitledBook => 'A book in progress';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books in progress are past $percent.',
      one: '1 book in progress is past $percent.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books you finished have no rating yet.',
      one: '1 book you finished has no rating yet.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books under $pages pages are waiting on your shelves.',
      one: '1 book under $pages pages is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count are already in progress.',
      one: '1 is already in progress.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count books of $pages pages or more are waiting on your shelves.',
      one: '1 book of $pages pages or more is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books published before $year are waiting on your shelves.',
      one: '1 book published before $year is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author: $finished finished, $count more on your shelves.';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books in $language are waiting on your shelves.',
      one: '1 book in $language is waiting on your shelves.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'You have read in $count months of $year so far.',
      one: 'You have read in 1 month of $year so far.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$months are left.',
      one: '$months is left.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return 'No book on your shelves has $pages pages or more yet.';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return 'Nothing on your shelves was published before $year.';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your shelves span only $count decades so far.',
      one: 'Your shelves span only 1 decade so far.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your shelves span only $count centuries so far.',
      one: 'Your shelves span only 1 century so far.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return 'You did not read in $month, so $year is out of reach. The count starts again in January.';
  }

  @override
  String get achievementsSwitch => 'Achievements';

  @override
  String get achievementsSwitchSubtitle =>
      'Track achievements on BookOrbit. Turning this off hides them here and on the web.';

  @override
  String get achievementsTurnedOn => 'Achievements turned on';

  @override
  String get achievementsTurnedOff => 'Achievements turned off';

  @override
  String get achievementsSwitchFailed =>
      'Couldn\'t change achievements on BookOrbit';

  @override
  String get boLibraryVisibilityTitle => 'Library visibility';

  @override
  String get boLibraryVisibilityIntro =>
      'Hide a library from any of these places. It stays in the library list, search and its own page. This is saved on your account, so the web app follows it too.';

  @override
  String get boLibraryVisibilityShelves => 'Shelves';

  @override
  String get boLibraryVisibilityShelvesDesc =>
      'Continue Reading, Continue Listening, Up Next in Series and Discover Something New.';

  @override
  String get boLibraryVisibilitySeries => 'Series';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      'The Series page. A series split across libraries keeps the books from libraries still shown.';

  @override
  String get boLibraryVisibilityStats => 'Stats';

  @override
  String get boLibraryVisibilityStatsDesc =>
      'Stats, reading history and Year in Review. Reading is still recorded, so showing the library again brings its numbers back.';

  @override
  String get boLibraryVisibilitySaveFailed =>
      'Couldn\'t save library visibility';

  @override
  String get readAlongPaused => 'Paused';

  @override
  String get readAlongPausedHint =>
      'It keeps its place and starts again once resumed.';

  @override
  String get readAlongPause => 'Pause';

  @override
  String get readAlongResume => 'Resume';

  @override
  String boQuickMatchStillRunning(int count) {
    return 'Still matching on the server ($count)';
  }

  @override
  String get boQuickMatchBusy =>
      'The server already has too many matches waiting. Try again once some finish.';

  @override
  String get boNotifyStoryGuides => 'Story guides';

  @override
  String get boNotifyStoryGuidesDesc =>
      'When a story guide you started building is ready or fails.';

  @override
  String get boNotifyBulkActions => 'Bulk actions';

  @override
  String get boNotifyBulkActionsDesc =>
      'When a bulk action you started finishes after you left it, stops, or is cut short by a restart.';

  @override
  String get boNotifyReadAlong => 'Read alongs';

  @override
  String get boNotifyReadAlongDesc =>
      'When a read along you started is ready, needs a look, or fails.';

  @override
  String get readAlongCreate => 'Create read along';

  @override
  String get readAlongLoadFailed =>
      'Couldn\'t check whether a read along can be made for this book.';

  @override
  String get readAlongCheckAgain => 'Check again';

  @override
  String get readAlongWhyWorkerOffline =>
      'BookOrbit\'s read along worker is offline right now.';

  @override
  String get readAlongWhyWorkerOutdated =>
      'BookOrbit\'s read along worker needs an update to work with this server.';

  @override
  String get readAlongWhyFilesMissing =>
      'Restore this book\'s missing files to make a read along.';

  @override
  String get readAlongWhyNoEpub =>
      'Add a plain EPUB to this book to make a read along.';

  @override
  String get readAlongWhyNoEpubHasOne =>
      'This book already has a read along and no plain EPUB to make another from.';

  @override
  String get readAlongWhyTooManyTracks =>
      'This audiobook has more files than a read along can be made from.';

  @override
  String get readAlongWhyEpubNotAllowed =>
      'This library doesn\'t take EPUB files, so a read along can\'t be added.';

  @override
  String get readAlongWhyNotMounted =>
      'BookOrbit\'s read along worker can\'t reach this library\'s folder.';

  @override
  String get readAlongWhyReadOnly =>
      'This library is read only, so BookOrbit can\'t add a read along to it.';

  @override
  String get readAlongWhyRunning =>
      'A read along is already being made for this book.';

  @override
  String get readAlongWhyUnknown =>
      'A read along can\'t be made for this book right now.';

  @override
  String get readAlongSheetTitle => 'Create a read along';

  @override
  String get readAlongSheetIntro =>
      'BookOrbit matches the narration to the ebook text and adds an EPUB that highlights along with the audio.';

  @override
  String get readAlongEbook => 'Ebook';

  @override
  String get readAlongEbookHint =>
      'Pick the plain EPUB that matches the narration.';

  @override
  String get readAlongAudio => 'Audiobook';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tracks',
      one: '1 track',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'This book already has $count read alongs',
      one: 'This book already has a read along',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return 'Replace $name';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Keep all of them',
      one: 'Keep both',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint =>
      'The new read along is added as another file.';

  @override
  String get readAlongReplaceHint =>
      'The old file is only replaced once the new one passes its checks, and reading spots carry over.';

  @override
  String get readAlongReplaceNotAllowed =>
      'Replacing a read along needs permission to delete books, so the new one is added as another file.';

  @override
  String get readAlongMadeByBookOrbit => 'Made by BookOrbit';

  @override
  String get readAlongImported => 'Imported';

  @override
  String get readAlongLanguage => 'Narration language';

  @override
  String get readAlongPickLanguage => 'Choose a language';

  @override
  String readAlongLanguageUnsupported(String language) {
    return 'The speech model doesn\'t know this book\'s language ($language).';
  }

  @override
  String get readAlongLanguageFromBook => 'From this book\'s details.';

  @override
  String get readAlongLanguageIsDefault => 'Your default language.';

  @override
  String get readAlongLanguageSaved => 'Saved as your default language.';

  @override
  String get readAlongSetDefault => 'Set as default';

  @override
  String get readAlongDefaultFailed => 'Couldn\'t save your default language.';

  @override
  String get readAlongHighlighting => 'Highlighting';

  @override
  String get readAlongSentence => 'Sentence';

  @override
  String get readAlongSentenceHint =>
      'Highlights one sentence at a time. Recommended.';

  @override
  String get readAlongWord => 'Word';

  @override
  String get readAlongWordHint =>
      'Highlights each word. Takes longer and makes a bigger file. Still experimental.';

  @override
  String readAlongEstimatedSize(String size) {
    return 'Estimated size: $size';
  }

  @override
  String get readAlongBackgroundNote =>
      'Runs on the server, so you can close this. Long audiobooks can take hours, and the first run for a language downloads its speech model.';

  @override
  String readAlongLowDisk(String needed, String free) {
    return 'Low disk space: this needs about $needed of working space on the worker, which has $free free.';
  }

  @override
  String get readAlongStart => 'Start';

  @override
  String get readAlongStartFailed =>
      'The read along couldn\'t be started. Try again.';

  @override
  String get readAlongStartInvalid =>
      'Some of the picked files are no longer on this book. Check them and try again.';

  @override
  String get readAlongStartOffline =>
      'BookOrbit\'s read along worker is offline. Try again later.';

  @override
  String get readAlongNotAllowed => 'You don\'t have permission to do that.';

  @override
  String get readAlongGone => 'This read along job is gone.';

  @override
  String get readAlongMovedOn =>
      'This job had already moved on. It now shows where it is.';

  @override
  String get readAlongActionFailed => 'That didn\'t go through. Try again.';

  @override
  String readAlongStartedBy(String name) {
    return 'Started by $name';
  }

  @override
  String get readAlongStartedByOther => 'Started by another user';

  @override
  String get readAlongWaiting => 'Waiting to start';

  @override
  String get readAlongNextInLine => 'Next in line';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jobs ahead',
      one: '1 job ahead',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => 'Stopping';

  @override
  String get readAlongStoppingHint =>
      'Finishing the current step, then it stops. Nothing will be added to this book.';

  @override
  String get readAlongStagePreparingAudio => 'Preparing the audio';

  @override
  String get readAlongStageDownloadingModel => 'Downloading the speech model';

  @override
  String get readAlongStageListening => 'Listening to the narration';

  @override
  String get readAlongStageMarkingUp => 'Marking up the ebook text';

  @override
  String get readAlongStageAligning => 'Matching the text to the narration';

  @override
  String get readAlongStageChecking => 'Checking the result';

  @override
  String get readAlongStagePublishing => 'Adding the read along to this book';

  @override
  String get readAlongStageWorking => 'Working';

  @override
  String readAlongFileOf(int current, int total) {
    return 'File $current of $total';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return 'Track $current of $total';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return 'Chapter $current of $total';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get readAlongFirstRun => 'First run for this language';

  @override
  String get readAlongJustStarted => 'Just started';

  @override
  String readAlongRunningFor(String duration) {
    return 'Running for $duration';
  }

  @override
  String get readAlongStepAudio => 'Audio';

  @override
  String get readAlongStepSpeech => 'Speech';

  @override
  String get readAlongStepText => 'Text';

  @override
  String get readAlongStepAlign => 'Align';

  @override
  String get readAlongStepCheck => 'Check';

  @override
  String get readAlongStepAdd => 'Add';

  @override
  String get readAlongReviewTitle => 'Ready for review';

  @override
  String readAlongReviewMatched(String percent) {
    return '$percent of the text matched the narration. Check it before adding it to the book.';
  }

  @override
  String get readAlongReviewPlain => 'Check it before adding it to the book.';

  @override
  String get readAlongReviewWeb =>
      'To leave chapters out and match again, open this book in BookOrbit on the web.';

  @override
  String readAlongReviewExpires(String date) {
    return 'Thrown away on its own on $date unless you review it.';
  }

  @override
  String get readAlongAddAnyway => 'Add it anyway';

  @override
  String get readAlongDiscard => 'Discard';

  @override
  String get readAlongDiscardPrompt => 'Discard this read along?';

  @override
  String get readAlongKeepIt => 'Keep it';

  @override
  String get readAlongReady => 'Read along ready';

  @override
  String get readAlongReadyWarnings => 'Read along ready, with warnings';

  @override
  String get readAlongAdded => 'Added to this book as a new EPUB.';

  @override
  String get readAlongReplaced =>
      'Replaced the old read along. Reading spots carry over.';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return '$matched of $total sentences matched the narration';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return '$percent of the audio used';
  }

  @override
  String readAlongOutside(String chapters) {
    return 'Not in the narration, so left without audio: $chapters.';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count more chapters',
      one: '1 more chapter',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned =>
      'One or more audio tracks couldn\'t be matched.';

  @override
  String get readAlongWarnUnmatched =>
      'A noticeable amount of the ebook text wasn\'t matched to the narration.';

  @override
  String get readAlongWarnInterpolated =>
      'Some text timing was estimated between confident matches.';

  @override
  String get readAlongWarnDropped =>
      'Some ebook text was left out of the highlighting.';

  @override
  String get readAlongFailed => 'Read along failed';

  @override
  String get readAlongCancelled => 'Read along cancelled';

  @override
  String get readAlongDiscarded => 'Read along thrown away';

  @override
  String get readAlongNothingAdded => 'Nothing was added to this book.';

  @override
  String get readAlongExpired =>
      'It wasn\'t reviewed within 14 days, so nothing was added to this book.';

  @override
  String readAlongRetryUntil(String date) {
    return 'Retry picks up from the last finished step until $date.';
  }

  @override
  String get readAlongStartOver => 'Start over';

  @override
  String get readAlongCancel => 'Cancel read along';

  @override
  String get readAlongCancelPrompt => 'Cancel this read along?';

  @override
  String get readAlongKeepRunning => 'Keep running';

  @override
  String get readAlongErrorWorkerOffline =>
      'BookOrbit couldn\'t reach its read along worker.';

  @override
  String get readAlongErrorWorkerCrashed =>
      'The read along worker stopped unexpectedly.';

  @override
  String get readAlongErrorSourceMissing => 'A picked file is no longer there.';

  @override
  String get readAlongErrorSourceChanged =>
      'A picked file changed after the job started.';

  @override
  String get readAlongErrorInvalidSource =>
      'The EPUB or audiobook couldn\'t be read.';

  @override
  String get readAlongErrorLanguage =>
      'The speech model doesn\'t know the picked language.';

  @override
  String get readAlongErrorStorage =>
      'There isn\'t enough free disk space on the worker to finish.';

  @override
  String get readAlongErrorAudio => 'The audiobook couldn\'t be prepared.';

  @override
  String get readAlongErrorModel => 'The speech model couldn\'t be downloaded.';

  @override
  String get readAlongErrorListening =>
      'Speech recognition failed while listening to the narration.';

  @override
  String get readAlongErrorMarkup =>
      'The ebook text couldn\'t be prepared for matching.';

  @override
  String get readAlongErrorAlignment =>
      'The text couldn\'t be matched to the narration.';

  @override
  String get readAlongErrorOutput => 'The new EPUB failed its checks.';

  @override
  String get readAlongErrorPublish =>
      'The new EPUB couldn\'t be added to this book.';

  @override
  String get readAlongErrorDiscarded => 'It was thrown away at review.';

  @override
  String get readAlongErrorCancelled => 'It was cancelled.';

  @override
  String get readAlongErrorUnknown =>
      'Something went wrong while making the read along.';

  @override
  String get fileInfoNoAudiobook => 'No audiobook yet';

  @override
  String get fileInfoNoEbook => 'No e-book yet';

  @override
  String get fileInfoRequestedBySomeone => 'Requested by someone else';

  @override
  String get fileInfoOwnedSeparately => 'In your library as a separate book';

  @override
  String get fileInfoCopyPath => 'Copy path';

  @override
  String get fileInfoSave => 'Save a copy';

  @override
  String get fileInfoSaveFailed => 'Couldn\'t save the file';

  @override
  String get fileInfoDeleteTitle => 'Delete file?';

  @override
  String fileInfoDeletePrompt(String name) {
    return '\"$name\" will be deleted from the server. This can\'t be undone.';
  }

  @override
  String get fileInfoDeleteLast =>
      'It\'s the book\'s last audio or e-book file, so the book will show as missing.';

  @override
  String get fileInfoDeleteNotAllowed =>
      'You don\'t have permission to delete files';

  @override
  String get chapterSourceEmbedded => 'Read from the audio files';

  @override
  String get chapterSourceTracks => 'One chapter per audio file, not saved';

  @override
  String get chapterSourceProvider => 'From fetched metadata';

  @override
  String get chapterSourceMigration => 'Imported from Audiobookshelf';

  @override
  String get chapterSourceManual => 'Edited in BookOrbit';

  @override
  String chapterSourceManualBy(String name) {
    return 'Edited by $name';
  }

  @override
  String get chapterSourceNone => 'No chapters yet';

  @override
  String get chapterProtected => 'Protected from rescans';

  @override
  String get chapterNotProtected => 'A rescan can replace these';

  @override
  String get chapterProtectOnSave => 'Protect from rescans';

  @override
  String get chapterGetFrom => 'Get Chapters From';

  @override
  String get chapterFromFiles => 'The audio files';

  @override
  String get chapterFromEbookToc => 'The e-book\'s contents';

  @override
  String get chapterFromReadAlong => 'The read along';

  @override
  String get chapterFromHistory => 'Earlier versions';

  @override
  String get chapterHistoryTitle => 'Earlier versions';

  @override
  String get chapterHistoryEmpty => 'Saved versions show up here.';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source by $name';
  }

  @override
  String get chapterReadingFiles => 'Reading the audio files...';

  @override
  String get chapterRevertToFiles => 'Revert to Files';

  @override
  String get chapterRevertTitle => 'Go back to the chapters in the files?';

  @override
  String get chapterRevertMessage =>
      'BookOrbit reads the chapters in the audio files again and stops protecting them from rescans. Unsaved edits are lost. The current list stays in the earlier versions.';

  @override
  String get chapterReverted => 'Chapters set back to the audio files';

  @override
  String get chapterWriteFiles => 'Write to Files';

  @override
  String get chapterWriteTitle => 'Write the chapters into the audio files?';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'This rewrites the book\'s $count audio files with these chapters.',
      one: 'This rewrites the book\'s audio file with these chapters.',
    );
    return '$_temp0 The audio itself is copied unchanged. Phones that already downloaded the book keep their copy until it\'s downloaded again.';
  }

  @override
  String get chapterWriteConfirm => 'Write';

  @override
  String get chapterWriting => 'Writing the chapters into the audio files...';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chapters written into all $count audio files',
      one: 'Chapters written into the audio file',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return 'Chapters written into $written of $total files. The rest were left as they were.';
  }

  @override
  String get chapterStaleTitle => 'These chapters changed';

  @override
  String get chapterStaleMessage =>
      'Someone else saved these chapters after you opened them. Reload to see their version. Your edits stay until you do.';

  @override
  String get chapterReload => 'Reload';

  @override
  String get chapterKeepEditing => 'Keep editing';

  @override
  String get matchExplicitYes => 'Marked explicit';

  @override
  String get matchExplicitNo => 'Not explicit';

  @override
  String get matchAbridgedYes => 'Abridged';

  @override
  String get matchAbridgedNo => 'Unabridged';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'these $count books',
      one: 'this book',
    );
    return 'BookOrbit looks up $_temp0 and fills in what it finds, following its metadata settings.';
  }

  @override
  String get boQuickMatchIgnoreCache => 'Ask every source again';

  @override
  String get boQuickMatchIgnoreCacheHint =>
      'Skips saved answers. Slower, and uses more of each source\'s request limit.';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mail servers',
      one: '1 mail server',
      zero: 'None yet',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => 'Send by email';

  @override
  String get boEmailSubtitle =>
      'Devices, mail servers and templates for sending books';

  @override
  String get boEmailTabDevices => 'Devices';

  @override
  String get boEmailTabServers => 'Mail servers';

  @override
  String get boEmailTabTemplates => 'Templates';

  @override
  String get boEmailTabHistory => 'History';

  @override
  String get boEmailName => 'Name';

  @override
  String boEmailDeleteTitle(String name) {
    return 'Delete $name?';
  }

  @override
  String get boEmailMakeDefault => 'Make default';

  @override
  String get boEmailBadgeDefault => 'Default';

  @override
  String get boEmailBadgeShared => 'Shared';

  @override
  String get boEmailBadgeSystem => 'Password resets';

  @override
  String get boEmailBadgeBuiltIn => 'Built in';

  @override
  String get boEmailDevicesEmpty =>
      'No devices yet. Add your e-reader\'s email address to send it books.';

  @override
  String get boEmailAddDevice => 'Add device';

  @override
  String get boEmailNewDevice => 'New device';

  @override
  String get boEmailDeviceNameHint => 'My Kindle';

  @override
  String get boEmailDeviceAddress => 'Email address';

  @override
  String get boEmailDeviceType => 'Device';

  @override
  String get boEmailDeviceNone => 'Person or inbox';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => 'Other e-reader';

  @override
  String get boEmailKindleHint =>
      'Kindle gets the subject \"convert\" and only takes EPUB and PDF by email.';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindle drops mail from addresses it doesn\'t know. In Amazon\'s Personal Document Settings, add $address to the approved list.';
  }

  @override
  String get boEmailKindleApproveNoServer =>
      'Add a mail server first to see the address Kindle needs to approve.';

  @override
  String get boEmailFormat => 'Format';

  @override
  String get boEmailFormatPrimary => 'Book\'s main file';

  @override
  String get boEmailFormatHint =>
      'A book without this format gets its main file.';

  @override
  String get boEmailReadAlong => 'Read along books';

  @override
  String get boEmailReadAlongAuto => 'Automatic';

  @override
  String get boEmailReadAlongAutoHint =>
      'Text only when a copy can be made, otherwise the original.';

  @override
  String get boEmailReadAlongText => 'Text only';

  @override
  String get boEmailReadAlongTextHint =>
      'Narration removed. Small enough for email.';

  @override
  String get boEmailReadAlongOriginal => 'With narration';

  @override
  String get boEmailReadAlongOriginalHint =>
      'Keeps the narration. Often 100 MB or more, over most mail servers\' limits.';

  @override
  String get boEmailTemplate => 'Template';

  @override
  String get boEmailTemplateYourDefault => 'Your default';

  @override
  String get boEmailTemplateKindleHint =>
      'Kindle never shows the message, so it skips the template.';

  @override
  String get boEmailDefaultDevice => 'Default device';

  @override
  String get boEmailDefaultDeviceHint => 'Picked first when you send a book.';

  @override
  String get boEmailSendTest => 'Send a test email';

  @override
  String get boEmailTestSubject => 'Test email from Absorb';

  @override
  String boEmailTestBody(String name) {
    return 'This is a test from Absorb. If you can read it, books sent to $name will arrive here too.';
  }

  @override
  String boEmailTestSent(String name) {
    return 'Test email sent to $name';
  }

  @override
  String boEmailTestFailed(String error) {
    return 'The test email didn\'t go out: $error';
  }

  @override
  String get boEmailDeleteDevice => 'Delete device';

  @override
  String get boEmailDeleteDeviceBody => 'Its send history stays.';

  @override
  String get boEmailDeviceRequired => 'Enter a name and an email address';

  @override
  String get boEmailLastSendFailed => 'Last send failed';

  @override
  String get boEmailGroups => 'Groups';

  @override
  String get boEmailGroupsHint => 'Send to several devices at once.';

  @override
  String get boEmailNewGroup => 'New group';

  @override
  String get boEmailGroupNameHint => 'Book club';

  @override
  String get boEmailGroupMembers => 'Devices in this group';

  @override
  String get boEmailGroupMembersEmpty => 'Add a device first.';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count devices',
      one: '1 device',
      zero: 'No devices',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => 'Delete group';

  @override
  String get boEmailDeleteGroupBody => 'The devices in it stay.';

  @override
  String get boEmailGroupRequired => 'Enter a group name';

  @override
  String get boEmailServersEmptyManage =>
      'No mail servers yet. Add one to start sending books.';

  @override
  String get boEmailServersEmpty =>
      'No mail servers yet. Ask an admin to add one.';

  @override
  String get boEmailAddServer => 'Add mail server';

  @override
  String get boEmailNewServer => 'New mail server';

  @override
  String get boEmailServerPresetOther => 'Other';

  @override
  String get boEmailServerPresetHint =>
      'A preset fills in the host, port and security. You can still change them.';

  @override
  String get boEmailServerHost => 'Host';

  @override
  String get boEmailServerPort => 'Port';

  @override
  String get boEmailServerSecurity => 'Security';

  @override
  String get boEmailServerSecurityNone => 'None';

  @override
  String get boEmailServerSecurityHint =>
      'STARTTLS on port 587, SSL/TLS on 465.';

  @override
  String get boEmailServerNeedsPassword => 'Signs in with a password';

  @override
  String get boEmailServerUsername => 'Username';

  @override
  String get boEmailServerPassword => 'Password';

  @override
  String get boEmailServerAppPassword => 'App password';

  @override
  String get boEmailServerPasswordKeep => 'Saved. Type to replace it';

  @override
  String get boEmailServerAppPasswordHint =>
      'Gmail and iCloud need an app password, not your account password.';

  @override
  String get boEmailServerFromName => 'From name';

  @override
  String get boEmailServerFromAddress => 'From address';

  @override
  String get boEmailServerFromAddressHint =>
      'Kindle owners need to approve this address.';

  @override
  String get boEmailServerShare => 'Share with everyone';

  @override
  String get boEmailServerShareHint =>
      'Other people can send books through this server without seeing the password.';

  @override
  String get boEmailServerSystem => 'Send password resets and sign-in links';

  @override
  String get boEmailServerSystemHint =>
      'The server BookOrbit uses for its own mail.';

  @override
  String get boEmailServerVerifyTls => 'Check the server\'s certificate';

  @override
  String get boEmailServerVerifyTlsHint =>
      'Turn this off only for a server on your own network with a self-signed certificate.';

  @override
  String get boEmailServerTest => 'Test connection';

  @override
  String get boEmailServerTestSaveFirst => 'Save first, then test';

  @override
  String get boEmailServerTestOk => 'Connected';

  @override
  String boEmailServerTestFailed(String error) {
    return 'Can\'t connect: $error';
  }

  @override
  String get boEmailServerDelete => 'Delete mail server';

  @override
  String get boEmailServerDeleteBody => 'Everyone it\'s shared with loses it.';

  @override
  String get boEmailServerSystemFirst =>
      'Turn off password resets on this server before deleting it.';

  @override
  String get boEmailServerRequired => 'Enter a name and a host';

  @override
  String get boEmailServerNotYours =>
      'Someone else added this server. Only they can change it.';

  @override
  String get boEmailTemplatesEmpty => 'No templates yet.';

  @override
  String get boEmailNewTemplate => 'New template';

  @override
  String get boEmailTemplateSubject => 'Subject';

  @override
  String get boEmailTemplateMessage => 'Message';

  @override
  String get boEmailTemplateInsert => 'Insert';

  @override
  String get boEmailTemplateInsertHint =>
      'Goes in where the cursor is. Details a book doesn\'t have print nothing.';

  @override
  String get boEmailVarBook => 'Book';

  @override
  String get boEmailVarFile => 'File';

  @override
  String get boEmailVarOther => 'Other';

  @override
  String get boEmailTemplatePreview => 'Preview';

  @override
  String get boEmailTemplatePreviewNone =>
      'Send a book once to preview a template with it.';

  @override
  String boEmailTemplateAttached(String name) {
    return 'Attached: $name';
  }

  @override
  String get boEmailTemplateBuiltIn => 'Built in. Only an admin can change it.';

  @override
  String get boEmailTemplateKindleNote =>
      'Kindle never shows a template. It always gets the subject \"convert\".';

  @override
  String get boEmailTemplateDelete => 'Delete template';

  @override
  String get boEmailTemplateDeleteBody =>
      'Devices that use it go back to your default template.';

  @override
  String get boEmailTemplateRequired => 'Enter a name and a subject';

  @override
  String get boEmailHistoryEmpty => 'Nothing sent yet.';

  @override
  String get boEmailHistoryAll => 'All';

  @override
  String get boEmailHistoryEveryone => 'Everyone';

  @override
  String get boEmailStatusSent => 'Sent';

  @override
  String get boEmailStatusSending => 'Sending';

  @override
  String boEmailStatusRetrying(int attempt) {
    return 'Trying again ($attempt)';
  }

  @override
  String get boEmailStatusFailed => 'Failed';

  @override
  String boEmailTo(String name) {
    return 'To $name';
  }

  @override
  String get boEmailResend => 'Send again';

  @override
  String get boEmailResent => 'Sending again';

  @override
  String get boEmailForget => 'Remove from history';

  @override
  String get boEmailLoadMore => 'Load more';

  @override
  String get boEmailUnknownBook => 'Deleted book';

  @override
  String get boEmailSendNoServer =>
      'No mail server is set up on this server yet.';

  @override
  String get boEmailSendAskAdmin => 'Ask an admin to add one.';

  @override
  String get boEmailSendNoDevices => 'Add a device to send this book to.';

  @override
  String get boEmailSendOptions => 'Options';

  @override
  String get boEmailSendFormatEach => 'Each device\'s own';

  @override
  String get boEmailSendServer => 'Mail server';

  @override
  String get boEmailSendButton => 'Send';

  @override
  String boEmailSendGets(String format, String size) {
    return 'Gets $format · $size';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return 'No $format, gets the $got';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindle doesn\'t take $format by email';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size, over Kindle\'s 50 MB limit';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size, over Gmail\'s 25 MB limit';
  }

  @override
  String get boEmailSendTextOnly =>
      'Gets the text only EPUB, narration left out';

  @override
  String boEmailSendNarrated(String size) {
    return 'Gets the narrated copy · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return 'Sending through $server';
  }

  @override
  String boEmailSendAccepted(String server) {
    return 'Sent through $server';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return 'Didn\'t send: $error';
  }

  @override
  String get boEmailSendStillGoing =>
      'Still sending. You\'ll get a notification when it\'s done.';

  @override
  String get boEmailKindleOriginal =>
      'A Kindle can\'t take the narrated copy. Set it to text only.';

  @override
  String get boEmailNoCopy => 'Couldn\'t make a copy without the narration.';

  @override
  String get boForgotLink => 'Forgot password?';

  @override
  String get boForgotTitle => 'Reset your password';

  @override
  String get boForgotBody =>
      'Enter the email on your account and the server will send you a link to choose a new password.';

  @override
  String get boForgotSend => 'Send link';

  @override
  String get boForgotSent =>
      'If that email is on an account, a link is on its way. Open it to choose a new password, then sign in here.';

  @override
  String get boForgotNotSetUp =>
      'This server isn\'t set up to send email. Ask whoever runs it for a password link.';

  @override
  String get boForgotTooMany => 'Too many tries. Wait a while and try again.';

  @override
  String get boActivityTitle => 'Reading activity';

  @override
  String get boActivityPrivate => 'Keeps their reading activity private';

  @override
  String get boActivitySharesSummary =>
      'Shares a summary. They can see when you view it.';

  @override
  String get boActivitySharesDetails =>
      'Shares details, including books. They can see when you view it.';

  @override
  String get boActivityNotice => 'This person can see that you viewed this.';

  @override
  String get boActivityNowPrivate =>
      'This person isn\'t sharing their reading activity anymore.';

  @override
  String get boActivityLoadFailed => 'Couldn\'t load reading activity.';

  @override
  String get boActivityEmpty => 'No reading in this period';

  @override
  String get boActivityReadingTime => 'Reading time';

  @override
  String get boActivitySessions => 'Sessions';

  @override
  String get boActivityActiveDays => 'Active days';

  @override
  String get boActivityStarted => 'Books started';

  @override
  String get boActivityFinished => 'Books finished';

  @override
  String get boActivityTrend => 'Daily reading';

  @override
  String get boActivitySources => 'Read on';

  @override
  String get boActivityFormats => 'Formats';

  @override
  String get boActivityGenres => 'Genres';

  @override
  String get boActivityTopBooks => 'Most read';

  @override
  String get boActivityRecentBooks => 'Recently read';

  @override
  String get boActivityTopAuthors => 'Top authors';

  @override
  String get boActivityTopGenres => 'Top genres';

  @override
  String get boActivityTopSeries => 'Top series';

  @override
  String get boActivityTopNarrators => 'Top narrators';

  @override
  String get boActivityUntitled => 'Untitled book';

  @override
  String get boActivitySourceWeb => 'Web reader';

  @override
  String get boActivitySourceIos => 'iOS app';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'Android app';

  @override
  String get boActivitySourceManual => 'Manual';

  @override
  String get boActivitySourceUnknown => 'Unknown';

  @override
  String get boActivityGenreSciFi => 'Science fiction';

  @override
  String get boActivityGenreFantasy => 'Fantasy';

  @override
  String get boActivityGenreMystery => 'Mystery and thriller';

  @override
  String get boActivityGenreRomance => 'Romance';

  @override
  String get boActivityGenreHorror => 'Horror';

  @override
  String get boActivityGenreHistory => 'History and biography';

  @override
  String get boActivityGenreScience => 'Science and technology';

  @override
  String get boActivityGenreBusiness => 'Business and economics';

  @override
  String get boActivityGenreSelf => 'Self-development';

  @override
  String get boActivityGenreSociety => 'Society and culture';

  @override
  String get boActivityGenreChildren => 'Children and young adult';

  @override
  String get boActivityGenreComics => 'Comics and graphic novels';

  @override
  String get boActivityGenrePoetry => 'Poetry';

  @override
  String get boActivityGenreOther => 'Other';

  @override
  String boActivityDays(int count) {
    return '$count days';
  }

  @override
  String boActivityMinutes(int count) {
    return '$count min';
  }

  @override
  String boActivityHours(double count) {
    return '$count h';
  }

  @override
  String get loginBoKeyOrLink => 'API key or magic link';

  @override
  String get loginBoKeyOrLinkDescription =>
      'Sign in with an API key from BookOrbit, a magic link, or paste a password link to set your password.';

  @override
  String get boPermLibraryMergeBooks => 'Merge and link books';

  @override
  String get boPermLibraryGenerateReadAloud => 'Generate read-aloud books';

  @override
  String get boPermLibraryGenerateStoryGuide => 'Build story guides';

  @override
  String get boPermDiscoverExternal => 'Discover books beyond the library';

  @override
  String get boPermApiKeys => 'Create API keys';

  @override
  String get boAdminApiKeysSubtitle =>
      'Allow keys on this server and cap how long they last';

  @override
  String get boAccountApiKeysSubtitle =>
      'Keys that sign in without your password';

  @override
  String get boAccountKeySession => 'Signed in with an API key';

  @override
  String get boAccountKeySessionSubtitle =>
      'Changing your password or keys asks for a password sign-in first';

  @override
  String get boAccountKeyReadOnly =>
      'This key is read only, so nothing you do is saved to the server';

  @override
  String get boUserApiKeysSubtitle =>
      'Issue a key that signs this person in to Absorb, or revoke theirs';

  @override
  String get boApiKeysTitle => 'API keys';

  @override
  String boApiKeysForUser(String name) {
    return 'API keys for $name';
  }

  @override
  String get boApiKeysIntro =>
      'A key signs in without your password, for a script or another Absorb. It can do no more than you can, and you can narrow it further.';

  @override
  String boApiKeysIntroAdmin(String name) {
    return 'A key signs $name in without their password. It can do no more than they can, and runs as them.';
  }

  @override
  String get boApiKeysDisabled => 'API keys are turned off on this server';

  @override
  String get boApiKeysNoPermission =>
      'Your account is not allowed to create API keys. An administrator can grant that, or issue one for you.';

  @override
  String boApiKeysLimit(int count) {
    return 'A person can have $count active keys at most. Revoke one to make room.';
  }

  @override
  String get boApiKeysEmpty => 'No API keys yet';

  @override
  String get boApiKeyCreate => 'New key';

  @override
  String get boApiKeyIssue => 'Issue a key';

  @override
  String boApiKeyIssueFor(String name) {
    return 'Issue a key for $name';
  }

  @override
  String get boApiKeyCreateHint =>
      'The key is shown once, right after it is made.';

  @override
  String get boApiKeyName => 'Name';

  @override
  String get boApiKeyNameHint => 'What is this key for?';

  @override
  String get boApiKeyAccess => 'Access';

  @override
  String get boApiKeyAccessRead => 'Read';

  @override
  String get boApiKeyAccessWrite => 'Read and write';

  @override
  String get boApiKeyAccessReadHint =>
      'Can look things up but change nothing. Absorb cannot save progress with a read key.';

  @override
  String get boApiKeyAccessWriteHint =>
      'What Absorb needs to save progress, bookmarks and settings.';

  @override
  String get boApiKeyExpires => 'Expires';

  @override
  String get boApiKeyExpiryNever => 'Never';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count days';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return 'This server caps keys at $count days.';
  }

  @override
  String get boApiKeyAdmin => 'Administrator access';

  @override
  String get boApiKeyAdminHint =>
      'The key can do everything an administrator can. It cannot be limited to libraries.';

  @override
  String get boApiKeyPermissions => 'Permissions';

  @override
  String get boApiKeyPermissionsHint =>
      'Pick what the key may use. With none, it can still read the libraries and personal data.';

  @override
  String get boApiKeyAdminHasAll =>
      'An administrator key has every permission.';

  @override
  String get boApiKeyNoGrantable =>
      'The account has no permissions a key could carry.';

  @override
  String get boApiKeyLibraries => 'Libraries';

  @override
  String get boApiKeyAllLibraries => 'All libraries';

  @override
  String get boApiKeyRename => 'Rename';

  @override
  String get boApiKeyRegenerate => 'Regenerate';

  @override
  String get boApiKeyRegenerateTitle => 'Regenerate this key?';

  @override
  String boApiKeyRegenerateBody(String name) {
    return '\"$name\" gets a new secret and the old one stops working at once. Anything using the old one has to be updated.';
  }

  @override
  String get boApiKeyRevoke => 'Revoke';

  @override
  String get boApiKeyRevokeTitle => 'Revoke this key?';

  @override
  String boApiKeyRevokeBody(String name) {
    return '\"$name\" stops working at once. Anything signed in with it is signed out.';
  }

  @override
  String get boApiKeyRevoked => 'Key revoked';

  @override
  String get boApiKeyRevokeAll => 'Revoke all';

  @override
  String get boApiKeyRevokeAllTitle => 'Revoke every key?';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return '$count keys stop working at once. Anything signed in with them is signed out.';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return '$count keys revoked';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return 'Revoked $date';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return 'Expired $date';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return 'Expires soon, on $date';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return 'Expires $date';
  }

  @override
  String get boApiKeyNeverExpires => 'Never expires';

  @override
  String get boApiKeyNeverUsed => 'Never used';

  @override
  String boApiKeyLastUsed(String date) {
    return 'Last used $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return 'Last used $date from $ip';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return 'Only $names';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return 'Issued by $name';
  }

  @override
  String get boApiKeyAdminBadge => 'Admin';

  @override
  String get boApiKeyExpiringBadge => 'Expiring';

  @override
  String get boApiKeyExpiredBadge => 'Expired';

  @override
  String get boApiKeyRevokedBadge => 'Revoked';

  @override
  String get boApiKeyRevealHint =>
      'Copy it now or send it to the other device. It is not shown again.';

  @override
  String get boApiKeyCopy => 'Copy key';

  @override
  String get boApiKeyCopied => 'Key copied';

  @override
  String get boApiKeySignInElsewhere => 'Sign in on another device';

  @override
  String get boApiKeyRevealWarning =>
      'This is the only time the key is shown. If it is lost, regenerate it.';

  @override
  String boApiKeyShareDescription(String username) {
    return 'Open this link or scan the QR code on the other device to sign in to Absorb as $username with this key.';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return 'Anyone with this link can use the key \"$name\" until it is revoked.';
  }

  @override
  String get boApiKeyErrorExpiryCap =>
      'That lifetime is longer than this server allows';

  @override
  String get boApiKeyErrorOwner =>
      'This account cannot hold keys right now: it is suspended or not allowed to create them';

  @override
  String get boApiKeyErrorAdminLibraries =>
      'An administrator key cannot be limited to libraries';

  @override
  String get boApiKeyErrorScope => 'The key asked for more than its owner has';

  @override
  String get boApiKeyErrorKeySession =>
      'Keys cannot be managed from a session that signed in with a key';

  @override
  String get boPasswordSessionTitle => 'Sign in to continue';

  @override
  String get boPasswordSessionBody =>
      'BookOrbit doesn\'t let an API key do this. Sign in once and Absorb keeps it for next time.';

  @override
  String get boPasswordSessionSignIn => 'Sign in';

  @override
  String boPasswordSessionWith(String provider) {
    return 'Sign in with $provider';
  }

  @override
  String get boPasswordSessionWrongPassword => 'That password didn\'t work';

  @override
  String get boPasswordSessionOtherAccount => 'That\'s a different account';

  @override
  String get boPasswordSessionFailed => 'Couldn\'t sign in';

  @override
  String get boPasswordSessionNoMethods =>
      'This server has no password or single sign-on to sign in with';

  @override
  String get boPasswordSessionUsed => 'Using your password sign-in';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return 'Using your $provider sign-in';
  }

  @override
  String get boPasswordSessionNeeded => 'This needs a password sign-in';

  @override
  String get coverNotSavedYet => 'Tap Save to use this cover';

  @override
  String get boApiKeySettingsSaved => 'API key settings saved';

  @override
  String get boApiKeySettingsIntro => 'These apply to every key on the server.';

  @override
  String get boApiKeySettingsEnabled => 'Allow API keys';

  @override
  String get boApiKeySettingsEnabledHint =>
      'Off turns every key away without revoking any, and stops new ones being made';

  @override
  String get boApiKeySettingsMaxLifetime => 'Longest lifetime';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      'New and regenerated keys cannot last longer than this. Existing keys keep their expiry.';

  @override
  String get boApiKeySettingsNoLimit => 'No limit';

  @override
  String get boApiKeySettingsCustom => 'Other';

  @override
  String get boApiKeySettingsCustomDays => 'Days';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return 'Between 1 and $max days';
  }

  @override
  String get boUserKeyLink => 'Sign-in link with an API key';

  @override
  String get boUserKeyLinkSubtitle =>
      'Makes a key with everything this person has and shows a QR code that signs them in to Absorb';

  @override
  String get boApiKeyLinkName => 'Absorb sign-in';

  @override
  String boApiKeyLinkFor(String name) {
    return 'Sign-in link for $name';
  }

  @override
  String get tvSignInTitle => 'Sign in from your phone';

  @override
  String get tvSignInStep1 => 'Point your phone\'s camera at this code';

  @override
  String get tvSignInStep2 => 'Tap Open in Absorb, then Sign in TV';

  @override
  String get tvSignInNeedsPhone =>
      'Absorb on your phone needs to be signed in, on the same Wi-Fi as this TV.';

  @override
  String get tvSignInHere => 'Sign in on the TV instead';

  @override
  String get tvSignInNoNetwork =>
      'This TV isn\'t on a network. Connect it to Wi-Fi to sign in from your phone.';

  @override
  String get tvSignInRetry => 'Try again';

  @override
  String get tvHomeEmpty =>
      'Nothing to continue yet. Find something in Library or Search, and it shows up here.';

  @override
  String get signInTvTitle => 'Sign in your TV';

  @override
  String get signInTvKeyNote =>
      'The TV gets its own API key named Absorb TV. You can remove it later under API Keys.';

  @override
  String get signInTvPasswordNote =>
      'Type your password to sign the TV in. It goes straight to the TV and isn\'t kept on this phone.';

  @override
  String get signInTvSameKeyNote =>
      'The TV signs in with the same key as this phone.';

  @override
  String get signInTvButton => 'Sign in TV';

  @override
  String get signInTvDone => 'Your TV is signed in';

  @override
  String get signInTvNotSignedIn =>
      'Sign in on this phone first, then scan the code on the TV again.';

  @override
  String get signInTvRefused =>
      'The TV turned this down. Scan the code on the TV again.';

  @override
  String get signInTvBusy => 'The TV is already signing in';

  @override
  String get signInTvNoAnswer => 'The TV didn\'t answer';

  @override
  String get signInTvUnreachable =>
      'Can\'t reach the TV. Check that this phone is on the same Wi-Fi.';

  @override
  String get signInTvFailed => 'The TV couldn\'t sign in';

  @override
  String get signInTvKeyFailed => 'Couldn\'t make a key for the TV';

  @override
  String get signInTvKeyName => 'Absorb TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server as $username';
  }

  @override
  String get tvHome => 'Home';

  @override
  String get tvLibrary => 'Library';

  @override
  String get tvSearch => 'Search';

  @override
  String get tvLibraries => 'Libraries';

  @override
  String get tvSortAdded => 'Recently added';

  @override
  String get tvSortTitle => 'Title';

  @override
  String get tvSortAuthor => 'Author';

  @override
  String get tvSortListened => 'Recently listened';

  @override
  String get tvNothingHere => 'Nothing here';

  @override
  String get tvSearchHint => 'Search this library';

  @override
  String get tvPlay => 'Play';

  @override
  String get tvContinue => 'Continue';

  @override
  String get tvNoAudio => 'No audio';

  @override
  String get tvSignedInAs => 'Signed in';

  @override
  String get tvSignOut => 'Sign out';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count books',
      one: '1 book',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => 'Hold OK to open';

  @override
  String get tvStartOver => 'Start over';

  @override
  String get tvFinished => 'Finished';

  @override
  String tvNarratedBy(String name) {
    return 'Narrated by $name';
  }

  @override
  String tvTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get tvNightMode => 'Night mode';

  @override
  String get tvAccounts => 'Accounts';

  @override
  String get tvLayoutHint =>
      'Hold OK to pick a button up, move it with up and down, then press OK to put it down';

  @override
  String get tvRead => 'Read';

  @override
  String get tvOpenInReader => 'Open in reader';

  @override
  String get tvRefreshed => 'Up to date with the server';

  @override
  String get tvStop => 'Stop';

  @override
  String tvSignOutQuestion(String name) {
    return 'Sign $name out on this TV?';
  }

  @override
  String get tvBooks => 'Books';

  @override
  String get tvLists => 'Lists';

  @override
  String get tvMoreInSeries => 'More in series';

  @override
  String get tvPlayback => 'Playback';

  @override
  String tvSkipBack(int seconds) {
    return 'Back ${seconds}s';
  }

  @override
  String tvSkipForward(int seconds) {
    return 'Forward ${seconds}s';
  }

  @override
  String get tvSleep => 'Sleep';

  @override
  String get tvRewindOff => 'No rewind on resume';

  @override
  String get tvAutoSleepOn => 'Auto sleep timer on';

  @override
  String get tvAutoSleepOff => 'Auto sleep timer off';

  @override
  String get tvAutoNightOff => 'No night mode with sleep timer';

  @override
  String get tvAutoNightHint =>
      'With a sleep timer running, night mode comes on once the remote has been still this long.';

  @override
  String tvDefaultSpeed(String speed) {
    return 'Speed ${speed}x for new books';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return 'Rewind ${seconds}s on resume';
  }

  @override
  String tvSleepDefault(int minutes) {
    return 'Sleep timer $minutes min';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return 'From $time';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return 'Until $time';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return 'Night mode after $minutes min';
  }

  @override
  String get tvLoginTitle => 'Sign in on this TV';

  @override
  String get tvLoginServerHint => 'Server address, like 192.168.1.10:13378';

  @override
  String get tvLoginUsername => 'Username';

  @override
  String get tvLoginFillIn => 'Enter the server address and your username';

  @override
  String tvPodcastCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count podcasts',
      one: '1 podcast',
    );
    return '$_temp0';
  }

  @override
  String get tvPodcastDetails => 'Podcast Details';

  @override
  String get settingsGroupSpeed => 'Speed';

  @override
  String get settingsGroupSkipping => 'Skipping';

  @override
  String get settingsGroupRewind => 'Rewind on resume';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x, skip back ${back}s, forward ${forward}s';
  }

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupLook => 'Look';

  @override
  String get settingsGroupColor => 'Color';

  @override
  String get settingsGroupCoversAndText => 'Covers and text';

  @override
  String get settingsGroupGoals => 'Goals';

  @override
  String get settingsGroupCharts => 'Charts';

  @override
  String get settingsGroupPlayer => 'Player';

  @override
  String get settingsGroupQueue => 'Queue';

  @override
  String get settingsGroupLockScreen => 'Notification and lock screen';

  @override
  String get settingsGroupSorting => 'Sorting';

  @override
  String get settingsGroupSleepTriggers => 'Shake and buttons';

  @override
  String get settingsGroupSleepEnd => 'When the timer ends';

  @override
  String get settingsGroupSleepSchedule => 'Schedule';

  @override
  String get settingsGroupDownloading => 'Downloading';

  @override
  String get settingsGroupAutoDownloads => 'Automatic downloads';

  @override
  String get settingsGroupStorage => 'Storage';

  @override
  String get settingsGroupBrowsing => 'Browsing';

  @override
  String get settingsGroupBadges => 'Badges and buttons';

  @override
  String get settingsGroupLibraries => 'Libraries';

  @override
  String get settingsGroupHelp => 'Help';

  @override
  String get settingsGroupContact => 'Get in touch';

  @override
  String get settingsGroupLogs => 'Logs';

  @override
  String get settingsGroupConnection => 'Connection';

  @override
  String get settingsGroupTools => 'Tools';

  @override
  String get trueCoverColorsLabel => 'True cover colors';

  @override
  String get trueCoverColorsSubtitle =>
      'Keep each book\'s color close to its cover instead of softening it';

  @override
  String get sectionGeneral => 'General';

  @override
  String get settingsGroupGlow => 'Glow';

  @override
  String get settingsGroupStyle => 'Backgrounds';

  @override
  String get settingsGroupPlayerCard => 'Player card';

  @override
  String get settingsClassicWording => 'Classic wording';

  @override
  String get settingsClassicWordingOnSubtitle =>
      'Using \"Play\", \"Now Playing\", \"Finished\"';

  @override
  String get settingsClassicWordingOffSubtitle =>
      'Using \"Absorb\", \"Absorbing\", \"Fully Absorbed\"';

  @override
  String get settingsLockRotation => 'Lock rotation';

  @override
  String get settingsLockRotationOnSubtitle => 'Screen stays in portrait';

  @override
  String get settingsLockRotationOffSubtitle =>
      'Screen can rotate with the device';

  @override
  String get settingsDuckInterruptions => 'Duck brief interruptions';

  @override
  String get settingsDuckInterruptionsOnSubtitle =>
      'Notifications and prompts lower the volume instead of pausing';

  @override
  String get settingsDuckInterruptionsOffSubtitle =>
      'Notifications and prompts pause playback';

  @override
  String get settingsAutoDownloadSeries => 'Auto-download series';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle =>
      'Starting a book in a series keeps the next books downloaded';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle =>
      'Turn on series downloads yourself from the series menu';

  @override
  String get settingsAutoDownloadShows => 'Auto-download podcasts';

  @override
  String get settingsAutoDownloadShowsOnSubtitle =>
      'Starting an episode keeps that podcast\'s next episodes downloaded';

  @override
  String get settingsAutoDownloadShowsOffSubtitle =>
      'Turn on downloads yourself from each podcast\'s episode list';

  @override
  String get backgroundLabel => 'Background';

  @override
  String get expressiveShapesLabel => 'Expressive shapes';

  @override
  String get expressiveShapesOnSubtitle =>
      'Rounder shapes that squish when pressed';

  @override
  String get expressiveShapesOffSubtitle => 'Standard buttons and shapes';

  @override
  String get backgroundPlain => 'Plain';

  @override
  String get glowStrengthLabel => 'Glow strength';

  @override
  String get appColorLabel => 'App color';

  @override
  String get appColorSoftCover => 'Soft cover';

  @override
  String get appColorTrueCover => 'True cover';

  @override
  String get appColorMine => 'My color';

  @override
  String get appColorSoftCoverDescription =>
      'Follows the cover of the playing book, toned down';

  @override
  String get appColorTrueCoverDescription =>
      'Follows the cover of the playing book, close to its real color';

  @override
  String get appColorMineDescription =>
      'One color you pick, whatever is playing';

  @override
  String get appColorCover => 'Cover';

  @override
  String get appColorCoverDescription =>
      'Follows the cover of the playing book. Tonal strength sets how much of its color shows';

  @override
  String get bookDockJoinTitle => 'New book or one you have?';

  @override
  String get bookDockJoinHint =>
      'Adding to a book you have puts this file in that book\'s folder as another format.';

  @override
  String get bookDockJoinNewBook => 'Add as a new book';

  @override
  String get bookDockJoinSameIsbn => 'Same ISBN';

  @override
  String get bookDockJoinSameTitle => 'Same title and author';

  @override
  String get bookDockJoinLooksSame => 'Looks like the same book';

  @override
  String bookDockJoinSearch(String library) {
    return 'Search $library';
  }

  @override
  String get bookDockJoinSearchFailed => 'Couldn\'t search this library';

  @override
  String get bookDockJoinNoMatch => 'No books match';

  @override
  String bookDockJoined(String title) {
    return 'Added to $title as another format';
  }

  @override
  String get breqHoldForReview => 'Hold for review';

  @override
  String get breqHoldForReviewHint =>
      'Wait for you to check it instead of going straight to the library';

  @override
  String get breqGrabbedHeld => 'Download started. It will wait for your check';

  @override
  String get boSettingsSaved => 'Settings saved';

  @override
  String get boDestinationNone => 'None';

  @override
  String get boDestinationPick => 'Pick a library';

  @override
  String get boReqSettingsTitle => 'Request settings';

  @override
  String get boReqSettingsSubtitle =>
      'Downloading, checking and where requests go';

  @override
  String get boReqAutoSection => 'Downloading without asking';

  @override
  String get boReqAutoGrab => 'Download without asking';

  @override
  String get boReqAutoGrabHint =>
      'An approved request goes to the best release BookOrbit finds, with nobody picking it';

  @override
  String boReqAutoGrabScore(int score) {
    return 'Lowest score to download: $score';
  }

  @override
  String get boReqAutoRetry => 'Try the next release when one fails';

  @override
  String boReqAttempts(int count) {
    return 'Tries for each request: $count';
  }

  @override
  String get boReqSearchSection => 'Looking again';

  @override
  String get boReqAutoSearch => 'Keep looking when nothing is found';

  @override
  String get boReqAutoSearchHint =>
      'Only does anything with Download without asking turned on';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours hours',
      one: 'hour',
    );
    return 'Look again every $_temp0';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return 'Stop looking after $_temp0';
  }

  @override
  String get boReqVerifySection => 'Checking a download';

  @override
  String get boReqVerify => 'Check downloads against the request';

  @override
  String get boReqVerifyHint =>
      'A poor match waits in Book Dock instead of going to the library';

  @override
  String boReqVerifyThreshold(int percent) {
    return 'Match needed to add it: $percent%';
  }

  @override
  String get boReqFormatsSection => 'A download with several formats';

  @override
  String get boReqFormatsAll => 'Keep every format';

  @override
  String get boReqFormatsPreferred => 'Keep only the preferred format';

  @override
  String get boReqDestSection => 'Where requests go';

  @override
  String get boReqDestHint => 'Used when nobody picks a library for a request';

  @override
  String get boReqDestEbooks => 'E-books';

  @override
  String get boReqDestAudiobooks => 'Audiobooks';

  @override
  String get boReqProfilesNote =>
      'Release profiles are set on the BookOrbit web page.';

  @override
  String get boDockSettingsTitle => 'Book Dock settings';

  @override
  String get boDockSettingsSubtitle =>
      'What happens to a file when it lands in Book Dock';

  @override
  String get boDockPaused => 'Pause Book Dock';

  @override
  String get boDockPausedHint =>
      'Stops taking in and adding files until you turn this off';

  @override
  String get boDockFolder => 'Folder on the server';

  @override
  String get boDockLookUp => 'Look up details online';

  @override
  String get boDockLookUpHint =>
      'Searches for a file\'s details when it arrives';

  @override
  String get boDockAutoSection => 'Adding to a library without asking';

  @override
  String get boDockAutoFile => 'Add good matches without asking';

  @override
  String get boDockAutoFileHint =>
      'Off, every file waits in Book Dock until you add it';

  @override
  String boDockAutoThreshold(int percent) {
    return 'Match needed: $percent%';
  }

  @override
  String get boDockAutoLibrary => 'Library for files with no destination';

  @override
  String get boDockAutoLibraryNone => 'None, they wait for you';

  @override
  String get boDockModeSection => 'Details to use';

  @override
  String get boDockModeSafe =>
      'Found details first, the file\'s own for the rest';

  @override
  String get boDockModeFound => 'Only details found online';

  @override
  String get boDockModeFile => 'Only the file\'s own details';

  @override
  String get boDockModeFileHint => 'Adds every ready file, whatever its match';

  @override
  String get boDockUnsortedSection => 'Files with no library';

  @override
  String get boDockAutoJoin => 'Add to a matching book';

  @override
  String get boDockAutoJoinHint =>
      'Only when they share an ISBN, ASIN or provider id. Title and author alone never count.';

  @override
  String get boDockKeepOriginal => 'Keep the original file';

  @override
  String get boDockKeepOriginalHint =>
      'Leaves the file in Book Dock\'s folder, for a download client that is still sharing it';

  @override
  String get upcomingReleasesBulkRescanDates => 'Rescan dates';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dates checked',
      one: '1 date checked',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return '$count failed';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => 'Add to upcoming';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count added to upcoming releases',
      one: '1 added to upcoming releases',
    );
    return '$_temp0';
  }

  @override
  String get settingsPodcastListening => 'Count podcast listening';

  @override
  String get settingsPodcastListeningDesc =>
      'Add your podcast time to your stats';

  @override
  String get podcastListeningIntroTitle => 'Count podcast listening?';

  @override
  String get podcastListeningIntroBody =>
      'Your podcast listening will be kept on the Absorb companion and added to your stats in Absorb next to your books: total time, days, recent sessions and each episode\'s history.\n\nBookOrbit\'s own website won\'t show it, because BookOrbit only keeps listening for books in its library. Only listening from now on is counted.';

  @override
  String get podcastListeningIntroConfirm => 'Turn on';

  @override
  String get podcastListeningChangeFailed =>
      'Couldn\'t change that, try again in a moment';

  @override
  String get deleteFinishedElsewhere => 'Also when finished elsewhere';

  @override
  String get deleteFinishedElsewhereSubtitle =>
      'Delete a download when it was finished on the web or another device';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Deleted $count downloads finished elsewhere',
      one: 'Deleted 1 download finished elsewhere',
    );
    return '$_temp0';
  }

  @override
  String get homeScreenWidgets => 'Home screen widgets';

  @override
  String get homeScreenWidgetsSubtitle => 'Choose what each widget shows';

  @override
  String get homeScreenWidgetsNone =>
      'No Continue or Stats widget on your home screen yet. Long-press an empty spot on the home screen, tap Widgets and find Absorb.';

  @override
  String get widgetSettingsContinueTitle => 'Continue widget';

  @override
  String get widgetSettingsStatsTitle => 'Stats widget';

  @override
  String get widgetSettingsBook => 'Book';

  @override
  String get widgetSettingsMostRecent => 'Most recent';

  @override
  String get widgetSettingsMostRecentSubtitle => 'The book you played last';

  @override
  String get widgetSettingsBookNote =>
      'A picked book stays in front while you are still on it.';

  @override
  String get widgetSettingsNoBooks =>
      'Books you are listening to show up here.';

  @override
  String get widgetSettingsShow => 'Show';

  @override
  String get widgetSettingsChapterLeft => 'Time left in chapter';

  @override
  String get widgetSettingsLayout => 'Layout';

  @override
  String get widgetLayoutAuto => 'Automatic';

  @override
  String get widgetLayoutAutoSubtitle => 'Picks one for the widget\'s size';

  @override
  String get widgetLayoutSingle => 'One book';

  @override
  String get widgetLayoutFeatured => 'One book and a list';

  @override
  String get widgetLayoutList => 'List';

  @override
  String get widgetLayoutRow => 'Row';

  @override
  String get widgetContinueListening => 'Continue listening';

  @override
  String get widgetSettingsPlayButton => 'Play button';

  @override
  String get widgetSettingsTopLeft => 'Top left';

  @override
  String get widgetSettingsTopRight => 'Top right';

  @override
  String get widgetSettingsBottomLeft => 'Bottom left';

  @override
  String get widgetSettingsBottomRight => 'Bottom right';

  @override
  String get widgetSettingsSmallShows => 'Small size shows';

  @override
  String get widgetSettingsSmallNote =>
      'Larger sizes show your week and your goals.';

  @override
  String get widgetSettingsGone =>
      'This widget is no longer on your home screen';

  @override
  String get widgetColorsLabel => 'Colors';

  @override
  String get widgetColorsBlack => 'Black';

  @override
  String get widgetColorsSystem => 'System colors';

  @override
  String get widgetColorsNote =>
      'For the Now playing, Adjustable cover and Stats widgets. The Player card widget follows your player card, and Continue uses the book\'s cover.';
}
