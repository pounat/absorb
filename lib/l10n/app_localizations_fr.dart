// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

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
  String get online => 'Connecté';

  @override
  String get offline => 'Déconnecté';

  @override
  String get stillOffline =>
      'Toujours déconnecté. Touchez pour essayer encore.';

  @override
  String get retry => 'Réessayer';

  @override
  String get listsNone => 'Pas de collection ni de liste de lecture';

  @override
  String get listsNoneHint =>
      'Les collections et les listes de lecture sont faites sur votre serveur Audiobookshelf et apparaissent ici.';

  @override
  String get listsLoadFailed => 'Impossible de charger vos listes';

  @override
  String get listsLoadFailedHint =>
      'Absorb n\'a pas pu accéder à votre serveur pour les collections et les playlists.';

  @override
  String get listsNoneBookOrbit => 'Aucune collection ni Smart Scope';

  @override
  String get listsNoneHintBookOrbit =>
      'Les collections et les Smart Scopes sont créés sur votre serveur BookOrbit et apparaissent ici.';

  @override
  String get listsLoadFailedHintBookOrbit =>
      'Absorb n\'a pas pu joindre votre serveur pour les collections et les Smart Scopes.';

  @override
  String get cancel => 'Annuler';

  @override
  String get delete => 'Effacer';

  @override
  String get remove => 'Retirer';

  @override
  String get save => 'Enregistrer';

  @override
  String get done => 'Fait';

  @override
  String get edit => 'Modifier';

  @override
  String get search => 'Rechercher';

  @override
  String get apply => 'Appliquer';

  @override
  String get enable => 'Activé';

  @override
  String get clear => 'Effacer';

  @override
  String get off => 'Arrêt';

  @override
  String get disabled => 'Désactivé';

  @override
  String get later => 'Plus tard';

  @override
  String get whatsNewTitle => 'Absorb a été mis à jour';

  @override
  String whatsNewContent(String version) {
    return 'La version $version est installée.';
  }

  @override
  String get whatsNewButton => 'Découvrez les nouveautés';

  @override
  String get whatsNewKeepShowing => 'Afficher ceci après chaque mise à jour';

  @override
  String get whatsNewKeepShowingHint =>
      'Vous pouvez le réactiver dans les Paramètres';

  @override
  String get settingsWhatsNew =>
      'Afficher les nouveautés après les mises à jour';

  @override
  String get settingsWhatsNewSubtitle =>
      'Après une mise à jour d\'Absorb, une fenêtre renvoie vers les notes de version';

  @override
  String get gotIt => 'Ok';

  @override
  String get betaLoggingTitle => 'Les logs sont activés';

  @override
  String get betaLoggingContent =>
      'Comme il s\'agit d\'une bêta, Absorb conserve maintenant des logs pour aider à trouver les problèmes. Ils restent sur cet appareil, sauf si vous les partagez.\n\nVous pouvez les envoyer ou les désactiver dans les Paramètres, sous Problèmes et assistance. Si vous les désactivez, les prochaines bêtas les laisseront désactivés.';

  @override
  String get preview => 'Aperçu';

  @override
  String get or => 'ou';

  @override
  String get file => 'Fichier';

  @override
  String get more => 'Plus';

  @override
  String get unknown => 'Inconnu';

  @override
  String get untitled => 'Sans titre';

  @override
  String get noThanks => 'Non merci';

  @override
  String get stay => 'Rester';

  @override
  String get homeTitle => 'Accueil';

  @override
  String get continueListening => 'Continuer l\'écoute';

  @override
  String get continueReading => 'Continuer la lecture';

  @override
  String get continueSeries => 'Continuer les séries';

  @override
  String get recentlyAdded => 'Ajouté récemment';

  @override
  String get listenAgain => 'Écouter à nouveau';

  @override
  String get discover => 'Découvrir';

  @override
  String get newEpisodes => 'Nouveaux épisodes';

  @override
  String get downloads => 'Téléchargements';

  @override
  String get noDownloadedBooks => 'Aucun livre téléchargé';

  @override
  String get yourLibraryIsEmpty => 'Votre bibliothèque est vide';

  @override
  String get downloadBooksWhileOnline =>
      'Télécharger des livres en ligne pour écouter hors ligne';

  @override
  String get customizeHome => 'Personnaliser l\'accueil';

  @override
  String get dragToReorderTapEye =>
      'Faites glisser pour réorganiser, appuyez sur l\'œil pour afficher/masquer';

  @override
  String get loginTagline => 'Commencer à Absorber';

  @override
  String get loginConnectToServer => 'Se connecter au serveur';

  @override
  String get loginServerAddress => 'Adresse du serveur';

  @override
  String get loginServerHint => 'mon.serveur.fr';

  @override
  String get loginServerHelper => 'IP + port (ex : 192.168.1.5:13378)';

  @override
  String get loginCouldNotReachServer =>
      'Impossible de se connecter au serveur';

  @override
  String get loginAdvanced => 'Avancé';

  @override
  String get loginCustomHttpHeaders => 'Entêtes HTTP personnalisés';

  @override
  String get loginCustomHeadersDescription =>
      'Pour les tunnels Cloudflare ou les reverse proxies qui nécessitent des en-têtes supplémentaires. Ajoutez les en-têtes avant d’entrer l’URL de votre serveur.';

  @override
  String get loginHeaderName => 'Nom de l\'en-tête';

  @override
  String get loginHeaderValue => 'Valeur';

  @override
  String get loginAddHeader => 'Ajouter un en-tête';

  @override
  String get loginSelfSignedCertificates => 'Certificat auto-signé';

  @override
  String get loginTrustAllCertificates =>
      'Faire confiance à tous les certificats (pour les configurations autosignées ou avec CA personnalisé)';

  @override
  String get loginApiKey => 'Clé API';

  @override
  String get loginApiKeyDescription =>
      'Utiliser une clé API générée par l’administrateur plutôt qu’un nom d’utilisateur et un mot de passe. Utile lorsque le rafraîchissement du jeton échoue pour votre compte.';

  @override
  String get loginWaitingForSso => 'En attente du SSO...';

  @override
  String get loginRedirectUri => 'URI de redirection : absorb://oauth';

  @override
  String get loginOrSignInManually => 'ou se connecter manuellement';

  @override
  String get loginUsername => 'Utilisateur';

  @override
  String get loginUsernameRequired => 'Entrez votre nom d\'utilisateur';

  @override
  String get loginPassword => 'Mot de passe';

  @override
  String get loginSignIn => 'Se connecter';

  @override
  String loginSignInAs(String username) {
    return 'Se connecter en tant que $username ?';
  }

  @override
  String get loginSignInToServer => 'Se connecter à ce serveur ?';

  @override
  String loginSignedInAs(String username) {
    return 'Connecté en tant que $username';
  }

  @override
  String get adminCreateSetupFile => 'Partager la connexion';

  @override
  String adminSetupFileDescription(String username) {
    return 'Crée un lien de connexion privé pour $username qui ne fonctionne que dans l\'application Absorb.';
  }

  @override
  String get adminSetupFileServerUrl =>
      'URL du serveur que le nouvel utilisateur va utiliser';

  @override
  String get adminSetupFileNoteWithHeaders =>
      'Une clé API dédiée et vos en-têtes personnalisés seront inclus afin qu\'ils puissent atteindre le serveur. Traitez le lien comme un mot de passe.';

  @override
  String get adminSetupFileNote =>
      'Une clé API dédiée sera incluse. Traitez le lien comme un mot de passe.';

  @override
  String get adminSetupFileCreate => 'Créer un lien';

  @override
  String get adminSetupFileSaveTitle =>
      'Enregistrer le fichier de configuration';

  @override
  String get adminSetupFileKeyError =>
      'Impossible de créer une clé API pour cet utilisateur';

  @override
  String adminSetupFileSaved(String username) {
    return 'Fichier de configuration enregistré pour $username';
  }

  @override
  String adminSetupFileFailed(String error) {
    return 'Impossible de créer la connexion : $error';
  }

  @override
  String get setupLinkShareTitle => 'Partager la connexion';

  @override
  String setupLinkShareDescription(String username) {
    return 'Envoyez ce lien privé ou demandez-leur de scanner le code QR pour se connecter en tant que $username.';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return 'N\'importe qui avec ce lien peut se connecter en tant que $username. Traitez-le comme un mot de passe.';
  }

  @override
  String get setupLinkShare => 'Partager le lien';

  @override
  String get setupLinkCopy => 'Copier le lien';

  @override
  String get setupLinkCopied => 'Lien de connexion copié';

  @override
  String get setupLinkSaveFile => 'Enregistrer le fichier de configuration';

  @override
  String get setupLinkQrError =>
      'Ce lien de configuration est trop volumineux pour un code QR. Partagez le lien à la place.';

  @override
  String setupLinkShareSubject(String username) {
    return 'Connexion à Absorb pour $username';
  }

  @override
  String get setupLinkConfirmTitle => 'Se connecter avec ce lien ?';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return 'Se Connecter à $server en tant que $username ? Ne continuez que si vous faites confiance à celui qui vous a envoyé ce lien.';
  }

  @override
  String get setupLinkInvalid =>
      'Ce lien de connexion est invalide ou incomplet';

  @override
  String get setupLinkSigningIn => 'Vérification du lien de connexion...';

  @override
  String get loginPlayDownloads => 'Lire vos téléchargements';

  @override
  String signedOutDownloadsNote(String username) {
    return 'Vous êtes déconnecté. Tout ce que vous écoutez ici sera synchronisé avec $username à votre prochaine connexion.';
  }

  @override
  String get loginPasteLink => 'Coller le lien de connexion';

  @override
  String get loginPasteLinkHelp =>
      'Collez le lien complet de connexion que vous avez reçu. Traitez-le comme un mot de passe.';

  @override
  String get loginFailed => 'Échec de connexion';

  @override
  String get loginSsoFailed => 'La connexion SSO a échoué ou a été annulée';

  @override
  String get loginSsoAuthFailed =>
      'Échec de l\'authentification SSO. Veuillez réessayer.';

  @override
  String get loginRestoreFromBackup => 'Importer';

  @override
  String get loginInvalidBackupFile => 'Fichier de sauvegarde invalide';

  @override
  String get loginRestoreBackupTitle => 'Restaurer la sauvegarde ?';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return 'Tous les paramètres ainsi que $count compte(s) sauvegardé(s) seront restaurés. Vous serez connecté automatiquement.';
  }

  @override
  String get loginRestoreBackupNoAccounts =>
      'Tous les paramètres seront restaurés. Aucun compte n\'était inclus dans cette sauvegarde.';

  @override
  String get loginRestore => 'Restaurer';

  @override
  String loginRestoredAndSignedIn(String username) {
    return 'Paramètres restaurés, connecté en tant que $username';
  }

  @override
  String get loginSessionExpired =>
      'Paramètres restaurés. Session expirée - se connecter pour continuer.';

  @override
  String get loginSettingsRestored => 'Paramètres restaurés';

  @override
  String loginRestoreFailed(String error) {
    return 'Échec de la restauration : $error';
  }

  @override
  String get loginSavedAccounts => 'comptes enregistrés';

  @override
  String get libraryTitle => 'Bibliothèque';

  @override
  String get librarySearchBooksHint =>
      'Rechercher par livres, séries, auteurs, narrateurs ...';

  @override
  String get librarySearchShowsHint =>
      'Rechercher des séries et des épisodes...';

  @override
  String get libraryTabLibrary => 'Bibliothèque';

  @override
  String get libraryTabSeries => 'Séries';

  @override
  String get libraryTabAuthors => 'Auteurs';

  @override
  String get libraryTabNarrators => 'Narrateurs';

  @override
  String get libraryNoBooks => 'Aucun livre trouvé';

  @override
  String get libraryNoUnfinishedBooks => 'Aucun livre inachevé';

  @override
  String get libraryNoBooksInProgress => 'Aucun livre en cours de lecture';

  @override
  String get libraryNoFinishedBooks => 'Aucun livre achevé';

  @override
  String get libraryAllBooksStarted => 'Tous les livres ont été commencés';

  @override
  String get libraryNoDownloadedBooks => 'Aucun livre téléchargé';

  @override
  String get libraryNoSeriesFound => 'Aucune série trouvée';

  @override
  String get libraryNoBooksWithEbooks => 'Aucun livre avec eBooks';

  @override
  String get libraryNoBooksMissingMetadata =>
      'Cette métadonnée n\'est absente d\'aucun livre';

  @override
  String get libraryNoItemsMatchingFilter =>
      'Aucun élément ne correspond à ce filtre';

  @override
  String libraryNoBooksInGenre(String genre) {
    return 'Aucun livre du genre \"$genre\"';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return 'Aucun livre étiqueté « $tag »';
  }

  @override
  String get libraryClearFilter => 'Effacer le filtre';

  @override
  String get libraryNoAuthorsFound => 'Aucun auteur trouvé';

  @override
  String get libraryNoNarratorsFound => 'Aucun narrateur trouvé';

  @override
  String get libraryNoResults => 'Aucun résultat';

  @override
  String get librarySearchBooks => 'Livres';

  @override
  String get librarySearchShows => 'Séries';

  @override
  String get librarySearchEpisodes => 'Épisodes';

  @override
  String get librarySearchSeries => 'Séries';

  @override
  String get librarySearchAuthors => 'Auteurs';

  @override
  String get librarySearchTags => 'Tags';

  @override
  String get librarySearchGenres => 'Genres';

  @override
  String librarySeriesCount(int count) {
    return '$count séries';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count auteurs';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count narrateurs';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '$loaded/$total livres';
  }

  @override
  String get sort => 'Trier';

  @override
  String get filter => 'Filtrer';

  @override
  String get libraryViewGrid => 'Grille';

  @override
  String get libraryViewList => 'Liste';

  @override
  String get filterActive => 'Filtrer';

  @override
  String get name => 'Nom';

  @override
  String get title => 'Titre';

  @override
  String get author => 'Auteur';

  @override
  String get dateAdded => 'Date d\'ajout';

  @override
  String get numberOfBooks => 'Nombre de livres';

  @override
  String get sortTotalDuration => 'Durée totale';

  @override
  String get sortLastBookAdded => 'Dernier livre ajouté';

  @override
  String get sortLastBookUpdated => 'Dernier livre mis à jour';

  @override
  String get publishedYear => 'Année de publication';

  @override
  String get duration => 'Durée';

  @override
  String get random => 'Aléatoire';

  @override
  String get collapseSeries => 'Replier les séries';

  @override
  String get notFinished => 'Non terminé';

  @override
  String get inProgress => 'En cours';

  @override
  String get filterFinished => 'Fini';

  @override
  String get notStarted => 'Non commencé';

  @override
  String get downloaded => 'Téléchargé';

  @override
  String get hasEbook => 'A un eBook';

  @override
  String get noEbook => 'Aucun eBook';

  @override
  String get hasSupplementaryEbook => 'A un eBook supplémentaire';

  @override
  String get noSupplementaryEbook => 'Aucun eBook supplémentaire';

  @override
  String get noSeries => 'Pas de série';

  @override
  String get publishedDecade => 'Décennie de publication';

  @override
  String get tracks => 'Pistes';

  @override
  String get noTracks => 'Aucune piste';

  @override
  String get singleTrack => 'Piste unique';

  @override
  String get multipleTracks => 'Multiples pistes';

  @override
  String get abridged => 'Abrégé';

  @override
  String get issues => 'Problèmes';

  @override
  String get rssFeedOpen => 'Flux RSS ouvert';

  @override
  String get explicitContent => 'Explicite';

  @override
  String get missingMetadata => 'Métadonnées manquantes';

  @override
  String get genre => 'Genre';

  @override
  String get tag => 'Mot-clé';

  @override
  String get clearFilter => 'Supprimer le filtre';

  @override
  String get noGenresFound => 'Aucun genre trouvé';

  @override
  String get noTagsFound => 'Aucun mot-clé trouvé';

  @override
  String get asc => 'Croissant';

  @override
  String get desc => 'Décroissant';

  @override
  String get fileSize => 'Taille du fichier';

  @override
  String get lastUpdated => 'Dernière mise à jour';

  @override
  String get fileCreated => 'Fichier créé';

  @override
  String get lastModified => 'Dernière modification';

  @override
  String get authorFirstLast => 'Auteur (Prénom Nom)';

  @override
  String get authorLastFirst => 'Auteur (Nom, Prénom)';

  @override
  String get progressSort => 'Progression';

  @override
  String get dateStarted => 'Date de démarrage';

  @override
  String get dateFinished => 'Date de complétion';

  @override
  String get episodeCount => 'Nombre d\'épisodes';

  @override
  String get sequence => 'Séquence de séries';

  @override
  String get absorbingTitle => 'Lecture';

  @override
  String get absorbingStop => 'Stop';

  @override
  String get absorbingManageQueue => 'Gérer la file d\'attente';

  @override
  String get absorbingPanelPin => 'Garder ouvert à côté du lecteur';

  @override
  String get absorbingPanelUnpin => 'Flotter au-dessus du lecteur';

  @override
  String get miniPlayer => 'Mini lecteur';

  @override
  String get fullScreenWindow => 'Plein écran';

  @override
  String get fullScreenLeave => 'Quitter le plein écran';

  @override
  String get miniPlayerBack => 'Retour à Absorb';

  @override
  String get desktopAbsorbingQueueHint =>
      'Utilisez Ajouter à l\'Absorption sur un livre ou un épisode pour le placer ici. Les éléments sont lus dans cet ordre.';

  @override
  String get desktopUnknownAuthor => 'Auteur inconnu';

  @override
  String get desktopMute => 'Couper le son';

  @override
  String get desktopUnmute => 'Rétablir le son';

  @override
  String desktopVolumePercent(int percent) {
    return 'Volume $percent pour cent';
  }

  @override
  String get desktopReplaceCovers => 'Remplacer les couvertures';

  @override
  String get desktopReplaceDetails => 'Remplacer les détails';

  @override
  String get workspaceAccount => 'Compte';

  @override
  String get workspaceDeselect => 'Désélectionner';

  @override
  String get workspaceSmallerCovers => 'Couvertures plus petites';

  @override
  String get workspaceBiggerCovers => 'Couvertures plus grandes';

  @override
  String get workspaceKeepSidebarOpen => 'Garder la barre latérale ouverte';

  @override
  String get workspaceUnpinSidebar => 'Détacher la barre latérale';

  @override
  String get workspaceSmartScope => 'Smart Scope';

  @override
  String get absorbingDone => 'Fait';

  @override
  String get absorbingNoDownloadedEpisodes => 'Aucun épisode téléchargé';

  @override
  String get absorbingNoDownloadedBooks => 'Aucun livre téléchargé';

  @override
  String get absorbingNothingPlayingYet => 'Rien en cours de lecture';

  @override
  String get absorbingNothingAbsorbingYet => 'Rien d\'absorbé pour le moment';

  @override
  String get absorbingDownloadEpisodesToListen =>
      'Télécharger les épisodes pour les écouter hors ligne';

  @override
  String get absorbingDownloadBooksToListen =>
      'Télécharger les livres pour les écouter hors ligne';

  @override
  String get absorbingStartEpisodeFromShows =>
      'Démarrer un épisode depuis l\'onglet Séries';

  @override
  String get absorbingStartBookFromLibrary =>
      'Démarrer un livre depuis l\'onglet Bibliothèque';

  @override
  String get carModeTitle => 'Mode Auto';

  @override
  String get carModeNoBookLoaded => 'Aucun livre chargé';

  @override
  String get carModeBookLabel => 'Livre';

  @override
  String get carModeChapterLabel => 'Chapitre';

  @override
  String get carModeBookmarkDefault => 'Signet';

  @override
  String get carModeBookmarkAdded => 'Signet ajouté';

  @override
  String get downloadsTitle => 'Téléchargements';

  @override
  String get downloadsCancelSelection => 'Annuler la sélection';

  @override
  String get downloadsSelect => 'Sélectionner';

  @override
  String get downloadsNoDownloads => 'Aucun téléchargement';

  @override
  String get downloadsDownloading => 'Téléchargement';

  @override
  String get downloadsQueued => 'En file d\'attente';

  @override
  String get downloadsCompleted => 'Terminé';

  @override
  String get downloadsEbooks => 'Ebooks';

  @override
  String get downloadsWaiting => 'En attente...';

  @override
  String get downloadsCancel => 'Annuler';

  @override
  String get downloadsDelete => 'Supprimer';

  @override
  String downloadsDeleteCount(int count) {
    return 'Supprimer $count téléchargement(s) ?';
  }

  @override
  String get downloadsFreeUpSpace => 'Libérer de l\'espace';

  @override
  String get downloadsPickFinished => 'Terminés';

  @override
  String get downloadsPickUnopened => 'Pas ouverts depuis un mois';

  @override
  String get downloadsPickLarge => 'Plus de 500 Mo';

  @override
  String get downloadsDeleteContent =>
      'Les fichiers téléchargés seront supprimés de cet appareil.';

  @override
  String downloadsDeletedCount(int count) {
    return '$count téléchargement(s) supprimés';
  }

  @override
  String get downloadsRemoveTitle => 'Retirer le téléchargement ?';

  @override
  String downloadsRemoveContent(String title) {
    return 'Supprimer \"$title\" de cet appareil ?';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '\"$title\" supprimé';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return 'Impossible de télécharger \"$title\" : un de ses fichiers n\'est pas sur le serveur. Un scan de la bibliothèque peut régler ça.';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return 'Impossible de télécharger \"$title\" : pas assez d\'espace de stockage';
  }

  @override
  String downloadFailedPermission(String title) {
    return 'Impossible de télécharger \"$title\" : vérifiez l\'emplacement de téléchargement dans les Paramètres';
  }

  @override
  String downloadFailedGeneric(String title) {
    return 'Impossible de télécharger \"$title\"';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get bookmarksTitle => 'Tous les signets';

  @override
  String get bookmarksTabBookmarks => 'Signets';

  @override
  String get bookmarksTabHighlights => 'Temps forts';

  @override
  String get highlightOpenInBook => 'Ouvrir dans le livre';

  @override
  String get bookmarksTabWords => 'Mots';

  @override
  String get wordsEmpty =>
      'Les mots que vous cherchez pendant la lecture sont gardés ici.';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Réviser $count mots',
      one: 'Réviser 1 mot',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => 'Réviser les mots';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mots restants',
      one: '1 mot restant',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => 'Tout est révisé';

  @override
  String get wordsShowMeaning => 'Voir la définition';

  @override
  String get wordsForgot => 'Oublié';

  @override
  String get wordsGotIt => 'Je sais';

  @override
  String get wordsSave => 'Enregistrer le mot';

  @override
  String get wordsRemoveFromSaved => 'Retirer des mots enregistrés';

  @override
  String wordsRemoved(String word) {
    return '\"$word\" retiré';
  }

  @override
  String get highlightDeleteAction => 'Supprimer le temps fort';

  @override
  String get highlightDeleted => 'Temps fort supprimé';

  @override
  String highlightsDeleteCount(int count) {
    return 'Supprimer les $count temps fort(s) ?';
  }

  @override
  String highlightsDeletedCount(int count) {
    return 'Supprimer les $count temps fort(s)';
  }

  @override
  String get quoteShareTitle => 'Partager la citation';

  @override
  String get quoteShareAction => 'Partager';

  @override
  String get quoteShareFailed => 'Impossible de créer l\'image de la citation';

  @override
  String get quoteShapePortrait => 'Portrait';

  @override
  String get quoteShapeSquare => 'Carré';

  @override
  String get quoteShapeStory => 'Histoire';

  @override
  String get quoteStyleBlur => 'Flouté';

  @override
  String get quoteStyleDim => 'Estompé';

  @override
  String get quoteStyleNone => 'Couverture simple';

  @override
  String get quoteTextLight => 'Texte clair';

  @override
  String get quoteTextDark => 'Texte foncé';

  @override
  String get quoteFieldTitle => 'Titre';

  @override
  String get quoteFieldDetail => 'Détails';

  @override
  String get quoteFieldDetailHint => 'Auteur, chapitre, page, qui l\'a dit';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => 'Annuler la sélection';

  @override
  String get bookmarksSortedByNewest => 'Plus récents d\'abord';

  @override
  String get bookmarksSortedByPosition => 'Triés par position';

  @override
  String get bookmarksSelect => 'Sélectionner';

  @override
  String get bookmarksNoBookmarks => 'Aucun signet pour l\'instant';

  @override
  String get bookmarksSearchHint => 'Rechercher dans les signets';

  @override
  String get bookmarksNoMatches =>
      'Aucun signet ne correspond à votre recherche';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Téléchargement de $count livres',
      one: 'Téléchargement de 1 livre',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => 'Déjà téléchargé';

  @override
  String bookmarksDeleteCount(int count) {
    return 'Supprimer $count signet(s) ?';
  }

  @override
  String get bookmarksDeleteContent => 'Cette opération est irréversible.';

  @override
  String bookmarksDeletedCount(int count) {
    return '$count signet(s) supprimé(s)';
  }

  @override
  String get bookmarksJumpTitle => 'Aller au signet ?';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '\"$title\" à $position\ndans $bookTitle';
  }

  @override
  String get bookmarksJump => 'Allez à';

  @override
  String get bookmarksNotConnected => 'Non connecté au serveur';

  @override
  String get bookmarksCouldNotLoad => 'Impossible de charger le livre';

  @override
  String bookmarksSelectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get statsTitle => 'Vos statistiques';

  @override
  String get statsCouldNotLoad => 'Échec du chargement des statistiques';

  @override
  String get statsTotalListeningTime => 'TEMPS TOTAL D\'ÉCOUTE';

  @override
  String get statsHoursUnit => 'h';

  @override
  String get statsMinutesUnit => 'm';

  @override
  String get statsSecondsUnit => 's';

  @override
  String statsDaysOfAudio(String days) {
    return 'C\'est $days jours d\'audio';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return 'C\'est $hours d\'audio';
  }

  @override
  String get statsToday => 'Aujourd\'hui';

  @override
  String get statsThisWeek => 'Cette semaine';

  @override
  String get statsThisMonth => 'Ce mois-ci';

  @override
  String get statsActivity => 'Activité';

  @override
  String get statsCurrentStreak => 'Série actuelle';

  @override
  String get statsBestStreak => 'Meilleure série';

  @override
  String get statsFinished => 'Terminé';

  @override
  String get statsBooksFinished => 'Livres';

  @override
  String get statsEpisodesFinished => 'Épisodes';

  @override
  String get statsBooksThisYear => 'Livres cette année';

  @override
  String get statsEpisodesThisYear => 'Épisodes cette année';

  @override
  String get statsRemoveFromYearTitle => 'Retirer de cette année';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return 'La date de fin sera toujours $date sur le serveur. Cela ne supprime que \"$title\" de votre liste des livres Absorb cette année.';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return 'La date de fin reste sur le serveur. Cela retire seulement « $title » de votre liste Absorb des livres lus cette année.';
  }

  @override
  String get statsRemovedFromYear => 'Retiré de cette année';

  @override
  String get statsAddBackToYearTitle => 'Ajouter de nouveau à cette année';

  @override
  String statsAddBackToYearBody(String title) {
    return 'Ajouter «$title» à votre liste des livres Absorb de cette année?';
  }

  @override
  String get statsAddBack => 'Ajouter à nouveau';

  @override
  String get statsAddedBackToYear => 'Ajouté de nouveau à cette année';

  @override
  String get statsHiddenFromYear => 'Masqué dans cette année';

  @override
  String get statsNothingHidden => 'Rien de masqué';

  @override
  String get settingsCustomizeStats => 'Personnaliser les statistiques';

  @override
  String get statsGoalTitle => 'Objectif d\'écoute';

  @override
  String get statsGoalOff => 'Désactivé';

  @override
  String get statsGoalDaily => 'Quotidien';

  @override
  String get statsGoalWeekly => 'Hebdomadaire';

  @override
  String get statsGoalMonthly => 'Mensuel';

  @override
  String get statsGoalTarget => 'Objectif';

  @override
  String get statsGoalEnterTitle => 'Définir l\'objectif';

  @override
  String get statsGoalEnterTimeHint => 'Minutes ou h:mm';

  @override
  String statsBooksShort(int count) {
    return '$count livres';
  }

  @override
  String get statsBookChallengeTitle => 'Défi de lecture';

  @override
  String get statsBookChallengeDesc => 'Livres à terminer cette année';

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
  String get statsDailyGoal => 'Objectif quotidien';

  @override
  String get statsWeeklyGoal => 'Objectif hebdomadaire';

  @override
  String get statsMonthlyGoal => 'Objectif mensuel';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done de $target livres';
  }

  @override
  String get statsGoalReached => 'Objectif atteint';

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
  String get statsChartTitle => 'Graphique d\'écoute';

  @override
  String get statsChartBar => 'Histogrammes';

  @override
  String get statsChartLine => 'Ligne';

  @override
  String get statsChartHeatmap => 'Heatmap';

  @override
  String get statsChartDays7 => '7 jours';

  @override
  String get statsChartDays30 => '30 jours';

  @override
  String get statsLast30Days => '30 derniers jours';

  @override
  String get statsThisYearTitle => 'Cette année';

  @override
  String get statsSectionsTitle => 'Sections';

  @override
  String get statsSectionTimePeriods => 'Périodes';

  @override
  String get statsHeatmapLess => 'Moins';

  @override
  String get statsHeatmapMore => 'Plus';

  @override
  String get statsDayOfWeek => 'Moyenne par jour de la semaine';

  @override
  String get statsTimeSavedLabel => 'Enregistré par vitesse';

  @override
  String statsTimeSavedSince(String date) {
    return 'depuis le $date';
  }

  @override
  String get statsTimeSavedReset => 'Remise à zéro du temps gagné';

  @override
  String get statsTimeSavedResetConfirm =>
      'Le temps gagné commencera à compter de nouveau à partir d\'aujourd\'hui.';

  @override
  String get statsTimeSavedResetDone => 'Remise à zéro du temps gagné';

  @override
  String statsOnPaceFor(int count) {
    return 'Bon rythme pour $count livres';
  }

  @override
  String get statsDaysActive => 'Nombre de jours actifs';

  @override
  String get statsDailyAverage => 'Moyenne quotidienne';

  @override
  String get statsLast7Days => '7 derniers jours';

  @override
  String get statsMostListened => 'Les plus écoutées';

  @override
  String get statsRecentSessions => 'Sessions récentes';

  @override
  String get appShellHomeTab => 'Accueil';

  @override
  String get appShellLibraryTab => 'Bibliothèque';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Finished on another device';

  @override
  String get appShellAbsorbingTab => 'Absorption';

  @override
  String get appShellStatsTab => 'Stats';

  @override
  String get appShellSettingsTab => 'Paramètres';

  @override
  String get appShellDiscoverTab => 'Découvrir';

  @override
  String get appShellShowsTab => 'Séries';

  @override
  String get appShellPodcastsTab => 'Podcasts';

  @override
  String get libraryTabEpisodes => 'Épisodes';

  @override
  String get filterAllEpisodes => 'Tous';

  @override
  String get filterUnplayed => 'Non lus';

  @override
  String get episodeFeedEmpty => 'Aucun épisode ne correspond à ce filtre';

  @override
  String get podcastFilterUpNext => 'Suivant';

  @override
  String get podcastFilterNew => 'Nouveau';

  @override
  String get settingsPodcastTab => 'Onglet Podcasts';

  @override
  String get settingsPodcastTabDesc =>
      'Donner à une bibliothèque de podcast son propre onglet dans la barre du bas';

  @override
  String get settingsPodcastTabLibrary =>
      'Bibliothèque pour l\'onglet podcasts';

  @override
  String get settingsStatsTab => 'Onglet Stats';

  @override
  String get settingsStatsTabDesc =>
      'Garder les Stats dans la barre du bas. Désactivez pour gagner de la place sur un petit écran';

  @override
  String get settingsOpenStats => 'Ouvrir les Stats';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle =>
      'Verre iOS pour la barre d\'onglets, les pastilles de la bibliothèque et les messages';

  @override
  String get materialExpressiveLabel => 'Material 3 Expressive';

  @override
  String get materialExpressiveSubtitle =>
      'Des formes ludiques pour la barre d\'onglets, le bouton de lecture et les interrupteurs';

  @override
  String get settingsMergeImpliedByPodcastTab =>
      'Toujours allumé lorsque l\'onglet Podcasts est activé';

  @override
  String get settingsEpisodeNotifs => 'Paramètres des notifications';

  @override
  String get settingsEpisodeNotifsDesc =>
      'Nouveaux épisodes de podcast et versions à venir de livres, vérifiés en arrière-plan';

  @override
  String get notifIntervalOff => 'Désactivé';

  @override
  String notifIntervalMinutes(int n) {
    return 'Toutes les $n minutes';
  }

  @override
  String get notifIntervalHour => 'Toutes les heures';

  @override
  String notifIntervalHours(int n) {
    return 'Toutes les $n heures';
  }

  @override
  String get settingsBatteryUnrestricted =>
      'Autoriser l\'utilisation sans restriction de la batterie';

  @override
  String get settingsBatteryUnrestrictedDesc =>
      'Empêche le système de mettre en pause les vérifications d\'arrière-plan sur certains téléphones';

  @override
  String get appShellPressBackToExit => 'Appuyez à nouveau pour quitter';

  @override
  String get settingsTitle => 'Paramètres';

  @override
  String get sectionAppearance => 'Apparence';

  @override
  String get appIconLabel => 'Icône de l\'app';

  @override
  String get appIconClassic => 'Classique';

  @override
  String get appIconAurora => 'Aurore';

  @override
  String get appIconLight => 'Clair';

  @override
  String get appIconTeal => 'Sarcelle';

  @override
  String get appIconBlue => 'Bleu';

  @override
  String get appIconSky => 'Ciel';

  @override
  String get appIconPurple => 'Violet';

  @override
  String get appIconPink => 'Rose';

  @override
  String get appIconRed => 'Rouge';

  @override
  String get appIconOrange => 'Orange';

  @override
  String get appIconYellow => 'Jaune';

  @override
  String get appIconGreen => 'Vert';

  @override
  String get appIconFailed => 'Impossible de changer l\'icône de l\'app';

  @override
  String get appIconAndroidNote =>
      'Votre lanceur peut mettre un moment à afficher la nouvelle icône, et il faudra peut-être remettre le raccourci Absorb sur l\'écran d\'accueil.';

  @override
  String get languageLabel => 'Langage';

  @override
  String get languageSystemDefault => 'Valeurs par défaut du système';

  @override
  String get languageHelpTranslateInvite =>
      'Vous souhaitez aider à traduire Absorb ?';

  @override
  String get themeLabel => 'Thème';

  @override
  String get themeDark => 'Sombre';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => 'Clair';

  @override
  String get themeAuto => 'Auto';

  @override
  String get colorSourceLabel => 'Source de couleur';

  @override
  String get colorSourceCoverDescription =>
      'Les couleurs de l\'application suivent la couverture du livre en cours de lecture';

  @override
  String get colorSourceWallpaperDescription =>
      'Les couleurs de l\'application suivent votre fond d\'écran système';

  @override
  String get colorSourceWallpaper => 'Fond d\'écran';

  @override
  String get colorSourceNowPlaying => 'Lecture en cours';

  @override
  String get colorSourceDynamic => 'Dynamique';

  @override
  String get colorSourceManual => 'Manuel';

  @override
  String get colorSourceManualDescription =>
      'Utilisez une couleur fixe de l\'application que vous choisissez ci-dessous';

  @override
  String get colorSourceCustom => 'Personnalisée';

  @override
  String get useColorEverywhereLabel => 'Utiliser cette couleur partout';

  @override
  String get useColorEverywhereSubtitle =>
      'Colorer aussi les pages de détail des livres et la carte du lecteur avec ta couleur définie plutôt qu’avec la couverture de chaque livre';

  @override
  String get flatBackgroundLabel => 'Arrière-plan plat';

  @override
  String get flatBackgroundSubtitle =>
      'Supprime le dégradé d’arrière‑plan. Noir pur en mode sombre pour les écrans OLED.';

  @override
  String get appStyleLabel => 'Style';

  @override
  String get appStyleGlow => 'Halo';

  @override
  String get appStyleTonal => 'Tonal';

  @override
  String get appStyleFlat => 'Plat';

  @override
  String get appStyleGlowDescription =>
      'Pages grises avec un doux halo de couleur en haut';

  @override
  String get appStyleTonalDescription =>
      'Les pages, les barres et les panneaux prennent tous la couleur';

  @override
  String get tonalStrengthLabel => 'Intensité du tonal';

  @override
  String get windowBackground => 'Arrière-plan de la fenêtre';

  @override
  String get windowBackgroundSubtitle =>
      'Ce qui apparaît derrière la barre latérale, la barre de titre et la barre de lecture';

  @override
  String get windowBackgroundSolid => 'Uni';

  @override
  String get windowBackgroundMica => 'Mica';

  @override
  String get windowBackgroundFrosted => 'Dépoli';

  @override
  String get popupLook => 'Fenêtres et panneaux';

  @override
  String get popupLookSubtitle =>
      'Dépoli floute ce qui se trouve derrière les fenêtres, la barre latérale et l\'en-tête de la bibliothèque';

  @override
  String get einkModeLabel => 'Mode encre électronique';

  @override
  String get einkModeSubtitle =>
      'Noir et blanc avec contraste élevé, sans animation, fait pour les écrans à encre électronique';

  @override
  String get einkModeIntroBody =>
      'Conçu pour les écrans d\'encre électronique. L\'application passe à un aspect noir et blanc plat avec un contraste élevé, les animations sont désactivées, la carte de lecture perd son arrière-plan et la connexion au serveur en direct reste désactivée pour économiser la batterie. La lecture et la progression continuent de se synchroniser normalement. Vos paramètres d\'apparence sont conservés et sont réactivés lorsque vous désactivez cette fonction.';

  @override
  String get einkModeIntroConfirm => 'Activer';

  @override
  String get backgroundIntensityLabel => 'Intensité de l\'arrière-plan';

  @override
  String get startScreenLabel => 'Écran d\'accueil';

  @override
  String get startScreenSubtitle =>
      'Quel onglet ouvrir au lancement de l\'application';

  @override
  String get startScreenHome => 'Accueil';

  @override
  String get startScreenLibrary => 'Bibliothèque';

  @override
  String get startScreenAbsorb => 'Absorb';

  @override
  String get startScreenStats => 'Stats';

  @override
  String get animationsLabel => 'Animations';

  @override
  String get animationsDefault => 'Par défaut';

  @override
  String get animationsFaster => 'Plus rapides';

  @override
  String get animationsOff => 'Désactivées';

  @override
  String get animationsDefaultSubtitle =>
      'Les pages glissent et les cartes s\'agrandissent et se retournent';

  @override
  String get animationsFasterSubtitle =>
      'Les mêmes mouvements en deux fois moins de temps environ';

  @override
  String get animationsOffSubtitle => 'Tout s\'ouvre et change instantanément';

  @override
  String get hapticFeedback => 'Retour haptique';

  @override
  String get hapticFeedbackOnSubtitle =>
      'Une légère vibration quand vous appuyez ou faites glisser';

  @override
  String get hapticFeedbackOffSubtitle =>
      'Aucune vibration quand vous appuyez ou faites glisser';

  @override
  String get rectangleBookCovers => 'Couvertures de livres rectangulaires';

  @override
  String get progressTextSize => 'Taille du texte de la progression';

  @override
  String get rectangleBookCoversOnSubtitle =>
      'Les couvertures s\'affichent au format 2:3';

  @override
  String get rectangleBookCoversOffSubtitle => 'Les couvertures sont carrées';

  @override
  String get coverSize => 'Taille de la couverture';

  @override
  String get coverSizeSubtitle =>
      'Nombre de couvertures rentrant dans la grille de la bibliothèque';

  @override
  String get coverSizeSmall => 'Petit';

  @override
  String get coverSizeMedium => 'Moyen';

  @override
  String get coverSizeLarge => 'Grand';

  @override
  String get sectionAbsorbingCards => 'Cartes d\'absorption';

  @override
  String get fullScreenPlayer => 'Lecteur plein écran';

  @override
  String get fullScreenPlayerOnSubtitle =>
      'Activé - livres ouverts en plein écran lors de la lecture';

  @override
  String get fullScreenPlayerOffSubtitle => 'Stop - jouer dans la vue carte';

  @override
  String get fullBookScrubber => 'Barre de progression pour le livre complet';

  @override
  String get fullBookScrubberOnSubtitle =>
      'Activé - curseur de recherche sur tout le livre';

  @override
  String get fullBookScrubberOffSubtitle =>
      'Désactivé - barre de progression uniquement';

  @override
  String get cardScrubbers => 'Barres de lecture pour les cartes';

  @override
  String get cardScrubbersBoth => 'Les deux';

  @override
  String get cardScrubbersChapter => 'Chapitre';

  @override
  String get cardScrubbersLocked => 'Verrouillé';

  @override
  String get cardScrubbersBothSubtitle =>
      'Les barres de livre et de chapitre peuvent positionner la lecture';

  @override
  String get cardScrubbersChapterSubtitle =>
      'Seul la barre de chapitre peut positionner la lecture';

  @override
  String get cardScrubbersLockedSubtitle =>
      'La progression est affichée sans positionnement possible';

  @override
  String get bookBarChapterMarks => 'Repères de chapitre';

  @override
  String get bookBarChapterMarksSubtitle =>
      'Afficher où se termine chaque chapitre sur la barre de progression du livre';

  @override
  String get cardControlShapes => 'Formes autour des commandes';

  @override
  String get cardControlShapesSubtitle =>
      'Placer une forme derrière les boutons de saut et de chapitre sur la carte';

  @override
  String get cardTitleUnderCover => 'Titre sous la couverture';

  @override
  String get cardTitleUnderCoverSubtitle =>
      'Afficher le titre et l\'auteur sur la carte, sous la couverture';

  @override
  String get chapterButtonsOnBar =>
      'Boutons de chapitre sur la barre de chapitre';

  @override
  String get chapterButtonsOnBarSubtitle =>
      'Placer le chapitre précédent et suivant aux extrémités de la barre de chapitre';

  @override
  String get chapterButtonsOnBarHint =>
      'Faire de la place pour les boutons de saut';

  @override
  String get chapterButtonsOnBarHintSubtitle =>
      'Les boutons de chapitre peuvent se placer aux extrémités de la barre de chapitre à la place';

  @override
  String get chapterButtonsOnBarHintAction => 'Les déplacer';

  @override
  String get speedAdjustedTime => 'Temps ajusté à la vitesse';

  @override
  String get speedAdjustedTimeOnSubtitle =>
      'Activé - tous les temps reflètent votre vitesse de lecture';

  @override
  String get speedAdjustedTimeOffSubtitle =>
      'Désactivé - affichage de la durée audio brute';

  @override
  String get buttonLayout => 'Disposition des boutons';

  @override
  String get buttonLayoutSubtitle =>
      'Comment les boutons d\'action sont disposés sur la carte';

  @override
  String get whenAbsorbed => 'Quand absorbé';

  @override
  String get whenAbsorbedInfoTitle => 'Quand absorbé';

  @override
  String get whenAbsorbedInfoContent =>
      'Contrôle ce qu’il arrive à une carte « en cours d’absorption » quand tu termines un livre ou un épisode.\n\nLes cartes terminées sont automatiquement retirées de ton écran Absorbing.';

  @override
  String get whenAbsorbedSubtitle =>
      'Ce qui arrive à la carte d’absorption quand un livre ou un épisode se termine';

  @override
  String get whenAbsorbedShowOverlay => 'Afficher la superposition';

  @override
  String get whenAbsorbedAutoRelease => 'Libération automatique';

  @override
  String get mergeLibraries => 'Page d\'Absorption unifiée';

  @override
  String get mergeLibrariesInfoTitle => 'Page d\'Absorption unifiée';

  @override
  String get mergeLibrariesInfoContent =>
      'Quand activé, l’écran Absorbing affiche tous vos livres et podcasts en cours, provenant de toutes vos bibliothèques, dans une seule vue. Quand désactivé, il n’affiche que les éléments de la bibliothèque que vous avez actuellement sélectionnée.';

  @override
  String get mergeLibrariesOnSubtitle =>
      'La page d\'absorption affiche les éléments de toutes les bibliothèques';

  @override
  String get mergeLibrariesOffSubtitle =>
      'La page d\'Absorption ne montre que la bibliothèque actuelle';

  @override
  String get queueMode => 'Mode file d\'attente';

  @override
  String get queueModeInfoTitle => 'Mode file d\'attente';

  @override
  String get queueModeInfoOff => 'Désactivé';

  @override
  String get queueModeInfoOffDesc =>
      'La lecture s\'arrête à la fin du livre ou de l\'épisode en cours.';

  @override
  String get queueModeInfoManual => 'File d\'attente manuelle';

  @override
  String get queueModeInfoManualDesc =>
      'Vos cartes d\'absorption agissent comme une liste de lecture. Quand l\'une se termine, la prochaine carte non terminée se lance automatiquement. Ajoutez des éléments avec le bouton \"Ajouter à l\'Absorbation\" sur un livre ou un épisode et réorganisez à partir de l\'écran d\'absorption.';

  @override
  String get queueModeOff => 'Désactivé';

  @override
  String get queueModeManual => 'Manuel';

  @override
  String get queueModeAuto => 'Auto';

  @override
  String get queueModePlaylist => 'Liste de lecture';

  @override
  String get queueModeCollection => 'Collection';

  @override
  String get queueModeInfoPlaylist => 'File d\'attente de la playlist';

  @override
  String get queueModeInfoPlaylistDesc =>
      'Lit les éléments dans l’ordre depuis une playlist choisie, en sautant tout ce qui est déjà terminé. S’arrête à la fin de la liste.';

  @override
  String get queuePlaylistPickerTitle => 'Choisir une playlist';

  @override
  String get queuePlaylistNone => 'Aucune playlist sélectionnée';

  @override
  String queuePlaylistActiveLabel(String name) {
    return 'Playlist : $name';
  }

  @override
  String get queueModePlaylistHint =>
      'Démarrez une file de lecture en ouvrant une playlist depuis la page d’accueil.';

  @override
  String get exit => 'Quitter';

  @override
  String upNext(String label) {
    return 'Suivant : $label';
  }

  @override
  String get nothingUpNext => 'Rien à venir';

  @override
  String get showUpNextLabel => 'Afficher le suivant sur la page d\'absorption';

  @override
  String get openSeries => 'Ouvrir la série';

  @override
  String get openPlaylist => 'Ouvrir une liste de lecture';

  @override
  String get openCollection => 'Ouvrir la collection';

  @override
  String get playlistPlayAction => 'Lire la playlist';

  @override
  String get playlistAllFinished => 'Tous les terminés';

  @override
  String get queueModeBooks => 'Livres';

  @override
  String get queueModePodcasts => 'Podcasts';

  @override
  String get autoDownloadQueue => 'File de téléchargement automatique';

  @override
  String get autoDownloadThisSeriesLabel =>
      'Télécharger automatiquement cette série';

  @override
  String get autoDownloadThisShowLabel =>
      'Télécharger automatiquement ce podcast';

  @override
  String get autoDownloadThisPlaylistLabel =>
      'Télécharger automatiquement cette playlist';

  @override
  String get autoDownloadThisCollectionLabel =>
      'Télécharger automatiquement cette collection';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return 'Garder les $count prochains éléments téléchargés';
  }

  @override
  String get autoDownloadQueueOffSubtitle =>
      'Désactivé - téléchargements manuels uniquement';

  @override
  String get sectionPlayback => 'Lecture';

  @override
  String get sectionMediaControls => 'Contrôles multimédia';

  @override
  String get defaultSpeed => 'Vitesse par défaut';

  @override
  String get defaultSpeedSubtitle =>
      'Les nouveaux livres commencent à cette vitesse — chacun mémorise ensuite sa propre vitesse';

  @override
  String get skipBack => 'Reculer';

  @override
  String get skipForward => 'Avancer';

  @override
  String get iosLockScreenSkipHint =>
      'L\'écran de verrouillage n\'affiche que les nombres pour lesquels iOS a des icônes (5, 10, 15, 30, 45, 60, 75, 90). Les autres valeurs affichent + sur le bouton mais sautent quand même selon votre réglage.';

  @override
  String get longSkipButtons => 'Boutons de saut long';

  @override
  String get longSkipButtonsOnSubtitle =>
      'Activé - le lecteur affiche une seconde paire de sauts plus grands';

  @override
  String get longSkipButtonsOffSubtitle =>
      'Désactivé - juste les boutons de saut normaux';

  @override
  String get longSkipBack => 'Retour en arrière long';

  @override
  String get longSkipForward => 'Saut vers l\'avant long';

  @override
  String get coverShapeDefault => 'Défaut';

  @override
  String get coverShapeSquare => 'Carré';

  @override
  String get coverShapeRectangle => 'Rectangle';

  @override
  String get coverShapeLabel => 'Forme de couverture';

  @override
  String get showSubtitles => 'Afficher les sous-titres';

  @override
  String get showSubtitlesOnSubtitle =>
      'Les sous-titres s\'affichent sous les titres de livres dans la bibliothèque et l\'accueil';

  @override
  String get showSubtitlesOffSubtitle =>
      'Désactivé - sous-titres uniquement sur la fiche de détails du livre';

  @override
  String get subtitleVisibilityLabel => 'Sous-titres';

  @override
  String get subtitleVisibilityDefault => 'Par défaut';

  @override
  String get subtitleVisibilityShow => 'Afficher';

  @override
  String get subtitleVisibilityHide => 'Cacher';

  @override
  String currentLibrarySettingsTitle(String name) {
    return 'Bibliothèque actuelle : $name';
  }

  @override
  String get currentLibrarySkipOverride => 'Longueurs de saut personnalisées';

  @override
  String get currentLibrarySkipOverrideOnSubtitle =>
      'Activé - cette bibliothèque utilise ses propres longueurs de saut';

  @override
  String get currentLibrarySkipOverrideOffSubtitle =>
      'Désactivé - cette bibliothèque utilise les longueurs de saut globales';

  @override
  String get currentLibrarySpeedOverride => 'Vitesse par défaut personnalisée';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      'Activé - les nouveaux éléments de cette bibliothèque démarrent à leur propre vitesse';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      'Désactivé - les nouveaux éléments de cette bibliothèque démarrent à la vitesse par défaut globale';

  @override
  String get currentLibrarySpeed => 'Vitesse par défaut';

  @override
  String get currentLibrarySkipBack => 'Reculer';

  @override
  String get currentLibrarySkipForward => 'Avancer';

  @override
  String get chapterProgressInNotification =>
      'Progression du chapitre dans les notifications & Android Auto';

  @override
  String get chapterProgressOnSubtitle =>
      'Activé - notification & Android Auto montrent la progression du chapitre';

  @override
  String get chapterProgressOffSubtitle =>
      'Désactivé - ils montrent la progression du livre complet';

  @override
  String get chapterProgressInNotificationIos =>
      'Progression du chapitre sur l\'écran de verrouillage & CarPlay';

  @override
  String get chapterProgressOnSubtitleIos =>
      'Activé - l\'écran de verrouillage & CarPlay montrent la progression du chapitre';

  @override
  String get chapterProgressInNowPlayingBar =>
      'Progression du chapitre dans la barre de lecture';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle =>
      'Activé - le lecteur du bas affiche la progression du chapitre en cours';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle =>
      'Désactivé - le lecteur du bas affiche la progression de tout le livre';

  @override
  String get nowPlayingText => 'Texte en cours de lecture';

  @override
  String get nowPlayingTextSubtitle =>
      'Choisissez ce qu\'affichent les commandes multimédias sur chaque ligne';

  @override
  String get nowPlayingTopLine => 'Première ligne';

  @override
  String get nowPlayingSecondLine => 'Deuxième ligne';

  @override
  String get nowPlayingNotShown => 'Non affiché';

  @override
  String get nowPlayingTopLineRequired =>
      'La première ligne a besoin d\'au moins un élément';

  @override
  String get nowPlayingPieceChapter => 'Chapitre';

  @override
  String get nowPlayingPieceTitle => 'Titre du livre';

  @override
  String get nowPlayingPieceNarrator => 'Narrateur';

  @override
  String get nowPlayingPieceSeries => 'Séries';

  @override
  String get nowPlayingPiecePercent => 'Pourcentage du livre';

  @override
  String get nowPlayingPieceChapterNumber => 'Numéro de chapitre';

  @override
  String get nowPlayingPieceTimeLeft => 'Temps restant';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return 'Ch. $number/$total';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return '$time restant';
  }

  @override
  String get bookDockBadgePending => 'En attente';

  @override
  String get bookDockBadgeExtracting => 'Lecture du fichier';

  @override
  String get bookDockBadgeFetching => 'Recherche en cours';

  @override
  String get bookDockBadgeError => 'Erreur';

  @override
  String get bookDockNeedsReview => 'À vérifier';

  @override
  String get bookDockNoMatch => 'Aucune correspondance';

  @override
  String get bookDockApplied => 'Appliqué';

  @override
  String get bookDockNotApplied => 'Détails trouvés non utilisés';

  @override
  String get bookDockNoDestination => 'Aucune destination définie';

  @override
  String get bookDockNoAuthor => 'Aucun auteur pour le moment';

  @override
  String get bookDockLookUpAgain => 'Chercher à nouveau';

  @override
  String get bookDockLookingUp => 'Nouvelle recherche des détails';

  @override
  String get bookDockLookUpFailed => 'Impossible de rechercher les détails';

  @override
  String get bookDockProposedChanges => 'Modifications proposées';

  @override
  String get bookDockNoChanges =>
      'Aucun détail trouvé en ligne pour l\'instant';

  @override
  String get bookDockStillReading => 'Le serveur lit encore ce fichier';

  @override
  String get bookDockRoleBook => 'Livre';

  @override
  String get bookDockRoleCover => 'Couverture';

  @override
  String get bookDockRoleMetadata => 'Métadonnées';

  @override
  String get bookDockRoleExtra => 'Extra';

  @override
  String get bookDockFieldTitle => 'Titre';

  @override
  String get bookDockFieldSubtitle => 'Sous-titre';

  @override
  String get bookDockFieldAuthors => 'Auteurs';

  @override
  String get bookDockFieldSeries => 'Série';

  @override
  String get bookDockFieldPublisher => 'Éditeur';

  @override
  String get bookDockFieldYear => 'Année';

  @override
  String get bookDockFieldLanguage => 'Langue';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '$percent% de correspondance';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return 'Va dans $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count champs',
      one: '1 champ',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers dans cette entrée',
      one: 'Fichier de cette entrée',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return 'Ajouté le $date';
  }

  @override
  String get bookDockAddToLibrary => 'Ajouter à la bibliothèque';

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
  String get bookDockUseFound => 'Utiliser les détails trouvés';

  @override
  String get bookDockRemoveTitle => 'Retirer de Book Dock ?';

  @override
  String get bookDockRemoveFailed => 'Impossible de retirer ce fichier';

  @override
  String get bookDockPickLibrary => 'Ajouter à quelle bibliothèque ?';

  @override
  String get bookDockNoLibraries =>
      'Votre compte ne peut pas ajouter de livres à une bibliothèque';

  @override
  String get bookDockFileFailed =>
      'Impossible d\'ajouter ce fichier à la bibliothèque';

  @override
  String get bookDockDuplicateBody =>
      'Un fichier portant ce nom se trouve déjà dans cette bibliothèque. Le retirer de Book Dock ?';

  @override
  String get bookDockDetailsUpdated => 'Détails mis à jour';

  @override
  String get bookDockUseFoundFailed => 'Aucun détail trouvé à utiliser';

  @override
  String bookDockRemoveBody(String title) {
    return 'Cela supprime $title du serveur.';
  }

  @override
  String bookDockRemoved(String title) {
    return '$title retiré de Book Dock';
  }

  @override
  String bookDockFiled(String title, String library) {
    return '$title ajouté à $library';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return 'Impossible d\'ajouter ce fichier : $reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return 'Déjà dans $library';
  }

  @override
  String get bomatchSearchAll => 'Chercher dans toutes les sources';

  @override
  String get bomatchSearching => 'Recherche...';

  @override
  String get bomatchSearchFailed =>
      'Impossible de chercher des correspondances. Vérifiez votre connexion et réessayez.';

  @override
  String get bomatchNoResults => 'Aucune correspondance trouvée';

  @override
  String get bomatchStrong => 'Correspondances fortes';

  @override
  String get bomatchPossible => 'Correspondances possibles';

  @override
  String get bomatchSourceTimeout => 'délai dépassé';

  @override
  String get bomatchSourceBusy => 'occupée';

  @override
  String get bomatchSourceFailed => 'échec';

  @override
  String get bomatchLinked => 'Lié';

  @override
  String get bomatchSameIsbn => 'Même ISBN';

  @override
  String get bomatchFewDetails => 'Peu de détails';

  @override
  String get bomatchBack => 'Tous les résultats';

  @override
  String get bomatchFillEmpty => 'Remplir les vides';

  @override
  String get bomatchTakeAll => 'Tout prendre';

  @override
  String get bomatchOnlyDifferences => 'Différences seulement';

  @override
  String get bomatchNow => 'Maintenant';

  @override
  String get bomatchEmpty => 'Vide';

  @override
  String get bomatchKindNew => 'Nouveau';

  @override
  String get bomatchKindChange => 'Modification';

  @override
  String get bomatchKindSmall => 'Petite modification';

  @override
  String get bomatchKindSame => 'Identique';

  @override
  String get bomatchKindNone => 'Absent du résultat';

  @override
  String get bomatchKeep => 'Garder';

  @override
  String get bomatchUse => 'Utiliser';

  @override
  String get bomatchMerge => 'Fusionner';

  @override
  String get bomatchReplace => 'Remplacer';

  @override
  String get bomatchUseThis => 'Utiliser celui-ci';

  @override
  String get bomatchChosen => 'Choisi';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres livres',
      one: '1 autre livre',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count modifications',
      one: '1 modification',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux',
      one: '1 nouveau',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Appliquer $count modifications',
      one: 'Appliquer 1 modification',
      zero: 'Appliquer',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres sources',
      one: '1 autre source',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return 'Depuis $source';
  }

  @override
  String get breqTitle => 'Demandes de livres';

  @override
  String get breqTabRequest => 'Demander un livre';

  @override
  String get breqTabMine => 'Mes demandes';

  @override
  String get breqTabAll => 'Toutes les demandes';

  @override
  String get breqNoAccess =>
      'Votre compte ne peut pas demander de livres sur ce serveur.';

  @override
  String get breqTitleHint => 'Titre du livre';

  @override
  String get breqAuthorHint => 'Auteur';

  @override
  String get breqKindAudiobook => 'Livre audio';

  @override
  String get breqKindEbook => 'eBook';

  @override
  String get breqKindComic => 'BD';

  @override
  String get breqSearch => 'Rechercher';

  @override
  String get breqSearching => 'Recherche...';

  @override
  String get breqSearchFailed =>
      'Impossible de chercher. Vérifiez votre connexion et réessayez.';

  @override
  String get breqSearchPrompt =>
      'Cherchez un livre que la bibliothèque n\'a pas encore pour le demander.';

  @override
  String get breqNoResults => 'Aucun livre correspondant trouvé';

  @override
  String get breqInLibrary => 'Dans votre bibliothèque';

  @override
  String get breqYouAsked => 'Vous l\'avez demandé';

  @override
  String get breqSomeoneAsked => 'Déjà demandé par quelqu\'un d\'autre';

  @override
  String get breqView => 'Voir';

  @override
  String get breqRequest => 'Demander';

  @override
  String get breqRequested => 'Demandé';

  @override
  String get breqAddMeToo => 'Ajoutez-moi aussi';

  @override
  String get breqLibrary => 'Bibliothèque';

  @override
  String get breqLibraryApprover => 'Laisser l\'approbateur décider';

  @override
  String get breqLibraryChoose => 'Choisir une bibliothèque';

  @override
  String get breqNote => 'Note pour l\'approbateur';

  @override
  String get breqNoteHint =>
      'Tout ce qui vaut la peine d\'être su sur cette demande';

  @override
  String get breqAutoApproved => 'Vos demandes sont approuvées tout de suite.';

  @override
  String get breqSubmitted => 'Demande envoyée';

  @override
  String get breqJoined => 'Vous avez été ajouté à la demande existante';

  @override
  String get breqFailed => 'Impossible d\'envoyer la demande';

  @override
  String get breqStatusPending => 'En attente';

  @override
  String get breqStatusApproved => 'Approuvée';

  @override
  String get breqStatusRejected => 'Refusée';

  @override
  String get breqStatusCancelled => 'Annulée';

  @override
  String get breqStatusSearching => 'Recherche';

  @override
  String get breqStatusGrabbed => 'Version trouvée';

  @override
  String get breqStatusDownloading => 'Téléchargement';

  @override
  String get breqStatusImporting => 'Importation';

  @override
  String get breqStatusNeedsReview => 'À vérifier';

  @override
  String get breqStatusAvailable => 'Disponible';

  @override
  String get breqStatusFailed => 'Échec';

  @override
  String get breqWaitingApproval => 'En attente d\'approbation';

  @override
  String get breqWaitingRelease => 'En attente du choix d\'une version';

  @override
  String get breqLookingForRelease => 'Recherche d\'une version';

  @override
  String get breqStartingDownload => 'Démarrage du téléchargement';

  @override
  String get breqAddingToLibrary => 'Ajout à la bibliothèque';

  @override
  String get breqWaitingCheck => 'En attente d\'une vérification manuelle';

  @override
  String get breqReady => 'Prêt dans votre bibliothèque';

  @override
  String get breqSomethingWrong => 'Un problème est survenu';

  @override
  String get breqShowHidden => 'Afficher les masquées';

  @override
  String get yirShareWeek => 'Partager votre semaine';

  @override
  String get yirShareMonth => 'Partager votre mois';

  @override
  String get yirShareYear => 'Partager votre année';

  @override
  String get yirTotalTime => 'Temps total';

  @override
  String get yirDailyAverage => 'Moyenne par jour';

  @override
  String get yirSessions => 'Sessions';

  @override
  String get yirParts => 'Contenu';

  @override
  String get yirPartsHint => 'Faites glisser pour changer l\'ordre';

  @override
  String get yirNumbers => 'Chiffres';

  @override
  String get yirChart => 'Graphique';

  @override
  String get yirHowManyBooks => 'Nombre de livres';

  @override
  String get yirBackground => 'Arrière-plan';

  @override
  String get yirBackgroundColor => 'Couleur';

  @override
  String get yirBackgroundCover => 'Couverture du livre';

  @override
  String get yirBackgroundPlain => 'Uni';

  @override
  String get yirOwnTitle => 'Votre propre titre';

  @override
  String get yirBookOrder => 'Ordre des livres';

  @override
  String get yirOrderTime => 'Le plus de temps';

  @override
  String get yirOrderRating => 'Votre note';

  @override
  String get yirOrderMine => 'Mon ordre';

  @override
  String get yirArrangeBooks => 'Organiser les livres';

  @override
  String get yirArrangeHint => 'Faites glisser vos favoris en haut';

  @override
  String get yirMoveToTop => 'Placer en haut';

  @override
  String get yirShareStats => 'Partager vos statistiques';

  @override
  String get yirWeek => 'Semaine';

  @override
  String get yirMonth => 'Mois';

  @override
  String get yirYear => 'Année';

  @override
  String get yirPastWeek => '7 derniers jours';

  @override
  String get yirPastMonth => '30 derniers jours';

  @override
  String get yirPastYear => '12 derniers mois';

  @override
  String get yirWeekInReview => 'Bilan de la semaine';

  @override
  String get yirMonthInReview => 'Bilan du mois';

  @override
  String get yirLayoutDays => 'Jours';

  @override
  String get yirTopDay => 'Jour le plus actif';

  @override
  String get yirBooks => 'Livres';

  @override
  String get yirLoadFailedHere => 'Impossible de charger vos statistiques';

  @override
  String get yirNothingHere => 'Rien sur ces dates pour l\'instant';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes d\'écoute',
      one: 'minute d\'écoute',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes de lecture',
      one: 'minute de lecture',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'minutes d\'écoute et de lecture',
      one: 'minute d\'écoute et de lecture',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => 'Disposition';

  @override
  String get yirLayoutHighlights => 'Temps forts';

  @override
  String get yirLayoutCovers => 'Couvertures';

  @override
  String get yirLayoutTopBooks => 'Livres les plus lus';

  @override
  String get yirLayoutMonths => 'Mois';

  @override
  String get yirShape => 'Forme';

  @override
  String get yirShapeSquare => 'Carré';

  @override
  String get yirShapeTall => 'Vertical';

  @override
  String get yirColor => 'Couleur';

  @override
  String get yirColorApp => 'Couleur de l\'app';

  @override
  String get yirLightBackground => 'Arrière-plan clair';

  @override
  String get yirShow => 'Afficher';

  @override
  String get yirShowSplit => 'Répartition écoute et lecture';

  @override
  String get yirShowMark => 'Nom d\'Absorb';

  @override
  String get yirCount => 'Compter';

  @override
  String get yirCountAll => 'Tout';

  @override
  String get yirCountListening => 'Écoute';

  @override
  String get yirCountReading => 'Lecture';

  @override
  String get yirCountPodcasts => 'Compter les podcasts';

  @override
  String get yirShortBooks => 'Écarter les livres courts';

  @override
  String get yirShortBooksHelp =>
      'Les livres auxquels vous avez consacré moins de temps que cela dans l\'année sont écartés.';

  @override
  String get yirShortOff => 'Tout garder';

  @override
  String get yirHoursListened => 'heures d\'écoute';

  @override
  String get yirHoursRead => 'heures de lecture';

  @override
  String get yirHoursBoth => 'heures d\'écoute et de lecture';

  @override
  String get yirBooksFinished => 'Livres terminés';

  @override
  String get yirDaysActive => 'Jours actifs';

  @override
  String get yirLongestStreak => 'Plus longue série';

  @override
  String get yirTopMonth => 'Meilleur mois';

  @override
  String get yirListened => 'Écouté';

  @override
  String get yirTopAuthors => 'Auteurs les plus lus';

  @override
  String get yirTopBook => 'Livre le plus lu';

  @override
  String get yirBooksListened => 'Livres écoutés';

  @override
  String get yirTopNarrator => 'Narrateur le plus écouté';

  @override
  String get yirLongestFinished => 'Plus long livre terminé';

  @override
  String get yirShare => 'Partager';

  @override
  String get yirSavePicture => 'Enregistrer l\'image';

  @override
  String get yirSaved => 'Enregistré dans Téléchargements';

  @override
  String get yirPictureFailed => 'Impossible de créer l\'image';

  @override
  String get yirMissingWeeks =>
      'Certaines semaines n\'ont pas été chargées, les durées peuvent donc être trop courtes.';

  @override
  String yirUnderMinutes(int n) {
    return 'Moins de $n min';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Moins de $n heures',
      one: 'Moins de 1 heure',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n livres terminés',
      one: '1 livre terminé',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '$h h';
  }

  @override
  String yirDurHM(int h, int m) {
    return '$h h $m min';
  }

  @override
  String yirDurM(int m) {
    return '$m min';
  }

  @override
  String get breqSort => 'Trier';

  @override
  String get breqSortStatus => 'Par statut';

  @override
  String get breqSortDate => 'Par date';

  @override
  String get breqHidden => 'Masquées';

  @override
  String get breqMineEmpty => 'Vous n\'avez encore demandé aucun livre.';

  @override
  String get breqAllEmpty => 'Aucune demande pour l\'instant.';

  @override
  String get breqLoadFailed => 'Impossible de charger les demandes.';

  @override
  String get breqLoadMore => 'Charger plus';

  @override
  String get breqApprove => 'Approuver';

  @override
  String get breqReject => 'Refuser';

  @override
  String get breqCancel => 'Annuler la demande';

  @override
  String get breqHide => 'Masquer de ma liste';

  @override
  String get breqUnhide => 'Afficher dans ma liste';

  @override
  String get breqLeave => 'Quitter la demande';

  @override
  String get breqDelete => 'Supprimer la demande';

  @override
  String get breqOpenBook => 'Ouvrir le livre';

  @override
  String get breqInLibraryAction => 'Déjà dans la bibliothèque';

  @override
  String get breqInLibraryTitle => 'Déjà dans la bibliothèque';

  @override
  String get breqInLibraryBody =>
      'Choisissez le livre qui répond à cette demande. La demande est fermée et tout téléchargement associé est arrêté.';

  @override
  String get breqInLibraryNothing => 'Aucun livre trouvé';

  @override
  String get breqInLibraryConfirm => 'Fermer la demande';

  @override
  String get breqInLibraryToast => 'Demande fermée';

  @override
  String get breqCancelConfirm =>
      'Annuler cette demande ? Un téléchargement en cours s\'arrête aussi.';

  @override
  String get breqDeleteConfirm =>
      'Supprimer cette demande ? Cette action est irréversible.';

  @override
  String get breqRejectTitle => 'Refuser la demande';

  @override
  String get breqRejectReason => 'Motif (facultatif)';

  @override
  String get breqApproveTitle => 'Approuver la demande';

  @override
  String get breqApproveLibraryNeeded =>
      'Choisissez la bibliothèque où ira ce livre.';

  @override
  String get breqApprovedToast => 'Demande approuvée';

  @override
  String get breqRejectedToast => 'Demande refusée';

  @override
  String get breqCancelledToast => 'Demande annulée';

  @override
  String get breqHiddenToast => 'Masquée de votre liste';

  @override
  String get breqRestoredToast => 'De retour dans votre liste';

  @override
  String get breqDeletedToast => 'Demande supprimée';

  @override
  String get breqLeftToast => 'Vous avez quitté cette demande';

  @override
  String get breqActionFailed => 'Impossible de mettre à jour la demande';

  @override
  String get breqFactRequestedBy => 'Demandé par';

  @override
  String get breqFactRequestedOn => 'Demandé le';

  @override
  String get breqFactLibrary => 'Bibliothèque';

  @override
  String get breqFactDecidedBy => 'Décidé par';

  @override
  String get breqFactNote => 'Note du demandeur';

  @override
  String get breqFactDecisionNote => 'Note de décision';

  @override
  String get breqFactAlsoWanted => 'Aussi voulu par';

  @override
  String get breqLibraryCta => 'Demander un livre';

  @override
  String get breqSettingsSubtitle =>
      'Demandez les livres que la bibliothèque n\'a pas encore';

  @override
  String get navHoldBookRequests => 'Demandes de livres';

  @override
  String breqLibraryDefault(String library) {
    return 'Par défaut ($library)';
  }

  @override
  String breqFailedReason(String reason) {
    return 'Impossible d\'envoyer la demande : $reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return 'Téléchargement, $percent %';
  }

  @override
  String breqAddedTo(String library) {
    return 'Ajouté à $library';
  }

  @override
  String breqRejectedWithNote(String note) {
    return 'Refusée : $note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return 'Échec : $reason';
  }

  @override
  String breqRequestedBy(String name) {
    return 'Demandé par $name';
  }

  @override
  String breqActionFailedReason(String reason) {
    return 'Impossible de mettre à jour la demande : $reason';
  }

  @override
  String breqFooterCta(String query) {
    return 'Demander \"$query\"';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes',
      one: '1 demande',
      zero: 'Aucune demande',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => 'Trouver une version';

  @override
  String get breqTryAnotherRelease => 'Essayer une autre version';

  @override
  String get breqApproveAndFind => 'Approuver et trouver une version';

  @override
  String get breqReviewButton => 'Vérifier le téléchargement';

  @override
  String get breqStopDownload => 'Arrêter le téléchargement';

  @override
  String get breqStopDownloadConfirm =>
      'Arrêter ce téléchargement ? La demande repasse à approuvée pour qu\'une autre version puisse être choisie.';

  @override
  String get breqDiscardImport => 'Écarter le téléchargement';

  @override
  String get breqDiscardConfirm =>
      'Écarter ce téléchargement ? La demande est marquée comme échouée et peut être retentée avec une autre version.';

  @override
  String get breqFileAnyway => 'Ajouter à la bibliothèque';

  @override
  String get breqFiledToast => 'Ajouté à la bibliothèque';

  @override
  String get breqDiscardedToast => 'Téléchargement écarté';

  @override
  String get breqStoppedToast => 'Téléchargement arrêté';

  @override
  String get breqGrabTitle => 'Télécharger cette version ?';

  @override
  String get breqGrab => 'Télécharger';

  @override
  String get breqGrabbed => 'Téléchargement lancé';

  @override
  String get breqGrabFailed => 'Impossible de lancer ce téléchargement';

  @override
  String get breqReleaseVipWarning =>
      'Ce tracker n\'autorise que les comptes VIP à le télécharger.';

  @override
  String get breqReleaseNoBookFile =>
      'Cette version n\'a aucun fichier de livre que BookOrbit puisse ajouter à une bibliothèque.';

  @override
  String get breqReleaseCheckFailed =>
      'Impossible de vérifier le contenu de cette version. Réessayez ou choisissez-en une autre.';

  @override
  String get breqCheckingRelease => 'Vérification des fichiers...';

  @override
  String get breqSearchAgain => 'Chercher à nouveau';

  @override
  String get breqSearchTerms => 'Termes de recherche';

  @override
  String get breqIsbnHint => 'Laissez vide pour chercher par titre et auteur';

  @override
  String get breqSearchingIndexers =>
      'Recherche dans vos indexeurs. Cela peut prendre jusqu\'à une minute.';

  @override
  String get breqReleasesFailed => 'Impossible de chercher des versions.';

  @override
  String get breqNoSourcesSetUp =>
      'Aucune source de recherche n\'est configurée dans BookOrbit.';

  @override
  String get breqNoSourcesOn =>
      'Toutes les sources de recherche sont désactivées dans BookOrbit.';

  @override
  String get breqNoSourceCarries =>
      'Aucune de vos sources de recherche ne propose ce type de livre.';

  @override
  String get breqNoReleases =>
      'Aucune version trouvée. Essayez d\'autres termes de recherche.';

  @override
  String get breqFromCache => 'd\'une recherche récente';

  @override
  String get breqIndexerUnauthorized => 'échec de la connexion';

  @override
  String get breqIndexerThrottled => 'occupé';

  @override
  String get breqIndexerTimeout => 'délai dépassé';

  @override
  String get breqIndexerUnreachable => 'injoignable';

  @override
  String get breqIndexerNoMedium => 'ne propose pas ceci';

  @override
  String get breqIndexerError => 'échec';

  @override
  String get breqSortBest => 'Meilleure correspondance';

  @override
  String get breqSortSeeders => 'Seeders';

  @override
  String get breqSortSize => 'Taille';

  @override
  String get breqSortNewest => 'Plus récent';

  @override
  String get breqFreeleech => 'Freeleech';

  @override
  String get breqVipOnly => 'VIP seulement';

  @override
  String get breqAlreadyGrabbed => 'Déjà téléchargé auparavant';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => 'Titre';

  @override
  String get breqReasonAuthor => 'Auteur';

  @override
  String get breqReasonUnknownFormat => 'Format inconnu';

  @override
  String get breqReasonExpectedSize => 'Taille';

  @override
  String get breqReasonSuspiciousSize => 'Taille inhabituelle';

  @override
  String get breqReasonFreeleech => 'Freeleech';

  @override
  String get breqReasonSeveralBooks => 'Plusieurs livres';

  @override
  String get breqReviewTitle => 'Téléchargement en attente de vérification';

  @override
  String get breqReviewFailed =>
      'Impossible de charger les détails du téléchargement.';

  @override
  String get breqReviewDockGone =>
      'Les fichiers téléchargés ne sont plus dans Book Dock.';

  @override
  String get breqReviewNoLibrary =>
      'Cette demande n\'a aucune bibliothèque où ajouter le livre.';

  @override
  String breqGrabFailedReason(String reason) {
    return 'Impossible de lancer ce téléchargement : $reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return 'Impossible de vérifier le contenu de cette version : $reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return 'Impossible de chercher des versions : $reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return 'Impossible de charger les détails du téléchargement : $reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versions',
      one: '1 version',
      zero: 'Aucune version',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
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
    return '$format préféré';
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
    return 'Score de correspondance $score. Les téléchargements dont le score atteint $threshold ou plus sont ajoutés automatiquement.';
  }

  @override
  String breqReviewRequested(String value) {
    return 'Demandé : $value';
  }

  @override
  String breqReviewImported(String value) {
    return 'Téléchargé : $value';
  }

  @override
  String get breqKindBoth => 'Les deux';

  @override
  String get breqEbookLibrary => 'Bibliothèque d\'eBooks';

  @override
  String get breqAudiobookLibrary => 'Bibliothèque de livres audio';

  @override
  String get breqRequestBoth => 'Demander les deux';

  @override
  String get breqAddMeToBoth => 'M\'ajouter aux deux';

  @override
  String get breqRequestEbook => 'Demander l\'eBook';

  @override
  String get breqRequestAudiobook => 'Demander le livre audio';

  @override
  String get breqAddMeEbook => 'M\'ajouter à la demande d\'eBook';

  @override
  String get breqAddMeAudiobook => 'M\'ajouter à la demande de livre audio';

  @override
  String get breqPairSubmitted => 'eBook et livre audio demandés';

  @override
  String get breqPairOneJoined =>
      'Les deux sont demandés. L\'un était déjà en route, vous avez donc été ajouté à cette demande';

  @override
  String get breqJoinedBoth => 'Vous avez été ajouté aux deux demandes';

  @override
  String get breqJoinsOwned =>
      'Demandé. Il rejoindra la copie déjà présente dans votre bibliothèque';

  @override
  String get speedBookmarkInControls =>
      'Vitesse et signet dans les contrôles des médias';

  @override
  String get speedBookmarkOnSubtitle =>
      'Activé - la notification affiche la vitesse et le signet ; le saut de chapitre reste dans Android Auto';

  @override
  String get speedBookmarkOffSubtitle =>
      'Désactivé - la notification montre le saut de chapitre, la vitesse et le signet restent dans Android Auto';

  @override
  String get lockSeekBar => 'Verrouiller la barre de lecture';

  @override
  String get lockSeekBarOnSubtitle =>
      'Activé - la barre dans la notification, l\'écran de verrouillage et le mode voiture montre la progression mais ne peut pas être déplacée';

  @override
  String get lockSeekBarOffSubtitle =>
      'Désactivé - faites glisser le curseur dans la notification, l\'écran de verrouillage et le mode voiture pour vous déplacer';

  @override
  String get autoRewindOnResume => 'Rembobiner lors de la reprise';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return 'Activé - ${min}s à ${max}s en fonction de la longueur de la pause';
  }

  @override
  String get autoRewindOffSubtitle => 'Désactivé';

  @override
  String get rewindRange => 'Plage de rembobinage';

  @override
  String get rewindAfterPausedFor => 'Rembobiner après une pause de';

  @override
  String get rewindAnyPause => 'N\'importe quelle durée';

  @override
  String get rewindAlwaysLabel => 'Toujours';

  @override
  String get rewindAlwaysDescription =>
      'Rembobine chaque fois que vous reprenez la lecture, même après de courtes interruptions';

  @override
  String rewindAfterDescription(String seconds) {
    return 'Rembobiner seulement après une pause de plus de $seconds seconde(s)';
  }

  @override
  String get chapterBarrier => 'Barrière de chapitre';

  @override
  String get chapterBarrierSubtitle =>
      'Ne pas rembobiner automatiquement après le début du chapitre en cours';

  @override
  String get rewindInstant => 'Instantané';

  @override
  String rewindPause(String duration) {
    return 'Pause de $duration';
  }

  @override
  String get rewindNoRewind => 'aucun rembobinage';

  @override
  String rewindSeconds(String seconds) {
    return 'Rembobinage de ${seconds}s';
  }

  @override
  String get sectionSleepTimer => 'Minuteur de veille';

  @override
  String get sleep => 'Veille';

  @override
  String get sleepTimer => 'Minuteur de veille';

  @override
  String get shakeDuringSleepTimer => 'Secouer pendant la mise en veille';

  @override
  String get shakeOff => 'Désactivé';

  @override
  String get shakeAddTime => 'Ajouter du temps';

  @override
  String get shakeReset => 'Réinitialiser';

  @override
  String get shakeAdds => 'Secouer ajoute';

  @override
  String get sleepAddAmount => 'Ajouter une durée';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get shakeSensitivity => 'Intensité des vibrations';

  @override
  String get shakeSensitivityVeryLow => 'Très basse';

  @override
  String get shakeSensitivityLow => 'Basse';

  @override
  String get shakeSensitivityMedium => 'Moyenne';

  @override
  String get shakeSensitivityHigh => 'Haute';

  @override
  String get shakeSensitivityVeryHigh => 'Très haute';

  @override
  String get buttonDuringSleepTimer =>
      'Bouton du casque pendant l\'extinction progressive';

  @override
  String get buttonDuringSleepTimerHint =>
      'Dans les derniers instants avant l\'extinction, un appui réinitialise le minuteur au lieu de mettre en pause. Un double appui saute toujours.';

  @override
  String get resetTimerOnPause => 'Réinitialiser le minuteur en cas de pause';

  @override
  String get resetTimerOnPauseOnSubtitle =>
      'Le minuteur redémarre à partir de la durée complète lorsque vous reprenez';

  @override
  String get resetTimerOnPauseOffSubtitle =>
      'Le minuteur se poursuit à partir de l\'endroit où il s\'est arrêté';

  @override
  String get fadeVolumeBeforeSleep => 'Fondu du volume avant la mise en veille';

  @override
  String get fadeVolumeOnSubtitle =>
      'Diminue progressivement le volume au cours des 30 dernières secondes';

  @override
  String get fadeVolumeOffSubtitle =>
      'La lecture s\'arrête immédiatement à la fin du minuteur';

  @override
  String get autoSleepTimer => 'Minuteur de mise en veille automatique';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start - $end - $duration min';
  }

  @override
  String get autoSleepTimerOffSubtitle =>
      'Démarrer automatiquement un minuteur de veille pendant une fenêtre de temps';

  @override
  String get windowStart => 'Début de la fenêtre';

  @override
  String get windowEnd => 'Fin de la fenêtre';

  @override
  String get timerDuration => 'Durée du minuteur';

  @override
  String get timer => 'Minuteur';

  @override
  String get endOfChapter => 'Fin du chapitre';

  @override
  String startMinTimer(int minutes) {
    return 'Démarrer le minuteur de $minutes min';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return 'Mise en veille après $count $label';
  }

  @override
  String get addMoreTime => 'Ajouter plus de temps';

  @override
  String get cancelTimer => 'Annuler le minuteur';

  @override
  String chaptersLeftCount(int count) {
    return '$count ch restants';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count ch.';
  }

  @override
  String get sectionDownloadsAndStorage => 'Téléchargements et stockage';

  @override
  String get downloadOverWifiOnly => 'Réseau de téléchargement';

  @override
  String get downloadOverWifiOnSubtitle => 'Wi-Fi uniquement';

  @override
  String get downloadOverWifiOffSubtitle => 'N\'importe quelle connexion';

  @override
  String get autoDownloadOnWifi =>
      'Télécharger automatiquement les livres que vous démarrez';

  @override
  String get autoDownloadOnWifiInfoTitle =>
      'Télécharger automatiquement les livres que vous démarrez';

  @override
  String get autoDownloadOnWifiInfoContent =>
      'Lorsque vous commencez à lire un livre, ce dernier se télécharge en arrière‑plan afin que vous l’ayez hors ligne sans lancer le téléchargement vous‑même. Ces téléchargements suivent votre réglage Réseau de téléchargement ci‑dessous, donc réglez‑le sur Toute connexion si vous voulez qu’ils s’exécutent aussi en données mobiles.';

  @override
  String get autoDownloadOnWifiOnSubtitle =>
      'Téléchargement automatique des livres en arrière-plan';

  @override
  String get autoDownloadOnWifiOffSubtitle => 'Désactivé';

  @override
  String get concurrentDownloads => 'Téléchargements simultanés';

  @override
  String get autoDownload => 'Téléchargement automatique';

  @override
  String get autoDownloadSubtitle =>
      'Activer par série, podcast, playlist ou collection à partir de leurs pages de détails';

  @override
  String get autoDownloadEnabledFor => 'Activé pour';

  @override
  String get autoDownloadEnabledForNone => 'Rien pour l\'instant';

  @override
  String get autoDownloadSourceUnnamed => 'Pas encore chargées';

  @override
  String get keepNext => 'Garder le suivant';

  @override
  String get keepNextInfoTitle => 'Garder le suivant';

  @override
  String get keepNextInfoContent =>
      'Le nombre d\'éléments à garder téléchargés, y compris celui que vous écoutez actuellement. Par exemple, « Garder les 3 prochains » signifie que le livre actuel plus les 2 suivants de cette série, le podcast, la playlist ou la collection resteront téléchargés. Ceci s\'applique à chaque téléchargement automatique activé.';

  @override
  String get deleteAbsorbedDownloads =>
      'Supprimer les téléchargements absorbés';

  @override
  String get deleteAbsorbedDownloadsInfoTitle =>
      'Supprimer les téléchargements absorbés';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      'Lorsque cette option est activée, les livres téléchargés ou les épisodes sont automatiquement supprimés de cet appareil une fois que vous les avez terminés dans Absorb. Terminer un élément sur le web ou un autre appareil ne supprimera pas son téléchargement ici.';

  @override
  String get deleteAbsorbedOnSubtitle =>
      'Les éléments achevés sont supprimés pour libérer de l\'espace';

  @override
  String get deleteAbsorbedOffSubtitle =>
      'Désactivé - les téléchargements terminés sont conservés';

  @override
  String get downloadLocation => 'Emplacement de téléchargement';

  @override
  String get storageUsed => 'Stockage utilisé';

  @override
  String storageUsedByDownloads(String size) {
    return '$size utilisé(s) par les téléchargements';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '$free libre(s) sur $total';
  }

  @override
  String get manageDownloads => 'Gérer les téléchargements';

  @override
  String get streamingCache => 'Cache de diffusion en continu';

  @override
  String get streamingCacheInfoTitle => 'Cache de diffusion en continu';

  @override
  String get streamingCacheInfoContent =>
      'Cache le flux audio vers le disque afin qu\'il ne soit pas téléchargé à nouveau si vous revenez en arrière ou réécoutez des sections. Le cache est géré automatiquement - les fichiers les plus anciens sont supprimés lorsque la taille limite est atteinte. Ceci est séparé des livres téléchargés complètement.';

  @override
  String get streamingCacheOff => 'Désactivé';

  @override
  String get streamingCacheOffSubtitle =>
      'Désactivé - l\'audio est diffusé sans mise en cache';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size Mo - l\'audio diffusé récemment est mis en cache sur le disque';
  }

  @override
  String get clearCache => 'Effacer le cache';

  @override
  String get streamingCacheCleared => 'Cache de diffusion vidé';

  @override
  String get sectionLibrary => 'Bibliothèque';

  @override
  String get hideEbookOnlyTitles => 'Masquer les titres des ebooks seuls';

  @override
  String get hideEbookOnlyOnSubtitle =>
      'Les livres sans fichiers audio sont cachés';

  @override
  String get hideEbookOnlyOffSubtitle =>
      'Désactivé - tous les éléments de la bibliothèque sont affichés';

  @override
  String get audibleRatings => 'Notes Audible';

  @override
  String get audibleRatingsOnSubtitle =>
      'Activé - les détails du livre affichent la note Audible';

  @override
  String get audibleRatingsOffSubtitle =>
      'Désactivé - aucune recherche Audible ni étoiles';

  @override
  String get homeCardsOpenDetails => 'Ouvrir les détails depuis l\'accueil';

  @override
  String get homeCardsOpenDetailsOnSubtitle =>
      'Toucher une carte Continuer l\'écoute ou Continuer la lecture ouvre ses détails';

  @override
  String get homeCardsOpenDetailsOffSubtitle =>
      'Toucher une carte Continuer l\'écoute ou Continuer la lecture reprend là où vous vous étiez arrêté';

  @override
  String get showGoodreadsButton => 'Afficher le bouton Goodreads';

  @override
  String get showGoodreadsOnSubtitle =>
      'La fiche de détail du livre affiche un lien vers Goodreads';

  @override
  String get showGoodreadsOffSubtitle =>
      'Désactivé - Bouton « Goodreads» masqué';

  @override
  String get sectionPermissions => 'Permissions';

  @override
  String get notifications => 'Notifications';

  @override
  String get notificationsSubtitle =>
      'Pour l\'avancement des téléchargements et le contrôle de lecture';

  @override
  String get notificationsAlreadyEnabled => 'Notifications déjà activées';

  @override
  String get unrestrictedBattery => 'Ne pas limiter l\'usage de la batterie';

  @override
  String get unrestrictedBatterySubtitle =>
      'Évite qu\'Android arrête la lecture en arrière-plan';

  @override
  String get batteryAlreadyUnrestricted =>
      'L\'usage de la batterie n\'est pas limité';

  @override
  String get sectionIssuesAndSupport => 'Problèmes et assistance';

  @override
  String get bugsAndFeatureRequests => 'Bugs et demandes de fonctionnalités';

  @override
  String get bugsAndFeatureRequestsSubtitle => 'Ouvrir un ticket sur GitHub';

  @override
  String get joinDiscord => 'Rejoindre le serveur Discord';

  @override
  String get joinDiscordSubtitle => 'Communauté, assistance et mises à jour';

  @override
  String get contact => 'Contact';

  @override
  String get contactSubtitle =>
      'Envoyer les informations de l\'appareil par e-mail';

  @override
  String get enableLogging => 'Activer la journalisation';

  @override
  String get enableLoggingOnSubtitle =>
      'Activé - journaux enregistrés dans un fichier (redémarrez pour appliquer)';

  @override
  String get enableLoggingOffSubtitle => 'Désactivé - pas de logs capturés';

  @override
  String get loggingEnabledSnackbar =>
      'Journalisation activée - redémarrez l\'application pour démarrer l\'enregistrement';

  @override
  String get loggingDisabledSnackbar =>
      'Journalisation désactivée - redémarrez l\'application pour arrêter l\'enregistrement';

  @override
  String get sendLogs => 'Envoyer les journaux';

  @override
  String get sendLogsSubtitle =>
      'Partager le fichier de journalisation en pièce jointe';

  @override
  String failedToShare(String error) {
    return 'Échec du partage : $error';
  }

  @override
  String get clearLogs => 'Vider les journaux';

  @override
  String get logsCleared => 'Journaux effacés';

  @override
  String get clearLogsQuestion => 'Vider les journaux ?';

  @override
  String get clearLogsContent =>
      'Cette action est irréversible. Envoyez-les d\'abord si vous pensez en avoir besoin.';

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
  String get sectionAdvanced => 'Avancé';

  @override
  String get localServer => 'Serveur local';

  @override
  String get localServerInfoTitle => 'Serveur local';

  @override
  String get localServerInfoContent =>
      'Si vous faites tourner votre serveur Audiobookshelf chez vous, vous pouvez définir ici une URL locale/LAN. Absorb basculera automatiquement sur cette connexion locale, plus rapide, lorsqu’il détecte que vous êtes sur votre réseau domestique, et reviendra à votre URL distante quand vous êtes ailleurs.';

  @override
  String get localServerOnConnectedSubtitle => 'Connecté via le serveur local';

  @override
  String get localServerOnRemoteSubtitle =>
      'Activé - utilise le serveur distant';

  @override
  String get localServerOffSubtitle =>
      'Basculement automatique vers un serveur LAN lorsque vous êtes sur votre Wi‑Fi domestique';

  @override
  String get localServerUrlLabel => 'URL locale du serveur';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar =>
      'URL du serveur local définie - la connexion se fera automatiquement lorsque vous serez sur votre réseau domestique';

  @override
  String get disableAudioFocus => 'Désactiver le focus audio';

  @override
  String get disableAudioFocusInfoTitle => 'Focus audio';

  @override
  String get disableAudioFocusInfoContent =>
      'Par défaut, Android donne le « focus » audio à une application à la fois - quand Absorb joue, d\'autres audio (musique, vidéos) seront mis en pause. La désactivation du focus audio permet à Absorb de jouer en même temps que les autres applications. Les appels téléphoniques mettront toujours en pause la lecture quel que soit la valeur de ce paramètre.';

  @override
  String get disableAudioFocusOnSubtitle =>
      'Activé - joue en même temps que les autres sons (se met quand même en pause pour les appels)';

  @override
  String get disableAudioFocusOffSubtitle =>
      'Désactivé - les autres sons se mettent en pause quand Absorb joue';

  @override
  String get restartRequired => 'Redémarrage requis';

  @override
  String get restartRequiredContent =>
      'Le changement sur le focus audio nécessite un redémarrage complet pour prendre effet. Fermer l\'application maintenant ?';

  @override
  String get closeApp => 'Fermer l\'application';

  @override
  String get trustAllCertificates => 'Faire confiance à tous les certificats';

  @override
  String get trustAllCertificatesInfoTitle => 'Certificats auto-signés';

  @override
  String get mp3IndexSeeking => 'Recherche d\'index MP3';

  @override
  String get mp3IndexSeekingInfoTitle => 'Positionnement par index MP3';

  @override
  String get mp3IndexSeekingInfoContent =>
      'Activez cette option uniquement si vous avez des fichiers MP3 qui ne se positionnent pas à la bonne position. Le positionnement inexact provient généralement de MP3 à débit variable (VBR). L\'index cherchant à construire une carte temporelle exacte lorsque le fichier est lu, sauter près de la fin d\'un grand MP3 peut prendre un moment - surtout en streaming, car le fichier doit être lu jusqu\'à ce point. Prend effet la prochaine fois qu\'un livre ou un podcast commence.';

  @override
  String get mp3IndexSeekingOnSubtitle =>
      'Activé - positionnement exact pour les fichiers MP3 VBR';

  @override
  String get mp3IndexSeekingOffSubtitle => 'Désactivé - positionnement normal';

  @override
  String get trustAllCertificatesInfoContent =>
      'Activez cette option si votre serveur Audiobookshelf utilise un certificat auto-signé ou une AC racine personnalisée. Lorsque cette option est activée, Absorb ignorera la vérification du certificat TLS pour toutes les connexions. N\'activez cette option que si vous faites confiance à votre réseau.';

  @override
  String get trustAllCertificatesOnSubtitle =>
      'Activé - accepter tous les certificats';

  @override
  String get trustAllCertificatesOffSubtitle =>
      'Désactivé - seuls les certificats de confiance sont acceptés';

  @override
  String get supportTheDev => 'Soutenir le développeur';

  @override
  String get buyMeACoffee => 'Offrez moi un café';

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
    return 'Absorb v$version - Serveur $serverVersion';
  }

  @override
  String get backupAndRestore => 'Sauvegarder & Restaurer';

  @override
  String get backupAndRestoreSubtitle =>
      'Sauvegarder ou restaurer tous vos paramètres dans un fichier';

  @override
  String get backUp => 'Sauvegarder';

  @override
  String get restore => 'Restaurer';

  @override
  String get allBookmarks => 'Tous les signets';

  @override
  String get allBookmarksSubtitle => 'Voir les signets de tous les livres';

  @override
  String get switchAccount => 'Changer de compte';

  @override
  String get addAccount => 'Ajouter un compte';

  @override
  String get logOut => 'Se déconnecter';

  @override
  String get includeLoginInfoTitle => 'Inclure les informations de connexion ?';

  @override
  String get includeLoginInfoContent =>
      'Souhaitez‑vous inclure les identifiants de connexion de tous vos comptes enregistrés dans la sauvegarde ?\n\nCela facilite la restauration sur un nouvel appareil, mais le fichier contiendra vos jetons d’authentification.';

  @override
  String get noSettingsOnly => 'Non, paramètres uniquement';

  @override
  String get yesIncludeAccounts => 'Oui, inclure les comptes';

  @override
  String get backupSavedWithAccounts =>
      'Sauvegarde enregistrée (avec les comptes)';

  @override
  String get backupSavedSettingsOnly =>
      'Sauvegarde enregistrée (paramètres seulement)';

  @override
  String backupFailed(String error) {
    return 'Échec de la sauvegarde : $error';
  }

  @override
  String get restoreBackupTitle => 'Restaurer la sauvegarde ?';

  @override
  String get restoreBackupContent =>
      'Tous vos paramètres actuels seront remplacés par ceux de la sauvegarde.';

  @override
  String fromAbsorbVersion(String version) {
    return 'Depuis Absorb v$version';
  }

  @override
  String restoreAccountsChip(int count) {
    return '$count compte(s)';
  }

  @override
  String restoreBookmarksChip(int count) {
    return 'Signets pour $count livre(s)';
  }

  @override
  String get restoreCustomHeadersChip => 'En-têtes personnalisés';

  @override
  String get invalidBackupFile => 'Fichier de sauvegarde invalide';

  @override
  String get settingsRestoredSuccessfully =>
      'Les paramètres ont été restaurés avec succès';

  @override
  String restoreFailed(String error) {
    return 'Échec de la restauration : $error';
  }

  @override
  String get logOutTitle => 'Se déconnecter ?';

  @override
  String get logOutContent =>
      'Cela vous déconnectera. Vos téléchargements resteront sur cet appareil.';

  @override
  String get signOut => 'Se déconnecter';

  @override
  String get changePasswordTitle => 'Modifier le mot de passe';

  @override
  String get changePasswordSubtitle =>
      'Mettre à jour votre mot de passe de lecture audio en toute sécurité';

  @override
  String get currentPassword => 'Mot de passe actuel';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get confirmNewPassword => 'Confirmez le nouveau mot de passe';

  @override
  String get passwordChangeEffect =>
      'La modification de votre mot de passe déconnecte vos autres sessions d\'Audiobookshelf. Cet appareil reste connecté.';

  @override
  String get passwordFieldsRequired =>
      'Remplir tous les champs de mot de passe';

  @override
  String get passwordsDoNotMatch =>
      'Les nouveaux mots de passe ne correspondent pas';

  @override
  String get passwordChanged =>
      'Mot de passe modifié. Les autres appareils connectés ont été déconnectés.';

  @override
  String get passwordInvalid => 'Le mot de passe actuel est incorrect';

  @override
  String get passwordChangeUnsupported =>
      'Cette version du serveur ne prend pas en charge les changements de mot de passe sécurisés dans Absorb';

  @override
  String get passwordChangeFailed => 'Impossible de changer votre mot de passe';

  @override
  String get otherUserPasswordResetWarning =>
      'La modification de ce mot de passe déconnecte l\'utilisateur sur tous les autres appareils.';

  @override
  String get manageSessionsTitle => 'Appareils connectés';

  @override
  String get manageSessionsSubtitle =>
      'Examiner et supprimer les sessions Audiobookshelf';

  @override
  String get sessionsCurrent => 'Appareil actuel';

  @override
  String get sessionsUnknownDevice => 'Appareil inconnu';

  @override
  String sessionsLastActive(String date) {
    return 'Dernière activité le $date';
  }

  @override
  String get sessionsNone => 'Aucune session active';

  @override
  String get sessionsLoadMore => 'Charger plus';

  @override
  String get sessionsUnsupported =>
      'La gestion des sessions nécessite Audiobookshelf 2.36 ou plus récentes.';

  @override
  String get sessionsLoadFailed =>
      'Impossible de charger les appareils connectés';

  @override
  String get sessionsLegacyNotice =>
      'Cette connexion n\'a pas de session d\'actualisation, donc Absorb ne peut pas identifier cet appareil dans la liste.';

  @override
  String get sessionsRemove => 'Déconnecter l\'appareil';

  @override
  String get sessionsRemoveTitle => 'Déconnecter cet appareil ?';

  @override
  String get sessionsRemoveContent =>
      'Cela supprime sa session de rafraîchissement. Son accès actuel peut continuer à fonctionner jusqu\'à l\'expiration de ce jeton de courte durée.';

  @override
  String get sessionsRemoved => 'Appareil déconnecté';

  @override
  String get sessionsRemoveFailed => 'Impossible de déconnecter cet appareil';

  @override
  String get sessionsSignOutAll => 'Déconnecter tous les appareils';

  @override
  String get sessionsSignOutAllTitle => 'Déconnexion partout ?';

  @override
  String get sessionsSignOutAllContent =>
      'Cela supprime toutes les sessions de rafraîchissement, y compris cet appareil. Les jetons d\'accès existants peuvent fonctionner jusqu\'à ce qu\'ils expirent.';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return 'Le calendrier utilise l\'heure du serveur ($timeZone)';
  }

  @override
  String get podcastScheduleServerTimeUnknown =>
      'Le calendrier utilise l\'heure du serveur';

  @override
  String get editServerAddressTitle => 'Modifier l\'adresse du serveur';

  @override
  String editServerAddressSubtitle(String username) {
    return 'Mettre à jour l\'adresse de $username. Utilisez ceci si l\'adresse de votre serveur a changé - c\'est toujours le même serveur, juste une nouvelle URL. Vos statistiques et vos téléchargements sont conservés.';
  }

  @override
  String get editServerAddressField => 'Adresse du serveur';

  @override
  String get editServerAddressUpdated => 'Adresse du serveur mise à jour';

  @override
  String get editServerAddressFailed =>
      'Impossible de mettre à jour l\'adresse du serveur';

  @override
  String get editServerAddressAction => 'Modifier l\'adresse du serveur';

  @override
  String get editServerConnectionTitle => 'Modifier la connexion au serveur';

  @override
  String editServerConnectionSubtitle(String username) {
    return 'Mettre à jour l\'adresse du serveur et les en-têtes personnalisés pour $username. Vos statistiques et vos téléchargements sont conservés.';
  }

  @override
  String get editServerConnectionAction => 'Modifier la connexion au serveur';

  @override
  String get editServerConnectionUpdated => 'Connexion au serveur mise à jour';

  @override
  String get editServerConnectionFailed =>
      'Impossible de mettre à jour la connexion au serveur';

  @override
  String get editCustomHeadersDescription =>
      'Utilisé pour les tunnels Cloudflare ou les proxy inversés. Ces en-têtes ne s\'appliquent qu\'à ce compte enregistré.';

  @override
  String get removeAccountAction => 'Supprimer le compte';

  @override
  String get removeAccountTitle => 'Supprimer le compte ?';

  @override
  String removeAccountContent(String username, String server) {
    return 'Supprimer $username sur $server des comptes enregistrés ?\n\nVous pouvez toujours l\'ajouter plus tard en vous connectant à nouveau.';
  }

  @override
  String get switchAccountTitle => 'Changer de compte ?';

  @override
  String switchAccountContent(String username, String server) {
    return 'Passer à $username sur $server?\n\nVotre lecture actuelle sera arrêtée et l\'application se rechargera avec les données de l\'autre compte.';
  }

  @override
  String get switchButton => 'Changer';

  @override
  String get downloadLocationSheetTitle => 'Emplacement des téléchargements';

  @override
  String get downloadLocationSheetSubtitle =>
      'Choisir où les livres audio sont enregistrés';

  @override
  String get currentLocation => 'Emplacement actuel';

  @override
  String get existingDownloadsWarning =>
      'Les téléchargements existants restent à leur emplacement actuel. Seuls les nouveaux téléchargements utilisent le nouveau chemin.';

  @override
  String get chooseFolder => 'Choisir un dossier';

  @override
  String get openFolder => 'Ouvrir le dossier';

  @override
  String get chooseDownloadFolder => 'Choisir le dossier de téléchargement';

  @override
  String get storagePermissionDenied =>
      'Autorisation d\'accès au stockage définitivement refusée - activez-la dans les paramètres de l\'application';

  @override
  String get openSettings => 'Ouvrir les paramètres';

  @override
  String get storagePermissionRequired =>
      'L\'autorisation de stockage est requise pour les emplacements de téléchargement personnalisés';

  @override
  String get cannotWriteToFolder =>
      'Impossible d\'écrire dans ce dossier - choisissez un autre emplacement ou accordez l\'accès aux fichiers dans les paramètres système';

  @override
  String downloadLocationSetTo(String label) {
    return 'Emplacement de téléchargement défini à $label';
  }

  @override
  String get resetToDefault => 'Réinitialiser aux valeurs par défaut';

  @override
  String get resetToDefaultStorage => 'Rétablir le stockage par défaut';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count téléchargements se trouvent dans un ancien dossier personnalisé qui ne peut plus être ouvert. Téléchargez-les à nouveau ou ignorez cette notification.',
      one:
          '1 téléchargement se trouve dans un ancien dossier personnalisé qui ne peut plus être ouvert. Téléchargez-le à nouveau ou ignorez cette notification.',
    );
    return '$_temp0';
  }

  @override
  String get redownload => 'Re-télécharger';

  @override
  String get redownloadStarted => 'Re-téléchargement';

  @override
  String get dismiss => 'Ignorer';

  @override
  String get tipsAndHiddenFeatures => 'Astuces & fonctionnalités cachées';

  @override
  String get tipsSubtitle => 'Tirez le maximum de Absorb';

  @override
  String get adminTitle => 'Administrateur du serveur';

  @override
  String get adminTasksTitle => 'Activité du serveur';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tâches en cours',
      one: '1 tâche en cours',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => 'Activité récente du serveur';

  @override
  String get adminTasksEmpty =>
      'Aucune tâche n\'est en cours d\'exécution sur le serveur';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '$added ajouté - $updated mis à jour - $missing manquant';
  }

  @override
  String get adminServer => 'Serveur';

  @override
  String get adminVersion => 'Version';

  @override
  String get adminUsers => 'Utilisateurs';

  @override
  String get adminOnline => 'En ligne';

  @override
  String get adminBackup => 'Sauvegarder';

  @override
  String get adminPurgeCache => 'Purger le cache';

  @override
  String get adminManage => 'Gérer';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount comptes - $onlineCount en ligne';
  }

  @override
  String get adminPodcasts => 'Podcasts';

  @override
  String get adminPodcastsSubtitle => 'Recherche, ajout et gestion des séries';

  @override
  String get adminScan => 'Scanner';

  @override
  String get adminScanning => 'Scan en cours...';

  @override
  String get adminMatchAll => 'Tout faire correspondre';

  @override
  String get adminMatching => 'Correspondance en cours...';

  @override
  String get adminMatchAllTitle => 'Tout faire correspondre ?';

  @override
  String adminMatchAllContent(String name) {
    return 'Faire correspondre les métadonnées de tous les éléments dans $name ? Cela peut prendre un certain temps.';
  }

  @override
  String adminScanStarted(String name) {
    return 'Scan lancé pour $name';
  }

  @override
  String get adminBackupCreated => 'Sauvegarde créée';

  @override
  String get adminBackupFailed => 'Échec de la sauvegarde';

  @override
  String get adminCachePurged => 'Cache purgé';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => 'Ouvrir dans l\'app';

  @override
  String get adminRmabAdd => 'Ajouter l\'intégration ReadMeABook';

  @override
  String get adminRmabUrlTitle => 'URL ReadMeABook';

  @override
  String get adminRmabUrlHelp =>
      'Collez votre URL avec le jeton de connexion. Générez-en un dans RMAB, Admin, Users.';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get adminRmabInvalidUrl => 'Saisissez une URL http(s) valide';

  @override
  String get adminRmabSaved => 'ReadMeABook enregistré';

  @override
  String get adminRmabRemoved => 'ReadMeABook retiré';

  @override
  String get adminRmabReload => 'Recharger';

  @override
  String get adminRmabLoadFailed =>
      'Impossible de charger ReadMeABook. Vérifiez votre URL.';

  @override
  String get adminRmabConnected => 'Connecté';

  @override
  String get adminRmabAskAdmin =>
      'Demandez une URL de connexion à l\'admin de votre serveur';

  @override
  String get adminRmabUrlHelpUser =>
      'Obtenir une URL de connexion depuis l\'administrateur de votre serveur. Ils en génèrent une dans RMAB > Admin > Utilisateurs.';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABook est un service auto-hébergé pour demander et télécharger des livres audio. Il doit être installé et configuré par l\'administrateur de votre serveur.';

  @override
  String get rmabConfigTitle => 'Connecter ReadMeABook';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABook est un service auto-hébergé pour demander des livres audio. Générez un jeton d\'API dans RMAB sous Tableau de bord Admin > Paramètres > API, puis collez l\'URL du serveur et le jeton ci-dessous. Absorb n\'héberge ni ne télécharge aucun contenu, il envoie simplement des requêtes à votre serveur.';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABook est un service auto-hébergé pour demander des livres audio. Demandez à l\'administrateur de votre serveur l\'URL RMAB et un jeton d\'API. Absorb n\'héberge ni ne télécharge aucun contenu, il envoie simplement des requêtes à votre serveur.';

  @override
  String get rmabConfigLearnMore => 'En savoir plus sur ReadMeABook';

  @override
  String get rmabConfigBaseUrlLabel => 'URL du serveur RMAB';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.exemple.com';

  @override
  String get rmabConfigTokenLabel => 'Jeton d\'API';

  @override
  String get rmabConfigTokenHint => 'rmab_...';

  @override
  String get rmabConfigLegacyUrlLabel =>
      'URL de connexion à l\'interface Web (facultatif)';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.exemple.com/?token=...';

  @override
  String get rmabConfigLegacyUrlHelp =>
      'Collez votre URL de connexion automatique pour que vous soyez connecté dans \"Ouvrir dans la vue du navigateur\". Laissez vide pour utiliser une connexion normale.';

  @override
  String get rmabConfigHeadersHelp =>
      'En-têtes supplémentaires envoyés avec chaque requête ReadMeABook pour les proxy inversés comme Cloudflare Access.';

  @override
  String get rmabConfigConnect => 'Connecter';

  @override
  String get rmabConfigDisconnect => 'Déconnecter';

  @override
  String get rmabConfigOpenWebView => 'Ouvrir dans la vue du navigateur';

  @override
  String rmabConfigConnectedAs(String name) {
    return 'Connecté en tant que $name';
  }

  @override
  String get rmabConfigErrorInvalidUrl => 'Entrez une URL http(s) valide';

  @override
  String get rmabConfigErrorMissingToken => 'Entrez votre jeton API';

  @override
  String get rmabConfigErrorUnauthorized => 'Jeton rejeté par le serveur';

  @override
  String get rmabConfigErrorForbidden =>
      'Ce jeton n\'est pas autorisé pour cette action';

  @override
  String get rmabConfigErrorNetwork =>
      'Impossible d\'accéder à RMAB. Vérifiez l\'URL.';

  @override
  String get rmabConfigErrorGeneric => 'Connexion impossible';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABook connecté';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABook déconnecté';

  @override
  String get rmabRequestCta => 'Demander via ReadMeABook';

  @override
  String get rmabSearchHeader => 'Demander via ReadMeABook';

  @override
  String get rmabSearchHint => 'Rechercher par titre ou auteur';

  @override
  String get rmabSearchEmpty =>
      'Aucune correspondance sur votre serveur ReadMeABook';

  @override
  String get rmabSearchError => 'Impossible de rechercher dans ReadMeABook';

  @override
  String get rmabSearchPrompt => 'Tapez un titre ou un auteur à rechercher';

  @override
  String get rmabSearchFooterPrompt => 'Vous cherchez autre chose ?';

  @override
  String rmabSearchFooterCta(String query) {
    return 'Rechercher \"$query\" sur ReadMeABook';
  }

  @override
  String get rmabBookDetailExplainer =>
      'Cette demande sera envoyée via votre serveur ReadMeABook. L\'administrateur l\'examinera et la traitera. Vous pouvez suivre son évolution dans « Mes demandes » dans la section ReadMeABook.';

  @override
  String get rmabBookAlreadyAvailable => 'Déjà dans votre bibliothèque';

  @override
  String get rmabBookAlreadyRequested => 'Déjà demandé';

  @override
  String get rmabRequestSubmitting => 'Soumission…';

  @override
  String get rmabRequestSent => 'Demande envoyée';

  @override
  String get rmabRequestErrorAlreadyAvailable => 'Déjà dans votre bibliothèque';

  @override
  String get rmabRequestErrorBeingProcessed => 'Déjà traitée';

  @override
  String get rmabRequestErrorDuplicate => 'Vous avez déjà demandé ceci';

  @override
  String get rmabRequestErrorValidation => 'Impossible d\'envoyer la requête';

  @override
  String get rmabRequestErrorUserNotFound =>
      'Le jeton utilisateur n\'existe plus. Reconnectez ReadMeABook.';

  @override
  String get rmabRequestErrorIgnored =>
      'Ce livre est dans votre liste d\'exclusion';

  @override
  String get rmabRequestErrorGeneric => 'Impossible d\'envoyer la demande';

  @override
  String get rmabRequestErrorTokenRejected =>
      'Jeton rejeté par le serveur. Reconnectez ReadMeABook.';

  @override
  String get rmabMyRequestsTab => 'Mes demandes';

  @override
  String get rmabSetupTab => 'Configuration';

  @override
  String get rmabMyRequestsEmpty => 'Vous n\'avez encore demandé aucun livre';

  @override
  String get rmabMyRequestsError => 'Impossible de charger les demandes';

  @override
  String get rmabMyRequestsRefresh => 'Actualiser';

  @override
  String get rmabRequestDetailTitle => 'Détails de la requête';

  @override
  String get rmabRequestDetailStatus => 'Statut';

  @override
  String get rmabRequestDetailRequestedOn => 'Demandé le';

  @override
  String get rmabRequestDetailCompletedOn => 'Complétée le';

  @override
  String get rmabRequestDetailProgress => 'Progression';

  @override
  String get rmabStatusActive => 'En cours';

  @override
  String get rmabStatusWaiting => 'En attente';

  @override
  String get rmabStatusAvailable => 'Disponible';

  @override
  String get rmabStatusDownloaded => 'Téléchargé';

  @override
  String get rmabStatusFailed => 'Échec';

  @override
  String get rmabStatusCancelled => 'Annulé';

  @override
  String get rmabStatusDenied => 'Refusé';

  @override
  String get rmabStatusUnknown => 'Inconnu';

  @override
  String narratedBy(String narrator) {
    return 'Lu par $narrator';
  }

  @override
  String get onAudible => 'sur Audible';

  @override
  String percentComplete(String percent) {
    return '$percent% lu';
  }

  @override
  String get absorbing => 'Absorption ...';

  @override
  String get absorbAgain => 'Absorber à nouveau';

  @override
  String get absorb => 'Absorb';

  @override
  String get ebookOnlyNoAudio => 'eBook seulement - Pas d\'audio';

  @override
  String get absorbAudioNotDownloaded => 'Audio non téléchargé';

  @override
  String get absorbAudioNotDownloadedEbookOnly =>
      'Audio non téléchargé, eBook seulement';

  @override
  String get fullyAbsorbed => 'Entièrement absorbé';

  @override
  String get fullyAbsorbAction => 'Absorber entièrement';

  @override
  String get fullyAbsorbAllAction => 'Tout absorber entièrement';

  @override
  String get removeFromAbsorbing => 'Retirer de l\'Absorption';

  @override
  String get addToAbsorbing => 'Ajouter à l\'Absorption';

  @override
  String get absorbNext => 'Absorber ensuite';

  @override
  String get absorbNextAdded => 'Prochain dans l\'Absorption';

  @override
  String get absorbLast => 'Absorber en dernier';

  @override
  String get absorbNextHint => 'Juste après ce qui est en cours de lecture';

  @override
  String get absorbLastHint => 'À la fin de la liste';

  @override
  String get removedFromAbsorbing => 'Retiré de l\'Absorption';

  @override
  String get addedToAbsorbing => 'Ajouté à l\'Absorption';

  @override
  String get removeFromContinueListening => 'Retirer de Continuer l\'écoute';

  @override
  String get removedFromContinueListening => 'Retiré de Continuer l\'écoute';

  @override
  String get removeFromContinueReading => 'Retirer de Continuer la lecture';

  @override
  String get removedFromContinueReading => 'Retiré de Continuer la lecture';

  @override
  String get sessionAdd => 'Ajouter une session';

  @override
  String sessionListenedFor(String duration) {
    return 'Écouté $duration';
  }

  @override
  String sessionReadFor(String duration) {
    return 'Lu $duration';
  }

  @override
  String get sessionStartLabel => 'Début à';

  @override
  String get sessionAdded => 'Session ajoutée';

  @override
  String get sessionAddFailed => 'Impossible d\'ajouter la session';

  @override
  String get removeSeriesFromContinueSeries =>
      'Retirer de Continuer les séries';

  @override
  String get removedSeriesFromContinueSeries =>
      'Retiré de Continuer les séries';

  @override
  String get couldNotUpdate => 'Mise à jour impossible, réessayez';

  @override
  String get addToPlaylist => 'Ajouter à la liste de lecture';

  @override
  String get addToCollection => 'Ajouter à une collection';

  @override
  String get downloadEbook => 'Télécharger l\'eBook';

  @override
  String get downloadEbookAgain => 'Télécharger à nouveau l\'eBook';

  @override
  String get resetProgress => 'Réinitialiser la progression';

  @override
  String get lookupLocalMetadata => 'Rechercher les métadonnées locales';

  @override
  String get reLookupLocalMetadata =>
      'Rechercher à nouveau les métadonnées locales';

  @override
  String get clearLocalMetadata => 'Effacer les métadonnées locales';

  @override
  String get searchOnGoodreads => 'Rechercher sur Goodreads';

  @override
  String get editServerDetails => 'Modifier les détails du serveur';

  @override
  String get encodeTab => 'Encodage';

  @override
  String get codec => 'Codec';

  @override
  String get bitrate => 'Débit binaire';

  @override
  String get channels => 'Canaux';

  @override
  String get mono => 'Mono';

  @override
  String get stereo => 'Stéréo';

  @override
  String get startM4bEncode => 'Commencer l\'encodage M4B';

  @override
  String get encodeStarted => 'Encodage M4B lancé';

  @override
  String get encodeFailed => 'Impossible de lancer l\'encodage';

  @override
  String get encodeFinished => 'Encodage M4B terminé';

  @override
  String get currentlyLabel => 'Actuellement :';

  @override
  String encodeOutputPathNote(String path) {
    return 'Le M4B terminé sera mis dans votre dossier de livre audio à: $path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return 'Une sauvegarde de vos fichiers audio d\'origine sera stockée dans : /metadata/cache/items/$itemId/. Assurez-vous de purger périodiquement le cache des éléments.';
  }

  @override
  String get encodeTimeNote => 'L\'encodage peut prendre jusqu\'à 30 minutes.';

  @override
  String get encodeRescanNote =>
      'Si vous avez désactivé l\'observateur, vous devrez scanner à nouveau ce livre audio.';

  @override
  String get aboutSection => 'À propos';

  @override
  String chaptersCount(int count) {
    return 'Chapitres ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return 'Pistes audio ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return 'Fichiers de la bibliothèque ($count)';
  }

  @override
  String get chapters => 'Chapitres';

  @override
  String get noChaptersBook => 'Ce livre n\'a pas de chapitres';

  @override
  String get noChaptersPodcast => 'Ce podcast n\'a pas de chapitres';

  @override
  String get failedToLoad => 'Échec du chargement';

  @override
  String startedDate(String date) {
    return 'Commencé le $date';
  }

  @override
  String finishedDate(String date) {
    return 'Achevé le $date';
  }

  @override
  String andCountMore(int count) {
    return 'et $count de plus';
  }

  @override
  String get markAsFullyAbsorbedQuestion =>
      'Marquer comme entièrement absorbé ?';

  @override
  String get markAsFullyAbsorbedContent =>
      'Cela définira votre progression à 100% et arrêtera la lecture si ce livre est en cours de lecture.';

  @override
  String get markedAsFinishedNiceWork => 'Marqué comme terminé - bon travail !';

  @override
  String get failedToUpdateCheckConnection =>
      'Échec de la mise à jour - vérifiez votre connexion';

  @override
  String get markedFinishedWillSync =>
      'Marqué comme terminé - sera synchronisé à votre retour en ligne';

  @override
  String get markAsNotFinishedQuestion => 'Marquer comme non terminé ?';

  @override
  String get markAsNotFinishedContent =>
      'Ceci effacera le statut fini mais conservera votre position actuelle.';

  @override
  String get unmark => 'Désélectionner';

  @override
  String get markedAsNotFinishedBackAtIt =>
      'Marqué comme non terminé - on reprend !';

  @override
  String get resetProgressQuestion => 'Réinitialiser la progression ?';

  @override
  String get resetProgressListeningAndReading =>
      'Votre progression d\'écoute et de lecture repassera à 0 %.';

  @override
  String get resetProgressListening =>
      'Votre progression d\'écoute repassera à 0 %.';

  @override
  String get resetProgressReading =>
      'Votre progression de lecture repassera à 0 %.';

  @override
  String get resetProgressMarksUnread =>
      'Le livre sera aussi marqué comme non lu.';

  @override
  String get resetProgressCantUndo => 'Cette action est irréversible.';

  @override
  String get progressResetFreshStart =>
      'Progression réinitialisée - nouveau départ !';

  @override
  String get clearLocalMetadataQuestion => 'Effacer les métadonnées locales ?';

  @override
  String get clearLocalMetadataContent =>
      'Cela supprimera les métadonnées stockées localement et réutilisera ce que le serveur possède.';

  @override
  String get localMetadataCleared => 'Métadonnées locales effacées';

  @override
  String get saveEbook => 'Enregistrer l\'eBook';

  @override
  String get noEbookFileFound => 'Aucun fichier eBook trouvé';

  @override
  String get bookmark => 'Signet';

  @override
  String get bookmarks => 'Signets';

  @override
  String bookmarksWithCount(int count) {
    return 'Signets ($count)';
  }

  @override
  String get playbackSpeed => 'Vitesse de lecture';

  @override
  String get noBookmarksYet => 'Aucun signet pour l\'instant';

  @override
  String get longPressBookmarkHint =>
      'Appuyez longuement sur le bouton signet pour enregistrer rapidement';

  @override
  String get addBookmark => 'Ajouter un signet';

  @override
  String get editBookmark => 'Modifier le signet';

  @override
  String get titleLabel => 'Titre';

  @override
  String get noteOptionalLabel => 'Note (facultatif)';

  @override
  String get editLayout => 'Modifier la disposition';

  @override
  String get inMenu => 'Dans le menu';

  @override
  String get bookmarkAdded => 'Signet ajouté';

  @override
  String get startPlayingSomethingFirst => 'Lancez d\'abord une lecture';

  @override
  String get playbackHistory => 'Historique de lecture';

  @override
  String get historyLocalTab => 'Historique';

  @override
  String get historyServerTab => 'Sessions';

  @override
  String get historyNoServerSessions =>
      'Aucune session serveur pour cet élément pour l\'instant';

  @override
  String get historyServerLoadFailed =>
      'Impossible de charger les sessions du serveur';

  @override
  String get clearHistoryTooltip => 'Effacer l\'historique';

  @override
  String get tapEventToJump =>
      'Touchez un événement pour aller à cette position';

  @override
  String get noHistoryYet => 'L\'historique est vide pour l\'instant';

  @override
  String jumpedToPosition(String position) {
    return 'Aller à $position';
  }

  @override
  String get jumpUndoMessage => 'Position déplacée';

  @override
  String get jumpUndoAction => 'Annuler';

  @override
  String booksInSeriesCount(int count) {
    return '$count livres dans cette série';
  }

  @override
  String bookNumber(String number) {
    return 'Livre $number';
  }

  @override
  String downloadRemainingCount(int count) {
    return 'Téléchargements restants ($count)';
  }

  @override
  String get downloadAll => 'Tout télécharger';

  @override
  String get markAllNotFinished => 'Tout marquer comme non terminé';

  @override
  String get markAllFinished => 'Tout marquer comme terminé';

  @override
  String get markAllNotFinishedQuestion => 'Tout marquer comme non terminé ?';

  @override
  String get fullyAbsorbSeries => 'Absorber entièrement la série ?';

  @override
  String get turnAutoDownloadOff => 'Désactiver le téléchargement automatique';

  @override
  String get turnAutoDownloadOn => 'Activer le téléchargement automatique';

  @override
  String get autoDownloadThisSeries =>
      'Télécharger automatiquement cette série ?';

  @override
  String get autoDownloadSeriesContent =>
      'Télécharge automatiquement les livres suivants pendant l\'écoute.';

  @override
  String get standalone => 'Autonome';

  @override
  String get episodes => 'Épisodes';

  @override
  String get noEpisodesFound => 'Aucun épisode trouvé';

  @override
  String get markFinished => 'Marqué comme terminé';

  @override
  String get markUnfinished => 'Marquer comme inachevé';

  @override
  String get allEpisodes => 'Tous les épisodes';

  @override
  String get aboutThisEpisode => 'À propos de cet épisode';

  @override
  String get reversePlayOrder => 'Inverser l\'ordre de lecture';

  @override
  String selectedCount(int count) {
    return '$count sélectionné(s)';
  }

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get deselectAll => 'Tout désélectionner';

  @override
  String get autoDownloadThisPodcast =>
      'Télécharger ce podcast automatiquement ?';

  @override
  String get autoDownloadPodcastContent =>
      'Télécharger automatiquement les prochains épisodes au fur et à mesure de votre écoute.';

  @override
  String get download => 'Télécharger';

  @override
  String get deleteDownload => 'Supprimer le téléchargement';

  @override
  String get casting => 'Diffusion';

  @override
  String get castingTo => 'Diffusion vers';

  @override
  String get editDetails => 'Modifier les détails';

  @override
  String get quickMatch => 'Correspondance rapide';

  @override
  String get quickMatchNoUpdates => 'Aucune mise à jour nécessaire';

  @override
  String get custom => 'Personnalisé';

  @override
  String get authorOptionalLabel => 'Auteur (facultatif)';

  @override
  String get noResultsFound =>
      'Aucun résultat trouvé.\nEssayez de modifier votre recherche ou le fournisseur.';

  @override
  String get searchForMetadataAbove => 'Cherchez des métadonnées ci-dessus';

  @override
  String get applyThisMatch => 'Appliquer cette correspondance ?';

  @override
  String get metadataUpdated => 'Métadonnées mises à jour';

  @override
  String get failedToUpdateMetadata =>
      'Échec de la mise à jour des métadonnées';

  @override
  String get subtitleLabel => 'Sous-titre';

  @override
  String get authorLabel => 'Auteur';

  @override
  String get narratorLabel => 'Narrateur';

  @override
  String get seriesLabel => 'Séries';

  @override
  String get addSeries => 'Ajouter une série';

  @override
  String get removeSeries => 'Supprimer les séries';

  @override
  String get descriptionLabel => 'Description';

  @override
  String get publisherLabel => 'Éditeur';

  @override
  String get yearLabel => 'Année';

  @override
  String get genresLabel => 'Genres';

  @override
  String get tagsLabel => 'Tags';

  @override
  String get commaSeparated => 'Séparé par des virgules';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => 'Image de couverture';

  @override
  String get coverRemove => 'Retirer la couverture';

  @override
  String get coverRemoveConfirm =>
      'Supprimer la couverture de ce livre ? La carte de titre générée sera visible à la place.';

  @override
  String get coverRemoved => 'Couverture retirée';

  @override
  String get coverRemoveFailed => 'Impossible de retirer la couverture';

  @override
  String get coverUrlLabel => 'URL de la couverture';

  @override
  String get coverUrlHint => 'https://...';

  @override
  String get localMetadata => 'Métadonnées locales';

  @override
  String get overrideLocalDisplay => 'Remplacer l\'affichage local';

  @override
  String get metadataSavedLocally => 'Métadonnées enregistrées localement';

  @override
  String get notes => 'Notes';

  @override
  String get newNote => 'Nouvelle note';

  @override
  String get editNote => 'Éditer la note';

  @override
  String get noNotesYet => 'Aucune note pour le moment';

  @override
  String get markdownIsSupported => 'Le Markdown est pris en charge';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => 'Conserve la mise en forme';

  @override
  String get plainTextTxt => 'Texte brut (.txt)';

  @override
  String get simpleTextNoFormatting => 'Texte simple, sans mise en forme';

  @override
  String get untitledNote => 'Note sans titre';

  @override
  String get titleHint => 'Titre';

  @override
  String get noteBodyHint => 'Écrivez votre note... (Markdown pris en charge)';

  @override
  String get nothingToPreview => 'Rien à prévisualiser';

  @override
  String get audioEnhancements => 'Améliorations audio';

  @override
  String get presets => 'PRÉRÉGLAGES';

  @override
  String get equalizer => 'ÉGALISEUR';

  @override
  String get effects => 'EFFETS';

  @override
  String get bassBoost => 'Amplification des basses';

  @override
  String get surround => 'Surround';

  @override
  String get loudness => 'Volume';

  @override
  String get pitch => 'Hauteur';

  @override
  String get monoAudio => 'Audio mono';

  @override
  String get skipSilence => 'Sauter les silences';

  @override
  String get resetAll => 'Tout réinitialiser';

  @override
  String get collectionNotFound => 'Collection introuvable';

  @override
  String get deleteCollection => 'Supprimer la collection';

  @override
  String get deleteCollectionContent =>
      'Voulez-vous vraiment supprimer cette collection ?';

  @override
  String get deleteCollectionFailed => 'Impossible de supprimer la collection';

  @override
  String get deletePermissionRequired =>
      'La permission de suppression est requise. Demandez à l\'administrateur root de vous accorder la permission de suppression.';

  @override
  String get deleteFilesCheckbox =>
      'Supprimer aussi les fichiers sur le serveur';

  @override
  String get deleteFilesCheckedHint =>
      'Les fichiers sont supprimés définitivement du serveur.';

  @override
  String get deleteFilesUncheckedHint =>
      'Les fichiers restent sur le serveur, la prochaine analyse de la bibliothèque peut le rajouter.';

  @override
  String get deleteFromServerAction => 'Supprimer du serveur';

  @override
  String get deleteFromServerTitle => 'Supprimer du serveur';

  @override
  String deleteFromServerContent(String title) {
    return 'Supprimer \"$title\" d\'Audiobookshelf ?';
  }

  @override
  String deletedFromServer(String title) {
    return '\"$title\" supprimé';
  }

  @override
  String get deleteFromServerFailed =>
      'Échec de la suppression. Vérifiez les logs du serveur.';

  @override
  String get playlistNotFound => 'Liste de lecture introuvable';

  @override
  String get deletePlaylist => 'Supprimer la liste de lecture';

  @override
  String get deletePlaylistContent =>
      'Voulez-vous vraiment supprimer cette liste de lecture ?';

  @override
  String get newPlaylist => 'Nouvelle liste de lecture';

  @override
  String get playlistNameHint => 'Nom de la liste de lecture';

  @override
  String addedToName(String name) {
    return 'Ajouté à \"$name\"';
  }

  @override
  String get failedToAdd => 'Échec de l\'ajout';

  @override
  String get newCollection => 'Nouvelle collection';

  @override
  String get collectionNameHint => 'Nom de la collection';

  @override
  String get listsNewCollectionSubtitle =>
      'Regrouper des livres dans une liste que vous gardez';

  @override
  String get listsNewCollectionNeedsBookSubtitle =>
      'Commencez-la avec au moins un livre';

  @override
  String get listsNewPlaylistSubtitle =>
      'Alignez des livres à écouter dans l\'ordre';

  @override
  String get listsAddBooksNow => 'Ajouter des livres maintenant';

  @override
  String get listsPickBooksNext =>
      'Vous choisirez les livres ensuite. Une collection sur ce serveur en demande au moins un.';

  @override
  String get listsCreate => 'Créer';

  @override
  String get listsCollectionNeedsBook =>
      'Une collection demande au moins un livre, rien n\'a donc été créé.';

  @override
  String get listsCreateFailed => 'Impossible de la créer';

  @override
  String get castToDevice => 'Diffuser sur un appareil';

  @override
  String get settingsGroupCasting => 'Diffusion';

  @override
  String get castThroughPhoneLabel => 'Diffuser via ce téléphone';

  @override
  String get castThroughPhoneSubtitle =>
      'Pour un serveur que votre appareil de diffusion ne peut pas joindre seul. Le téléphone doit rester sur le même Wi-Fi pendant la diffusion';

  @override
  String get castNarratedUnavailable =>
      'Un livre narré à partir de son eBook ne peut pas être diffusé';

  @override
  String get searchingForCastDevices =>
      'Recherche d\'appareils de diffusion...';

  @override
  String get castDevice => 'Appareil de diffusion';

  @override
  String get stopCasting => 'Arrêter la diffusion';

  @override
  String get disconnect => 'Déconnecter';

  @override
  String get audioOutput => 'Sortie audio';

  @override
  String get noOutputDevicesFound => 'Aucun appareil de sortie trouvé';

  @override
  String get welcomeToAbsorb => 'Bienvenue dans Absorb';

  @override
  String get welcomeTagline => 'Un client Audiobookshelf.';

  @override
  String get welcomeAbsorbingTitle => 'Absorption';

  @override
  String get welcomeAbsorbingIntro =>
      'Nous utilisons \"absorber\" à la place de \"jouer\" et \"écouter\". Vous préférez le libellé classique ? Changez-le dans les paramètres.';

  @override
  String get welcomeAbsorbingTabBullet =>
      'Onglet Absorption - ce que vous écoutez en ce moment';

  @override
  String get welcomeAbsorbButtonBullet => 'Bouton Absorber - lancer la lecture';

  @override
  String get welcomeFullyAbsorbBullet =>
      'Absorber entièrement - marquer comme terminé';

  @override
  String get welcomeGettingAroundTitle => 'Se repérer';

  @override
  String get welcomeGettingAroundBody =>
      'Appuyez sur n\'importe quelle couverture pour ouvrir ses détails. Les cartes de poursuite d\'écoute sont différentes - touchez pour jouer immédiatement, appuyez et maintenez pour ouvrir les détails.';

  @override
  String get welcomeMakeItYoursTitle => 'Personnalisez-le';

  @override
  String get welcomeMakeItYoursBody =>
      'Explorez les paramètres pour ajuster Absorb à votre goût. La section Astuce & Fonctionnalités cachées qui s\'y trouve vaut la peine d\'être regardée.';

  @override
  String get getStarted => 'Commencer';

  @override
  String get showMore => 'Afficher plus';

  @override
  String get showLess => 'Afficher moins';

  @override
  String get readMore => 'Lire plus';

  @override
  String get removeDownloadQuestion => 'Supprimer le téléchargement ?';

  @override
  String get removeDownloadContent => 'Cela sera retiré de votre appareil.';

  @override
  String get removeWhichDownload =>
      'Le livre audio et l\'eBook sont tous deux sur cet appareil. Choisissez ce qu\'il faut retirer.';

  @override
  String get downloadRemoved => 'Téléchargement supprimé';

  @override
  String get finished => 'Terminé';

  @override
  String get saved => 'Téléchargé';

  @override
  String get selectLibrary => 'Sélectionner la bibliothèque';

  @override
  String get switchLibraryTooltip => 'Changer de bibliothèque';

  @override
  String get refreshTooltip => 'Rafraîchir';

  @override
  String get openNowPlayingTooltip => 'Ouvrir Lecture en cours';

  @override
  String get previousChapterTooltip => 'Chapitre précédent';

  @override
  String get nextChapterTooltip => 'Chapitre suivant';

  @override
  String get noBooksFound => 'Aucun livre trouvé';

  @override
  String get userFallback => 'Utilisateur';

  @override
  String get rootAdmin => 'Administrateur Root';

  @override
  String get admin => 'Admin';

  @override
  String get serverAdmin => 'Administrateur du serveur';

  @override
  String get serverAdminSubtitle =>
      'Gérer les utilisateurs, les bibliothèques et les paramètres du serveur';

  @override
  String serverUpdateAvailable(String version) {
    return 'Mise à jour du serveur disponible $version';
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
  String get justNow => 'À l\'instant';

  @override
  String minutesAgo(int count) {
    return 'Il y a $count min';
  }

  @override
  String hoursAgo(int count) {
    return 'Il y a $count h';
  }

  @override
  String daysAgo(int count) {
    return 'Il y a $count j';
  }

  @override
  String get audible => 'Audible';

  @override
  String get iTunes => 'iTunes';

  @override
  String get openLibrary => 'Ouvrir la bibliothèque';

  @override
  String get root => 'Racine';

  @override
  String get coverPlayPause => 'Lecture/pause sur la couverture';

  @override
  String get coverPlayPauseOnSubtitle =>
      'Activé - touchez la couverture pour lire ou mettre en pause';

  @override
  String get coverPlayPauseOffSubtitle =>
      'Désactivé - bouton lecture/pause dédié dans les commandes';

  @override
  String get cardBackground => 'Arrière-plan de la carte';

  @override
  String get bookCardsBackground => 'Cartes de livre';

  @override
  String get bookCardsBackgroundSubtitle =>
      'Derrière la carte du lecteur et les détails du livre';

  @override
  String get cardBackgroundBlurred => 'Flou';

  @override
  String get cardBackgroundGradient => 'Dégradé';

  @override
  String get cardBackgroundSolid => 'Uni';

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
  String get watchVersionMismatchTitle =>
      'La montre et le téléphone ne correspondent pas';

  @override
  String get keyboardShortcuts => 'Raccourcis clavier';

  @override
  String get startWithWindowsLabel => 'Start with Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Open the app when you sign in to this computer';

  @override
  String get startWithWindowsFailed => 'Could not change this in Windows';

  @override
  String get shortcutPlayPause => 'Lecture ou pause';

  @override
  String get shortcutSkip => 'Reculer ou avancer';

  @override
  String get shortcutChapter => 'Chapitre précédent ou suivant';

  @override
  String get shortcutTabs => 'Changer d\'onglet';

  @override
  String get shortcutSearch => 'Rechercher';

  @override
  String get shortcutBack => 'Retour';

  @override
  String get shortcutKeysPlayPause => 'Espace';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + Gauche ou Droite';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Maj + Gauche ou Droite';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + 1 à 5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + virgule';
  }

  @override
  String get shortcutKeysBack =>
      'Alt + Gauche, ou le bouton retour de la souris';

  @override
  String get watchVersionOlderBody =>
      'Absorb sur votre montre est plus ancien que sur ce téléphone. Activez la mise à jour automatique dans les paramètres de l\'app de la montre, ou installez la nouvelle app de la montre.';

  @override
  String get watchVersionNewerBody =>
      'Absorb sur votre montre est plus récent que sur ce téléphone. Mettez à jour Absorb sur ce téléphone pour que les deux correspondent.';

  @override
  String get cardBackgroundHydroDip => 'Hydro dip';

  @override
  String get cardBackgroundSoak => 'Trempé';

  @override
  String get cardBackgroundSoakIn => 'Imprégnation';

  @override
  String get cardSwipeStyle => 'Style de balayage des cartes';

  @override
  String get cardSwipeStyleClassic => 'Classique';

  @override
  String get cardSwipeStyleCarousel => 'Carrousel';

  @override
  String get cardSwipeStyleStack => 'Pile';

  @override
  String get queueModeMergedSubtitle =>
      'Arrêts de lecture, file d\'attente manuelle ou lecture automatique de l\'élément suivant';

  @override
  String get queueModeSeriesLabel => 'Séries';

  @override
  String get queueModeShowLabel => 'Podcast';

  @override
  String get queueModeInfoSeries => 'Séries';

  @override
  String get queueModeInfoSeriesDesc =>
      'Joue automatiquement le livre suivant dans une série ou le prochain épisode dans une série de podcasts.';

  @override
  String get resetButtonGridQuestion => 'Réinitialiser la grille de boutons ?';

  @override
  String get resetButtonGridContent =>
      'Cela restaurera la disposition, l\'ordre et les paramètres par défaut des boutons.';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get buttonGridReset => 'Réinitialiser la grille de boutons';

  @override
  String get resetButtonGrid => 'Réinitialiser la grille de boutons';

  @override
  String get chapterBarrierOnRewind => 'Limite de chapitre au rembobinage';

  @override
  String get chapterBarrierInfoTitle => 'Barrière de chapitre';

  @override
  String get chapterBarrierInfoContent =>
      'Lorsque vous sautez en arrière, la lecture s\'accroche au début du chapitre actuel au lieu de passer au précédent.\n\nAppuyez deux fois sur le bouton retour en arrière en 2 secondes pour franchir la barrière.';

  @override
  String get chapterBarrierOnRewindOnSubtitle =>
      'Activé - le rembobinage s\'arrête au début du chapitre';

  @override
  String get chapterBarrierOnRewindOffSubtitle =>
      'Désactivé - le rembobinage traverse les limites de chapitre';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return 'Activé - de $min s à $max s selon la durée de la pause';
  }

  @override
  String get rewindOnSessionStart => 'Rembobiner au début d\'une session';

  @override
  String get rewindOnSessionStartInfoContent =>
      'Le retour automatique normal se déclenche lorsque vous redémarrez après une pause dans une session active. Ce paramètre ajoute un retour en arrière lors du démarrage d\'une nouvelle session - par exemple après la fermeture de l\'application, lorsque la lecture a été arrêtée, ou si vous ouvrez l\'application à nouveau.\n\nQuand activé, la lecture redémarre par la quantité maximum de rembobinage au début de chaque nouvelle session afin que vous puissiez réentendre là où vous vous êtiez arrêté.';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return 'Activé - rembobine de $seconds s au début d\'une nouvelle session';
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
    return 'Pause de ${seconds}s';
  }

  @override
  String rewindMinPause(String minutes) {
    return 'Pause de $minutes min';
  }

  @override
  String rewindHrPause(String hours) {
    return 'Pause de $hours h';
  }

  @override
  String get rewindOneHrPause => '1 heure de pause';

  @override
  String speedValue(String speed) {
    return '${speed}x';
  }

  @override
  String secondsValue(String seconds) {
    return '$seconds s';
  }

  @override
  String minutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String get chimeBeforeSleep => 'Carillon avant la mise en veille';

  @override
  String get chimeBeforeSleepOnSubtitle =>
      'Joue une cloche douce quand le minuteur est sur le point de se terminer';

  @override
  String get chimeBeforeSleepOffSubtitle =>
      'Aucun avertissement sonore avant la mise en veille';

  @override
  String get windDownDuration => 'Durée de l\'extinction progressive';

  @override
  String windDownDurationSubtitle(int seconds) {
    return 'Le fondu et le carillon commencent $seconds s avant la mise en veille';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return 'Baisse progressivement le volume pendant les $seconds dernières secondes';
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
  String get endOfChapterShort => 'Fin de chapitre';

  @override
  String get endOfChapterOnSubtitle => 'Arrêter à la fin du chapitre en cours';

  @override
  String get endOfChapterOffSubtitle =>
      'Utiliser un minuteur de veille programmé';

  @override
  String get showExplicitBadge => 'Afficher le badge explicite';

  @override
  String get showExplicitBadgeOnSubtitle =>
      'Les éléments explicites affichent un badge \"E\"';

  @override
  String get showExplicitBadgeOffSubtitle =>
      'Désactivé - badge explicite masqué';

  @override
  String get showEbookBadge => 'Afficher le badge eBook';

  @override
  String get showEbookBadgeOnSubtitle =>
      'Les livres avec un eBook affichent une icône de livre sur la couverture';

  @override
  String get showEbookBadgeOffSubtitle => 'Désactivé - badge eBook masqué';

  @override
  String get libraryFallback => 'Bibliothèque';

  @override
  String get preReleaseUpdatesInfoTitle => 'Mises-à-jour préliminaires';

  @override
  String get preReleaseUpdatesInfoContent =>
      'Lorsque cette option est activée, le vérificateur de mise à jour vous informera également des versions alpha et pré-versions de GitHub. Elles peuvent être moins stables mais incluent les dernières fonctionnalités et correctifs.';

  @override
  String get includePreReleases => 'Inclure les pré-versions';

  @override
  String get includePreReleasesOnSubtitle =>
      'Activé - vérification des versions alpha et pré-versions';

  @override
  String get includePreReleasesOffSubtitle =>
      'Désactivé - versions stables uniquement';

  @override
  String get setTooltip => 'Définir';

  @override
  String get saveAbsorbBackup => 'Enregistrer la sauvegarde d\'Absorb';

  @override
  String get checkForUpdate => 'Rechercher les mises à jour';

  @override
  String get onLatestVersion => 'Vous avez la dernière version';

  @override
  String get updateAvailable => 'Mise à jour disponible';

  @override
  String get preReleaseAvailable => 'Pré-version disponible';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'Une nouvelle $kind d\'Absorb est disponible : $latest\n\nVersion actuelle : $current.';
  }

  @override
  String get updateKindPreRelease => 'pré-release';

  @override
  String get updateKindVersion => 'version';

  @override
  String get downloadButton => 'Télécharger';

  @override
  String get updateDownloading => 'Téléchargement de la mise-à-jour...';

  @override
  String get updateInstallPermissionDenied =>
      'Autorisation d\'installation refusée. Activez \"Installer des applications inconnues\" pour Absorb dans les paramètres du système.';

  @override
  String get updateOpeningInBrowser =>
      'Échec de la mise à jour dans l\'app, ouverture du navigateur';

  @override
  String get sendToEreader => 'Envoyer vers l\'E-Reader';

  @override
  String sendingToEreader(String device) {
    return 'Envoi à $device...';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return 'Envoyé à $device';
  }

  @override
  String get sendToEreaderFailed => 'Impossible d\'envoyer l\'eBook';

  @override
  String get pickEreaderDevice => 'Choisissez un appareil';

  @override
  String get adminEmail => 'Courriel';

  @override
  String get adminEmailSubtitle => 'SMTP et appareils de lecture électronique';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => 'Guide de configuration';

  @override
  String get smtpHost => 'Hôte';

  @override
  String get smtpPort => 'Port';

  @override
  String get smtpSecure => 'Sécurisé';

  @override
  String get smtpRejectUnauthorized => 'Rejeter le TLS non autorisé';

  @override
  String get smtpUser => 'Utilisateur';

  @override
  String get smtpPass => 'Mot de passe';

  @override
  String get smtpFromAddress => 'Adresse de l\'expéditeur';

  @override
  String get smtpTestAddress => 'Adresse de test';

  @override
  String get smtpSendTest => 'Envoyer un test';

  @override
  String get smtpSaveSettings => 'Enregistrer';

  @override
  String get smtpSaved => 'Paramètres email enregistrés';

  @override
  String get smtpSaveFailed => 'Impossible d\'enregistrer les paramètres email';

  @override
  String get smtpTestSent => 'Email de test envoyé';

  @override
  String get smtpTestFailed => 'L\'email de test a échoué';

  @override
  String get ereaderDevicesTitle => 'Appareils de lecture électronique';

  @override
  String get ereaderDevicesEmpty =>
      'Aucun appareil pour l\'instant. Ajoutez-en un ci-dessous.';

  @override
  String get addEreaderDevice => 'Ajouter un appareil';

  @override
  String get editEreaderDevice => 'Modifier l\'appareil';

  @override
  String get deleteEreaderDevice => 'Supprimer';

  @override
  String get ereaderDeviceName => 'Nom';

  @override
  String get ereaderDeviceEmail => 'Courriel';

  @override
  String get ereaderAvailability => 'Qui peut utiliser cet appareil';

  @override
  String get ereaderAvailAdminOrUp => 'Admins seulement';

  @override
  String get ereaderAvailUserOrUp => 'Tous les utilisateurs';

  @override
  String get ereaderAvailGuestOrUp => 'Tout le monde';

  @override
  String get ereaderAvailSpecificUsers => 'Utilisateurs précis';

  @override
  String ereaderSpecificUsersN(int count) {
    return 'Utilisateurs précis ($count)';
  }

  @override
  String get ereaderDevicesSaved => 'Appareils enregistrés';

  @override
  String get ereaderDevicesSaveFailed =>
      'Impossible d\'enregistrer les appareils';

  @override
  String libraryCountOne(int count) {
    return '$count bibliothèque';
  }

  @override
  String libraryCountOther(int count) {
    return '$count bibliothèques';
  }

  @override
  String serverVersionLabel(String version) {
    return 'Serveur $version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  Serveur $version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$day/$month/$year';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed =>
      'Triés par position (inversé)';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '\"$title\" à $position';
  }

  @override
  String get deleteBookmarkQuestion => 'Supprimer le signet ?';

  @override
  String get cardIconsOnlyChip => 'Icônes uniquement';

  @override
  String get cardMoreInGridChip => '\"Plus\" dans la grille';

  @override
  String get cardLayoutHidden => 'Masqué';

  @override
  String get roundNameWake => 'Écran allumé';

  @override
  String get roundNameFind => 'Rechercher';

  @override
  String get roundNameTranscript => 'Transcription';

  @override
  String cardLayoutLimit(int count) {
    return 'Jusqu\'à $count boutons sur la carte';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return 'Jusqu\'à $count boutons dans la barre, Plus compris';
  }

  @override
  String get speed => 'Vitesse';

  @override
  String get details => 'Détails';

  @override
  String get episodeDetailsLabel => 'Détails de l\'épisode';

  @override
  String get bookDetailsLabel => 'Détails du livre';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => 'Égaliseur';

  @override
  String get cast => 'Diffuser';

  @override
  String castingToDevice(String device) {
    return 'Diffusion vers $device';
  }

  @override
  String castToDeviceNamed(String device) {
    return 'Diffuser vers $device';
  }

  @override
  String get historyShort => 'Historique';

  @override
  String atPosition(String position) {
    return 'à $position';
  }

  @override
  String chaptersChip(int count) {
    return '$count chapitres';
  }

  @override
  String chapterNumber(int number) {
    return 'Chapitre $number';
  }

  @override
  String kbpsValue(int value) {
    return '$value kbps';
  }

  @override
  String get fileInfoTitle => 'Infos du fichier';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => 'Ce livre n\'a aucun détail de fichier.';

  @override
  String get fileInfoAudio => 'Audio';

  @override
  String get fileInfoEbook => 'eBook';

  @override
  String get fileInfoOther => 'Autres fichiers';

  @override
  String get fileInfoBookOrbitNote =>
      'BookOrbit n\'indique ni le codec ni le débit.';

  @override
  String fileInfoChannels(int count) {
    return '$count canaux';
  }

  @override
  String get fileInfoCover => 'Couverture';

  @override
  String get fileInfoMetadata => 'Métadonnées';

  @override
  String get fileInfoSupplement => 'Extra';

  @override
  String get fileInfoPathCopied => 'Chemin copié';

  @override
  String get resetMayNotHaveSynced =>
      'La réinitialisation n\'a peut-être pas été synchronisée - vérifiez votre serveur';

  @override
  String failedToDownloadEbook(int code) {
    return 'Échec du téléchargement de l\'eBook ($code)';
  }

  @override
  String get serverReturnedErrorPage =>
      'Le serveur a renvoyé une page d\'erreur au lieu du fichier ebook';

  @override
  String ebookSaved(String filename) {
    return '$filename enregistré';
  }

  @override
  String errorSavingEbook(String error) {
    return 'Erreur d\'enregistrement de l\'eBook : $error';
  }

  @override
  String failedToSaveError(String error) {
    return 'Échec de l\'enregistrement : $error';
  }

  @override
  String get adminBackupsLabel => 'Sauvegardes';

  @override
  String get adminListeningNow => 'À l\'écoute en ce moment';

  @override
  String get adminLibraries => 'Bibliothèques';

  @override
  String get adminLibraryShows => 'séries';

  @override
  String get adminLibraryBooks => 'livres';

  @override
  String get adminLibraryFolders => 'dossiers';

  @override
  String get adminLibrarySize => 'taille';

  @override
  String get adminLibraryDuration => 'durée';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count éléments manquants ou invalides',
      one: '1 élément manquant ou invalide',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => 'Vérification';

  @override
  String get adminMissingTitle => 'Éléments manquants';

  @override
  String adminMissingSubtitle(String library) {
    return 'Entrées de $library dont les fichiers sont manquants ou illisibles';
  }

  @override
  String get adminMissingNone => 'Aucun élément manquant ou invalide';

  @override
  String get adminMissingBadge => 'Manquant';

  @override
  String get adminInvalidBadge => 'Invalide';

  @override
  String get adminMissingDeleteTitle => 'Supprimer l\'élément';

  @override
  String adminMissingDeleteOneContent(String title) {
    return 'Supprimer \"$title\" d\'Audiobookshelf ?';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return 'Supprimer $count éléments d\'Audiobookshelf ?';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return 'Supprimer $count';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return '$title supprimé';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count entrées retirées',
      one: '1 entrée retirée',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => 'Échec de la suppression de l\'entrée';

  @override
  String get adminMatchAction => 'Faire correspondre';

  @override
  String adminMatchingStarted(String name) {
    return 'Correspondance lancée pour $name';
  }

  @override
  String get adminMatchFailed => 'Échec';

  @override
  String adminScanFailed(String name) {
    return 'Échec du scan de $name';
  }

  @override
  String get adminPurgeCacheFailed => 'Échec';

  @override
  String get adminUsersRootBadge => 'root';

  @override
  String get adminUsersAdminBadge => 'admin';

  @override
  String get adminUsersDisabledBadge => 'désactivé';

  @override
  String get adminUsersEditUserTooltip => 'Modifier l’utilisateur';

  @override
  String get adminUsersOnlineNow => 'En ligne actuellement';

  @override
  String adminUsersLastSeen(String time) {
    return 'Vu pour la dernière fois $time';
  }

  @override
  String get adminUsersNever => 'Jamais';

  @override
  String get adminUsersTotal => 'Total';

  @override
  String get adminUsersNoReadingActivity => 'Aucune activité de lecture';

  @override
  String get adminUsersLoadingDots => 'Chargement...';

  @override
  String get adminUsersLoadMoreSessions => 'Charger plus de sessions';

  @override
  String get adminUsersNoRecentSessions => 'Aucune session récente';

  @override
  String get adminUsersLibraryProgress => 'Progression de la bibliothèque';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return 'Charger plus ($count restantes)';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return 'il y a $count mois';
  }

  @override
  String get adminUsersNewUser => 'Nouvel utilisateur';

  @override
  String get adminUsersEditUser => 'Modifier l’utilisateur';

  @override
  String get adminUsersUsername => 'Utilisateur';

  @override
  String get adminUsersEnterUsername => 'Saisissez le nom d\'utilisateur';

  @override
  String get adminUsersPassword => 'Mot de passe';

  @override
  String get adminUsersNewPassword => 'Nouveau mot de passe';

  @override
  String get adminUsersEnterPassword => 'Saisissez le mot de passe';

  @override
  String get adminUsersLeaveBlankToKeep => 'Laissez vide pour garder l\'actuel';

  @override
  String get adminUsersAccountType => 'Type de compte';

  @override
  String get adminUsersTypeGuest => 'Invité';

  @override
  String get adminUsersTypeUser => 'Utilisateur';

  @override
  String get adminUsersTypeAdmin => 'Admin';

  @override
  String get adminUsersStatus => 'Statut';

  @override
  String get adminUsersAccountActive => 'Compte actif';

  @override
  String get adminUsersAccountActiveSub =>
      'Les comptes désactivés ne peuvent pas se connecter';

  @override
  String get adminUsersLocked => 'Verrouillé';

  @override
  String get adminUsersLockedSub => 'Empêche les changements de mot de passe';

  @override
  String get adminUsersPermissions => 'Permissions';

  @override
  String get adminUsersPermDownload => 'Télécharger';

  @override
  String get adminUsersPermUpdate => 'Mise à jour';

  @override
  String get adminUsersPermUpdateSub =>
      'Modifier les métadonnées et les éléments de la bibliothèque';

  @override
  String get adminUsersPermDelete => 'Supprimer';

  @override
  String get adminUsersPermUpload => 'Téléverser';

  @override
  String get adminUsersPermExplicit => 'Contenu explicite';

  @override
  String get adminUsersLibraryAccess => 'Accès aux bibliothèques';

  @override
  String get adminUsersAccessAllLibraries => 'Accès à toutes les bibliothèques';

  @override
  String get adminUsersCreateUser => 'Créer un utilisateur';

  @override
  String get adminUsersSaveChanges => 'Enregistrer les modifications';

  @override
  String get adminUsersUsernameRequired => 'Nom d\'utilisateur requis';

  @override
  String get adminUsersPickLibrary =>
      'Choisissez au moins une bibliothèque, ou activez l\'accès à toutes les bibliothèques';

  @override
  String get adminUsersPasswordRequired => 'Mot de passe requis';

  @override
  String get adminUsersUserCreated => 'Utilisateur créé';

  @override
  String get adminUsersUserUpdated => 'Utilisateur mis à jour';

  @override
  String get adminUsersFailedCreate => 'Échec de la création de l\'utilisateur';

  @override
  String get adminUsersFailedUpdate =>
      'Échec de la mise à jour de l\'utilisateur';

  @override
  String get adminUsersThisUser => 'cet utilisateur';

  @override
  String get adminUsersDeleteUserTitle => 'Supprimer l\'utilisateur ?';

  @override
  String adminUsersDeleteUserContent(String name) {
    return 'Supprimer définitivement $name ?';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$name supprimé';
  }

  @override
  String get adminUsersFailedDelete =>
      'Échec de la suppression de l\'utilisateur';

  @override
  String get adminUsersUnlinkOpenId => 'Dissocier OpenID';

  @override
  String get adminUsersUnlinkOpenIdTitle => 'Dissocier OpenID ?';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return 'Supprimer la connexion OpenID pour $name? Il devra se connecter à nouveau avec OpenID pour ré-associer.';
  }

  @override
  String get adminUsersOpenIdUnlinked => 'OpenID dissocié';

  @override
  String get adminUsersFailedUnlinkOpenId =>
      'Échec de la dissociation d\'OpenID';

  @override
  String adminUsersByAuthor(String author) {
    return 'par $author';
  }

  @override
  String get adminUsersListened => 'Écouté';

  @override
  String get adminUsersStartedAtPosition => 'Commencé à la position';

  @override
  String get adminUsersEndedAtPosition => 'Terminé à la position';

  @override
  String get adminUsersTotalDuration => 'Durée totale';

  @override
  String get adminUsersStarted => 'Commencé';

  @override
  String get adminUsersUpdated => 'Mis à jour';

  @override
  String get adminUsersClient => 'Client';

  @override
  String get adminUsersDevice => 'Appareil';

  @override
  String get adminUsersOs => 'OS';

  @override
  String get adminUsersPlayMethod => 'Méthode de lecture';

  @override
  String get adminUsersPlayDirect => 'Lecture directe';

  @override
  String get adminUsersPlayDirectStream => 'Flux direct';

  @override
  String get adminUsersPlayTranscode => 'Transcoder';

  @override
  String get adminUsersPlayLocal => 'Local';

  @override
  String get adminPodcastsCheckNewEpisodesTitle =>
      'Rechercher de nouveaux épisodes';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      'Cela vérifiera les flux RSS de toutes les podcasts et téléchargera les nouveaux épisodes trouvés (si le téléchargement automatique est activé).';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle =>
      'Analyser le flux RSS et télécharger les nouveaux épisodes';

  @override
  String get adminPodcastsCheck => 'Vérifier';

  @override
  String get adminPodcastsCheckingForNew => 'Recherche de nouveaux épisodes…';

  @override
  String get adminPodcastsCheckingForNewDots =>
      'Recherche de nouveaux épisodes...';

  @override
  String get adminPodcastsFailedCheckEpisodes =>
      'Échec de la vérification des épisodes';

  @override
  String get adminPodcastsCheckFeedsTooltip =>
      'Rechercher de nouveaux épisodes dans les flux';

  @override
  String get adminPodcastsNoPodcastsYet => 'Pas encore de podcasts';

  @override
  String get adminPodcastsTapPlusHint =>
      'Touchez + pour chercher et ajouter des séries';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return '$count épisodes';
  }

  @override
  String get adminPodcastsAddPodcast => 'Ajouter un podcast';

  @override
  String get adminPodcastsCouldNotFindFeed => 'Flux du podcast introuvable';

  @override
  String get adminPodcastsSearchHint => 'Rechercher des podcasts…';

  @override
  String get adminPodcastsSearchItunesHint => 'Rechercher dans iTunes...';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return 'Rechercher \"$query\" dans iTunes';
  }

  @override
  String get adminPodcastsNoPodcastsFound => 'Aucun podcast trouvé';

  @override
  String get adminPodcastsRelToday => 'Aujourd\'hui';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return 'Il y a $count sem';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return 'Il y a $count mois';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return 'Il y a $count a';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return 'Mis à jour $when';
  }

  @override
  String get adminPodcastsGenreAll => 'Tous';

  @override
  String get adminPodcastsGenreTrending => 'Tendances';

  @override
  String get adminPodcastsGenreArts => 'Arts';

  @override
  String get adminPodcastsGenreComedy => 'Comédie';

  @override
  String get adminPodcastsGenreEducation => 'Éducation';

  @override
  String get adminPodcastsGenreTvFilm => 'TV & Film';

  @override
  String get adminPodcastsGenreMusic => 'Musique';

  @override
  String get adminPodcastsGenreNews => 'Actualités';

  @override
  String get adminPodcastsGenreReligion => 'Religion';

  @override
  String get adminPodcastsGenreScience => 'Science';

  @override
  String get adminPodcastsGenreSports => 'Sports';

  @override
  String get adminPodcastsGenreTechnology => 'Technologie';

  @override
  String get adminPodcastsGenreBusiness => 'Affaires';

  @override
  String get adminPodcastsGenreFiction => 'Fiction';

  @override
  String get adminPodcastsGenreSocietyCulture => 'Société & Culture';

  @override
  String get adminPodcastsGenreHealthFitness => 'Santé & Fitness';

  @override
  String get adminPodcastsGenreTrueCrime => 'Documentaire criminel';

  @override
  String get adminPodcastsGenreHistory => 'Historique';

  @override
  String get adminPodcastsGenreKidsFamily => 'Enfants & Famille';

  @override
  String get adminPodcastsPodcastFallback => 'Podcast';

  @override
  String get adminPodcastsEpisodeFallback => 'Épisode';

  @override
  String get adminPodcastsNoFeedFound => 'Aucune URL de flux trouvée';

  @override
  String get adminPodcastsNoFeedAvailable => 'Aucune URL de flux disponible';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return '$title ajouté à la bibliothèque';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return 'Échec de l\'ajout de $title';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return '$count épisodes dans le flux';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '+ $count autres épisodes';
  }

  @override
  String get adminPodcastsAdding => 'Ajout en cours…';

  @override
  String get adminPodcastsAddToLibrary => 'Ajouter à la bibliothèque';

  @override
  String get adminPodcastsRemoveShowTitle => 'Retirer la série ?';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return 'Supprimer «$title» et tous ses épisodes du serveur? Cette action est irréversible.';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return '\"$title\" retiré';
  }

  @override
  String get adminPodcastsFailedRemoveShow => 'Échec du retrait de la série';

  @override
  String get adminPodcastsRemoveShowTooltip => 'Retirer la série';

  @override
  String get adminPodcastsSelectMultipleTooltip => 'Sélection multiple';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return '$count téléchargés';
  }

  @override
  String get adminPodcastsTabDownloaded => 'Téléchargé';

  @override
  String get adminPodcastsTabFeed => 'Flux';

  @override
  String get adminPodcastsTabSettings => 'Paramètres';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return 'Téléchargement de \"$title\"';
  }

  @override
  String get adminPodcastsFailedDownload => 'Échec du téléchargement';

  @override
  String get adminPodcastsDeleteEpisodeTitle => 'Supprimer l\'épisode ?';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return 'Supprimer \"$title\" ?';
  }

  @override
  String get adminPodcastsDeleted => 'Supprimé';

  @override
  String get adminPodcastsFailed => 'Échec';

  @override
  String get adminPodcastsDeleteEpisodesTitle => 'Supprimer les épisodes ?';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return 'Supprimer $count épisode(s) du serveur ?';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return '$count épisode(s) supprimé(s)';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload =>
      'Parcourir le flux pour télécharger';

  @override
  String get adminPodcastsDownloadingDots => 'Téléchargement...';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return 'Supprimer $count épisode(s)';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return 'Téléchargement de $count épisode(s)';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return 'Télécharger $count épisode(s)';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter =>
      'Chercher les épisodes après le';

  @override
  String get adminPodcastsSelectDate => 'Choisir une date';

  @override
  String get adminPodcastsMaxEpisodes => 'Nombre max d\'épisodes à télécharger';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return 'Aucun nouvel épisode trouvé après le $date';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return 'Nouveaux épisodes trouvés : $count - téléchargement';
  }

  @override
  String get adminPodcastsFailedToCheckNew =>
      'Échec de la recherche de nouveaux épisodes';

  @override
  String get adminPodcastsCheckAndDownload => 'Vérifier & Télécharger';

  @override
  String get adminPodcastsMatchPodcast => 'Faire correspondre le podcast';

  @override
  String get adminPodcastsMatchPodcastSubtitle =>
      'Chercher dans iTunes pour mettre à jour la couverture et les métadonnées';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes =>
      'Télécharger automatiquement les nouveaux épisodes';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle =>
      'Le serveur télécharge automatiquement les nouveaux épisodes';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle =>
      'Les nouveaux épisodes ne sont pas téléchargés automatiquement';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate =>
      'Échec de la mise à jour du téléchargement automatique';

  @override
  String get adminPodcastsMaxEpisodesToKeep =>
      'Nombre max d\'épisodes à garder';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      '0 conserve tous les épisodes. Après le téléchargement automatique d\'un nouvel épisode, Audiobookshelf supprime l\'épisode le plus ancien lorsque la série dépasse cette limite.';

  @override
  String get adminPodcastsNoEpisodeLimit => 'Aucune limite';

  @override
  String get adminPodcastsEpisodeLimitInvalid =>
      'Saisissez 0 ou un nombre entier';

  @override
  String get adminPodcastsCheckSchedule => 'Planification de la vérification';

  @override
  String get adminPodcastsFrequency => 'Fréquence';

  @override
  String get adminPodcastsFreqHourly => 'Toutes les heures';

  @override
  String get adminPodcastsFreqDaily => 'Quotidiennement';

  @override
  String get adminPodcastsFreqWeekly => 'Hebdomadaire';

  @override
  String get adminPodcastsDay => 'Jour';

  @override
  String get adminPodcastsTime => 'Heure';

  @override
  String get adminPodcastsDaySun => 'Dim';

  @override
  String get adminPodcastsDayMon => 'Lun';

  @override
  String get adminPodcastsDayTue => 'Mar';

  @override
  String get adminPodcastsDayWed => 'Mer';

  @override
  String get adminPodcastsDayThu => 'Jeu';

  @override
  String get adminPodcastsDayFri => 'Ven';

  @override
  String get adminPodcastsDaySat => 'Sam';

  @override
  String get adminPodcastsFeedUrl => 'URL du flux';

  @override
  String get adminPodcastsBack => 'Retour';

  @override
  String get adminPodcastsRootOnly => 'Root uniquement';

  @override
  String get adminPodcastsDeleting => 'Suppression...';

  @override
  String get adminPodcastsDeleteEpisode => 'Supprimer l\'épisode';

  @override
  String adminPodcastsSeasonChip(String season) {
    return 'Saison $season';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return 'Ép. $number';
  }

  @override
  String get adminPodcastsApplyingMatch =>
      'Application de la correspondance...';

  @override
  String get adminPodcastsNoResults => 'Aucun résultat';

  @override
  String get adminPodcastsPodcastMatched =>
      'Podcast mis en correspondance et mis à jour';

  @override
  String get adminPodcastsFailedMatch =>
      'Échec de la mise en correspondance du podcast';

  @override
  String get adminPodcastsSelectAll => 'Tout sélectionner';

  @override
  String get adminPodcastsSelectAllNew => 'Nouveaux uniquement';

  @override
  String get adminPodcastsSortNewestFirst => 'Les plus récents en premier';

  @override
  String get adminPodcastsSortOldestFirst => 'Les plus anciens en premier';

  @override
  String get adminPodcastsEditInfo => 'Modifier les informations';

  @override
  String get adminPodcastsEditInfoSubtitle =>
      'Modifier le titre, la description, la couverture et plus';

  @override
  String get adminPodcastsEditTitle => 'Modifier le podcast';

  @override
  String get adminPodcastsReleaseDate => 'Date de parution';

  @override
  String get adminPodcastsExplicit => 'Explicite';

  @override
  String get adminPodcastsExplicitSubtitle =>
      'Marquer ce podcast comme explicite';

  @override
  String get episodeListEpisodeFallback => 'Épisode';

  @override
  String get episodeListUnknownPodcast => 'Podcast inconnu';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes marqués comme terminés',
      one: '1 épisode marqué comme terminé',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes marqués comme inachevés',
      one: '1 épisode marqué comme inachevé',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes =>
      'Se désabonner des nouveaux épisodes';

  @override
  String get episodeListSubscribeToNewEpisodes =>
      'S\'abonner aux nouveaux épisodes';

  @override
  String get episodeListSubscribeTitle => 'S\'abonner à ce podcast ?';

  @override
  String get episodeListSubscribeContent =>
      'Les nouveaux épisodes seront automatiquement téléchargés et ajoutés à votre file d’attente d’absorption lorsqu’ils apparaîtront sur le serveur.';

  @override
  String get episodeListSubscribe => 'S\'abonner';

  @override
  String get episodeListShowFinishedEpisodes => 'Afficher les épisodes achevés';

  @override
  String get episodeListHideFinishedEpisodes => 'Cacher les épisodes achevés';

  @override
  String get episodeListHideFinished => 'Masquer les terminés';

  @override
  String get episodeListShowSettings => 'Afficher les paramètres';

  @override
  String get episodeListPlaysNewerToOlder =>
      'Lit les épisodes du plus récent au plus ancien';

  @override
  String get episodeListPlaysOlderToNewer =>
      'Lit les épisodes du plus ancien au plus récent';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count épisodes',
      one: '1 épisode',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non terminés',
      one: '1 non terminé',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => 'Téléchargement automatique';

  @override
  String get episodeListSubscribedChip => 'Abonné';

  @override
  String get episodeListExplicitChip => 'Explicite';

  @override
  String get episodeListSortNewest => 'Les plus récents';

  @override
  String get episodeListSortOldest => 'Les plus anciens';

  @override
  String get episodeListSortBy => 'Trier les épisodes';

  @override
  String get episodeListSortPubDate => 'Date de publication';

  @override
  String get episodeListSortTitle => 'Titre';

  @override
  String get episodeListSortSeason => 'Saison';

  @override
  String get episodeListSortEpisode => 'Numéro d\'épisode';

  @override
  String get episodeListSortFileName => 'Nom de fichier';

  @override
  String get episodeListSortReverseHint =>
      'Touchez à nouveau pour inverser l\'ordre';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return '\"$title\" ajouté à l\'Absorption';
  }

  @override
  String get episodeDetailEpisodeFallback => 'Épisode';

  @override
  String get episodeDetailMarkedNotFinished => 'Marqué comme non terminé';

  @override
  String get episodeDetailMarkedFinishedNice =>
      'Marqué comme terminé - bravo !';

  @override
  String get episodeDetailMarkAbsorbedContent =>
      'Votre progression sera définie à 100% pour cet épisode.';

  @override
  String get episodeDetailResetProgressContent =>
      'Ceci effacera toute la progression de cet épisode et le réinitialisera au début. Cela ne peut pas être annulé.';

  @override
  String get episodeDetailToday => 'Aujourd\'hui';

  @override
  String get episodeDetailYesterday => 'Hier';

  @override
  String episodeDetailDaysAgo(int count) {
    return 'Il y a $count j';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return 'Il y a $count sem';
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
  String get episodeDetailResume => 'Reprendre';

  @override
  String get episodeDetailPlayEpisode => 'Lire l\'épisode';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return 'Épisode $number';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return 'Saison $number';
  }

  @override
  String get editMetadataUpdatedFromMatch =>
      'Métadonnées mises à jour depuis la correspondance';

  @override
  String editMetadataConfirmMatch(String title) {
    return 'Cela mettra à jour les métadonnées du serveur pour ce livre en utilisant :\n\n\"$title\"\n\nTous les champs et la couverture seront remplacés sur le serveur.';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return 'Ceci mettra à jour les métadonnées du serveur pour ce livre en utilisant :\n\n\"$title\" par $author\n\nTous les champs et la couverture seront remplacés sur le serveur.';
  }

  @override
  String get seriesBooksFindMissingTitle => 'Trouver les livres manquants';

  @override
  String get seriesBooksFindMissingContent =>
      'Ceci cherche sur Audible pour trouver dans cette série des livres qui peuvent être manquants dans votre bibliothèque.\n\nLes livres sont trouvés d\'abord par ASIN (selon que votre serveur a des ASINs pour ses livres), sinon fait une correspondance de titre. Il se peut que les résultats ne soient pas parfaitement exacts.';

  @override
  String get seriesBooksCouldNotFindOnAudible =>
      'Impossible de trouver cette série sur Audible';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela va effacer le statut fini pour les $count livres de cette série.',
      one: 'Cela effacera le statut fini du livre de cette série.',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cela marquera les $count livres de cette série comme terminé.',
      one: 'Cela marquera le livre de cette série comme terminé.',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => 'Décocher tout';

  @override
  String get seriesBooksShowAllBooks => 'Afficher tous les livres';

  @override
  String get seriesBooksGroupBySubSeries => 'Regrouper par sous-série';

  @override
  String get seriesBooksLoadingSubSeries => 'Chargement des sous-séries...';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => 'Terminé';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => 'Diffusion';

  @override
  String get expandedCardDeviceFallback => 'Appareil';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '$position dans $bookTitle';
  }

  @override
  String get bookmarksScreenClose => 'Fermer';

  @override
  String get bookmarksScreenSortNewest => 'Plus récents';

  @override
  String get bookmarksScreenSortPosition => 'Position';

  @override
  String statsScreenStreakDays(int count) {
    return '${count}j';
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
  String get statsScreenDayMon => 'Lun';

  @override
  String get statsScreenDayTue => 'Mar';

  @override
  String get statsScreenDayWed => 'Mer';

  @override
  String get statsScreenDayThu => 'Jeu';

  @override
  String get statsScreenDayFri => 'Ven';

  @override
  String get statsScreenDaySat => 'Sam';

  @override
  String get statsScreenDaySun => 'Dim';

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
  String get statsScreenCouldNotLoadItem => 'Impossible de charger l\'élément';

  @override
  String get statsScreenCouldNotFindEpisode =>
      'Impossible de trouver l\'épisode';

  @override
  String statsScreenByAuthor(String author) {
    return 'de $author';
  }

  @override
  String get statsScreenListened => 'Écouté';

  @override
  String get sessionEditTitle => 'Modifier la session';

  @override
  String get sessionDayLabel => 'Jour';

  @override
  String get sessionEndPosition => 'Position de fin';

  @override
  String get sessionEndPositionHint =>
      'Modifier ceci peut aussi mettre à jour votre progression actuelle.';

  @override
  String get statsViewSessions => 'Voir les sessions';

  @override
  String statsSessionsForDate(String date) {
    return 'Sessions du $date';
  }

  @override
  String get statsNoSessionsForDate =>
      'Aucune session d\'écoute trouvée pour ce jour';

  @override
  String get statsSearchSessions => 'Sessions de recherche';

  @override
  String get statsNoSessionSearchResults =>
      'Aucune session ne correspond à votre recherche';

  @override
  String get statsSessionsLoadFailed =>
      'Impossible de charger les sessions de ce jour';

  @override
  String get sessionDeleteConfirmTitle => 'Supprimer la session ?';

  @override
  String get sessionDeleteConfirmBody =>
      'Cela supprime la session et réduit vos totaux d\'écoute de sa durée. Cela ne peut pas être annulé.';

  @override
  String get sessionSaved => 'Session mise à jour';

  @override
  String get sessionDeleted => 'Session supprimée';

  @override
  String get sessionSaveFailed => 'Impossible d\'enregistrer les modifications';

  @override
  String get sessionDeleteFailed => 'Impossible de supprimer cette session';

  @override
  String get statsScreenStartedAtPosition => 'Commencé à la position';

  @override
  String get statsScreenEndedAtPosition => 'Terminé à la position';

  @override
  String get statsScreenTotalDuration => 'Durée totale';

  @override
  String get statsScreenStarted => 'Commencé';

  @override
  String get statsScreenUpdated => 'Mis à jour';

  @override
  String get statsScreenClient => 'Client';

  @override
  String get statsScreenDevice => 'Appareil';

  @override
  String get statsScreenOs => 'OS';

  @override
  String get statsScreenPlayMethod => 'Méthode de lecture';

  @override
  String get statsScreenLoading => 'Chargement...';

  @override
  String get statsScreenJumpToStart => 'Aller au début';

  @override
  String get statsScreenJumpToEnd => 'Aller à la fin';

  @override
  String get statsScreenPlayMethodDirect => 'Lecture directe';

  @override
  String get statsScreenPlayMethodDirectStream => 'Flux direct';

  @override
  String get statsScreenPlayMethodTranscode => 'Transcodage';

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
    return '$day $month $year à $hour:$minute $ampm';
  }

  @override
  String get statsScreenMonthJan => 'Jan';

  @override
  String get statsScreenMonthFeb => 'Fév';

  @override
  String get statsScreenMonthMar => 'Mar';

  @override
  String get statsScreenMonthApr => 'Avr';

  @override
  String get statsScreenMonthMay => 'Mai';

  @override
  String get statsScreenMonthJun => 'Jui';

  @override
  String get statsScreenMonthJul => 'Juil';

  @override
  String get statsScreenMonthAug => 'Aoû';

  @override
  String get statsScreenMonthSep => 'Sep';

  @override
  String get statsScreenMonthOct => 'Oct';

  @override
  String get statsScreenMonthNov => 'Nov';

  @override
  String get statsScreenMonthDec => 'Déc';

  @override
  String get upcomingReleasesTitle => 'Sorties à venir';

  @override
  String get upcomingReleasesRescanTitle => 'Rescanner ?';

  @override
  String upcomingReleasesRescanContent(int days) {
    return 'Ces résultats sont vieux de $days jours. Les dates de parution ont pu changer - voulez-vous scanner de nouveau ?';
  }

  @override
  String get upcomingReleasesNotNow => 'Plus tard';

  @override
  String get upcomingReleasesRescan => 'Rescanner';

  @override
  String get upcomingReleasesRescanReleaseDate => 'Rescanner la date de sortie';

  @override
  String get upcomingReleasesRescanning => 'Nouvelle analyse...';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return 'Mis à jour - $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound =>
      'Aucune date de sortie trouvée';

  @override
  String get upcomingReleasesRescanFailed => 'Échec du nouveau scan';

  @override
  String get upcomingReleasesRemoveFromList => 'Supprimer de la liste';

  @override
  String get upcomingReleasesRemovedFromList => 'Retiré de la liste';

  @override
  String get upcomingReleasesDateChip => 'Date';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return 'Vérification de $name... ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => 'Chargement des séries...';

  @override
  String get upcomingReleasesScannedToday => '(scanné aujourd\'hui)';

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
  String get upcomingReleasesScannedYesterday => '(scanné hier)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '(scanné il y a $days jours)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return '$count à venir';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return '$count récents';
  }

  @override
  String get upcomingReleasesNoneFound =>
      'Aucune sortie à venir ou récente trouvée';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$summary dans $count séries';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return '$count séries vérifiées sur Audible';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$day $month $year';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return 'n° $sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => 'À VENIR';

  @override
  String get upcomingReleasesBadgeAdded => 'AJOUTÉ';

  @override
  String get upcomingReleasesBadgeMissing => 'MANQUANT';

  @override
  String get upcomingReleasesScanSettingsTitle => 'Paramètres du scan';

  @override
  String get upcomingReleasesFinishedAfterTitle =>
      'Considérer une série comme terminée après';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      'Séries dont le dernier livre est plus vieux que ceci sont ignorés lors des scans et seulement revérifiés tous les un ou deux mois.';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ans',
      one: '1 an',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => 'Jamais';

  @override
  String get upcomingReleasesSkippedTitle => 'Séries ignorées';

  @override
  String get upcomingReleasesSkippedNone => 'Rien d\'ignoré pour l\'instant';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ignorées',
      one: '1 ignorée',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Dernier livre il y a $count ans',
      one: 'Dernier livre il y a 1 an',
      zero: 'Dernier livre il y a moins d\'un an',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched =>
      'Impossible de trouver cette série sur Audible';

  @override
  String get upcomingReleasesSkippedScanNow => 'Scanner maintenant';

  @override
  String get upcomingReleasesSkippedAlwaysScan => 'Toujours scanner';

  @override
  String get upcomingReleasesSkippedNeverScan => 'Ne jamais scanner';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return 'Nouvelles sorties trouvées dans $name';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return 'Rien de nouveau dans $name';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary =>
      'Cette liste provient d\'une bibliothèque différente. Exécutez un rescan pour l\'actualiser.';

  @override
  String get upcomingReleasesChipUpcoming => 'À venir';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count manquants',
      one: '1 manquant',
      zero: 'Manquants',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => 'Aucun livre manquant trouvé';

  @override
  String get upcomingReleasesScanSeries => 'Scanner les séries';

  @override
  String get upcomingReleasesScanUpcomingOption => 'Sorties à venir';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc =>
      'Scan rapide des livres nouveaux et à venir';

  @override
  String get upcomingReleasesScanDeepOption => 'Scan approfondi';

  @override
  String get upcomingReleasesScanDeepOptionDesc =>
      'Trouve également des livres manquants dans chaque série - prend plus de temps';

  @override
  String get upcomingReleasesFirstScanNote =>
      'Le premier scan vérifie chaque série sur Audible et peut prendre quelques minutes. Les scans suivants sont plus rapides une fois que vos séries sont triées.';

  @override
  String get upcomingReleasesLastScanReport => 'Dernier rapport de scan';

  @override
  String upcomingReleasesReportChecked(int count) {
    return 'Vérifiées sur Audible : $count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return 'Ignorées : $count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return 'Sans correspondance sur Audible : $count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return 'Échec de la vérification : $count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return '$upcoming à venir, $recent récents trouvés';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return '$upcoming à venir, $recent récents, $missing manquants trouvés';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '+$count de plus';
  }

  @override
  String get upcomingReleasesBadgeNew => 'NOUVEAU';

  @override
  String get upcomingReleasesOpenSeries => 'Ouvrir la série sur Audible';

  @override
  String get upcomingReleasesOpenLibrarySeries =>
      'Ouvrir la série dans la bibliothèque';

  @override
  String get upcomingReleasesAsinCopied => 'ASIN de la série copié';

  @override
  String get upcomingReleasesSetSeriesAsin => 'Définir l\'ASIN de la série';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      'Trouvez la série sur audible.com et copiez le lien de la page - l\'ASIN est le code à 10 caractères commençant par B0 (comme B08S2YN3YS). Coller l\'ensemble du lien fonctionne aussi.';

  @override
  String get upcomingReleasesSetAsinHint => 'B0… ou lien audible.com';

  @override
  String get upcomingReleasesSetAsinSave => 'Enregistrer';

  @override
  String get upcomingReleasesSetAsinInvalid =>
      'Aucun ASIN trouvé dans ce texte';

  @override
  String get upcomingReleasesSetAsinSaved => 'Série liée - scan en cours';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Retirer $count livres',
      one: 'Retirer le livre',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => 'Retirer de ce scan';

  @override
  String get upcomingReleasesRemoveThisScanDesc =>
      'Peut revenir lors d\'un prochain scan';

  @override
  String get upcomingReleasesRemoveForever =>
      'Retirer de ce scan et des suivants';

  @override
  String get upcomingReleasesRemoveForeverDesc =>
      'Va dans la liste des retirés, restaurable à tout moment';

  @override
  String get upcomingReleasesRemovedForeverToast =>
      'Retiré - n\'apparaîtra plus lors des prochains scans';

  @override
  String get upcomingReleasesRemovedBooksTitle => 'Livres retirés';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => 'Aucun livre retiré';

  @override
  String get upcomingReleasesRestore => 'Restaurer';

  @override
  String get upcomingReleasesRestoredToast => 'Restauré';

  @override
  String get upcomingReleasesRestoredNextScan =>
      'Restauré - sera affiché au prochain scan';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sélectionnés',
      one: '1 sélectionné',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => 'Demander';

  @override
  String get upcomingReleasesBulkRemove => 'Supprimer';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count retirés',
      one: '1 retiré',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count demandes envoyées',
      one: '1 demande envoyée',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return '$count ignorées';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count séries rescannées',
      one: '1 série rescannée',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return '$count avec de nouveaux livres';
  }

  @override
  String get seriesExcludeFromScan => 'Exclure du scan des séries';

  @override
  String get seriesIncludeInScan => 'Inclure dans le scan des séries';

  @override
  String get homeScreenEpisodeFallback => 'Épisode';

  @override
  String get libraryScreenUnknownTitle => 'Titre inconnu';

  @override
  String get playlistDetailDefaultName => 'Liste de lecture';

  @override
  String playlistDetailItemCount(int count) {
    return '$count éléments';
  }

  @override
  String get playlistDetailUnfinished => 'Non terminé';

  @override
  String get playlistDetailRemoveFromPlaylist =>
      'Retirer de la liste de lecture';

  @override
  String get playlistDetailDone => 'Terminé';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return '$count éléments marqués comme terminés';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return '$count éléments marqués comme non terminés';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return '$count éléments retirés';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return '\"$title\" ajouté à l\'Absorption';
  }

  @override
  String get collectionDetailDefaultName => 'Collection';

  @override
  String smartScopeBookCount(int count) {
    return 'Smart Scope · $count livres';
  }

  @override
  String get smartScopeNew => 'Nouveau Smart Scope';

  @override
  String get smartScopeNewSubtitle =>
      'Enregistrez un ensemble de filtres sous forme de liste qui se met à jour toute seule';

  @override
  String get smartScopeEditTitle => 'Modifier le Smart Scope';

  @override
  String get smartScopeIcon => 'Icône';

  @override
  String get smartScopePublic => 'Visible par tous les utilisateurs';

  @override
  String get smartScopeKobo => 'Synchroniser avec Kobo';

  @override
  String get smartScopeRules => 'Règles';

  @override
  String get smartScopeMatchAll => 'Toutes';

  @override
  String get smartScopeMatchAny => 'Au moins une';

  @override
  String get smartScopeAddRule => 'Ajouter une règle';

  @override
  String get smartScopeAddGroup => 'Ajouter un groupe';

  @override
  String get smartScopeGroup => 'Groupe';

  @override
  String get smartScopeStartFrom => 'Partir de';

  @override
  String get smartScopeFromScratch => 'Partir de zéro';

  @override
  String get smartScopeTplHasSeries => 'A une série';

  @override
  String get smartScopeTplRecent => 'Ajouté récemment';

  @override
  String get smartScopeTplPdf => 'PDF seulement';

  @override
  String get smartScopeTplNoGenres => 'Sans genre';

  @override
  String get smartScopeTplEpub => 'EPUB seulement';

  @override
  String get smartScopeCounting => 'Comptage...';

  @override
  String get smartScopeSort => 'Tri par défaut';

  @override
  String get smartScopeAddSort => 'Ajouter un niveau de tri';

  @override
  String get smartScopeSortNone =>
      'Aucun tri défini, les livres sont donc triés par titre.';

  @override
  String get smartScopeAscending => 'Croissant';

  @override
  String get smartScopeDescending => 'Décroissant';

  @override
  String get smartScopeDelete => 'Supprimer le Smart Scope';

  @override
  String get smartScopeSaveFailed => 'Impossible d\'enregistrer le Smart Scope';

  @override
  String get smartScopeDeleteFailed => 'Impossible de supprimer le Smart Scope';

  @override
  String get smartScopeLoadFailed => 'Impossible de charger le Smart Scope';

  @override
  String get smartScopeUnsupportedRule =>
      'Cette règle ne peut être modifiée que sur le web de BookOrbit. Elle est conservée telle quelle.';

  @override
  String get smartScopeAnd => 'et';

  @override
  String get smartScopeDays => 'jours';

  @override
  String get smartScopeWeeks => 'semaines';

  @override
  String get smartScopeMonths => 'mois';

  @override
  String get smartScopePickDate => 'Choisir une date';

  @override
  String get smartScopeAddValue => 'Ajouter une valeur';

  @override
  String get smartScopeValue => 'Valeur';

  @override
  String get smartScopeCustomFields => 'Champs personnalisés';

  @override
  String get smartScopeAnyProvider => 'N\'importe quel fournisseur';

  @override
  String get smartScopeScoreOutstanding => 'Excellent';

  @override
  String get smartScopeScoreGood => 'Bon';

  @override
  String get smartScopeScoreFair => 'Moyen';

  @override
  String get smartScopeScorePoor => 'Faible';

  @override
  String get smartScopeMb => 'Mo';

  @override
  String get smartScopeMaxValues => 'Jusqu\'à 20 valeurs';

  @override
  String get scopeFieldTitle => 'Titre';

  @override
  String get scopeFieldAuthor => 'Auteur';

  @override
  String get scopeFieldSeries => 'Série';

  @override
  String get scopeFieldSeriesIndex => 'Numéro dans la série';

  @override
  String get scopeFieldGenre => 'Genre';

  @override
  String get scopeFieldTag => 'Tag';

  @override
  String get scopeFieldReadStatus => 'Statut de lecture';

  @override
  String get scopeFieldReadProgress => 'Progression de lecture';

  @override
  String get scopeFieldRating => 'Votre note';

  @override
  String get scopeFieldFormat => 'Format';

  @override
  String get scopeFieldLibrary => 'Bibliothèque';

  @override
  String get scopeFieldCollection => 'Collection';

  @override
  String get scopeFieldPublisher => 'Éditeur';

  @override
  String get scopeFieldLanguage => 'Langue';

  @override
  String get scopeFieldPublishedDate => 'Date de publication';

  @override
  String get scopeFieldPublishedYear => 'Année de publication';

  @override
  String get scopeFieldAddedAt => 'Date d\'ajout';

  @override
  String get scopeFieldStartedAt => 'Date de début';

  @override
  String get scopeFieldFinishedAt => 'Date de fin';

  @override
  String get scopeFieldPageCount => 'Nombre de pages';

  @override
  String get scopeFieldFileSize => 'Taille du fichier';

  @override
  String get scopeFieldCommunityRating => 'Note de la communauté';

  @override
  String get scopeFieldCommunityRatingCount =>
      'Nombre d\'avis de la communauté';

  @override
  String get scopeFieldMetadataScore => 'Score des métadonnées';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => 'Description';

  @override
  String get scopeFieldCover => 'Couverture';

  @override
  String get scopeFieldAudioCover => 'Couverture du livre audio';

  @override
  String get scopeFieldFileAvailability => 'Disponibilité des fichiers';

  @override
  String get scopeFieldLockStatus => 'État de verrouillage';

  @override
  String get scopeFieldSeriesStatus => 'Statut de la série';

  @override
  String get scopeSortUpdatedAt => 'Date de mise à jour';

  @override
  String get scopeSortLastReadAt => 'Dernière lecture';

  @override
  String get scopeSortRandom => 'Aléatoire';

  @override
  String get scopeOpContains => 'contient';

  @override
  String get scopeOpNotContains => 'ne contient pas';

  @override
  String get scopeOpStartsWith => 'commence par';

  @override
  String get scopeOpEndsWith => 'se termine par';

  @override
  String get scopeOpEq => 'est';

  @override
  String get scopeOpNotEq => 'n\'est pas';

  @override
  String get scopeOpIsEmpty => 'est vide';

  @override
  String get scopeOpIsNotEmpty => 'n\'est pas vide';

  @override
  String get scopeOpGt => 'supérieur à';

  @override
  String get scopeOpGte => 'au moins';

  @override
  String get scopeOpLt => 'inférieur à';

  @override
  String get scopeOpLte => 'au plus';

  @override
  String get scopeOpBetween => 'entre';

  @override
  String get scopeOpIncludesAny => 'inclut au moins un de';

  @override
  String get scopeOpIncludesAll => 'inclut tous les';

  @override
  String get scopeOpExcludesAll => 'exclut tous les';

  @override
  String get scopeOpBefore => 'avant';

  @override
  String get scopeOpAfter => 'après';

  @override
  String get scopeOpWithinLast => 'dans les derniers';

  @override
  String get scopeOpIsMissing => 'est manquant';

  @override
  String get scopeOpIsPresent => 'est présent';

  @override
  String get scopeOpIsUnread => 'est non lu';

  @override
  String get scopeOpIsInProgress => 'est en cours';

  @override
  String get scopeOpIsFinished => 'est terminé';

  @override
  String get scopeOpIsLocked => 'est verrouillé';

  @override
  String get scopeOpIsUnlocked => 'est déverrouillé';

  @override
  String get scopeOpIsUpNext => 'est le prochain';

  @override
  String get scopeOpIsTrue => 'est oui';

  @override
  String get scopeOpIsFalse => 'est non';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres correspondent',
      one: '1 livre correspond',
      zero: 'Aucun livre ne correspond',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return 'Supprimer \"$name\" ? Cette action est irréversible.';
  }

  @override
  String collectionDetailBookCount(int count) {
    return '$count livres';
  }

  @override
  String get collectionDetailDone => 'Terminé';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return '\"$title\" ajouté à l\'Absorption';
  }

  @override
  String get audibleSeriesNoBooksFound => 'Aucun livre trouvé sur Audible';

  @override
  String get audibleSeriesFailedToLoad =>
      'Échec du chargement de la série depuis Audible';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return '$total sur Audible · $missing manquants';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return '$total sur Audible · $missing manquants · $upcoming à venir';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return 'Manquants ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return 'À venir ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return 'Tous ($count)';
  }

  @override
  String get audibleSeriesSearching => 'Recherche sur Audible...';

  @override
  String get audibleSeriesCompleteSeries => 'Vous avez la série complète !';

  @override
  String get audibleSeriesNoUpcoming => 'Aucune sortie à venir trouvée';

  @override
  String get audibleSeriesUpcomingBadge => 'À VENIR';

  @override
  String get audibleSeriesAbridged => 'Abrégé';

  @override
  String get audibleSeriesRegionTitle => 'Région Audible';

  @override
  String get audibleSeriesOpenOnAudible => 'Ouvrir sur Audible';

  @override
  String get audibleSeriesAddToCalendar => 'Ajouter au calendrier';

  @override
  String get audibleSeriesAddToUpcoming => 'Ajouter aux sorties à venir';

  @override
  String get audibleSeriesAddedToUpcoming => 'Ajouté aux sorties à venir';

  @override
  String get audibleSeriesAlreadyInUpcoming =>
      'Déjà sur la page des sorties à venir';

  @override
  String get audibleSeriesCouldNotOpenAudible => 'Impossible d\'ouvrir Audible';

  @override
  String get audibleSeriesCouldNotOpenCalendar =>
      'Impossible d\'ouvrir le calendrier';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return 'Nouveau livre audio de la série $seriesName';
  }

  @override
  String get authorBooksGroupBySeries => 'Regrouper par série';

  @override
  String get authorBooksList => 'Liste';

  @override
  String get authorBooksGrid => 'Grille';

  @override
  String authorBooksBookCount(int count) {
    return '$count livres';
  }

  @override
  String get metadataLookupCover => 'Couverture';

  @override
  String get metadataLookupChooseFields => 'Choisir les champs à appliquer';

  @override
  String metadataLookupApplyFields(int count) {
    return 'Appliquer $count champs';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return '$count champs enregistrés localement';
  }

  @override
  String get metadataLookupOverrideLocalDisplay =>
      'Remplacer l\'affichage local';

  @override
  String get equalizerPresetFlat => 'Plat';

  @override
  String get equalizerPresetVoiceBoost => 'Voix renforcée';

  @override
  String get equalizerPresetBassBoost => 'Amplification des basses';

  @override
  String get equalizerPresetTrebleBoost => 'Amplification des aigus';

  @override
  String get equalizerPresetPodcast => 'Podcast';

  @override
  String get equalizerPresetAudiobook => 'Livre audio';

  @override
  String get equalizerPresetReduceNoise => 'Réduction du bruit';

  @override
  String get equalizerPresetLoudness => 'Volume';

  @override
  String equalizerEditingSavedNamed(String title) {
    return 'Modification de l\'égaliseur enregistré pour \"$title\"';
  }

  @override
  String get equalizerEditingSavedGeneric => 'Édition de l\'EQ enregistré';

  @override
  String get equalizerPerBookEq => 'Égaliseur par livre';

  @override
  String get notesDeleteNoteQuestion => 'Supprimer la note ?';

  @override
  String notesDeleteNoteContent(String title) {
    return 'Supprimer \"$title\" ?';
  }

  @override
  String get notesExport => 'Exporter';

  @override
  String get notesNewNote => 'Nouvelle note';

  @override
  String get librarySortFilterUpcomingReleases => 'Scanner les séries';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle =>
      'Récupérer une photo et une bio pour chaque auteur auprès du fournisseur de métadonnées';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle =>
      'Vérifier sur Audible les livres à venir et manquants de vos séries';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapitres restants',
      one: '1 chapitre restant',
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
      other: '$count chapitres',
      one: '1 chapitre',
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
      other: 'Veille après $count chapitres',
      one: 'Veille après 1 chapitre',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => 'Retour après endormissement';

  @override
  String get sleepTimerSheetShake => 'Secouer';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return 'Ajoute $minutes min';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => 'Ajoute 1 chapitre';

  @override
  String get sleepTimerSheetResetsToFull => 'Réinitialise à la durée totale';

  @override
  String get sleepTimerSheetTabSpecificChapter => 'Chapitre';

  @override
  String get sleepTimerSheetSpecificNoChapters => 'Aucun chapitre disponible';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return 'Chapitre $number';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => 'passé';

  @override
  String get sleepTimerSheetSpecificStart => 'Début du chapitre';

  @override
  String get sleepTimerSheetSpecificEnd => 'Fin du chapitre';

  @override
  String get sleepTimerSheetSpecificEndsAt =>
      'Le minuteur de veille se terminera à';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return 'dans $countdown';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed => 'Ce moment est déjà passé';

  @override
  String get sleepTimerSheetSpecificStartButton => 'Lancer le minuteur';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => 'Déjà passé';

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
  String get playlistPickerPlaylistFallback => 'Liste de lecture';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle => 'Jouer à partir du chapitre ?';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return 'Démarrer à partir de \"$title\" ?';
  }

  @override
  String get cardChaptersPlay => 'Lire';

  @override
  String get absorbingSharedToday => 'Aujourd\'hui';

  @override
  String get absorbingSharedYesterday => 'Hier';

  @override
  String get absorbingSharedMonday => 'Lundi';

  @override
  String get absorbingSharedTuesday => 'Mardi';

  @override
  String get absorbingSharedWednesday => 'Mercredi';

  @override
  String get absorbingSharedThursday => 'Jeudi';

  @override
  String get absorbingSharedFriday => 'Vendredi';

  @override
  String get absorbingSharedSaturday => 'Samedi';

  @override
  String get absorbingSharedSunday => 'Dimanche';

  @override
  String get absorbingSharedAm => 'AM';

  @override
  String get absorbingSharedPm => 'PM';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return '\"$title\" ajouté à l\'Absorption';
  }

  @override
  String get sectionDetailDoneBadge => 'Terminé';

  @override
  String get homeCustomizeAddGenreTitle => 'Ajouter une section de genre';

  @override
  String get homeCustomizeAddGenreSubtitle =>
      'Choisissez un genre à afficher sur votre écran d\'accueil';

  @override
  String get homeSectionDoneBadge => 'Terminé';

  @override
  String get tipsSheetQuickBookmarksTitle => 'Signets rapides';

  @override
  String get tipsSheetQuickBookmarksDesc =>
      'Appuyez longuement sur le bouton de signet de n\'importe quelle carte pour déposer instantanément un signet à votre position actuelle sans ouvrir la feuille de signets.';

  @override
  String get tipsSheetCoverPlayPauseTitle => 'Lecture/pause sur la couverture';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      'Appuyez sur la pochette de n\'importe quelle carte pour jouer ou mettre en pause. Activez ceci dans Réglages sous Cartes d\'Absorption. Une icône de pause pâle apparaît lors de la lecture pour que vous sachiez qu\'elle est tappable.';

  @override
  String get tipsSheetFullScreenPlayerTitle => 'Lecteur plein écran';

  @override
  String get tipsSheetFullScreenPlayerDesc =>
      'Glissez vers le haut sur n\'importe quelle carte d\'absorption pour ouvrir le lecteur en plein écran. Glissez vers le bas pour le refermer.';

  @override
  String get tipsSheetQuickAddAbsorbingTitle => 'Ajout rapide à l\'Absorption';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      'Glissez à droite sur n\'importe quel livre dans une page de liste (séries, auteur, résultats de recherche) pour l\'ajouter instantanément à votre file d\'attente.';

  @override
  String get tipsSheetShakeExtendSleepTitle =>
      'Secouer pour prolonger la veille';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      'Si vous avez un minuteur de sommeil en cours et que vous secouez votre téléphone, cela ajoutera des minutes supplémentaires. Configurez la quantité dans les paramètres sous Minuterie de sommeil.';

  @override
  String get tipsSheetSeriesNavigationTitle => 'Navigation dans les séries';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      'Appuyez sur le nom de la série dans la popup de détails de n\'importe quel livre pour voir tous les livres de la série, trié en ordre de lecture avec des badges séquentiels sur chaque couverture.';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => 'Balayer entre les livres';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      'Glissez vers la gauche et la droite sur l\'écran Absorbing pour basculer entre vos livres en cours. Avec le mode file d\'attente manuelle activée, les cartes agissent également comme une file d\'attente, de sorte que la prochaine jouera automatiquement lorsque la carte actuelle se terminera.';

  @override
  String get tipsSheetTapToSeekTitle => 'Toucher pour se positionner';

  @override
  String get tipsSheetTapToSeekDesc =>
      'Tapotez n\'importe où sur la barre de progression du chapitre ou du livre pour passer directement à cette position. Vous pouvez également faire glisser les barres pour un contrôle précis.';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => 'Temps ajusté à la vitesse';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      'Toutes les durées affichées - position, chapitres, signets - s\'ajustent à votre vitesse de lecture. Vous écoutez à 1,5x ? Les durées montrées reflètent combien de temps ils vous prendront effectivement.';

  @override
  String get tipsSheetPlaybackHistoryTitle => 'Historique de lecture';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      'Appuyez sur le bouton Historique de n\'importe quelle carte pour voir une chronologie de chaque lecture, pause, recherche et changement de vitesse. Appuyez sur n\'importe quel événement pour revenir à cette position.';

  @override
  String get tipsSheetAutoRewindTitle => 'Rembobinage automatique';

  @override
  String get tipsSheetAutoRewindDesc =>
      'Lorsque vous redémarrez après une pause, Absorb revient en arrière automatiquement de quelques secondes pour ne pas perdre votre place. La durée du retour varie avec le temps d\'absence. Configurez-le dans les paramètres.';

  @override
  String get tipsSheetSeriesQueueModeTitle => 'Mode file d\'attente des séries';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      'Quand vous avez terminé un livre qui fait partie d\'une série, Absorb peut automatiquement lire le livre suivant. Réglez le mode file d\'attente sur \"Séries\" dans les paramètres.';

  @override
  String get tipsSheetOfflineModeTitle => 'Mode hors-ligne';

  @override
  String get tipsSheetOfflineModeDesc =>
      'Appuyez sur le nuage vert en haut de l\'écran Absorption pour passer hors ligne. La synchronisation s\'arrête, rien ne consomme de données et seuls vos téléchargements s\'affichent. Le nuage devient orange hors ligne, et un nouvel appui reconnecte. Un nuage rouge signifie que vous avez été déconnecté : vos téléchargements se lisent quand même, et ce que vous écoutez se synchronise une fois reconnecté. Un appui long sur un onglet peut aussi basculer le mode hors ligne, via les raccourcis d\'appui long dans les Réglages.';

  @override
  String get tipsSheetUpcomingReleasesTitle => 'Sorties à venir';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      'Dans l\'onglet Série, appuyez à nouveau sur l\'onglet pour ouvrir sa page de tri et de filtre, puis choisissez Sorties à venir pour voir les nouveaux livres et ceux à venir de votre série, triés par date de publication.';

  @override
  String get tipsSheetPerBookEqTitle => 'Égaliseur par livre';

  @override
  String get tipsSheetPerBookEqDesc =>
      'Chaque livre se souvient de ses propres paramètres d\'égaliseur. Ajuster l\'EQ une fois pour une épopée de science-fiction et la prochaine fois que vous la jouerez, il sonnera pareil.';

  @override
  String get tipsSheetPerBookSpeedTitle => 'Vitesse par livre';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      'La vitesse de lecture est enregistrée par livre. Écoutez une non-fiction à 1,5x et une fiction dramatique à 1,0x sans le définir à chaque fois.';

  @override
  String get tipsSheetAutoSleepWindowTitle => 'Plage de veille automatique';

  @override
  String get tipsSheetAutoSleepWindowDesc =>
      'Choisissez les heures où vous vous endormez habituellement et le minuteur de sommeil se déclenchera quand vous commencerez à écouter dans cette plage.';

  @override
  String get tipsSheetSleepFadeChimeTitle =>
      'Fondu et carillon avant la veille';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      'Quand le minuteur de sommeil se termine, l\'audio s\'estompe graduellement et une cloche optionnelle joue pour qu\'il ne coupe pas au milieu d\'une phrase.';

  @override
  String get tipsSheetCarModeTitle => 'Mode voiture';

  @override
  String get tipsSheetCarModeDesc =>
      'Appuyez sur l\'icône de la voiture pour passer en mode bouton géant conçu pour une utilisation plus sûre pendant la conduite.';

  @override
  String get tipsSheetAudibleSeriesTitle => 'Découverte des séries Audible';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      'Ouvrez une série et utilisez le menu de débordement (les trois points) pour récupérer la liste complète des séries d\'Audible, y compris les entrées manquantes et les livres que vous n\'avez pas commencés.';

  @override
  String get tipsSheetTranscribeBookmarkTitle => 'Transcrire les signets';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      'Transformez l\'audio de n\'importe quel signet en texte, entièrement sur votre appareil. Activez-le dans Paramètres sous Avancé > Transcription et téléchargez un modèle, puis appuyez sur Transcrire un signet - le texte se retrouve dans sa note, prêt à être corrigé ou partagé.';

  @override
  String get tipsSheetFindBetweenFormatsTitle =>
      'Passer du livre audio à l\'eBook';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      'Avec la transcription activée et le livre téléchargé, mettre en pause et appuyer sur Rechercher la position dans l\'ebook sur le lecteur pour ouvrir l\'ebook au passage que vous venez d\'entendre. Dans le lecteur, sélectionnez du texte et touchez les écouteurs pour démarrer le livre audionumérique à cette position.';

  @override
  String get tipsSheetShareQuoteTitle => 'Partager des citations';

  @override
  String get tipsSheetShareQuoteDesc =>
      'Partagez un surlignage d\'ebook ou une note de signets comme image avec la citation sur la couverture du livre. Recherchez l\'option partage sur les points forts et dans la page de signets.';

  @override
  String get tipsSheetClipExportTitle => 'Exporter des extraits audio';

  @override
  String get tipsSheetClipExportDesc =>
      'Ouvrez un signet et touchez Exporter l\'extrait pour découper et enregistrer un court extrait audio du livre, couverture comprise - idéal pour partager une scène préférée.';

  @override
  String get tipsSheetAllHighlightsTitle =>
      'Tous les temps forts au même endroit';

  @override
  String get tipsSheetAllHighlightsDesc =>
      'La page Tous les signets a un onglet Temps forts qui rassemble tous les temps forts d\'eBook de tous les livres. Touchez-en un pour le partager ou retourner dans le livre.';

  @override
  String get tipsSheetVolumeKeyPagesTitle =>
      'Pages tournées avec les touches de volume';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      'Tournez les pages des eBooks avec les touches de volume. Activez-le dans les paramètres du lecteur - sens normal ou inversé, et il peut rester actif même pendant la lecture audio.';

  @override
  String get tipsSheetSettingsSyncTitle => 'Synchronisation des paramètres';

  @override
  String get tipsSheetSettingsSyncDesc =>
      'Gardez vos préférences, vitesse de lecture par livre, page d\'accueil, ordre de lecture synchronisés entre appareils à travers votre propre serveur WebDAV. Paramétrez-le dans la section Sauvegarde et synchronisation des paramètres.';

  @override
  String get tipsSheetNavLongPressTitle => 'Appui long sur les onglets du bas';

  @override
  String get tipsSheetNavLongPressDesc =>
      'Maintenez l\'onglet Accueil pour changer de bibliothèque depuis n\'importe quelle page. Maintenez l\'onglet Bibliothèque pour aller directement à la recherche.';

  @override
  String get tipsSheetReadAlongTitle => 'Lecture synchronisée sur la carte';

  @override
  String get tipsSheetReadAlongDesc =>
      'Touchez Lecture synchronisée sur une carte et la couverture laisse place aux mots au fil de la lecture. Un EPUB avec narration fonctionne tout de suite, les autres livres audio nécessitent d\'activer la Transcription. La taille, la couleur et l\'endroit où elle s\'ouvre se trouvent dans Paramètres, sous Avancé.';

  @override
  String get tipsSheetJumpUndoTitle => 'Annuler un saut';

  @override
  String get tipsSheetJumpUndoDesc =>
      'Vous avez touché la barre de progression par erreur ? Touchez Annuler sur la carte juste après et vous revenez où vous étiez.';

  @override
  String get tipsSheetReaderSwipeTitle =>
      'Balayer le lecteur audio de l\'eBook';

  @override
  String get tipsSheetReaderSwipeDesc =>
      'Pendant qu\'un livre est lu dans le lecteur d\'eBook, balayez le petit lecteur audio vers la droite ou la gauche pour sauter. Balayez-le vers le haut pour le reste des commandes.';

  @override
  String get tipsSheetSentenceModeTitle => 'Mode phrase';

  @override
  String get tipsSheetSentenceModeDesc =>
      'Lisez une phrase à la fois, sans rien d\'autre sur la page. Activez-le dans les paramètres du lecteur.';

  @override
  String get tipsSheetTapZonesTitle => 'Vos propres zones de toucher';

  @override
  String get tipsSheetTapZonesDesc =>
      'Choisissez l\'action de chaque partie de la page quand vous la touchez, et faites glisser les lignes pour redimensionner les carrés. Cherchez Zones de toucher dans les paramètres du lecteur.';

  @override
  String get tipsSheetAutoScrollTitle => 'Défilement automatique';

  @override
  String get tipsSheetAutoScrollDesc =>
      'Touchez Défilement automatique dans le lecteur et les pages avancent toutes seules. Faites glisser le milieu de l\'écran pour changer la vitesse et touchez pour arrêter. Maintenez le bouton pour y régler un minuteur de veille.';

  @override
  String get tipsSheetQuickMenuTitle => 'Maintenir un livre';

  @override
  String get tipsSheetQuickMenuDesc =>
      'Appuyez longuement sur un livre dans Accueil ou la Bibliothèque pour des actions rapides, sans ouvrir ses détails.';

  @override
  String get tipsSheetShareStatsTitle => 'Partager vos statistiques';

  @override
  String get tipsSheetShareStatsDesc =>
      'Touchez le bouton de partage sur la page Stats pour transformer votre semaine, mois ou année d\'écoute et de lecture en images. Vous choisissez ce qu\'elles contiennent.';

  @override
  String get tipsSheetLibrarySpeedTitle => 'Une vitesse par bibliothèque';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      'Donnez à chaque bibliothèque sa propre vitesse et ses durées de saut par défaut, pour que les podcasts démarrent plus vite que les livres audio. C\'est dans Paramètres, sous Bibliothèque.';

  @override
  String get tipsSheetEditLayoutTitle => 'Organiser les boutons de la carte';

  @override
  String get tipsSheetEditLayoutDesc =>
      'Ouvrez Plus sur une carte et touchez le crayon pour choisir quels boutons s\'affichent sur la carte et dans quel ordre.';

  @override
  String get tipsSheetAppLookTitle => 'La couleur de la couverture';

  @override
  String get tipsSheetAppLookDesc =>
      'Dans Paramètres, sous Apparence, laissez l\'app prendre la couleur du livre en cours de lecture. L\'arrière-plan Tonal porte cette couleur sur toutes les pages.';

  @override
  String get tipsSectionListening => 'Écoute';

  @override
  String get tipsSectionReading => 'Lecture';

  @override
  String get tipsSectionFinding => 'Trouver des livres';

  @override
  String get tipsSectionSaving => 'Signets et partage';

  @override
  String get tipsSectionYours => 'Personnalisation';

  @override
  String get bookCardUnknownTitle => 'Titre inconnu';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => 'Terminé';

  @override
  String get bookCardSaved => 'Enregistré';

  @override
  String get episodeRowEpisode => 'Épisode';

  @override
  String get episodeRowToday => 'Aujourd\'hui';

  @override
  String get episodeRowYesterday => 'Hier';

  @override
  String episodeRowDaysAgo(int count) {
    return 'Il y a $count j';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return 'Il y a $count sem';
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
  String get librarySearchResultsDone => 'Terminé';

  @override
  String get librarySearchResultsSaved => 'Enregistré';

  @override
  String librarySearchResultsSequence(String number) {
    return '#$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => 'Série inconnue';

  @override
  String get librarySearchResultsUnknownEpisode => 'Épisode inconnu';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => 'Terminé';

  @override
  String get libraryGridTilesSaved => 'Enregistré';

  @override
  String libraryGridTilesSequence(String number) {
    return '#$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => 'Série inconnue';

  @override
  String get seriesCardUnknownSeries => 'Série inconnue';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => 'Positionnement précis';

  @override
  String get cardProgressQuarterSpeed => 'Vitesse /4';

  @override
  String get cardProgressHalfSpeed => 'Vitesse /2';

  @override
  String cardProgressChapterPrefix(String number) {
    return 'Chapitre $number';
  }

  @override
  String get cardEdgeProgressFineScrubbing => 'Positionnement précis';

  @override
  String get cardEdgeProgressQuarterSpeed => 'Vitesse /4';

  @override
  String get cardEdgeProgressHalfSpeed => 'Vitesse /2';

  @override
  String get authSessionExpired =>
      'Session expirée. Veuillez vous reconnecter.';

  @override
  String authCannotReachServer(String url) {
    return 'Impossible de joindre le serveur à $url';
  }

  @override
  String get authInvalidUsernameOrPassword =>
      'Utilisateur ou mot de passe invalide';

  @override
  String get authTooManyTries =>
      'Trop de tentatives de connexion. Attendez quelques minutes et réessayez.';

  @override
  String get authInvalidApiKey => 'Clé API invalide';

  @override
  String get authLoginFailedDetail =>
      'Échec de la connexion - vérifiez l\'adresse du serveur et vos identifiants';

  @override
  String get authUnexpectedServerResponse => 'Réponse inattendue du serveur';

  @override
  String get authSsoUnexpectedResponse =>
      'Le SSO a renvoyé une réponse inattendue';

  @override
  String get authSwitchedToLocalServer => 'Passage au serveur local';

  @override
  String get authSwitchedToRemoteServer => 'Passage au serveur distant';

  @override
  String get lpDeletedFinishedDownload => 'Téléchargement achevé supprimé';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count nouveaux épisodes en cours de téléchargement',
      one: '1 nouvel épisode en cours de téléchargement',
    );
    return '$showTitle: $_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return '$showTitle ajouté en tête de votre file d\'attente';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return '$showTitle ajouté en 2e position de votre file d\'attente';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return '$showTitle ajouté à la fin de votre file d\'attente';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return 'Nouvel épisode de $showTitle téléchargé';
  }

  @override
  String get statsWeekStartsOn => 'La semaine commence le';

  @override
  String get episodeListNewEpisodePosition => 'Position des nouveaux épisodes';

  @override
  String get episodeListPositionTop => 'En haut de la file d\'attente';

  @override
  String get episodeListPositionSecond => 'Deuxième dans la file d\'attente';

  @override
  String get episodeListPositionEnd => 'Fin de la file d\'attente';

  @override
  String get episodeListPositionNone => 'Ne pas ajouter à la file d\'attente';

  @override
  String get episodeListPositionNoneDesc =>
      'Vous êtes quand même notifié et l\'épisode est téléchargé';

  @override
  String sleepRewindUndoNote(int minutes) {
    return 'Appuyez sur lecture dans les $minutes minutes et le rembobinage est annulé';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'File d\'attente : téléchargement de $count éléments',
      one: 'File d\'attente : téléchargement de 1 élément',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Téléchargement de $count livres',
      one: 'Téléchargement de 1 livre',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Téléchargement de $count épisodes',
      one: 'Téléchargement de 1 épisode',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName =>
      'Progression des téléchargements';

  @override
  String get downloadNotifProgressChannelDesc =>
      'Affiche la progression pendant les téléchargements de livres audio';

  @override
  String get downloadNotifAlertChannelName => 'Alertes de téléchargement';

  @override
  String get downloadNotifAlertChannelDesc =>
      'Notifications quand les téléchargements se terminent ou échouent';

  @override
  String get downloadNotifDownloadingTitle => 'Téléchargement…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count téléchargements en cours',
      one: '1 téléchargement en cours',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return 'Téléchargement : $title';
  }

  @override
  String get downloadNotifStartingLabel => 'Démarrage…';

  @override
  String get downloadNotifCompleteTitle => 'Téléchargement terminé';

  @override
  String downloadNotifCompleteBody(String title) {
    return '$title est prêt à être écouté hors ligne';
  }

  @override
  String get downloadNotifFailedTitle => 'Téléchargement échoué';

  @override
  String get upcomingNotifChannelName => 'Scan des sorties à venir';

  @override
  String get upcomingNotifChannelDesc =>
      'Affiche la progression pendant la recherche des sorties à venir';

  @override
  String get upcomingNotifScanTitle => 'Recherche des sorties à venir';

  @override
  String get upcomingNotifStartingScan => 'Démarrage du scan…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return 'Vérification de $seriesName… ($current/$total)';
  }

  @override
  String get upcomingNotifFoundTitle => 'Sorties à venir trouvées !';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$series séries',
      one: '1 série',
    );
    return '$books à venir dans $_temp0';
  }

  @override
  String get androidAutoTabContinue => 'Continuer';

  @override
  String get androidAutoTabLibrary => 'Bibliothèque';

  @override
  String get androidAutoTabDownloads => 'Téléchargements';

  @override
  String get settingsSearchHint => 'Rechercher dans les paramètres...';

  @override
  String get settingsSearchNoResults => 'Aucun paramètre correspondant';

  @override
  String get carConnectAutoplay =>
      'Lancer la lecture quand Android Auto se connecte';

  @override
  String get carConnectAutoplayIos =>
      'Lancer la lecture quand CarPlay se connecte';

  @override
  String get carConnectAutoplayOnSubtitle =>
      'Le dernier livre que vous écoutiez démarre tout seul quand la voiture se connecte';

  @override
  String get carConnectAutoplayOffSubtitle =>
      'La lecture attend que vous appuyiez sur lecture';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => 'Utiliser avec Siri';

  @override
  String get siriStatusOn =>
      'Activé. Siri peut trouver et lire vos livres et podcasts par leur nom.';

  @override
  String get siriStatusAsk =>
      'Laissez Siri trouver et lire vos livres et podcasts par leur nom.';

  @override
  String get siriStatusOff =>
      'Siri est désactivé pour Absorb. Activez-le dans les Réglages iOS.';

  @override
  String get siriAllow => 'Autoriser';

  @override
  String get siriOpenSettings => 'Ouvrir les Réglages';

  @override
  String get siriThingsToSay => 'Phrases à dire';

  @override
  String get siriExamples =>
      '\"Lis [titre du livre] sur Absorb\"\n\"Lis [nom de la série] sur Absorb\"\n\"Lis quelque chose de [auteur] sur Absorb\"\n\"Lis le dernier épisode de [podcast] sur Absorb\"\n\"Reprends Absorb\"\n\"Recule dans Absorb\"\n\"Chapitre suivant dans Absorb\"\n\"Règle un minuteur de veille dans Absorb\"\n\"Ajoute un signet dans Absorb\"\n\"Qu\'est-ce que j\'écoute dans Absorb\"';

  @override
  String get siriShortcutsNote =>
      'Reprise, pause, sauts, chapitres, minuteur de veille, signets et lecture en cours fonctionnent même sans cette permission. Ils sont aussi dans l\'app Raccourcis pour les automatisations et le bouton d\'action.';

  @override
  String get carBookOrder => 'Ordre des livres dans la voiture';

  @override
  String get carBookOrderReverse => 'Inverser l\'ordre des livres';

  @override
  String get carBookOrderReverseSubtitle =>
      'De Z à A, ou les plus anciens ajoutés d\'abord';

  @override
  String get carPodcastOrder => 'Ordre des podcasts dans la voiture';

  @override
  String get carEpisodesOldestFirst => 'Épisodes les plus anciens d\'abord';

  @override
  String get carEpisodesOldestFirstSubtitle =>
      'Pour les séries que vous écoutez depuis le début';

  @override
  String get carGroupContinue => 'Regrouper \"Continuer\" par bibliothèque';

  @override
  String get carGroupContinueSubtitle =>
      'Un dossier par bibliothèque, puis vos 10 plus récents';

  @override
  String get androidAutoCatBooks => 'Livres';

  @override
  String get androidAutoCatSeries => 'Séries';

  @override
  String get androidAutoCatAuthors => 'Auteurs';

  @override
  String get androidAutoCatCollections => 'Collections';

  @override
  String get androidAutoCatPlaylists => 'Listes de lecture';

  @override
  String get showTipsAgain => 'Afficher les conseils à nouveau';

  @override
  String get showTipsAgainSubtitle =>
      'Retrouver les conseils de fonctionnalités que vous avez fermés';

  @override
  String get tipsRestored => 'Conseils rétablis';

  @override
  String get resetSpeedPresets => 'Réinitialiser les vitesses prédéfinies';

  @override
  String get resetSpeedPresetsSubtitle =>
      'Restaurer les vitesses de lecture prédéfinies par défaut';

  @override
  String get speedPresetsReset => 'Vitesses prédéfinies réinitialisées';

  @override
  String get editAuthor => 'Modifier l\'auteur';

  @override
  String get authorName => 'Nom';

  @override
  String get authorImage => 'Image de l\'auteur';

  @override
  String get authorRemoveImage => 'Supprimer l’image';

  @override
  String get authorRemoveImageTitle => 'Retirer l\'image de l\'auteur ?';

  @override
  String get authorRemoveImageConfirm =>
      'Cela supprime l\'image sur le serveur.';

  @override
  String get authorImageRemoved => 'Image supprimée';

  @override
  String get authorImageFailed =>
      'Impossible de mettre à jour l\'image de l\'auteur';

  @override
  String get authorUpdated => 'Auteur mis à jour';

  @override
  String get authorUpdateFailed => 'Impossible de mettre à jour l\'auteur';

  @override
  String get authorMatched => 'Auteur mis à jour depuis la correspondance';

  @override
  String get authorNoMatchFound => 'Aucune correspondance trouvée';

  @override
  String authorMergedInto(String name) {
    return 'Fusionné dans $name';
  }

  @override
  String get authorQuickMatchHint =>
      'Récupérer le nom, l\'ASIN, la description et l\'image de Audible pour la région choisie.';

  @override
  String get region => 'Région';

  @override
  String get editTabDetails => 'Détails';

  @override
  String get editTabCover => 'Couverture';

  @override
  String get editTabMatch => 'Correspondance';

  @override
  String get editTabEmbed => 'Intégré';

  @override
  String get chapterEditorTitle => 'Modifier les chapitres';

  @override
  String get chapterNotConnected => 'Non connecté à un serveur';

  @override
  String get chapterErrorFirstNotZero =>
      'Le premier chapitre doit commencer à 0:00';

  @override
  String get chapterErrorStartAfterPrevious =>
      'Le début doit venir après le chapitre précédent';

  @override
  String get chapterErrorStartBeforeEnd =>
      'Le début doit se situer avant la fin du livre';

  @override
  String get chapterErrorTitleRequired => 'Titre requis';

  @override
  String get chapterEditStartTitle => 'Modifier l\'heure de début';

  @override
  String get chapterTimeHintSeconds => 'Secondes';

  @override
  String get chapterTimeHintFull => 'HH:MM:SS ou secondes';

  @override
  String get chapterInvalidTime => 'Heure non valide';

  @override
  String get chapterLocked => 'Le chapitre est verrouillé';

  @override
  String get chapterAllLocked => 'Tous les chapitres sont verrouillés';

  @override
  String chapterTrackTitle(int number) {
    return 'Piste $number';
  }

  @override
  String get chapterNoAudioForPosition => 'Aucun audio pour cette position';

  @override
  String get chapterCouldNotPlayPreview => 'Impossible de lire l\'aperçu';

  @override
  String chapterStartSetTo(String time) {
    return 'Début défini à $time';
  }

  @override
  String get chapterAddNumberedTitle => 'Ajouter des chapitres numérotés';

  @override
  String chapterNextPreview(String first, String second) {
    return 'Suite : \"$first\", \"$second\", ...';
  }

  @override
  String get chapterHowMany => 'Combien de chapitres';

  @override
  String get add => 'Ajouter';

  @override
  String get chapterCountRange => 'Saisissez un nombre entre 1 et 150';

  @override
  String get chapterTitlesUpdated => 'Titres des chapitres mis à jour';

  @override
  String get chaptersApplied => 'Chapitres appliqués';

  @override
  String get chapterDiscardTitle => 'Abandonner les changements ?';

  @override
  String get chapterDiscardMessage => 'Revenir aux chapitres enregistrés.';

  @override
  String get chapterRemoveAllTitle => 'Retirer tous les chapitres ?';

  @override
  String get chapterRemoveAllMessage =>
      'Cela retire tous les chapitres de ce livre.';

  @override
  String get chapterAllRemoved => 'Tous les chapitres retirés';

  @override
  String get chapterFixHighlighted =>
      'Corrigez d\'abord les chapitres en surbrillance';

  @override
  String get chaptersUpdated => 'Chapitres mis à jour';

  @override
  String get chapterReadAlongOnly =>
      'Les chapitres de ce livre viennent de son eBook de lecture synchronisée et ne peuvent pas être modifiés';

  @override
  String get ok => 'OK';

  @override
  String get chapterSaveButton => 'Enregistrer les chapitres';

  @override
  String get chapterAddHint => 'Ajouter un chapitre (ex. \"Chapitre 01\")';

  @override
  String get chapterAddTooltip => 'Ajouter des chapitres';

  @override
  String get chapterRemoveAll => 'Tout supprimer';

  @override
  String get chapterShiftTimes => 'Décaler les temps';

  @override
  String get chapterFromTracks => 'Depuis les pistes';

  @override
  String get chapterLookup => 'Rechercher';

  @override
  String get chapterShowSeconds => 'Afficher les secondes';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get chapterLoopCut => 'Lire la coupe en boucle';

  @override
  String get chapterFindStart => 'Trouver le début';

  @override
  String get chapterFindStartListening => 'Écoute autour du repère';

  @override
  String get chapterFindStartNone =>
      'Rien ici ne ressemble à un début de chapitre';

  @override
  String get chapterFindStartWider => 'Chercher plus large';

  @override
  String get chapterFindStartCeiling =>
      'Recherche sur une demi-heure autour du repère. Le début est plus loin que ça, ou il n\'y a pas d\'annonce de chapitre à entendre.';

  @override
  String get chapterFindStartStrong => 'Ressemble à ce chapitre';

  @override
  String get chapterFindStartMaybe => 'Mots de type chapitre';

  @override
  String chapterFindStartGap(String seconds) {
    return 'Pause de $seconds s';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return 'Recherche de $from à $to';
  }

  @override
  String get chapterFindStartNeedsModel =>
      'Activez d\'abord la transcription dans les Paramètres et téléchargez un modèle';

  @override
  String get chapterFindStartUseThis => 'Utiliser celui-ci';

  @override
  String chapterFindStartTitle(String title) {
    return 'Titre : $title';
  }

  @override
  String get chapterShiftBySeconds => 'Décaler de (secondes)';

  @override
  String get chapterShiftHint =>
      'Décale tous les chapitres déverrouillés. Utilisez une valeur négative pour les avancer dans le temps.';

  @override
  String get chapterTitleHint => 'Titre du chapitre';

  @override
  String get chapterStopPreview => 'Arrêt de l\'aperçu';

  @override
  String get chapterPreviewFromHere => 'Aperçu à partir d\'ici';

  @override
  String get chapterScrubHint =>
      'Faites glisser ou ajustez pour déplacer le début';

  @override
  String chapterStartAt(String time) {
    return 'Commencer à $time';
  }

  @override
  String get chapterUnlock => 'Déverrouiller';

  @override
  String get chapterLock => 'Verrouiller';

  @override
  String get chapterInsertBelow => 'Insérer en dessous';

  @override
  String get chapterFindTitle => 'Rechercher les chapitres';

  @override
  String get chapterFindSubtitle =>
      'Recherche les chapitres sur Audible/Audnexus par ASIN.';

  @override
  String get chapterEnterAsin => 'Entrez un ASIN';

  @override
  String get chapterLookupFailed => 'Échec de la recherche - vérifiez l\'ASIN';

  @override
  String get chapterNoChaptersFound => 'Aucun chapitre trouvé pour cet ASIN';

  @override
  String get chapterRemoveBranding => 'Retirer la marque Audible (intro/outro)';

  @override
  String chapterFoundCount(int count) {
    return '$count chapitres trouvés';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible $audible  -  Livre $book';
  }

  @override
  String get chapterAudibleLonger =>
      'La version Audible est plus longue que votre fichier - les chapitres suivants peuvent ne pas s\'aligner.';

  @override
  String get chapterAudibleShorter =>
      'La version Audible est plus courte que votre fichier - les chapitres peuvent ne pas s\'aligner.';

  @override
  String get chapterTitlesOnly => 'Titres seulement';

  @override
  String get chapterApplyChapters => 'Appliquer les chapitres';

  @override
  String get coverSearchTitle => 'Rechercher une couverture';

  @override
  String get coverSearchRefineHint =>
      'Affinez le titre/auteur pour nettoyer les résultats - cela ne change pas le livre.';

  @override
  String get coverNoneFound => 'Aucune couverture trouvée';

  @override
  String get coverEnterTitleFirst => 'Saisissez d\'abord un titre';

  @override
  String get coverUpdated => 'Couverture mise à jour';

  @override
  String get coverCouldNotUpdate => 'Impossible de mettre à jour la couverture';

  @override
  String get coverApply => 'Appliquer la couverture';

  @override
  String get coverUnknownResolution => 'Résolution inconnue';

  @override
  String get embedIntro =>
      'Intègre les métadonnées dans les fichiers audio, y compris l\'image de couverture et les chapitres.';

  @override
  String get embedBackupOption => 'Sauvegarder d\'abord les fichiers audio';

  @override
  String get embedNoteInFolder =>
      'Les métadonnées seront intégrées dans les pistes audio dans le dossier de votre livre audio.';

  @override
  String get embedNoteMultiTrack =>
      'Les chapitres ne sont pas intégrés dans les livres audio à plusieurs pistes.';

  @override
  String get embedNoteNavigateAway =>
      'Une fois la tâche lancée, vous pouvez quitter cette page.';

  @override
  String get embedStartButton => 'Lancer l\'intégration des métadonnées';

  @override
  String embedProgress(String percent) {
    return 'Intégration $percent %';
  }

  @override
  String get embedProgressIndeterminate => 'Intégration...';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent % - continue si vous quittez cette page';
  }

  @override
  String get taskStarting => 'Démarrage...';

  @override
  String get embedBackupNoteIntro =>
      'Une sauvegarde de vos fichiers audio d\'origine sera stockée sur le serveur dans ';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro =>
      '. Pensez à purger régulièrement le cache des éléments.';

  @override
  String get embedDialogTitle => 'Intégrer les métadonnées';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# fichiers audio',
      one: '# fichier audio',
    );
    return 'Intégrez les métadonnées dans $_temp0? Vos fichiers audio seront réécrits$backup.';
  }

  @override
  String get embedConfirmBackupClause => ' (originaux sauvegardés d\'abord)';

  @override
  String get embedConfirmAction => 'Intégrer';

  @override
  String get embedCouldNotStart => 'Impossible de lancer l\'intégration';

  @override
  String get embedStarted => 'Intégration démarrée';

  @override
  String get embedComplete => 'Intégration terminée';

  @override
  String get embedFailed => 'Échec de l\'intégration';

  @override
  String get encodeComplete => 'Encodage terminé';

  @override
  String get encodeFailedTask => 'L\'encodage a échoué';

  @override
  String encodeProgress(String percent) {
    return 'Encodage $percent %';
  }

  @override
  String get encodeProgressIndeterminate => 'Encodage...';

  @override
  String get adminApiKeys => 'Clés API';

  @override
  String get adminApiKeysSubtitle => 'Jetons d\'accès programmatique';

  @override
  String get adminApiKeysNewTitle => 'Nouvelle clé API';

  @override
  String get adminApiKeysName => 'Nom';

  @override
  String get adminApiKeysNameHint => 'ex. Home Assistant';

  @override
  String get adminApiKeysOwner => 'Utilisateur';

  @override
  String get adminApiKeysExpiration => 'Expiration';

  @override
  String get adminApiKeysActive => 'Active';

  @override
  String get adminApiKeysActiveSub => 'La clé fonctionne dès sa création';

  @override
  String get adminApiKeysInactive => 'Inactive';

  @override
  String get adminApiKeysExpired => 'Expirée';

  @override
  String get adminApiKeysCreate => 'Créer une clé';

  @override
  String get adminApiKeysCreated => 'Clé API créée';

  @override
  String get adminApiKeysTokenLabel => 'Votre nouvelle clé API';

  @override
  String get adminApiKeysCopyWarning =>
      'Copiez cette clé maintenant. Par sécurité, elle ne sera pas affichée à nouveau.';

  @override
  String get adminApiKeysCopy => 'Copier';

  @override
  String get adminApiKeysCopied => 'Copiée dans le presse-papiers';

  @override
  String get adminApiKeysDone => 'Terminé';

  @override
  String get adminApiKeysDeleteTitle => 'Révoquer la clé API ?';

  @override
  String get adminApiKeysDeleted => 'Clé API révoquée';

  @override
  String get adminApiKeysRevoke => 'Révoquer';

  @override
  String get adminApiKeysSetActive => 'Activer';

  @override
  String get adminApiKeysSetInactive => 'Désactiver';

  @override
  String get adminApiKeysFailedCreate => 'Impossible de créer la clé API';

  @override
  String get adminApiKeysFailedDelete => 'Impossible de révoquer la clé API';

  @override
  String get adminApiKeysFailedUpdate =>
      'Impossible de mettre à jour la clé API';

  @override
  String get adminApiKeysEmpty => 'Aucune clé API pour le moment';

  @override
  String get adminApiKeysEmptySub =>
      'Créez-en une pour permettre aux apps et aux scripts d\'accéder à votre serveur';

  @override
  String get adminApiKeysNeverUsed => 'Jamais utilisée';

  @override
  String get adminApiKeysNeverExpires => 'Pas d\'expiration';

  @override
  String get adminApiKeysNameRequired => 'Entrez un nom';

  @override
  String get adminApiKeysUserRequired => 'Sélectionner un utilisateur';

  @override
  String get adminApiKeysExpNever => 'Jamais';

  @override
  String get adminApiKeysExp7d => '7 jours';

  @override
  String get adminApiKeysExp30d => '30 jours';

  @override
  String get adminApiKeysExp90d => '90 jours';

  @override
  String get adminApiKeysExp1y => '1 an';

  @override
  String adminApiKeysLastUsed(String time) {
    return 'Dernière utilisation $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return 'Expire le $date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return 'Révoquer \"$name\" ? Les applications utilisant cette clé perdront accès immédiatement.';
  }

  @override
  String get endOfEpisode => 'Fin de l\'épisode';

  @override
  String get sleepTimerSheetEpisodeSleepStart =>
      'Veille à la fin de l\'épisode';

  @override
  String get bookmarkListen => 'Écouter';

  @override
  String get bookmarkPause => 'Pause';

  @override
  String get bookmarkPreviewFailed => 'Impossible de lire cet endroit.';

  @override
  String get clipExport => 'Exporter le clip';

  @override
  String get clipJumpToStart => 'Se déplacer au début';

  @override
  String get clipJumpToEnd => 'Sauter à la fin';

  @override
  String get clipSetStart => 'Définir le début';

  @override
  String get clipSetEnd => 'Définir la fin';

  @override
  String get clipInLabel => 'Début';

  @override
  String get clipOutLabel => 'Fin';

  @override
  String get clipSave => 'Enregistrer le clip';

  @override
  String clipExportSaved(String filename) {
    return '$filename sauvegardé';
  }

  @override
  String get clipExportClamped =>
      'Extrait enregistré, raccourci jusqu\'à la fin de cette piste';

  @override
  String get clipExportFailed => 'Impossible d\'exporter l\'extrait.';

  @override
  String get clipDownloadToExport =>
      'Téléchargez d\'abord ce livre pour exporter un extrait sur iPhone.';

  @override
  String get fsPickerTitle => 'Sélectionner un dossier';

  @override
  String get fsServerRoot => 'Racine du serveur';

  @override
  String get fsEmptyFolder => 'Aucun sous-dossier ici';

  @override
  String get fsUseThisFolder => 'Utiliser ce dossier';

  @override
  String get adminLibrariesManage => 'Bibliothèques';

  @override
  String get adminLibrariesManageSubtitle => 'Créer, modifier et réorganiser';

  @override
  String get adminUploadTitle => 'Téléverser un média';

  @override
  String get adminUploadSubtitle =>
      'Ajouter des livres et des podcasts depuis des fichiers';

  @override
  String get adminUploadNoLibraries =>
      'Créez une bibliothèque avant d\'envoyer des médias.';

  @override
  String get adminUploadDestination => 'Destination';

  @override
  String get adminUploadFolder => 'Dossier de la bibliothèque';

  @override
  String get adminUploadDetails => 'Détails de l\'élément';

  @override
  String get adminUploadOptional => 'Facultatif';

  @override
  String get adminUploadAutoMetadata =>
      'Récupérer les métadonnées automatiquement';

  @override
  String get adminUploadAutoMetadataSubtitle =>
      'Remplir le titre, l\'auteur et la série à partir de la meilleure correspondance';

  @override
  String get adminUploadMetadataProvider => 'Fournisseur de métadonnées';

  @override
  String get adminUploadMetadataSearching => 'Recherche des métadonnées...';

  @override
  String get adminUploadMetadataNoResults =>
      'Aucune métadonnée trouvée. Vous pouvez toujours envoyer cet élément.';

  @override
  String get adminUploadMetadataFailed =>
      'Impossible de chercher les métadonnées. Vous pouvez quand même envoyer cet élément.';

  @override
  String get adminUploadDestinationPreview => 'Serveur destinataire';

  @override
  String get adminUploadFiles => 'Fichiers';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => 'Choisir les fichiers';

  @override
  String get adminUploadAddFiles => 'Ajouter des fichiers';

  @override
  String get adminUploadBookFilesHint =>
      'Choisissez des fichiers audio ou ebook. Vous pouvez également inclure des fichiers de couvertures et de métadonnées.';

  @override
  String get adminUploadPodcastFilesHint =>
      'Choisissez un ou plusieurs fichiers audio. Vous pouvez également inclure des pochettes et des fichiers de métadonnées.';

  @override
  String get adminUploadUnsupportedFiles =>
      'Certains fichiers sélectionnés ne sont pas pris en charge par Audiobookshelf.';

  @override
  String get adminUploadFilePickerFailed =>
      'Impossible d\'ouvrir les fichiers sélectionnés.';

  @override
  String get adminUploadTitleRequired => 'Entrez un titre';

  @override
  String get adminUploadLibraryRequired => 'Choisir une bibliothèque';

  @override
  String get adminUploadFolderRequired =>
      'Choisissez un dossier de bibliothèque';

  @override
  String get adminUploadFilesRequired => 'Choisissez au moins un fichier';

  @override
  String get adminUploadPodcastFileRequired =>
      'Choisissez au moins un fichier audio pour ce podcast.';

  @override
  String get adminUploadBookFileRequired =>
      'Choisissez au moins un fichier audio ou ebook pour ce livre.';

  @override
  String get adminUploadPathCheckFailed =>
      'Impossible de vérifier le dossier de destination. Rien n\'a été envoyé.';

  @override
  String get adminUploadDestinationExists =>
      'Ce dossier de destination existe déjà sur le serveur.';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return 'Cette destination est déjà utilisée par \"$title\".';
  }

  @override
  String get adminUploadAddToExistingTitle => 'Le dossier existe déjà';

  @override
  String adminUploadAddToExisting(String title) {
    return 'Ce dossier appartient à \"$title\". Y ajouter les fichiers ? Le serveur les prendra en compte à son prochain scan.';
  }

  @override
  String get adminUploadAddToExistingNoItem =>
      'Ce dossier existe déjà sur le serveur. Y ajouter les fichiers ?';

  @override
  String get adminUploadAddToBook => 'Ajouter à un livre existant';

  @override
  String get adminUploadAddToBookHint => 'Chercher dans cette bibliothèque';

  @override
  String get adminUploadNoBooksFound => 'Aucun livre trouvé';

  @override
  String adminUploadAddingTo(String title) {
    return 'Ajout de fichiers à \"$title\"';
  }

  @override
  String adminUploadAddedTo(String title) {
    return 'Fichiers ajoutés à \"$title\"';
  }

  @override
  String get adminUploadTargetNoFolder =>
      'Impossible de trouver le dossier de ce livre sur le serveur.';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return 'Le serveur placerait ces fichiers dans \"$preview\", et non dans le dossier de ce livre \"$folder\". Rien n\'a été envoyé.';
  }

  @override
  String get adminUploadUploading => 'Envoi...';

  @override
  String adminUploadProgress(int percent) {
    return 'Envoi $percent %';
  }

  @override
  String get adminUploadButton => 'Envoyer';

  @override
  String adminUploadComplete(String title) {
    return 'Envoyé \"$title\"';
  }

  @override
  String get adminUploadFailed => 'Échec de l’envoi';

  @override
  String adminUploadFailedReason(String error) {
    return 'Échec de l\'envoi : $error';
  }

  @override
  String get adminUploadReselectFiles =>
      'Choisissez à nouveau les fichiers avant de réessayer.';

  @override
  String get adminServerSettings => 'Paramètres du serveur';

  @override
  String get adminServerSettingsSubtitle => 'Scanner, stockage et tri';

  @override
  String get adminAuthentication => 'Authentification';

  @override
  String get adminAuthenticationSubtitle =>
      'Connexion par mot de passe et OpenID Connect';

  @override
  String get adminStats => 'Statistiques';

  @override
  String get adminStatsSubtitle => 'Totaux de la bibliothèque et de l\'écoute';

  @override
  String get adminAllSessions => 'Toutes les sessions';

  @override
  String get adminAllSessionsSubtitle =>
      'Voir et gérer toutes les sessions d\'écoute';

  @override
  String get adminSessionsAllUsers => 'Tous les utilisateurs';

  @override
  String get adminSessionsEmpty => 'Aucune session';

  @override
  String get statsLibraryTotals => 'Totaux de la bibliothèque';

  @override
  String get statsTotalItems => 'Éléments';

  @override
  String get statsAudioFiles => 'Fichiers audio';

  @override
  String get statsTotalSize => 'Taille totale';

  @override
  String get statsBooks => 'Livres';

  @override
  String get statsPodcasts => 'Podcasts';

  @override
  String get statsBooksSize => 'Taille des livres';

  @override
  String get statsYearReview => 'Bilan de l\'année';

  @override
  String get statsNoYearData => 'Aucune donnée pour cette année';

  @override
  String get statsListeningTime => 'Temps d\'écoute';

  @override
  String get statsSessions => 'Sessions';

  @override
  String get statsBooksAdded => 'Livres ajoutés';

  @override
  String get statsAuthorsAdded => 'Auteurs ajoutés';

  @override
  String get statsTopAuthors => 'Meilleurs auteurs';

  @override
  String get statsTopNarrators => 'Les meilleurs narrateurs';

  @override
  String get statsTopGenres => 'Genres Principaux';

  @override
  String get srvScannerSection => 'Scanneur';

  @override
  String get srvFindCovers => 'Trouver des couvertures';

  @override
  String get srvCoverProvider => 'Fournisseur de couverture';

  @override
  String get srvParseSubtitles => 'Extraire les sous-titres du nom de fichier';

  @override
  String get srvPreferMatched => 'Préférer les métadonnées correspondantes';

  @override
  String get srvDisableWatcher => 'Désactiver la surveillance des dossiers';

  @override
  String get srvStorageSection => 'Stockage';

  @override
  String get srvStoreCover => 'Stocker la couverture avec l\'élément';

  @override
  String get srvStoreMetadata => 'Stocker les métadonnées avec l\'élément';

  @override
  String get srvMetadataFormat => 'Format de fichier de métadonnées';

  @override
  String get srvFormatSection => 'Affichage et format';

  @override
  String get srvDateFormat => 'Format de date';

  @override
  String get srvTimeFormat => 'Format de l\'heure';

  @override
  String get srvLanguage => 'Langage du serveur';

  @override
  String get srvChromecast => 'Support Chromecast';

  @override
  String get srvAllowIframe => 'Autoriser l\'intégration par iframe';

  @override
  String get srvSortingSection => 'Tri';

  @override
  String get srvIgnorePrefixes => 'Ignorer les préfixes lors du tri';

  @override
  String get srvSortingPrefixes => 'Préfixes de tri';

  @override
  String get srvAddPrefix => 'Ajouter un préfixe';

  @override
  String get srvSave => 'Enregistrer les paramètres';

  @override
  String get srvSavePrefixes => 'Enregistrer les préfixes';

  @override
  String get srvSaved => 'Paramètres sauvegardés';

  @override
  String get srvSaveFailed => 'Impossible d\'enregistrer les paramètres';

  @override
  String get srvPrefixesSaved => 'Préfixes de tri mis à jour';

  @override
  String get authSetLoadFailed =>
      'Impossible de charger les paramètres d\'authentification';

  @override
  String get authSetCustomMessage => 'Message personnalisé à la connexion';

  @override
  String get authSetMessage => 'Message';

  @override
  String get authSetPasswordAuth => 'Authentification par mot de passe';

  @override
  String get authSetOpenId => 'Authentification OpenID Connect';

  @override
  String get authSetGuide => 'Guide de configuration';

  @override
  String get authSetIssuerUrl => 'URL de l\'émetteur';

  @override
  String get authSetAutoPopulate => 'Remplissage automatique';

  @override
  String get authSetAuthorizeUrl => 'URL d\'autorisation';

  @override
  String get authSetTokenUrl => 'URL du jeton';

  @override
  String get authSetUserinfoUrl => 'URL Userinfo';

  @override
  String get authSetJwksUrl => 'URL JWKS';

  @override
  String get authSetLogoutUrl => 'URL de déconnexion';

  @override
  String get authSetClientId => 'ID client';

  @override
  String get authSetClientSecret => 'Secret client';

  @override
  String get authSetSigningAlgorithm => 'Algorithme de signature';

  @override
  String get authSetRedirectUris => 'URI de redirection mobile autorisées';

  @override
  String get authSetRedirectUrisInfo =>
      'Après la connexion, les apps ne peuvent revenir qu\'à ces adresses. Absorb utilise absorb://oauth. Un astérisque (*) comme seule entrée autorise toute adresse.';

  @override
  String get authSetAddRedirectUri => 'Ajouter une URI';

  @override
  String get authSetAddAbsorbRedirect => 'Ajouter absorb://oauth';

  @override
  String get authSetSubfolder => 'Sous-dossier pour les URL de redirection';

  @override
  String get authSetSubfolderNone => 'Aucun';

  @override
  String get authSetWebRedirectInfo =>
      'Autorisez ces URL chez votre fournisseur OAuth pour que la connexion puisse revenir à l\'app web :';

  @override
  String get authSetButtonText => 'Texte du bouton';

  @override
  String get authSetMatchExisting =>
      'Faire correspondre les utilisateurs existants par';

  @override
  String get authSetMatchNone => 'Ne pas faire correspondre';

  @override
  String get authSetMatchEmail => 'Email';

  @override
  String get authSetMatchUsername => 'Nom d\'utilisateur';

  @override
  String get authSetMatchExistingInfo =>
      'Sert à lier les utilisateurs existants. Une fois liés, les utilisateurs sont reconnus par leur identifiant unique chez le fournisseur.';

  @override
  String get authSetAutoLaunch => 'Lancement automatique';

  @override
  String get authSetAutoLaunchInfo =>
      'Ouvre automatiquement le fournisseur depuis la page de connexion web. /login?autoLaunch=0 l\'évite.';

  @override
  String get authSetAutoRegister => 'Inscription automatique';

  @override
  String get authSetAutoRegisterInfo =>
      'Créer automatiquement les nouveaux utilisateurs après leur connexion';

  @override
  String get authSetClaimsInfo =>
      'Laissez ces champs vides pour désactiver l\'attribution des groupes et des permissions. Les nouveaux utilisateurs reçoivent alors le rôle Utilisateur.';

  @override
  String get authSetGroupClaim => 'Claim de groupe';

  @override
  String get authSetGroupClaimInfo =>
      'Claim qui liste les groupes de l\'utilisateur, en général groups. Les groupes nommés admin, user ou guest définissent le rôle, et le plus élevé l\'emporte. Si aucun groupe ne correspond, la connexion est refusée.';

  @override
  String get authSetPermsClaim => 'Claim de permissions avancées';

  @override
  String get authSetPermsClaimInfo =>
      'Claim avec les permissions des utilisateurs non admin. Si le claim est absent, la connexion est refusée, et une option manquante compte comme désactivée. Format attendu :';

  @override
  String get authSetRestartNote =>
      'Redémarrez le serveur après l\'enregistrement pour appliquer les changements OpenID Connect.';

  @override
  String get authSetNoChanges => 'Aucune modification à enregistrer';

  @override
  String get authSetNeedOneMethod =>
      'Activez au moins une méthode de connexion';

  @override
  String authSetFieldRequired(String field) {
    return '$field est obligatoire';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return 'URI de redirection invalide : $uri';
  }

  @override
  String get authSetAsteriskAlone =>
      'Un astérisque (*) doit être la seule URI de redirection';

  @override
  String authSetInvalidClaim(String field) {
    return '$field n\'est pas un nom de claim valide';
  }

  @override
  String authSetIssuerFailed(String error) {
    return 'Impossible de lire l\'émetteur : $error';
  }

  @override
  String get libNoneYet => 'Pas encore de bibliothèques';

  @override
  String get libReorderFailed => 'Impossible d\'enregistrer le nouvel ordre';

  @override
  String get libDeleteTitle => 'Supprimer la bibliothèque ?';

  @override
  String get libDeleteBody =>
      'Cela supprime définitivement la bibliothèque et tous ses éléments du serveur.';

  @override
  String get libDeleted => 'Bibliothèque supprimée';

  @override
  String get libDeleteFailed => 'Impossible de supprimer la bibliothèque';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dossiers',
      one: '1 dossier',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => 'Nouvelle bibliothèque';

  @override
  String get libEditTitle => 'Modifier la bibliothèque';

  @override
  String get libName => 'Nom de la bibliothèque';

  @override
  String get libMediaType => 'Type de média';

  @override
  String get libMediaBook => 'Livres audio';

  @override
  String get libMediaPodcast => 'Podcasts';

  @override
  String get libProvider => 'Fournisseur de métadonnées';

  @override
  String get libIcon => 'Icône';

  @override
  String get libFolders => 'Dossiers';

  @override
  String get libAddFolder => 'Ajouter un dossier';

  @override
  String get libNoFolders => 'Ajoutez au moins un dossier';

  @override
  String get libAdvanced => 'Paramètres avancés';

  @override
  String get libCoverShape => 'Forme de couverture';

  @override
  String get libCoverSquare => 'Carré';

  @override
  String get libCoverStandard => 'Standard';

  @override
  String get libDisableWatcher => 'Désactiver la surveillance des dossiers';

  @override
  String get libSkipAsin =>
      'Ne pas faire correspondre les livres qui ont un ASIN';

  @override
  String get libSkipIsbn =>
      'Ne pas faire correspondre les livres qui ont un ISBN';

  @override
  String get libHideSingleSeries => 'Masquer les séries d\'un seul livre';

  @override
  String get libAudiobooksOnly => 'Livres audio uniquement';

  @override
  String get libEpubScripted => 'Autoriser le contenu ePub avec scripts';

  @override
  String get libLaterBooksOnly =>
      'Afficher seulement les livres suivants dans Continuer les séries';

  @override
  String get libPodcastRegion => 'Région de recherche des podcasts';

  @override
  String get libMarkPercent => 'Terminé à % d\'avancement';

  @override
  String get libMarkTime => 'Terminé avec ce nombre de secondes restantes';

  @override
  String get libAutoScan => 'Planification du scan automatique (cron)';

  @override
  String get libCreate => 'Créer une bibliothèque';

  @override
  String get libUpdate => 'Enregistrer les modifications';

  @override
  String get libNameRequired => 'Saisissez un nom de bibliothèque';

  @override
  String get libCreated => 'Bibliothèque créée';

  @override
  String get libCreateFailed => 'Impossible de créer la bibliothèque';

  @override
  String get libUpdated => 'Bibliothèque mise à jour';

  @override
  String get libUpdateFailed => 'Impossible de mettre à jour la bibliothèque';

  @override
  String get libRemoveFoldersTitle => 'Supprimer les dossiers ?';

  @override
  String get libRemoveFoldersBody =>
      'La suppression d\'un dossier supprime ses éléments de la bibliothèque. Cette action est irréversible.';

  @override
  String get readEbook => 'Lu';

  @override
  String get ebookDownload => 'Télécharger';

  @override
  String get ebookDownloaded => 'Téléchargé';

  @override
  String get ebookSavedOffline => 'Enregistré pour la lecture hors ligne';

  @override
  String get ebookRemovedOffline => 'Retiré du hors ligne';

  @override
  String get ebookOfflineFailed => 'Impossible de télécharger l\'eBook';

  @override
  String get ebookSaveToDevice => 'Enregistrer sur l’appareil';

  @override
  String get ebookSaveToDeviceTitle => 'Enregistrer sur l\'appareil ?';

  @override
  String get ebookSaveToDeviceBody =>
      'Cela enregistre une copie du fichier ebook quelque part sur votre appareil (vous choisissez où). Il ne rendra pas le livre disponible hors ligne dans le lecteur - utilisez Download pour cela.';

  @override
  String get ebookSaveNarratedBody =>
      'Ce fichier EPUB a sa narration intégrée, il est donc volumineux. Texte seul n\'enregistre que le texte et les images du livre, ce qui est bien plus léger.';

  @override
  String get ebookSaveTextOnly => 'Texte seul';

  @override
  String get ebookSaveWithNarration => 'Avec la narration';

  @override
  String get readerFormatUnsupported =>
      'Ce format d\'eBook ne peut pas encore être ouvert dans le lecteur';

  @override
  String get readerCouldNotOpen =>
      'Impossible d\'ouvrir cet eBook. Le fichier est peut-être endommagé.';

  @override
  String get moreActions => 'Plus';

  @override
  String get readerChapters => 'Chapitres';

  @override
  String get readerAudioChapters => 'Chapitres audio';

  @override
  String get readerSettings => 'Paramètres du lecteur';

  @override
  String get readerFontSize => 'Taille de la police';

  @override
  String get readerLineSpacing => 'Interligne';

  @override
  String get readerTextAlignment => 'Alignement';

  @override
  String get readerAlignJustified => 'Justifié';

  @override
  String get readerAlignLeft => 'Gauche';

  @override
  String get readerSideMargins => 'Marges latérales';

  @override
  String get readerTopBottom => 'Haut et bas';

  @override
  String get readerPageLayout => 'Mise en page';

  @override
  String get readerPinTopBar =>
      'Garder le titre et la barre de progression à l\'écran';

  @override
  String get readerPinTopBarHint =>
      'Les épingle au-dessus de la page au lieu de les afficher au toucher. La page est un peu plus courte pour qu\'aucun texte ne soit masqué.';

  @override
  String get readerTopBarProgress => 'Progression dans la barre du haut';

  @override
  String get readerTopBarProgressBook => 'Livre';

  @override
  String get readerTopBarProgressChapter => 'Chapitre';

  @override
  String get readerTopBarProgressBoth => 'Les deux';

  @override
  String get readerSectionText => 'Texte';

  @override
  String get readerSectionPage => 'Page';

  @override
  String get readerSectionTopBar => 'Barre du haut et écran';

  @override
  String get readerSectionControls => 'Commandes';

  @override
  String get readerSectionStats => 'Stats';

  @override
  String get readerSectionReading => 'Lecture';

  @override
  String get readerSectionScreen => 'Écran';

  @override
  String get readerParagraphSpacing => 'Espacement des paragraphes';

  @override
  String get readerParagraphSpacingBook => 'Celui du livre';

  @override
  String get readerTapZones => 'Zones de toucher';

  @override
  String get readerTapZonesHint =>
      'Faites glisser les lignes pour redimensionner les carrés. Touchez un carré pour changer son action, ou partez d\'une disposition.';

  @override
  String get readerTapZonesCardTop => 'Déplacer en haut';

  @override
  String get readerTapZonesCardBottom => 'Déplacer en bas';

  @override
  String get readerTapZonesCardHide => 'Réduire la carte';

  @override
  String get readerTapZonesCardShow => 'Afficher la carte';

  @override
  String get readerTapPrev => 'Page précédente';

  @override
  String get readerTapNext => 'Page suivante';

  @override
  String get readerTapMenu => 'Afficher les commandes';

  @override
  String get readerTapNothing => 'Rien';

  @override
  String get readerTapKeepMenu => 'Un carré doit afficher les commandes';

  @override
  String get readerHideControls => 'Masquer les commandes après';

  @override
  String get readerHideControlsNever => 'Jamais';

  @override
  String get readerBarNotes => 'Notes et temps forts';

  @override
  String readerHideControlsAfter(int seconds) {
    return '$seconds s';
  }

  @override
  String get playerDownloadStreamingInstead =>
      'Ce téléchargement n\'a pas pu être lu, il est donc diffusé depuis le serveur. Le télécharger à nouveau peut régler le problème.';

  @override
  String get readerPageTurn => 'Tourner les pages';

  @override
  String get readerTurnInput => 'Tourner les pages avec';

  @override
  String get readerTurnInputBoth => 'Touchers et balayages';

  @override
  String get readerTurnInputTap => 'Touchers';

  @override
  String get readerTurnInputSwipe => 'Balayages';

  @override
  String get readerPageTurnNone => 'Aucun';

  @override
  String get readerPageTurnSlide => 'Glissement';

  @override
  String get readerPageTurnCurl => 'Page cornée';

  @override
  String get readerPageTurnRipple => 'Vague';

  @override
  String get readerScrollMode => 'Mode défilement';

  @override
  String get readerSentenceMode => 'Mode phrase';

  @override
  String get readerSentenceModeHint =>
      'Une phrase à la fois, touchez ou balayez pour continuer. S\'applique à tous les livres.';

  @override
  String get readerSentencesAtATime => 'Phrases à la fois';

  @override
  String get readerSentenceTransition => 'Transition';

  @override
  String get readerSentenceTransitionFade => 'Fondu';

  @override
  String get readerSentenceTransitionBurst => 'Éclat';

  @override
  String get readerSentenceSpeed => 'Vitesse';

  @override
  String get readerSentenceAutoAdvance => 'Avance automatique';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '$wpm mots par minute';
  }

  @override
  String get readerSentencePreparing => 'Préparation des phrases';

  @override
  String get readerSentenceEnd => 'C\'est la fin du livre';

  @override
  String get readerScrollModeHint =>
      'Faites défiler le livre vers le bas au lieu de tourner les pages. S\'applique à tous les livres.';

  @override
  String get readerKeepAwake => 'Garder l\'écran allumé';

  @override
  String get readerKeepAwakeHint =>
      'Empêche l\'écran de s\'éteindre pendant que vous lisez à votre rythme. Le défilement automatique et la lecture synchronisée le gardent toujours allumé.';

  @override
  String get readerLayoutAuto => 'Auto';

  @override
  String get readerLayoutSingle => 'Simple';

  @override
  String get readerLayoutTwoPage => 'Double page';

  @override
  String get readerTheme => 'Thème';

  @override
  String get readerFont => 'Police';

  @override
  String get readerVolumeNav => 'Les boutons de volume tournent les pages';

  @override
  String get readerVolumeNavOff => 'Désactivé';

  @override
  String get readerVolumeNavNormal => 'Normal';

  @override
  String get readerVolumeNavMirrored => 'Inversé';

  @override
  String get readerAutoScroll => 'Défilement automatique';

  @override
  String get readerAutoScrollSubtitle =>
      'La page suivante se peint sur celle-ci de haut en bas - faites glisser le milieu de l\'écran pour changer la vitesse, touchez pour arrêter';

  @override
  String get readerAutoScrollStarted => 'Défilement automatique lancé';

  @override
  String get readerAutoScrollLook => 'Style du défilement automatique';

  @override
  String get readerAutoScrollLookHint =>
      'Store enrouleur peint la page suivante sur celle-ci de haut en bas. Encre disparaissante écrit la page à votre vitesse de lecture et l\'efface derrière.';

  @override
  String get readerAutoScrollLookBlind => 'Store enrouleur';

  @override
  String get readerAutoScrollPaused =>
      'En pause - maintenez appuyé pour arrêter';

  @override
  String get readerAutoScrollResumed => 'Défilement automatique repris';

  @override
  String get readerAutoScrollStopped => 'Défilement automatique désactivé';

  @override
  String get readerAutoScrollEndOfBook =>
      'Fin du livre - défilement automatique désactivé';

  @override
  String get readerMoreControls => 'Plus de commandes';

  @override
  String get readerTuckPlayer => 'Masquer le lecteur audio';

  @override
  String get readerShowPlayer => 'Afficher le lecteur audio';

  @override
  String get readerSwipeToSkip =>
      'Balayez le lecteur audio vers la droite ou la gauche pour sauter. Balayez vers le haut pour le reste des commandes.';

  @override
  String get readerAutoScrollSleep =>
      'Minuteur de veille du défilement automatique';

  @override
  String get readerAutoScrollSleepHint =>
      'Arrête le défilement au bout d\'un moment et laisse l\'écran s\'éteindre.';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return '$minutes min restantes';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return 'Le défilement automatique s\'arrête dans $minutes min';
  }

  @override
  String get readerAutoScrollSleepOff =>
      'Minuteur de veille du défilement automatique désactivé';

  @override
  String get readerAutoScrollSleepEnded =>
      'Minuteur de veille - défilement automatique désactivé';

  @override
  String get readerDownloadStarted => 'Téléchargement lancé';

  @override
  String get detailChaptersJumpTitle => 'Aller à ce chapitre ?';

  @override
  String detailChaptersJumpContent(String title) {
    return 'La lecture passe à \"$title\".';
  }

  @override
  String get detailChaptersJump => 'Aller';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chapitres terminés',
      one: '1 chapitre terminé',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres auditeurs',
      one: '1 autre auditeur',
      zero: 'Aucun autre auditeur',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => 'À suivre';

  @override
  String get seriesJumpToUpNext => 'Aller au suivant';

  @override
  String get seriesStatsFinished => 'Terminé';

  @override
  String get seriesStatsListened => 'Écouté';

  @override
  String get seriesStatsLeft => 'Restant';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done sur $total';
  }

  @override
  String get detailSessionsNone => 'Aucune session d\'écoute pour l\'instant';

  @override
  String detailSessionsAll(int count) {
    return 'Les $count sessions';
  }

  @override
  String get readerVolumeNavWhilePlaying =>
      'Même lorsque l\'audio est en cours de lecture';

  @override
  String get readerTranslateWith => 'Traduire avec';

  @override
  String get readerTranslateApp => 'App sur cet appareil';

  @override
  String get readerTranslateApple => 'Intégré à iOS';

  @override
  String get readerTranslateWeb => 'S\'ouvre dans votre navigateur';

  @override
  String get readerTranslateHint =>
      'Le texte sélectionné est envoyé au traducteur que vous choisissez.';

  @override
  String get readerMoreFonts => 'Télécharger plus de polices';

  @override
  String get readerFontRemove => 'Retirer le téléchargement';

  @override
  String get readerServerFonts => 'Depuis votre serveur';

  @override
  String readerFontNewerVersion(String name) {
    return 'A newer version is out: $name';
  }

  @override
  String get readerFontGetNewer => 'Get the newer version';

  @override
  String get readerFontTooLarge => 'Trop volumineux pour le lecteur';

  @override
  String readerFontDownloadFailed(String font) {
    return 'Échec du téléchargement de $font';
  }

  @override
  String get readerAnnotations => 'Notes';

  @override
  String readerHighlights(int count) {
    return 'Temps forts ($count)';
  }

  @override
  String readerBookmarks(int count) {
    return 'Signets ($count)';
  }

  @override
  String get readerNoHighlights => 'Aucun temps fort pour l\'instant';

  @override
  String readerWords(int count) {
    return 'Mots ($count)';
  }

  @override
  String get readerHistory => 'Historique';

  @override
  String get sessionReading => 'Lecture';

  @override
  String get readerHistoryEmpty =>
      'Les pages que vous quittez sont listées ici, pour que vous puissiez toujours y revenir.';

  @override
  String get readerHistoryClosed => 'Livre fermé';

  @override
  String get readerHistoryBeforeJump => 'Avant un saut';

  @override
  String get readerHistoryBeforeSync =>
      'Avant la mise en correspondance de l\'audio';

  @override
  String get readerLogReading => 'Compter le temps de lecture dans les stats';

  @override
  String get readerLogReadingHint =>
      'Enregistre votre temps dans le lecteur comme une session pour qu\'il apparaisse dans vos stats. Sur Audiobookshelf, il compte comme temps d\'écoute.';

  @override
  String get readerNoBookmarks => 'Aucun signet pour l\'instant';

  @override
  String get readerBookmarkDefault => 'Signet';

  @override
  String get readerNoteTitle => 'Note';

  @override
  String get readerNoteHint => 'Ajouter une note...';

  @override
  String get backupAndSync => 'Sauvegarde et synchronisation';

  @override
  String get backupAndSyncSubtitle =>
      'Créer un fichier de sauvegarde ou synchroniser les paramètres entre appareils';

  @override
  String get syncSettingsNeedServer => 'Besoin d\'un serveur ?';

  @override
  String get syncSettingsNeedServerSub =>
      'N\'importe quel serveur WebDAV fonctionne. Nextcloud est un serveur gratuit auto-hébergé.';

  @override
  String get syncSettingsConnection => 'Connexion';

  @override
  String get syncSettingsConnectionNotSet => 'Non configuré';

  @override
  String get syncSettingsBackupFile => 'Fichier de sauvegarde';

  @override
  String get syncSettingsBackupFilePlain =>
      'Enregistrez tout dans un fichier que vous conservez.';

  @override
  String get syncSettingsBackupFileWithSync =>
      'Enregistrez tout dans un fichier que vous conservez. Inclure les informations de connexion et les restaurer sur un autre appareil active également la synchronisation sur celui-ci.';

  @override
  String get syncSettingsStatusOff => 'Synchronisation désactivée';

  @override
  String get syncSettingsStatusProblem => 'Impossible de joindre votre serveur';

  @override
  String get syncSettings => 'Synchroniser les paramètres entre les appareils';

  @override
  String get syncSettingsExtras => 'Synchroniser aussi';

  @override
  String get syncSettingsIncludeLook => 'Thème et apparence';

  @override
  String get syncSettingsIncludeLookSub =>
      'Désactivez pour garder le thème, les couleurs et l\'arrière-plan des cartes propres à cet appareil';

  @override
  String get syncSettingsIncludeRmab => 'Paramètres ReadMeABook';

  @override
  String get syncSettingsIncludeRmabSub =>
      'Insère votre jeton d\'API ReadMeABook dans le fichier synchronisé';

  @override
  String get syncSettingsSubtitle =>
      'Synchronisez vos paramètres via votre propre serveur WebDAV';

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
  String get syncSettingsEnable => 'Synchroniser les paramètres';

  @override
  String get syncSettingsServerUrl => 'URL du dossier WebDAV';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => 'Utilisateur';

  @override
  String get syncSettingsPassword => 'Mot de passe';

  @override
  String get syncSettingsHeaders => 'En-têtes personnalisés (facultatifs)';

  @override
  String get syncSettingsHeadersHint =>
      'Un par ligne, tel que CF-Access-Client-Id:abc123';

  @override
  String get syncSettingsTest => 'Tester la connexion';

  @override
  String get syncSettingsHoldToUpload => 'Maintenir pour téléverser';

  @override
  String get syncSettingsUploadNow => 'Téléverser';

  @override
  String get syncSettingsDownloadNow => 'Télécharger';

  @override
  String get syncSettingsOk => 'Connecté';

  @override
  String get syncSettingsNoRemote =>
      'Connecté - rien n\'est encore synchronisé';

  @override
  String get syncSettingsAuthFailed => 'Utilisateur ou mot de passe incorrect';

  @override
  String get syncSettingsNetworkError => 'Impossible de joindre cette adresse';

  @override
  String get syncSettingsNotConfigured =>
      'Veuillez d\'abord renseigner l\'adresse, le nom d\'utilisateur et le mot de passe';

  @override
  String get syncSettingsTooLarge =>
      'Vos paramètres sont trop volumineux pour être synchronisés';

  @override
  String get syncSettingsUploaded => 'Paramètres téléversés';

  @override
  String get syncSettingsApplied =>
      'Paramètres mis à jour depuis votre autre appareil';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count paramètres mis à jour depuis votre autre appareil',
      one: '1 paramètre mis à jour depuis votre autre appareil',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => 'À jour';

  @override
  String syncSettingsLastSynced(String when) {
    return 'Dernière synchronisation $when';
  }

  @override
  String get syncSettingsNever => 'Pas encore synchronisé';

  @override
  String navHoldPickTitle(String tab) {
    return 'Un appui long sur $tab va...';
  }

  @override
  String get navHoldPickBody =>
      'Choisissez ce que fait un appui long sur cet onglet. Vous pourrez le changer plus tard dans les Paramètres.';

  @override
  String get navHoldSettingTitle => 'Raccourcis d\'appui long sur les onglets';

  @override
  String get navHoldSettingSubtitle =>
      'Ce que fait un appui long sur chaque onglet';

  @override
  String get navHoldAskNextTime => 'Demander la prochaine fois';

  @override
  String get navHoldNothing => 'Rien';

  @override
  String get navHoldPlayPause => 'Lecture / pause';

  @override
  String get navHoldOfflineMode => 'Mode hors-ligne';

  @override
  String get navHoldOfflineOn => 'Mode hors-ligne activé';

  @override
  String get navHoldOfflineOff => 'Mode hors-ligne désactivé';

  @override
  String get navHoldMenu => 'Toujours afficher le menu';

  @override
  String get navHoldStop => 'Arrêter la lecture';

  @override
  String get navHoldRmabSearch => 'Recherche ReadMeABook';

  @override
  String get navHoldRmabRequests => 'Mes demandes de livres';

  @override
  String get navHoldRmabWeb => 'Site ReadMeABook';

  @override
  String get navHoldAdd => 'Ajouter';

  @override
  String get navHoldMoveLeft => 'Déplacer à gauche';

  @override
  String get navHoldMoveRight => 'Déplacer à droite';

  @override
  String get navHoldRemoveFromMenu => 'Retirer du menu';

  @override
  String get navHoldEditHint =>
      'Maintenez un élément appuyé pour le déplacer ou le retirer';

  @override
  String get navHoldResetMenu =>
      'Réinitialiser les éléments du menu d\'appui long';

  @override
  String get navHoldMenuReset => 'Éléments du menu réinitialisés';

  @override
  String get bookStatsAction => 'Stats d\'écoute';

  @override
  String get bookStatsYou => 'Vous';

  @override
  String get bookStatsEveryone => 'Tout le monde';

  @override
  String get bookStatsListened => 'Temps d\'écoute';

  @override
  String get bookStatsSessions => 'Sessions';

  @override
  String get bookStatsFirst => 'Première écoute';

  @override
  String get bookStatsLast => 'Dernière écoute';

  @override
  String get bookStatsListeners => 'Personnes qui l\'ont commencé';

  @override
  String get bookStatsFinishedCount => 'Personnes qui l\'ont terminé';

  @override
  String get bookStatsTotalTime => 'Temps d\'écoute de tout le monde';

  @override
  String get bookStatsNobody => 'Personne ne l\'a encore commencé';

  @override
  String get bookStatsScanning =>
      'Analyse des sessions, cela peut prendre un moment...';

  @override
  String bookStatsScanningCount(int done, int total) {
    return 'Analyse des sessions, $done personnes sur $total...';
  }

  @override
  String bookStatsLastChecked(String when) {
    return 'Vérifié $when';
  }

  @override
  String get activityYourReading => 'Votre lecture';

  @override
  String get activityYourListening => 'Votre écoute';

  @override
  String activityLastRead(String when) {
    return 'Dernière lecture $when';
  }

  @override
  String activityLastListened(String when) {
    return 'Dernière écoute $when';
  }

  @override
  String get activityNotStarted => 'Pas commencé';

  @override
  String get activityNoReading => 'Aucune session de lecture pour l\'instant';

  @override
  String get activityTime => 'Temps';

  @override
  String get activityAverage => 'Moy.';

  @override
  String get activityProgress => 'Progression';

  @override
  String activityReached(String percent) {
    return '$percent atteint';
  }

  @override
  String get readingLogTitle => 'Journal de lecture';

  @override
  String get readingLogTotalTime => 'Temps total';

  @override
  String get readingLogAverageSession => 'Session moyenne';

  @override
  String get readingLogActiveDays => 'Jours actifs';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active sur $total';
  }

  @override
  String get readingLogPace => 'Rythme';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent %/h';
  }

  @override
  String get readingLogLastRead => 'Dernière lecture';

  @override
  String get readingLogStarted => 'Commencé';

  @override
  String get readingLogFinished => 'Terminé';

  @override
  String get readingLogNotSet => 'Non défini';

  @override
  String readingLogLeftMinutes(int m) {
    return 'Environ $m min pour finir';
  }

  @override
  String readingLogLeftHours(int h) {
    return 'Environ $h h pour finir';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return 'Environ $h h $m min pour finir';
  }

  @override
  String get readingLogLeftMax => 'Plus de 99 h pour finir';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return 'En hausse de $percent % par rapport à la semaine précédente';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return 'En baisse de $percent % par rapport à la semaine précédente';
  }

  @override
  String get readingLogNewThisWeek => 'Nouveau cette semaine';

  @override
  String get readingLogSameAsLastWeek => 'Identique à la semaine précédente';

  @override
  String get readingLogQuietTwoWeeks => 'Rien ces deux dernières semaines';

  @override
  String get readingLogWhereYouRead => 'Où vous l\'avez lu';

  @override
  String get readingLogSourceIos => 'App iOS';

  @override
  String get readingLogSourceAndroid => 'App Android';

  @override
  String get readingLogChartTitle => 'Progression au fil du temps';

  @override
  String get readingLogChartPosition => 'Position atteinte';

  @override
  String get readingLogChartMinutes => 'Minutes';

  @override
  String get readingLogRecords => 'Records';

  @override
  String get readingLogLongestSession => 'Plus longue session';

  @override
  String get readingLogBestDay => 'Meilleur jour';

  @override
  String get readingLogLongestStreak => 'Plus longue série';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => 'Retours en arrière';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fois',
      one: '1 fois',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => 'Première ouverture';

  @override
  String get readingLogAttempts => 'Tentatives';

  @override
  String readingLogAttempt(int index) {
    return 'Tentative $index';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return 'Tentative $index commencée';
  }

  @override
  String get readingLogOutcomeCompleted => 'Terminé';

  @override
  String get readingLogOutcomeSkimmed => 'Survolé';

  @override
  String get readingLogOutcomeAbandoned => 'Abandonné';

  @override
  String get readingLogOutcomeInProgress => 'En cours';

  @override
  String readingLogSpanRange(String from, String to) {
    return 'Du $from au $to';
  }

  @override
  String readingLogSpanSince(String from) {
    return 'Depuis le $from';
  }

  @override
  String readingLogSpanEnded(String to) {
    return 'Terminé le $to';
  }

  @override
  String get readingLogSpanUnknown => 'Aucune date enregistrée';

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
    return '$shown sur $total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours sans lecture',
      one: '1 jour sans lecture',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => 'Aucune session enregistrée pour l\'instant';

  @override
  String get readingLogEmptyHint =>
      'Les sessions apparaissent ici quand vous lisez ou écoutez, depuis n\'importe quelle app ou appareil qui se synchronise avec BookOrbit.';

  @override
  String get readingLogNoMatches => 'Aucune session sur cette période';

  @override
  String get readingLogAllTime => 'Depuis toujours';

  @override
  String get readingLogLast30 => '30 derniers jours';

  @override
  String get readingLogLast90 => '90 derniers jours';

  @override
  String get readingLogThisYear => 'Cette année';

  @override
  String get readingLogAllFormats => 'Tous les formats';

  @override
  String get readingLogSortBy => 'Trier par';

  @override
  String get readingLogSortDay => 'Jour';

  @override
  String get readingLogSortLength => 'Durée';

  @override
  String get readingLogSortChange => 'Changement';

  @override
  String get readingLogSortReached => 'Atteint';

  @override
  String get readingLogNewestFirst => 'Plus récentes d\'abord';

  @override
  String get readingLogOldestFirst => 'Plus anciennes d\'abord';

  @override
  String get readingLogMostFirst => 'Plus élevées d\'abord';

  @override
  String get readingLogLeastFirst => 'Moins élevées d\'abord';

  @override
  String get readingLogDeleteTitle => 'Supprimer cette session ?';

  @override
  String get readingLogDeleteBody =>
      'Elle est retirée du journal de lecture du livre et de vos stats sur BookOrbit.';

  @override
  String get readingLogDeleteFailed => 'Impossible de supprimer la session';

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
  String get readingLogLoadFailed =>
      'Impossible de charger le journal de lecture';

  @override
  String get navHoldServerScan => 'Scan du serveur';

  @override
  String get navHoldScanAll => 'Scanner toutes les bibliothèques';

  @override
  String navHoldScanLibrary(String name) {
    return 'Scanner $name';
  }

  @override
  String get navHoldScanStarted => 'Scan lancé';

  @override
  String get navHoldScanFailed => 'Impossible de lancer le scan';

  @override
  String get navHoldAdminLogs => 'Logs du serveur';

  @override
  String navHoldAdminPage(String page) {
    return 'Admin : $page';
  }

  @override
  String get navHoldNothingPlaying => 'Rien à lire pour l\'instant';

  @override
  String get navHoldReadBook => 'Lire le livre en cours';

  @override
  String get navHoldBookDetails => 'Détails du livre en cours';

  @override
  String get syncSourceTitle =>
      'Quelle copie la synchronisation doit-elle conserver ?';

  @override
  String get syncSourceBody =>
      'Cette sauvegarde a activé la synchronisation des paramètres. Utiliser la dernière synchronisation du serveur, ou faire de cette sauvegarde la source de vérité ? Choisir la sauvegarde remplace la copie sur le serveur pour tous vos périphériques synchronisés.';

  @override
  String get syncSourceUseServer => 'Dernière synchronisation du serveur';

  @override
  String get syncSourceUseBackup => 'Cette sauvegarde';

  @override
  String get syncSettingsWhatTravels =>
      'Vos préférences, vitesse de lecture par livre, page d\'accueil, ordre de lecture, notes et signets d\'ebook sont inclus. Les identifiants, les dossiers de téléchargement, les options de téléchargement automatique, la vue du lecteur et tout ce qui n\'a pas encore été envoyé à votre serveur restent sur cet appareil.';

  @override
  String get syncSettingsDownloadWarnTitle =>
      'Remplacer les paramètres de cet appareil ?';

  @override
  String get syncSettingsDownloadWarnBody =>
      'La copie synchronisée écrasera les paramètres de cet appareil.';

  @override
  String get syncSettingsDownloadWarnConfirm => 'Remplacer';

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
  String get readerCopied => 'Copié dans le presse-papiers';

  @override
  String get dictionaryNotFound => 'Aucune définition trouvée pour ce mot.';

  @override
  String get dictionaryError =>
      'Impossible de joindre le dictionnaire. Vérifiez votre connexion.';

  @override
  String get dictionaryRetry => 'Réessayer';

  @override
  String get dictionarySearchWeb => 'Rechercher sur le web';

  @override
  String get readerTooltipCopy => 'Copier';

  @override
  String get readerTooltipSearch => 'Rechercher';

  @override
  String get readerTooltipDefine => 'Définir';

  @override
  String get readerTooltipTranslate => 'Traduire';

  @override
  String get readerSearchHint => 'Rechercher dans ce livre…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count résultats pour \"$query\"',
      one: '$count résultat pour \"$query\"',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty =>
      'Entrez un mot ou une phrase puis recherchez.';

  @override
  String readerSearchNoResults(String query) {
    return 'Aucun résultat pour \"$query\".';
  }

  @override
  String get transcriptionTitle => 'Transcription';

  @override
  String get transcriptionAdvancedSubtitle =>
      'Pour transcrire des signets et retrouver votre position entre livre audio et eBook';

  @override
  String get transcriptionEnable => 'Activer la transcription';

  @override
  String get transcriptionEnableSubtitle =>
      'Ajoute Transcrire aux signets, Trouver la position dans l\'eBook au lecteur audio, et Trouver dans le livre audio au lecteur d\'eBook';

  @override
  String get transcriptionDisclaimer =>
      'Fonctionne entièrement sur votre appareil, rien n\'est envoyé nulle part. Cela utilise de la batterie supplémentaire et de la puissance de calcul pendant que cela fonctionne, et seuls les livres téléchargés peuvent être transcrits.';

  @override
  String get transcriptionNeedModelHint =>
      'Téléchargez un modèle ci-dessous pour commencer à transcrire.';

  @override
  String get transcriptionModelSection => 'Modèles';

  @override
  String get transcriptionModelTiny => 'Minuscule';

  @override
  String get transcriptionModelTinyDesc =>
      'Le plus rapide, moins précis. Environ 31 Mo.';

  @override
  String get transcriptionModelBase => 'Base';

  @override
  String get transcriptionModelBaseDesc => 'Un bon compromis. Environ 57 Mo.';

  @override
  String get transcriptionModelSmall => 'Petit';

  @override
  String get transcriptionModelSmallDesc =>
      'Plus lent mais le plus précis - idéal sur un téléphone haut de gamme. Environ 182 Mo.';

  @override
  String get transcriptionAutoHint =>
      'Avec plus d\'un téléchargement, chaque tâche choisit entre eux. Les livres avec un ebook sont les plus rapides, car les mots exacts viennent de toute façon de l\'ebook. Les signets sur les livres sans ebook ont le plus précis possible.';

  @override
  String get transcriptionDownload => 'Télécharger';

  @override
  String get transcriptionDownloadFailed =>
      'Échec du téléchargement. Vérifiez votre connexion et réessayez.';

  @override
  String get transcribe => 'Transcrire';

  @override
  String get transcribing => 'Transcription en cours...';

  @override
  String get transcriptionResultTitle => 'Transcription';

  @override
  String get transcriptionSaveToNote => 'Enregistrer dans la note';

  @override
  String get transcriptionSavedToNote => 'Enregistré dans la note du signet';

  @override
  String get transcriptionDisabledHint =>
      'Activez la transcription des signets dans les Paramètres, sous Avancé.';

  @override
  String get transcriptionNoModelDownloaded =>
      'Téléchargez d\'abord un modèle de transcription dans les Paramètres.';

  @override
  String get transcriptionNotDownloadedBook =>
      'Téléchargez ce livre ou connectez-vous à votre serveur pour le transcrire.';

  @override
  String get transcriptionNoMetadataMsg =>
      'Impossible de localiser cet endroit dans le téléchargement. Essayez de télécharger à nouveau le livre.';

  @override
  String get transcriptionBusyMsg =>
      'Une transcription est déjà en cours. Patientez un instant.';

  @override
  String get transcriptionEmptyMsg => 'Aucune parole trouvée à cet endroit.';

  @override
  String get transcriptionFailedMsg =>
      'Impossible de transcrire cet endroit. Veuillez réessayer.';

  @override
  String get transcriptionPlaySnippet => 'Écouter';

  @override
  String get transcriptionPauseSnippet => 'Pause';

  @override
  String get transcriptionIntroBody =>
      'Cela permet d\'écouter la quantité d\'audio choisie, en commençant juste avant le signet, et en la transformant en texte sur votre appareil. Les clips plus longs prennent plus de temps, et la transcription n\'est pas précise à 100%. Le texte est sauvegardé dans la note du favori une fois terminé, prêt à être corrigé ou partagé.';

  @override
  String get transcriptionUseEbookText =>
      'Utiliser le texte exact de l\'eBook quand il peut être mis en correspondance';

  @override
  String get lyricsMode => 'Transcription en direct';

  @override
  String get lyricsListeningAhead => 'Écoute en avance...';

  @override
  String get lyricsFindingWords => 'Ouverture du livre...';

  @override
  String get lyricsAudioUnreadable =>
      'Transcription en direct arrêtée. Impossible de charger l\'audio de ce livre.';

  @override
  String get lyricsNoWords => 'Impossible de charger les mots de ce livre';

  @override
  String get cardShowCover => 'Couverture';

  @override
  String get lyricsDisplaySection => 'Transcription en direct';

  @override
  String get lyricsFontSize => 'Taille des lignes';

  @override
  String get readAlongSettingsSubtitle =>
      'Ce qu\'il faut, et l\'apparence des mots';

  @override
  String get readAlongNeedsOne =>
      'La lecture synchronisée nécessite l\'un de ces éléments';

  @override
  String get readAlongNeedsThis => 'La lecture synchronisée nécessite ceci';

  @override
  String get readAlongNeedsEpub => 'Un EPUB avec narration';

  @override
  String get readAlongNeedsEpubHint =>
      'La narration et sa synchronisation sont déjà dans le livre, il n\'y a donc rien à configurer.';

  @override
  String get readAlongNeedsWhisper => 'Transcription';

  @override
  String get readAlongNeedsWhisperHint =>
      'Pour les autres livres audio, Whisper écoute en même temps et écrit les mots sur cet appareil.';

  @override
  String get readAlongWhisperReady => 'Prêt';

  @override
  String get readAlongWhisperSetUp => 'Configurer';

  @override
  String get readAlongOpens => 'La lecture synchronisée s\'ouvre';

  @override
  String get readAlongOpensHint =>
      'La carte affiche les mots à la place de la couverture pendant l\'écoute. Le lecteur ouvre l\'eBook entier.';

  @override
  String get readAlongOpensCard => 'Sur la carte';

  @override
  String get readAlongOpensReader => 'Dans le lecteur';

  @override
  String get lyricsBatteryInfo =>
      'La transcription en direct et la lecture synchronisée consomment plus de batterie et de ressources pendant leur fonctionnement. Sur les téléphones à processeur plus lent, les lignes peuvent mettre plus de temps à apparaître.';

  @override
  String get lyricsClearCache => 'Vider le cache des transcriptions';

  @override
  String lyricsClearCacheHint(String size) {
    return '$size de lignes de transcription enregistrées. Les livres et épisodes vidés sont transcrits à nouveau pendant que vous écoutez.';
  }

  @override
  String get lyricsClearCacheConfirm =>
      'Supprimer les transcriptions enregistrées pour chaque livre et épisode ? Elles se reconstruisent automatiquement pendant que vous écoutez.';

  @override
  String get lyricsCacheCleared => 'Cache des transcriptions vidé';

  @override
  String get lyricsIntroBody =>
      'Cela écoute un peu en avance sur la narration et affiche chaque ligne au moment où elle est dite, transcrite sur votre téléphone - rien ne quitte l\'appareil. Après l\'avoir activé, attendez quelques secondes avant d\'appuyer sur lecture, le temps qu\'il prenne de l\'avance. La transcription apparaît une fois cette avance prête, et démarrer en pause donne le résultat le plus fluide. Cela consomme plus de batterie et de ressources pendant son fonctionnement.';

  @override
  String lyricsBuildingLead(String percent) {
    return 'Prise d\'avance sur la narration... $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return 'Impossible de transcrire aussi vite que vous écoutez à $speed';
  }

  @override
  String get lyricsTurnOn => 'Activer';

  @override
  String get readAlong => 'Lecture synchronisée';

  @override
  String get readAlongNeedsPlaying =>
      'Lancez d\'abord le livre audio de ce livre';

  @override
  String get narrationListen => 'Écouter';

  @override
  String get narrationPlayFromHere => 'Lire à partir d\'ici';

  @override
  String get narrationPreparing => 'Préparation de la narration';

  @override
  String get narrationNone => 'Cet eBook n\'a pas de narration à lire';

  @override
  String get narrationDownloadTitle => 'Télécharger pour écouter';

  @override
  String get narrationDownloadBody =>
      'Ce livre est un EPUB3 qui se lit à voix haute. Audiobookshelf ne peut pas diffuser sa narration, l\'audio doit donc être téléchargé avant la lecture.';

  @override
  String get narrationDownloadStarted =>
      'Téléchargement de la narration. Touchez Absorb quand c\'est terminé.';

  @override
  String get narrationTextBody =>
      'L\'EPUB de ce livre contient ses propres mots pour chaque instant de l\'audio, le texte est donc copié directement depuis le livre. Choisissez la quantité à ajouter à la note du signet.';

  @override
  String get narrationTextLoading => 'Récupération des mots du livre';

  @override
  String get downloadToAbsorb => 'Télécharger vers Absorb';

  @override
  String get narrationUpNextTitle => 'Télécharger le suivant';

  @override
  String narrationUpNextBody(String title) {
    return '$title est le suivant dans votre file d\'attente. C\'est un EPUB3 qui se lit à voix haute, il doit donc être téléchargé avant de pouvoir être lu.';
  }

  @override
  String narrationQueueStopped(String title) {
    return 'Arrêt avant $title. Téléchargez-le pour continuer.';
  }

  @override
  String get transcriptionNeedsDownload =>
      'Il faut l\'audio sur votre téléphone. Le télécharger maintenant ?';

  @override
  String get transcriptionDownloadStarted =>
      'Téléchargement en cours. Réactivez cette option quand il sera terminé';

  @override
  String get readAlongFollow => 'La lecture synchronisée suit';

  @override
  String get syncReadingListening =>
      'Garder la lecture et l\'écoute synchronisées';

  @override
  String get syncReadingListeningHint =>
      'Pour les livres avec un livre audio et un eBook. Quand vous arrêtez d\'écouter, l\'eBook se place là où vous vous êtes arrêté. Quand vous quittez le lecteur, le livre audio se place à votre page. Avance seulement.';

  @override
  String get syncEbookMoved => 'eBook placé là où vous avez arrêté d\'écouter';

  @override
  String get syncAudioMoved =>
      'Livre audio placé là où vous avez arrêté de lire';

  @override
  String get syncAudioOffer =>
      'Touchez pour aller là où vous avez arrêté de lire';

  @override
  String get syncFindingAudio => 'Recherche de votre page dans le livre audio';

  @override
  String get syncFindingEbook => 'Recherche de votre endroit dans l\'eBook';

  @override
  String get syncFailed => 'Impossible de synchroniser votre position';

  @override
  String get syncAlreadyTogether => 'Déjà synchronisé';

  @override
  String get syncPosition => 'Synchroniser la position';

  @override
  String get readAlongFollowHint =>
      'Le moment de chaque mot est calculé entre les horodatages de la transcription, il peut donc légèrement dériver à l\'intérieur d\'une phrase.';

  @override
  String get readAlongFollowWord => 'Mot';

  @override
  String get readAlongFollowSentence => 'Phrase';

  @override
  String get readAlongStyle => 'Style de surlignage';

  @override
  String get readAlongStyleHint =>
      'Classique colore les mots au fur et à mesure de leur lecture. Encre disparaissante les écrit sur la page au fur et à mesure et les efface derrière';

  @override
  String get readAlongStyleClassic => 'Classique';

  @override
  String get readAlongStyleInk => 'Encre disparaissante';

  @override
  String get readAlongAsReading =>
      'Compter la lecture synchronisée comme temps de lecture';

  @override
  String get readAlongAsReadingHint =>
      'Quand c\'est désactivé, elle compte comme temps d\'écoute dans vos statistiques.';

  @override
  String get readAlongColor => 'Couleur de la lecture synchronisée';

  @override
  String get readAlongLost => 'Narration introuvable sur la page';

  @override
  String get readAlongBackToNarration => 'Retour à la narration';

  @override
  String get findInEbook => 'Trouver dans l\'eBook';

  @override
  String get findInEbookSearching =>
      'Recherche de cet endroit dans l\'eBook...';

  @override
  String get findInEbookNotFound =>
      'Impossible de trouver cet endroit dans l\'eBook.';

  @override
  String get findInEbookNeedsEpub =>
      'Trouver dans l\'eBook demande un eBook EPUB.';

  @override
  String get findInEbookNoEbook => 'Ce livre n\'a pas d\'eBook.';

  @override
  String get findInAudiobook => 'Trouver dans le livre audio';

  @override
  String get findInAudiobookSearching =>
      'Recherche de cet endroit dans le livre audio...';

  @override
  String get findInAudiobookStillSearching =>
      'Recherche toujours en cours de cet endroit dans l\'audio...';

  @override
  String get findInAudiobookSearchingLong =>
      'Chapitre long, recherche toujours en cours. Cela peut prendre une minute ou deux...';

  @override
  String get findInAudiobookNotFound =>
      'Impossible de trouver cet endroit dans le livre audio.';

  @override
  String get transcriptionWhisperInfo =>
      'La transcription est alimentée par Whisper, un modèle ouvert de reconnaissance vocale qui écoute la narration et écrit les mots - le tout sur cet appareil.';

  @override
  String get transcriptionWhisperLearnMore => 'En savoir plus sur Whisper';

  @override
  String get findInAudiobookIntroBody =>
      'Cela permet d\'écouter le livre audio près de l\'endroit où vous lisez et de le faire correspondre à ce passage, le tout sur votre appareil. Cela peut prendre jusqu\'à une minute. Si l\'emplacement ne peut pas être associé en toute confiance, rien ne bouge.';

  @override
  String get findInAudiobookAfterLabel => 'Quand l\'endroit est trouvé';

  @override
  String get findInAudiobookStay => 'Continuer à lire';

  @override
  String get findInAudiobookGoPlayer => 'Ouvrir le lecteur';

  @override
  String get findInAudiobookPlaying =>
      'Lecture de ce passage dans le livre audio';

  @override
  String get catchUpAudioAhead =>
      'Le livre audio est plus avancé. Touchez pour y aller.';

  @override
  String get catchUpPageAhead =>
      'Cette page est en avance sur le livre audio. Touchez pour déplacer le livre audio ici.';

  @override
  String get readerShortcutButton => 'Bouton de raccourci';

  @override
  String get keepScreenOn => 'Garder l\'écran allumé';

  @override
  String get keepScreenOnActive => 'L\'écran reste allumé';

  @override
  String get keepScreenOnUntilClosed =>
      'L\'écran reste allumé jusqu\'à ce que vous fermiez l\'app';

  @override
  String get keepScreenOnOff => 'L\'écran peut de nouveau s\'éteindre';

  @override
  String get keepScreenOnOffUntilRestart =>
      'Désactivé jusqu\'au redémarrage de l\'app. L\'interrupteur des Paramètres reste activé';

  @override
  String get keepScreenOnPlayer => 'Garder l\'écran allumé dans le lecteur';

  @override
  String get keepScreenOnPlayerSubtitle =>
      'L\'écran reste allumé tant que le lecteur est ouvert';

  @override
  String get keepScreenOnCarMode => 'Garder l\'écran allumé en mode voiture';

  @override
  String get keepScreenOnCarModeSubtitle =>
      'L\'écran reste allumé tant que le mode voiture est ouvert';

  @override
  String get loginServerType => 'Type de serveur';

  @override
  String get authBookOrbitDefaultPassword =>
      'Ce compte a encore son mot de passe par défaut. Changez-le dans BookOrbit, puis reconnectez-vous.';

  @override
  String get authBookOrbitPasswordOff =>
      'La connexion par mot de passe est désactivée sur ce serveur. Connectez-vous avec un lien magique ou une authentification unique.';

  @override
  String get authBookOrbitMagicLinkBrowserOnly =>
      'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';

  @override
  String get authServerIsBookOrbit =>
      'C\'est un serveur BookOrbit. Choisissez BookOrbit au-dessus de l\'adresse du serveur.';

  @override
  String get authServerIsAudiobookshelf =>
      'C\'est un serveur Audiobookshelf. Choisissez Audiobookshelf au-dessus de l\'adresse du serveur.';

  @override
  String get castNotAvailableBookOrbit =>
      'La diffusion n\'est pas disponible avec les serveurs BookOrbit';

  @override
  String get loginMagicLink => 'Lien magique';

  @override
  String get loginMagicLinkDescription =>
      'Connectez-vous avec un lien magique BookOrbit, ou collez un lien de mot de passe pour définir votre mot de passe.';

  @override
  String get collectionPublicTitle => 'Public';

  @override
  String get collectionPublicSubtitle =>
      'Tout le monde sur ce serveur peut voir cette collection';

  @override
  String loginSignInWithProvider(String provider) {
    return 'Se connecter avec $provider';
  }

  @override
  String get loginSignInWithSso => 'Se connecter avec le SSO';

  @override
  String get loginChooseSsoProvider => 'Choisissez comment vous connecter';

  @override
  String get loginRedirectUriBookOrbit =>
      'URI de redirection : bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => 'Statut de lecture';

  @override
  String get readStatusHint =>
      'Écouter ou lire le livre peut le modifier à nouveau.';

  @override
  String get readStatusUnread => 'Non lu';

  @override
  String get readStatusWantToRead => 'À lire';

  @override
  String get readStatusReading => 'En cours';

  @override
  String get readStatusOnHold => 'En pause';

  @override
  String get readStatusRereading => 'Relecture';

  @override
  String get readStatusRead => 'Lu';

  @override
  String get readStatusSkimmed => 'Survolé';

  @override
  String get readStatusAbandoned => 'Abandonné';

  @override
  String get personalNoteTitle => 'Votre note';

  @override
  String get personalNoteAdd => 'Ajouter une note privée';

  @override
  String get personalNoteHint => 'Vous seul pouvez voir cette note.';

  @override
  String get moreLikeThis => 'Dans le même genre';

  @override
  String get coverSlotAudiobook => 'Couverture du livre audio';

  @override
  String get coverSlotBook => 'Couverture du livre';

  @override
  String get cardButtonShape => 'Forme des boutons';

  @override
  String get cardButtonShapeSubtitle =>
      'Larges pastilles en grille, ou boutons ronds avec leur nom en dessous';

  @override
  String get cardButtonShapePills => 'Pastilles';

  @override
  String get cardButtonShapeRound => 'Ronds';

  @override
  String get cardButtonShapeBar => 'Barre';

  @override
  String get cardButtonFill => 'Fond des boutons';

  @override
  String get cardButtonFillSubtitle =>
      'Comment les boutons de la carte du lecteur sont remplis';

  @override
  String get cardButtonFillClear => 'Transparent';

  @override
  String get cardButtonFillSubtle => 'Discret';

  @override
  String get cardButtonFillSolid => 'Uni';

  @override
  String get signedOutTapToSignIn =>
      'Déconnecté. Touchez pour vous reconnecter.';

  @override
  String get authSignedOutKeepListening =>
      'Vous avez été déconnecté. Les téléchargements se lisent toujours. Touchez le nuage rouge pour vous reconnecter.';

  @override
  String signedOutSyncNote(String username, String server) {
    return 'Ce que vous écoutez pendant que vous êtes déconnecté est gardé sur ce téléphone et se synchronise quand vous vous reconnectez en tant que $username sur $server. N\'importe quelle méthode de connexion à ce compte convient.';
  }

  @override
  String get comicReadingDirection => 'Sens de lecture';

  @override
  String comicPageNumber(int page) {
    return 'Page $page';
  }

  @override
  String get comicBookmarkRemoveFailed =>
      'Impossible de supprimer le signet du serveur. Réessayez lorsque vous êtes connecté.';

  @override
  String get comicLeftToRight => 'De gauche à droite';

  @override
  String get comicRightToLeft => 'De droite à gauche (manga)';

  @override
  String get readerDirection => 'Sens';

  @override
  String get comicNeedsConnection =>
      'Cette BD s\'ouvre page par page depuis votre serveur, elle demande donc une connexion.';

  @override
  String get comicNoPages => 'Aucune page trouvée dans cette BD.';

  @override
  String get boAdminTitle => 'Admin du serveur';

  @override
  String get boAdminSubtitle =>
      'Utilisateurs et bibliothèques de ce serveur BookOrbit';

  @override
  String get boAdminUsers => 'Utilisateurs';

  @override
  String get boAdminLibraries => 'Bibliothèques';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count personnes',
      one: '1 personne',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bibliothèques',
      one: '1 bibliothèque',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => 'Enregistré';

  @override
  String get boAdminFailed => 'Ça n\'a pas marché. Réessayez.';

  @override
  String get boAdminOffline => 'Impossible de joindre le serveur.';

  @override
  String get boUsersSearch => 'Rechercher des utilisateurs';

  @override
  String get boUsersNone => 'Aucun utilisateur ici';

  @override
  String get boUsersFilterAll => 'Tous';

  @override
  String get boUsersFilterAdmins => 'Admins';

  @override
  String get boUsersFilterActive => 'Actifs';

  @override
  String get boUsersFilterInactive => 'Inactifs';

  @override
  String get boUsersFilterAttention => 'À examiner';

  @override
  String get boUserBadgeAdmin => 'Admin';

  @override
  String get boUserBadgeInactive => 'Inactif';

  @override
  String get boUserBadgeLocked => 'Verrouillé';

  @override
  String get boUserBadgeNoPassword => 'Pas encore de mot de passe';

  @override
  String boUserLastActive(String date) {
    return 'Dernière activité le $date';
  }

  @override
  String get boUserNeverSignedIn => 'Jamais connecté';

  @override
  String get boUserNew => 'Nouvel utilisateur';

  @override
  String get boUserCreate => 'Créer';

  @override
  String get boUserUsername => 'Nom d\'utilisateur';

  @override
  String get boUserUsernameHint =>
      'Au moins 3 caractères. Il ne pourra pas être modifié ensuite.';

  @override
  String get boUserName => 'Nom';

  @override
  String get boUserEmail => 'Email';

  @override
  String get boUserEmailInvalid => 'Saisissez une adresse email valide';

  @override
  String get boUserActive => 'Actif';

  @override
  String get boUserActiveSubtitle =>
      'Les utilisateurs inactifs ne peuvent pas se connecter';

  @override
  String get boUserAdmin => 'Administrateur';

  @override
  String get boUserAdminSubtitle => 'Accès complet à tout sur le serveur';

  @override
  String get boUserAdminHasAll =>
      'Les administrateurs ont toutes les permissions et voient toutes les bibliothèques.';

  @override
  String get boUserPermissions => 'Permissions';

  @override
  String get boUserPresetNone => 'Aucune';

  @override
  String get boUserPresetStandard => 'Standard';

  @override
  String get boUserPresetEverything => 'Tout';

  @override
  String get boUserLibraries => 'Bibliothèques';

  @override
  String get boUserLibrariesHint =>
      'Les bibliothèques que cette personne peut voir.';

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
  String get boUserPasswordLink => 'Envoyer un lien de mot de passe';

  @override
  String get boUserPasswordLinkSubtitle =>
      'Un lien pour définir un nouveau mot de passe';

  @override
  String get boUserExternal =>
      'Se connecte par authentification unique, le mot de passe y est donc géré.';

  @override
  String get boUserUnlock => 'Déverrouiller le compte';

  @override
  String get boUserUnlocked => 'Compte déverrouillé';

  @override
  String get boUserDelete => 'Supprimer l\'utilisateur';

  @override
  String boUserDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get boUserDeleteBody =>
      'Son compte et tout ce qu\'il a sur ce serveur sont supprimés. Cette action est irréversible.';

  @override
  String get boUserDeleted => 'Utilisateur supprimé';

  @override
  String get boUserLinkTitle => 'Lien de mot de passe';

  @override
  String boUserLinkBody(String name) {
    return 'Partagez ce lien avec $name. Il lui permet de définir un mot de passe et fonctionne pendant 15 minutes.';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return 'Partagez ce lien avec $name. Il lui permet de définir un mot de passe et fonctionne jusqu\'à $time.';
  }

  @override
  String get boPasswordRules =>
      'Au moins 8 caractères, avec une majuscule, une minuscule et un chiffre.';

  @override
  String get boSetPasswordTitle => 'Définissez votre mot de passe';

  @override
  String get boSetPasswordSubmit => 'Définir le mot de passe et se connecter';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return 'Choisissez un mot de passe pour $username sur $server.';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return 'Choisissez un mot de passe pour votre compte sur $server.';
  }

  @override
  String get boSetPasswordStartingBody =>
      'Ce compte a encore le mot de passe avec lequel il a été créé. Choisissez-en un nouveau pour terminer la connexion.';

  @override
  String get boSetPasswordTrust =>
      'Ne continuez que si vous faites confiance à l\'expéditeur de ce lien.';

  @override
  String get boPasswordLinkExpired =>
      'Ce lien a expiré ou a déjà été utilisé. Demandez-en un nouveau à l\'admin de votre serveur.';

  @override
  String boPasswordSetSignInFailed(String error) {
    return 'Votre mot de passe est défini, mais la connexion a échoué : $error';
  }

  @override
  String get boChangePasswordSubtitle =>
      'Mettre à jour votre mot de passe BookOrbit';

  @override
  String get boPasswordChangeEffect =>
      'Changer votre mot de passe déconnecte vos autres sessions BookOrbit. Cet appareil reste connecté.';

  @override
  String get boPasswordChanged =>
      'Mot de passe modifié. Les autres appareils connectés ont été déconnectés.';

  @override
  String boPasswordShareDescription(String username) {
    return 'Envoyez ce lien ou demandez à $username de scanner le code QR pour choisir un mot de passe et se connecter à Absorb. Il fonctionne pendant 15 minutes.';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return 'Envoyez ce lien ou demandez à $username de scanner le code QR pour choisir un mot de passe et se connecter à Absorb. Il fonctionne jusqu\'à $time.';
  }

  @override
  String boPasswordShareWarning(String username) {
    return 'Toute personne qui a ce lien peut choisir le mot de passe de $username jusqu\'à ce qu\'il soit utilisé ou expire.';
  }

  @override
  String get setupLinkCopyWebLink => 'Copier le lien web';

  @override
  String get boUserLinkCopy => 'Copier le lien';

  @override
  String get boUserLinkCopied => 'Lien copié';

  @override
  String get boUserLinkShare => 'Partager';

  @override
  String get boUserNoLink =>
      'L\'utilisateur a été ajouté, mais le serveur n\'a envoyé aucun lien de mot de passe. Envoyez-en un depuis sa page.';

  @override
  String get boPermGroupLibrary => 'Bibliothèque et livres';

  @override
  String get boPermGroupRequests => 'Demandes de livres';

  @override
  String get boPermGroupDevices => 'Appareils';

  @override
  String get boPermGroupIntegrations => 'Intégrations de lecture';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => 'Email et notifications';

  @override
  String get boPermGroupAdmin => 'Administration';

  @override
  String get boPermLibraryDownload => 'Télécharger des livres';

  @override
  String get boPermLibraryUpload => 'Envoyer des livres';

  @override
  String get boPermLibraryEditMetadata => 'Modifier les métadonnées';

  @override
  String get boPermLibraryDeleteBooks => 'Supprimer des livres';

  @override
  String get boPermBookRequestAccess => 'Demander des livres';

  @override
  String get boPermBookRequestAutoApprove =>
      'Demandes approuvées automatiquement';

  @override
  String get boPermBookRequestSelfFulfill =>
      'Télécharger directement les livres demandés';

  @override
  String get boPermManageBookRequests => 'Gérer les demandes de livres';

  @override
  String get boPermKoboSync => 'Synchronisation Kobo';

  @override
  String get boPermKoreaderSync => 'Synchronisation KOReader';

  @override
  String get boPermOpdsAccess => 'Accès OPDS';

  @override
  String get boPermHardcoverSync => 'Synchronisation Hardcover';

  @override
  String get boPermReadwiseSync => 'Synchronisation Readwise';

  @override
  String get boPermStorygraphSync => 'Synchronisation StoryGraph';

  @override
  String get boPermBookDockAccess => 'Utiliser Book Dock';

  @override
  String get boPermManageBookDock => 'Gérer Book Dock';

  @override
  String get boPermEmailSend => 'Envoyer des livres par email';

  @override
  String get boPermNotificationAccess => 'Notifications';

  @override
  String get boPermManageEmail => 'Gérer les emails';

  @override
  String get boPermManageLibraries => 'Gérer les bibliothèques';

  @override
  String get boPermManageMetadataConfig => 'Paramètres des métadonnées';

  @override
  String get boPermManageIcons => 'Gérer les icônes';

  @override
  String get boPermManageUsers => 'Gérer les utilisateurs';

  @override
  String get boPermViewUserActivity => 'Voir l\'activité des utilisateurs';

  @override
  String get boPermViewAuditLog => 'Voir le journal d\'audit';

  @override
  String get boPermManageAppSettings => 'Paramètres de l\'app';

  @override
  String get boLibsNone => 'Aucune bibliothèque pour l\'instant';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => 'Scanner maintenant';

  @override
  String get boLibScanStarted => 'Scan lancé';

  @override
  String get boLibScanning => 'Scan en cours';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return 'Scanné le $date : $added ajoutés, $updated mis à jour, $missing manquants';
  }

  @override
  String get boLibScanFailed => 'Le dernier scan a échoué';

  @override
  String get boLibNeverScanned => 'Pas encore scanné';

  @override
  String get boLibNew => 'Nouvelle bibliothèque';

  @override
  String get boLibName => 'Nom';

  @override
  String get boLibNeedName => 'Donnez un nom à la bibliothèque';

  @override
  String get boLibIcon => 'Icône';

  @override
  String get boLibFolders => 'Dossiers';

  @override
  String get boLibFoldersHint =>
      'Dossiers du serveur où se trouvent les livres de cette bibliothèque.';

  @override
  String get boLibNeedFolder => 'Ajoutez au moins un dossier';

  @override
  String get boLibAddFolder => 'Ajouter un dossier';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fichiers',
      one: '1 fichier',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return 'Déjà dans $library';
  }

  @override
  String get boLibFolderUnreadable => 'Le serveur ne peut pas lire ce dossier';

  @override
  String get boLibFolderRescan =>
      'Changer les dossiers rescanne la bibliothèque.';

  @override
  String get boLibOrganization => 'Les livres sont rangés comme';

  @override
  String get boLibPerFolder => 'Un livre par dossier';

  @override
  String get boLibPerFile => 'Un livre par fichier';

  @override
  String get boLibOrganizationFixed =>
      'Cela ne peut pas être modifié après la création de la bibliothèque.';

  @override
  String get boLibWatch => 'Surveiller les changements';

  @override
  String get boLibWatchSubtitle =>
      'Prendre en compte les fichiers nouveaux et modifiés dès qu\'ils apparaissent';

  @override
  String get boLibSchedule => 'Scan programmé';

  @override
  String get boLibScheduleOff => 'Désactivé';

  @override
  String get boLibScheduleDaily => 'Quotidien';

  @override
  String get boLibScheduleWeekly => 'Hebdomadaire';

  @override
  String boLibScheduleCustom(String cron) {
    return 'Personnalisé ($cron)';
  }

  @override
  String get boLibScheduleHint => 'S\'exécute à 3 h, heure du serveur.';

  @override
  String get boLibCovers => 'Forme des couvertures';

  @override
  String get boLibCoverBook => 'Livre (2:3)';

  @override
  String get boLibCoverSquare => 'Carré (1:1)';

  @override
  String get boLibAccess => 'Qui peut la voir';

  @override
  String get boLibAccessHint =>
      'Les administrateurs voient toutes les bibliothèques. Les autres ont besoin d\'un accès ici.';

  @override
  String get boLibAccessNone => 'Seulement les administrateurs pour l\'instant';

  @override
  String get boLibAccessAdd => 'Ajouter une personne';

  @override
  String get boLibAccessEveryoneHas => 'Tout le monde a déjà accès';

  @override
  String get boLibLevelViewer => 'Lecteur';

  @override
  String get boLibLevelEditor => 'Éditeur';

  @override
  String get boLibLevelOwner => 'Propriétaire';

  @override
  String get boLibAccessRemove => 'Retirer l\'accès';

  @override
  String get boLibDelete => 'Supprimer la bibliothèque';

  @override
  String boLibDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get boLibDeleteBody =>
      'La bibliothèque est retirée de BookOrbit, avec la progression et les temps forts de ses livres. Les fichiers sur le serveur restent où ils sont.';

  @override
  String get boLibDeleted => 'Bibliothèque supprimée';

  @override
  String get boFolderPickTitle => 'Choisir un dossier';

  @override
  String get boFolderUseThis => 'Utiliser ce dossier';

  @override
  String get boFolderEmpty => 'Aucun dossier à l\'intérieur';

  @override
  String get statsTotalTime => 'TEMPS TOTAL';

  @override
  String get statsTotalReadingTime => 'TEMPS TOTAL DE LECTURE';

  @override
  String statsDaysOfTime(String days) {
    return 'Cela fait $days jours';
  }

  @override
  String statsHoursOfTime(String hours) {
    return 'Cela fait $hours heures';
  }

  @override
  String get statsMediaAll => 'Tout';

  @override
  String get statsMediaListening => 'Écoute';

  @override
  String get statsMediaReading => 'Lecture';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbit compte vos jours en $server, mais ce téléphone est réglé sur $phone. Le temps passé tard dans la journée peut tomber sur le mauvais jour.';
  }

  @override
  String statsZoneUse(String zone) {
    return 'Utiliser $zone';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'BookOrbit utilise maintenant $zone. Les jours plus anciens peuvent mettre quelques minutes à se mettre à jour.';
  }

  @override
  String get statsZoneFailed =>
      'Impossible de changer le fuseau horaire sur BookOrbit';

  @override
  String get statsTimeOfDay => 'Moment de la journée';

  @override
  String statsBusiestAround(String time) {
    return 'Pic d\'activité vers $time';
  }

  @override
  String get statsFinishedByMonth => 'Livres terminés par mois';

  @override
  String statsFinishedLast12(int count) {
    return '$count sur les 12 derniers mois';
  }

  @override
  String get statsWhereTitle => 'Où vous écoutez et lisez';

  @override
  String get statsLast12Months => '12 derniers mois';

  @override
  String get statsHabits => 'Habitudes';

  @override
  String get statsTypicalSession => 'Session typique';

  @override
  String get statsProgressPerSession => 'Progression par session';

  @override
  String get statsTimeToFinish => 'Temps pour terminer';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count jours',
      one: '1 jour',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => 'Livres commencés';

  @override
  String get statsBooksInProgress => 'En cours';

  @override
  String get statsAverageProgress => 'Progression moyenne';

  @override
  String get statsTopBooks => 'Livres les plus lus';

  @override
  String get statsYearRead => 'Lu';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count non lues',
      one: '1 non lue',
      zero: 'Rien de nouveau',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => 'Tout marquer comme lu';

  @override
  String get boNotificationsClearAll => 'Tout effacer';

  @override
  String get boNotificationsClearTitle => 'Effacer toutes les notifications ?';

  @override
  String get boNotificationsClearBody =>
      'Cela retire toutes les notifications de votre compte BookOrbit.';

  @override
  String get boNotificationsEmpty => 'Aucune notification pour l\'instant';

  @override
  String get boNotificationsLoadFailed =>
      'Impossible de charger les notifications';

  @override
  String get boNotificationsUpdateFailed =>
      'Impossible de mettre à jour les notifications sur BookOrbit';

  @override
  String boNotificationsOccurrences(int count) {
    return 'Survenu $count fois';
  }

  @override
  String get boNotificationsSettings => 'Paramètres des notifications';

  @override
  String get boNotificationsSettingsIntro =>
      'Choisissez les notifications que BookOrbit garde pour vous.';

  @override
  String get boNotificationsProblemsHint =>
      '\"Problèmes\" ne vous notifie que lorsqu\'un élément échoue ou demande votre attention.';

  @override
  String get boNotificationLevelOff => 'Désactivées';

  @override
  String get boNotificationLevelProblems => 'Problèmes';

  @override
  String get boNotificationLevelAll => 'Toutes';

  @override
  String get boNotificationsSaved => 'Paramètres des notifications enregistrés';

  @override
  String get boNotificationsSaveFailed =>
      'Impossible d\'enregistrer les paramètres des notifications';

  @override
  String get boNotificationGroupLibrary => 'Bibliothèque';

  @override
  String get boNotificationGroupFiles => 'Fichiers';

  @override
  String get boNotificationGroupIntegrations => 'Intégrations';

  @override
  String get boNotificationGroupPersonal => 'Personnel';

  @override
  String get boNotifyScanning => 'Scan de la bibliothèque';

  @override
  String get boNotifyScanningDesc =>
      'Quand un scan de bibliothèque se termine, échoue ou trouve des livres manquants.';

  @override
  String get boNotifyMetadata => 'Récupération des métadonnées';

  @override
  String get boNotifyMetadataDesc =>
      'Quand la recherche de métadonnées pour vos livres se termine ou échoue.';

  @override
  String get boNotifyAuthorEnrichment => 'Détails des auteurs';

  @override
  String get boNotifyAuthorEnrichmentDesc =>
      'Quand les biographies et les photos des auteurs ont fini de se télécharger.';

  @override
  String get boNotifyFileWriteBack => 'Enregistrement dans les fichiers';

  @override
  String get boNotifyFileWriteBackDesc =>
      'Quand les détails modifiés sont enregistrés dans les fichiers des livres sur le disque.';

  @override
  String get boNotifyFileRename => 'Renommage des fichiers';

  @override
  String get boNotifyFileRenameDesc =>
      'Quand un fichier de livre est renommé pour suivre votre modèle de nommage.';

  @override
  String get boNotifyBulkRename => 'Renommage en masse';

  @override
  String get boNotifyBulkRenameDesc =>
      'Quand le renommage de nombreux livres, ou leur déplacement entre bibliothèques, se termine ou échoue.';

  @override
  String get boNotifyMigration => 'Importations';

  @override
  String get boNotifyMigrationDesc =>
      'Quand une importation depuis une autre app de bibliothèque se termine ou échoue.';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc =>
      'Quand Book Dock a fini d\'ajouter des livres ou rencontre des problèmes.';

  @override
  String get boNotifyBookRequests => 'Demandes de livres';

  @override
  String get boNotifyBookRequestsDesc =>
      'Quand une demande de livre est envoyée ou tranchée, ou que le livre devient disponible.';

  @override
  String get boNotifyEmail => 'Envoi d\'emails';

  @override
  String get boNotifyEmailDesc =>
      'Quand l\'envoi d\'un livre par email réussit ou échoue.';

  @override
  String get boNotifyAchievements => 'Succès';

  @override
  String get boNotifyAchievementsDesc =>
      'Quand vous débloquez un nouveau succès.';

  @override
  String get achievementsTitle => 'Succès';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return '$earned sur $total obtenus';
  }

  @override
  String get achievementsFilterAll => 'Tous';

  @override
  String get achievementsFilterEarned => 'Obtenus';

  @override
  String get achievementsFilterInProgress => 'En cours';

  @override
  String get achievementsFilterLocked => 'Verrouillés';

  @override
  String get achievementsCategoryReading => 'Lecture';

  @override
  String get achievementsCategoryLibrary => 'Bibliothèque';

  @override
  String get achievementsCategoryExploration => 'Exploration';

  @override
  String get achievementsCategoryDedication => 'Persévérance';

  @override
  String get achievementsCategoryDevices => 'Appareils';

  @override
  String get achievementsRarityCommon => 'Commun';

  @override
  String get achievementsRarityRare => 'Rare';

  @override
  String get achievementsRarityEpic => 'Épique';

  @override
  String get achievementsRarityLegendary => 'Légendaire';

  @override
  String get achievementsLoadFailed => 'Impossible de charger les succès';

  @override
  String get achievementsNoneMatch => 'Aucun succès ne correspond à ce filtre';

  @override
  String get achievementsSecretName => 'Succès secret';

  @override
  String get achievementsSecretHint =>
      'Continuez à lire pour révéler celui-ci.';

  @override
  String achievementsEarnedOn(String date) {
    return 'Obtenu le $date';
  }

  @override
  String achievementsWhileReading(String title) {
    return 'En lisant $title';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return 'Palier $earned sur $total';
  }

  @override
  String get achievementsTiers => 'Paliers';

  @override
  String get achievementsAllTiers => 'Tous les paliers obtenus';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return '$current / $threshold livres';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return '$current / $threshold pages';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return '$current / $threshold heures';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return '$current / $threshold temps forts et notes';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return '$current / $threshold notes';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return '$current / $threshold genres';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return '$current / $threshold langues';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return '$current / $threshold jours';
  }

  @override
  String get achievementsHowToGetIt => 'Comment l\'obtenir';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez lu $count heures ces $days derniers jours.',
      one: 'Vous avez lu 1 heure ces $days derniers jours.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Environ $count jours à ce rythme.',
      one: 'Environ 1 jour à ce rythme.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Environ $count semaines à ce rythme.',
      one: 'Environ 1 semaine à ce rythme.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Environ $count mois à ce rythme.',
      one: 'Environ 1 mois à ce rythme.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres des années $decade attendent sur vos étagères.',
      one: '1 livre des années $decade attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres des années $century attendent sur vos étagères.',
      one: '1 livre des années $century attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return '$title est lu à $percent et a été commencé le $date.';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return '$title a été commencé le $date.';
  }

  @override
  String get achievementsHintUntitledBook => 'Un livre en cours';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres en cours ont dépassé $percent.',
      one: '1 livre en cours a dépassé $percent.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres que vous avez terminés n\'ont pas encore de note.',
      one: '1 livre que vous avez terminé n\'a pas encore de note.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count livres de moins de $pages pages attendent sur vos étagères.',
      one: '1 livre de moins de $pages pages attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sont déjà en cours.',
      one: '1 est déjà en cours.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count livres de $pages pages ou plus attendent sur vos étagères.',
      one: '1 livre de $pages pages ou plus attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres publiés avant $year attendent sur vos étagères.',
      one: '1 livre publié avant $year attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author : $finished terminés, $count de plus sur vos étagères.';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres en $language attendent sur vos étagères.',
      one: '1 livre en $language attend sur vos étagères.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vous avez lu pendant $count mois de $year jusqu\'ici.',
      one: 'Vous avez lu pendant 1 mois de $year jusqu\'ici.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Il reste $months.',
      one: 'Il reste $months.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return 'Aucun livre sur vos étagères n\'a $pages pages ou plus pour l\'instant.';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return 'Rien sur vos étagères n\'a été publié avant $year.';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vos étagères ne couvrent que $count décennies pour l\'instant.',
      one: 'Vos étagères ne couvrent que 1 décennie pour l\'instant.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Vos étagères ne couvrent que $count siècles pour l\'instant.',
      one: 'Vos étagères ne couvrent que 1 siècle pour l\'instant.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return 'Vous n\'avez pas lu en $month, $year est donc hors d\'atteinte. Le compte repart en janvier.';
  }

  @override
  String get achievementsSwitch => 'Succès';

  @override
  String get achievementsSwitchSubtitle =>
      'Suivre les succès sur BookOrbit. Les désactiver les masque ici et sur le web.';

  @override
  String get achievementsTurnedOn => 'Succès activés';

  @override
  String get achievementsTurnedOff => 'Succès désactivés';

  @override
  String get achievementsSwitchFailed =>
      'Impossible de modifier les succès sur BookOrbit';

  @override
  String get boLibraryVisibilityTitle => 'Visibilité des bibliothèques';

  @override
  String get boLibraryVisibilityIntro =>
      'Masquez une bibliothèque dans l\'un de ces endroits. Elle reste dans la liste des bibliothèques, la recherche et sa propre page. Ce choix est enregistré sur votre compte, l\'app web le suit donc aussi.';

  @override
  String get boLibraryVisibilityShelves => 'Étagères';

  @override
  String get boLibraryVisibilityShelvesDesc =>
      'Continuer la lecture, Continuer l\'écoute, À suivre dans la série et Découvrir quelque chose de nouveau.';

  @override
  String get boLibraryVisibilitySeries => 'Séries';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      'La page Séries. Une série répartie sur plusieurs bibliothèques garde les livres des bibliothèques encore affichées.';

  @override
  String get boLibraryVisibilityStats => 'Stats';

  @override
  String get boLibraryVisibilityStatsDesc =>
      'Stats, historique de lecture et Bilan de l\'année. La lecture reste enregistrée, réafficher la bibliothèque fait donc revenir ses chiffres.';

  @override
  String get boLibraryVisibilitySaveFailed =>
      'Impossible d\'enregistrer la visibilité des bibliothèques';

  @override
  String get readAlongPaused => 'En pause';

  @override
  String get readAlongPausedHint =>
      'Elle garde sa place et repart une fois reprise.';

  @override
  String get readAlongPause => 'Pause';

  @override
  String get readAlongResume => 'Reprendre';

  @override
  String boQuickMatchStillRunning(int count) {
    return 'Mise en correspondance toujours en cours sur le serveur ($count)';
  }

  @override
  String get boQuickMatchBusy =>
      'Le serveur a déjà trop de correspondances en attente. Réessayez quand certaines seront terminées.';

  @override
  String get boNotifyStoryGuides => 'Guides d\'histoire';

  @override
  String get boNotifyStoryGuidesDesc =>
      'Quand un guide d\'histoire dont vous avez lancé la création est prêt ou échoue.';

  @override
  String get boNotifyBulkActions => 'Actions groupées';

  @override
  String get boNotifyBulkActionsDesc =>
      'Quand une action groupée que vous avez lancée se termine après votre départ, s\'arrête, ou est interrompue par un redémarrage.';

  @override
  String get boNotifyReadAlong => 'Lectures synchronisées';

  @override
  String get boNotifyReadAlongDesc =>
      'Quand une lecture synchronisée que vous avez lancée est prête, demande un coup d\'œil, ou échoue.';

  @override
  String get readAlongCreate => 'Créer une lecture synchronisée';

  @override
  String get readAlongLoadFailed =>
      'Impossible de vérifier si une lecture synchronisée peut être créée pour ce livre.';

  @override
  String get readAlongCheckAgain => 'Vérifier à nouveau';

  @override
  String get readAlongWhyWorkerOffline =>
      'Le worker de lecture synchronisée de BookOrbit est hors ligne pour le moment.';

  @override
  String get readAlongWhyWorkerOutdated =>
      'Le worker de lecture synchronisée de BookOrbit a besoin d\'une mise à jour pour fonctionner avec ce serveur.';

  @override
  String get readAlongWhyFilesMissing =>
      'Restaurez les fichiers manquants de ce livre pour créer une lecture synchronisée.';

  @override
  String get readAlongWhyNoEpub =>
      'Ajoutez un EPUB simple à ce livre pour créer une lecture synchronisée.';

  @override
  String get readAlongWhyNoEpubHasOne =>
      'Ce livre a déjà une lecture synchronisée et aucun EPUB simple pour en créer une autre.';

  @override
  String get readAlongWhyTooManyTracks =>
      'Ce livre audio compte trop de fichiers pour créer une lecture synchronisée.';

  @override
  String get readAlongWhyEpubNotAllowed =>
      'Cette bibliothèque n\'accepte pas les fichiers EPUB, une lecture synchronisée ne peut donc pas être ajoutée.';

  @override
  String get readAlongWhyNotMounted =>
      'Le worker de lecture synchronisée de BookOrbit ne peut pas accéder au dossier de cette bibliothèque.';

  @override
  String get readAlongWhyReadOnly =>
      'Cette bibliothèque est en lecture seule, BookOrbit ne peut donc pas y ajouter de lecture synchronisée.';

  @override
  String get readAlongWhyRunning =>
      'Une lecture synchronisée est déjà en cours de création pour ce livre.';

  @override
  String get readAlongWhyUnknown =>
      'Une lecture synchronisée ne peut pas être créée pour ce livre pour le moment.';

  @override
  String get readAlongSheetTitle => 'Créer une lecture synchronisée';

  @override
  String get readAlongSheetIntro =>
      'BookOrbit fait correspondre la narration au texte de l\'eBook et ajoute un EPUB qui surligne en suivant l\'audio.';

  @override
  String get readAlongEbook => 'eBook';

  @override
  String get readAlongEbookHint =>
      'Choisissez l\'EPUB simple qui correspond à la narration.';

  @override
  String get readAlongAudio => 'Livre audio';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pistes',
      one: '1 piste',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ce livre a déjà $count lectures synchronisées',
      one: 'Ce livre a déjà une lecture synchronisée',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return 'Remplacer $name';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Tout garder',
      one: 'Garder les deux',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint =>
      'La nouvelle lecture synchronisée est ajoutée comme un autre fichier.';

  @override
  String get readAlongReplaceHint =>
      'L\'ancien fichier n\'est remplacé que lorsque le nouveau passe ses vérifications, et les positions de lecture sont conservées.';

  @override
  String get readAlongReplaceNotAllowed =>
      'Remplacer une lecture synchronisée demande la permission de supprimer des livres, la nouvelle est donc ajoutée comme un autre fichier.';

  @override
  String get readAlongMadeByBookOrbit => 'Créée par BookOrbit';

  @override
  String get readAlongImported => 'Importée';

  @override
  String get readAlongLanguage => 'Langue de la narration';

  @override
  String get readAlongPickLanguage => 'Choisir une langue';

  @override
  String readAlongLanguageUnsupported(String language) {
    return 'Le modèle vocal ne connaît pas la langue de ce livre ($language).';
  }

  @override
  String get readAlongLanguageFromBook => 'D\'après les détails de ce livre.';

  @override
  String get readAlongLanguageIsDefault => 'Votre langue par défaut.';

  @override
  String get readAlongLanguageSaved =>
      'Enregistrée comme votre langue par défaut.';

  @override
  String get readAlongSetDefault => 'Définir par défaut';

  @override
  String get readAlongDefaultFailed =>
      'Impossible d\'enregistrer votre langue par défaut.';

  @override
  String get readAlongHighlighting => 'Surlignage';

  @override
  String get readAlongSentence => 'Phrase';

  @override
  String get readAlongSentenceHint =>
      'Surligne une phrase à la fois. Recommandé.';

  @override
  String get readAlongWord => 'Mot';

  @override
  String get readAlongWordHint =>
      'Surligne chaque mot. Plus long et donne un fichier plus gros. Encore expérimental.';

  @override
  String readAlongEstimatedSize(String size) {
    return 'Taille estimée : $size';
  }

  @override
  String get readAlongBackgroundNote =>
      'S\'exécute sur le serveur, vous pouvez donc fermer ceci. Les longs livres audio peuvent prendre des heures, et la première exécution pour une langue télécharge son modèle vocal.';

  @override
  String readAlongLowDisk(String needed, String free) {
    return 'Espace disque faible : il faut environ $needed d\'espace de travail sur le worker, qui a $free de libre.';
  }

  @override
  String get readAlongStart => 'Démarrer';

  @override
  String get readAlongStartFailed =>
      'Impossible de démarrer la lecture synchronisée. Réessayez.';

  @override
  String get readAlongStartInvalid =>
      'Certains fichiers choisis ne sont plus dans ce livre. Vérifiez-les et réessayez.';

  @override
  String get readAlongStartOffline =>
      'Le worker de lecture synchronisée de BookOrbit est hors ligne. Réessayez plus tard.';

  @override
  String get readAlongNotAllowed =>
      'Vous n\'avez pas la permission de faire cela.';

  @override
  String get readAlongGone => 'Cette tâche de lecture synchronisée a disparu.';

  @override
  String get readAlongMovedOn =>
      'Cette tâche avait déjà avancé. Elle affiche maintenant où elle en est.';

  @override
  String get readAlongActionFailed => 'Cela n\'a pas abouti. Réessayez.';

  @override
  String readAlongStartedBy(String name) {
    return 'Lancée par $name';
  }

  @override
  String get readAlongStartedByOther => 'Lancée par un autre utilisateur';

  @override
  String get readAlongWaiting => 'En attente de démarrage';

  @override
  String get readAlongNextInLine => 'Prochaine dans la file';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tâches devant',
      one: '1 tâche devant',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => 'Arrêt en cours';

  @override
  String get readAlongStoppingHint =>
      'Termine l\'étape en cours, puis s\'arrête. Rien ne sera ajouté à ce livre.';

  @override
  String get readAlongStagePreparingAudio => 'Préparation de l\'audio';

  @override
  String get readAlongStageDownloadingModel => 'Téléchargement du modèle vocal';

  @override
  String get readAlongStageListening => 'Écoute de la narration';

  @override
  String get readAlongStageMarkingUp => 'Balisage du texte de l\'eBook';

  @override
  String get readAlongStageAligning =>
      'Mise en correspondance du texte et de la narration';

  @override
  String get readAlongStageChecking => 'Vérification du résultat';

  @override
  String get readAlongStagePublishing =>
      'Ajout de la lecture synchronisée à ce livre';

  @override
  String get readAlongStageWorking => 'En cours';

  @override
  String readAlongFileOf(int current, int total) {
    return 'Fichier $current sur $total';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return 'Piste $current sur $total';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return 'Chapitre $current sur $total';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return 'Étape $current sur $total';
  }

  @override
  String get readAlongFirstRun => 'Première exécution pour cette langue';

  @override
  String get readAlongJustStarted => 'Vient de démarrer';

  @override
  String readAlongRunningFor(String duration) {
    return 'En cours depuis $duration';
  }

  @override
  String get readAlongStepAudio => 'Audio';

  @override
  String get readAlongStepSpeech => 'Voix';

  @override
  String get readAlongStepText => 'Texte';

  @override
  String get readAlongStepAlign => 'Alignement';

  @override
  String get readAlongStepCheck => 'Vérification';

  @override
  String get readAlongStepAdd => 'Ajout';

  @override
  String get readAlongReviewTitle => 'Prête à vérifier';

  @override
  String readAlongReviewMatched(String percent) {
    return '$percent du texte correspond à la narration. Vérifiez avant de l\'ajouter au livre.';
  }

  @override
  String get readAlongReviewPlain => 'Vérifiez avant de l\'ajouter au livre.';

  @override
  String get readAlongReviewWeb =>
      'Pour laisser de côté des chapitres et refaire la correspondance, ouvrez ce livre dans BookOrbit sur le web.';

  @override
  String readAlongReviewExpires(String date) {
    return 'Supprimée automatiquement le $date si vous ne la vérifiez pas.';
  }

  @override
  String get readAlongAddAnyway => 'Ajouter quand même';

  @override
  String get readAlongDiscard => 'Écarter';

  @override
  String get readAlongDiscardPrompt => 'Écarter cette lecture synchronisée ?';

  @override
  String get readAlongKeepIt => 'La garder';

  @override
  String get readAlongReady => 'Lecture synchronisée prête';

  @override
  String get readAlongReadyWarnings =>
      'Lecture synchronisée prête, avec des avertissements';

  @override
  String get readAlongAdded => 'Ajoutée à ce livre comme nouvel EPUB.';

  @override
  String get readAlongReplaced =>
      'Ancienne lecture synchronisée remplacée. Les positions de lecture sont conservées.';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return '$matched phrases sur $total correspondent à la narration';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return '$percent de l\'audio utilisé';
  }

  @override
  String readAlongOutside(String chapters) {
    return 'Absents de la narration, donc laissés sans audio : $chapters.';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count autres chapitres',
      one: '1 autre chapitre',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned =>
      'Une ou plusieurs pistes audio n\'ont pas pu être mises en correspondance.';

  @override
  String get readAlongWarnUnmatched =>
      'Une part notable du texte de l\'eBook n\'a pas été mise en correspondance avec la narration.';

  @override
  String get readAlongWarnInterpolated =>
      'Le minutage de certains textes a été estimé entre des correspondances sûres.';

  @override
  String get readAlongWarnDropped =>
      'Du texte de l\'eBook a été laissé de côté dans le surlignage.';

  @override
  String get readAlongFailed => 'Échec de la lecture synchronisée';

  @override
  String get readAlongCancelled => 'Lecture synchronisée annulée';

  @override
  String get readAlongDiscarded => 'Lecture synchronisée supprimée';

  @override
  String get readAlongNothingAdded => 'Rien n\'a été ajouté à ce livre.';

  @override
  String get readAlongExpired =>
      'Elle n\'a pas été vérifiée dans les 14 jours, rien n\'a donc été ajouté à ce livre.';

  @override
  String readAlongRetryUntil(String date) {
    return 'Réessayer reprend à la dernière étape terminée jusqu\'au $date.';
  }

  @override
  String get readAlongStartOver => 'Recommencer';

  @override
  String get readAlongCancel => 'Annuler la lecture synchronisée';

  @override
  String get readAlongCancelPrompt => 'Annuler cette lecture synchronisée ?';

  @override
  String get readAlongKeepRunning => 'Continuer';

  @override
  String get readAlongErrorWorkerOffline =>
      'BookOrbit n\'a pas pu joindre son worker de lecture synchronisée.';

  @override
  String get readAlongErrorWorkerCrashed =>
      'Le worker de lecture synchronisée s\'est arrêté de façon inattendue.';

  @override
  String get readAlongErrorSourceMissing => 'Un fichier choisi n\'est plus là.';

  @override
  String get readAlongErrorSourceChanged =>
      'Un fichier choisi a changé après le début de la tâche.';

  @override
  String get readAlongErrorInvalidSource =>
      'L\'EPUB ou le livre audio n\'a pas pu être lu.';

  @override
  String get readAlongErrorLanguage =>
      'Le modèle vocal ne connaît pas la langue choisie.';

  @override
  String get readAlongErrorStorage =>
      'Il n\'y a pas assez d\'espace disque libre sur le worker pour terminer.';

  @override
  String get readAlongErrorAudio => 'Le livre audio n\'a pas pu être préparé.';

  @override
  String get readAlongErrorModel =>
      'Le modèle vocal n\'a pas pu être téléchargé.';

  @override
  String get readAlongErrorListening =>
      'La reconnaissance vocale a échoué pendant l\'écoute de la narration.';

  @override
  String get readAlongErrorMarkup =>
      'Le texte de l\'eBook n\'a pas pu être préparé pour la mise en correspondance.';

  @override
  String get readAlongErrorAlignment =>
      'Le texte n\'a pas pu être mis en correspondance avec la narration.';

  @override
  String get readAlongErrorOutput =>
      'Le nouvel EPUB a échoué à ses vérifications.';

  @override
  String get readAlongErrorPublish =>
      'Le nouvel EPUB n\'a pas pu être ajouté à ce livre.';

  @override
  String get readAlongErrorDiscarded =>
      'Elle a été supprimée lors de la vérification.';

  @override
  String get readAlongErrorCancelled => 'Elle a été annulée.';

  @override
  String get readAlongErrorUnknown =>
      'Un problème est survenu pendant la création de la lecture synchronisée.';

  @override
  String get fileInfoNoAudiobook => 'Pas encore de livre audio';

  @override
  String get fileInfoNoEbook => 'Pas encore d\'eBook';

  @override
  String get fileInfoRequestedBySomeone => 'Demandé par quelqu\'un d\'autre';

  @override
  String get fileInfoOwnedSeparately =>
      'Dans votre bibliothèque comme livre séparé';

  @override
  String get fileInfoCopyPath => 'Copier le chemin';

  @override
  String get fileInfoSave => 'Enregistrer une copie';

  @override
  String get fileInfoSaveFailed => 'Impossible d\'enregistrer le fichier';

  @override
  String get fileInfoDeleteTitle => 'Supprimer le fichier ?';

  @override
  String fileInfoDeletePrompt(String name) {
    return '\"$name\" sera supprimé du serveur. Cette action est irréversible.';
  }

  @override
  String get fileInfoDeleteLast =>
      'C\'est le dernier fichier audio ou eBook du livre, le livre sera donc affiché comme manquant.';

  @override
  String get fileInfoDeleteNotAllowed =>
      'Vous n\'avez pas la permission de supprimer des fichiers';

  @override
  String get chapterSourceEmbedded => 'Lus depuis les fichiers audio';

  @override
  String get chapterSourceTracks =>
      'Un chapitre par fichier audio, non enregistré';

  @override
  String get chapterSourceProvider => 'Depuis les métadonnées récupérées';

  @override
  String get chapterSourceMigration => 'Importés depuis Audiobookshelf';

  @override
  String get chapterSourceManual => 'Modifiés dans BookOrbit';

  @override
  String chapterSourceManualBy(String name) {
    return 'Modifiés par $name';
  }

  @override
  String get chapterSourceNone => 'Aucun chapitre pour l\'instant';

  @override
  String get chapterProtected => 'Protégés contre les rescans';

  @override
  String get chapterNotProtected => 'Un rescan peut les remplacer';

  @override
  String get chapterProtectOnSave => 'Protéger contre les rescans';

  @override
  String get chapterGetFrom => 'Récupérer les chapitres depuis';

  @override
  String get chapterFromFiles => 'Les fichiers audio';

  @override
  String get chapterFromEbookToc => 'Le sommaire de l\'eBook';

  @override
  String get chapterFromReadAlong => 'La lecture synchronisée';

  @override
  String get chapterFromHistory => 'Versions précédentes';

  @override
  String get chapterHistoryTitle => 'Versions précédentes';

  @override
  String get chapterHistoryEmpty =>
      'Les versions enregistrées apparaissent ici.';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source par $name';
  }

  @override
  String get chapterReadingFiles => 'Lecture des fichiers audio...';

  @override
  String get chapterRevertToFiles => 'Revenir aux fichiers';

  @override
  String get chapterRevertTitle => 'Revenir aux chapitres des fichiers ?';

  @override
  String get chapterRevertMessage =>
      'BookOrbit relit les chapitres dans les fichiers audio et arrête de les protéger contre les rescans. Les modifications non enregistrées sont perdues. La liste actuelle reste dans les versions précédentes.';

  @override
  String get chapterReverted => 'Chapitres remis comme dans les fichiers audio';

  @override
  String get chapterWriteFiles => 'Écrire dans les fichiers';

  @override
  String get chapterWriteTitle =>
      'Écrire les chapitres dans les fichiers audio ?';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Cela réécrit les $count fichiers audio du livre avec ces chapitres.',
      one: 'Cela réécrit le fichier audio du livre avec ces chapitres.',
    );
    return '$_temp0 L\'audio lui-même est copié sans changement. Les téléphones qui ont déjà téléchargé le livre gardent leur copie jusqu\'à un nouveau téléchargement.';
  }

  @override
  String get chapterWriteConfirm => 'Écrire';

  @override
  String get chapterWriting =>
      'Écriture des chapitres dans les fichiers audio...';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Chapitres écrits dans les $count fichiers audio',
      one: 'Chapitres écrits dans le fichier audio',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return 'Chapitres écrits dans $written fichiers sur $total. Les autres sont restés tels quels.';
  }

  @override
  String get chapterStaleTitle => 'Ces chapitres ont changé';

  @override
  String get chapterStaleMessage =>
      'Quelqu\'un d\'autre a enregistré ces chapitres après votre ouverture. Rechargez pour voir sa version. Vos modifications restent jusque-là.';

  @override
  String get chapterReload => 'Recharger';

  @override
  String get chapterKeepEditing => 'Continuer à modifier';

  @override
  String get matchExplicitYes => 'Marqué explicite';

  @override
  String get matchExplicitNo => 'Non explicite';

  @override
  String get matchAbridgedYes => 'Abrégé';

  @override
  String get matchAbridgedNo => 'Intégral';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ces $count livres',
      one: 'ce livre',
    );
    return 'BookOrbit recherche $_temp0 et remplit ce qu\'il trouve, selon ses paramètres de métadonnées.';
  }

  @override
  String get boQuickMatchIgnoreCache => 'Interroger à nouveau chaque source';

  @override
  String get boQuickMatchIgnoreCacheHint =>
      'Ignore les réponses enregistrées. Plus lent, et consomme davantage de la limite de requêtes de chaque source.';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count serveurs de messagerie',
      one: '1 serveur de messagerie',
      zero: 'Aucun pour l\'instant',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => 'Envoyer par email';

  @override
  String get boEmailSubtitle =>
      'Appareils, serveurs de messagerie et modèles pour envoyer des livres';

  @override
  String get boEmailTabDevices => 'Appareils';

  @override
  String get boEmailTabServers => 'Serveurs de messagerie';

  @override
  String get boEmailTabTemplates => 'Modèles';

  @override
  String get boEmailTabHistory => 'Historique';

  @override
  String get boEmailName => 'Nom';

  @override
  String boEmailDeleteTitle(String name) {
    return 'Supprimer $name ?';
  }

  @override
  String get boEmailMakeDefault => 'Définir par défaut';

  @override
  String get boEmailBadgeDefault => 'Par défaut';

  @override
  String get boEmailBadgeShared => 'Partagé';

  @override
  String get boEmailBadgeSystem => 'Réinitialisations de mot de passe';

  @override
  String get boEmailBadgeBuiltIn => 'Intégré';

  @override
  String get boEmailDevicesEmpty =>
      'Aucun appareil pour l\'instant. Ajoutez l\'adresse email de votre liseuse pour lui envoyer des livres.';

  @override
  String get boEmailAddDevice => 'Ajouter un appareil';

  @override
  String get boEmailNewDevice => 'Nouvel appareil';

  @override
  String get boEmailDeviceNameHint => 'Ma Kindle';

  @override
  String get boEmailDeviceAddress => 'Adresse email';

  @override
  String get boEmailDeviceType => 'Appareil';

  @override
  String get boEmailDeviceNone => 'Personne ou boîte de réception';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => 'Autre liseuse';

  @override
  String get boEmailKindleHint =>
      'Kindle reçoit l\'objet \"convert\" et n\'accepte que l\'EPUB et le PDF par email.';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindle ignore les emails d\'adresses qu\'elle ne connaît pas. Dans les Paramètres des documents personnels d\'Amazon, ajoutez $address à la liste approuvée.';
  }

  @override
  String get boEmailKindleApproveNoServer =>
      'Ajoutez d\'abord un serveur de messagerie pour voir l\'adresse que Kindle doit approuver.';

  @override
  String get boEmailFormat => 'Format';

  @override
  String get boEmailFormatPrimary => 'Fichier principal du livre';

  @override
  String get boEmailFormatHint =>
      'Un livre sans ce format reçoit son fichier principal.';

  @override
  String get boEmailReadAlong => 'Livres en lecture synchronisée';

  @override
  String get boEmailReadAlongAuto => 'Automatique';

  @override
  String get boEmailReadAlongAutoHint =>
      'Texte seul quand une copie peut être créée, sinon l\'original.';

  @override
  String get boEmailReadAlongText => 'Texte seul';

  @override
  String get boEmailReadAlongTextHint =>
      'Narration retirée. Assez léger pour l\'email.';

  @override
  String get boEmailReadAlongOriginal => 'Avec la narration';

  @override
  String get boEmailReadAlongOriginalHint =>
      'Garde la narration. Souvent 100 Mo ou plus, au-dessus de la limite de la plupart des serveurs de messagerie.';

  @override
  String get boEmailTemplate => 'Modèle';

  @override
  String get boEmailTemplateYourDefault => 'Votre modèle par défaut';

  @override
  String get boEmailTemplateKindleHint =>
      'Kindle n\'affiche jamais le message, il ignore donc le modèle.';

  @override
  String get boEmailDefaultDevice => 'Appareil par défaut';

  @override
  String get boEmailDefaultDeviceHint =>
      'Choisi en premier quand vous envoyez un livre.';

  @override
  String get boEmailSendTest => 'Envoyer un email de test';

  @override
  String get boEmailTestSubject => 'Email de test d\'Absorb';

  @override
  String boEmailTestBody(String name) {
    return 'Ceci est un test d\'Absorb. Si vous pouvez le lire, les livres envoyés à $name arriveront aussi ici.';
  }

  @override
  String boEmailTestSent(String name) {
    return 'Email de test envoyé à $name';
  }

  @override
  String boEmailTestFailed(String error) {
    return 'L\'email de test n\'est pas parti : $error';
  }

  @override
  String get boEmailDeleteDevice => 'Supprimer l\'appareil';

  @override
  String get boEmailDeleteDeviceBody => 'Son historique d\'envoi est conservé.';

  @override
  String get boEmailDeviceRequired => 'Saisissez un nom et une adresse email';

  @override
  String get boEmailLastSendFailed => 'Le dernier envoi a échoué';

  @override
  String get boEmailGroups => 'Groupes';

  @override
  String get boEmailGroupsHint => 'Envoyer à plusieurs appareils à la fois.';

  @override
  String get boEmailNewGroup => 'Nouveau groupe';

  @override
  String get boEmailGroupNameHint => 'Club de lecture';

  @override
  String get boEmailGroupMembers => 'Appareils de ce groupe';

  @override
  String get boEmailGroupMembersEmpty => 'Ajoutez d\'abord un appareil.';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appareils',
      one: '1 appareil',
      zero: 'Aucun appareil',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => 'Supprimer le groupe';

  @override
  String get boEmailDeleteGroupBody => 'Les appareils qu\'il contient restent.';

  @override
  String get boEmailGroupRequired => 'Saisissez un nom de groupe';

  @override
  String get boEmailServersEmptyManage =>
      'Aucun serveur de messagerie pour l\'instant. Ajoutez-en un pour commencer à envoyer des livres.';

  @override
  String get boEmailServersEmpty =>
      'Aucun serveur de messagerie pour l\'instant. Demandez à un admin d\'en ajouter un.';

  @override
  String get boEmailAddServer => 'Ajouter un serveur de messagerie';

  @override
  String get boEmailNewServer => 'Nouveau serveur de messagerie';

  @override
  String get boEmailServerPresetOther => 'Autre';

  @override
  String get boEmailServerPresetHint =>
      'Un préréglage remplit l\'hôte, le port et la sécurité. Vous pouvez toujours les modifier.';

  @override
  String get boEmailServerHost => 'Hôte';

  @override
  String get boEmailServerPort => 'Port';

  @override
  String get boEmailServerSecurity => 'Sécurité';

  @override
  String get boEmailServerSecurityNone => 'Aucune';

  @override
  String get boEmailServerSecurityHint =>
      'STARTTLS sur le port 587, SSL/TLS sur le 465.';

  @override
  String get boEmailServerNeedsPassword => 'Se connecte avec un mot de passe';

  @override
  String get boEmailServerUsername => 'Nom d\'utilisateur';

  @override
  String get boEmailServerPassword => 'Mot de passe';

  @override
  String get boEmailServerAppPassword => 'Mot de passe d\'application';

  @override
  String get boEmailServerPasswordKeep =>
      'Enregistré. Saisissez pour le remplacer';

  @override
  String get boEmailServerAppPasswordHint =>
      'Gmail et iCloud demandent un mot de passe d\'application, pas le mot de passe de votre compte.';

  @override
  String get boEmailServerFromName => 'Nom de l\'expéditeur';

  @override
  String get boEmailServerFromAddress => 'Adresse de l\'expéditeur';

  @override
  String get boEmailServerFromAddressHint =>
      'Les propriétaires de Kindle doivent approuver cette adresse.';

  @override
  String get boEmailServerShare => 'Partager avec tout le monde';

  @override
  String get boEmailServerShareHint =>
      'Les autres personnes peuvent envoyer des livres via ce serveur sans voir le mot de passe.';

  @override
  String get boEmailServerSystem =>
      'Envoyer les réinitialisations de mot de passe et les liens de connexion';

  @override
  String get boEmailServerSystemHint =>
      'Le serveur que BookOrbit utilise pour son propre courrier.';

  @override
  String get boEmailServerVerifyTls => 'Vérifier le certificat du serveur';

  @override
  String get boEmailServerVerifyTlsHint =>
      'Désactivez ceci seulement pour un serveur de votre propre réseau avec un certificat auto-signé.';

  @override
  String get boEmailServerTest => 'Tester la connexion';

  @override
  String get boEmailServerTestSaveFirst => 'Enregistrez d\'abord, puis testez';

  @override
  String get boEmailServerTestOk => 'Connecté';

  @override
  String boEmailServerTestFailed(String error) {
    return 'Connexion impossible : $error';
  }

  @override
  String get boEmailServerDelete => 'Supprimer le serveur de messagerie';

  @override
  String get boEmailServerDeleteBody =>
      'Tous ceux avec qui il est partagé le perdent.';

  @override
  String get boEmailServerSystemFirst =>
      'Désactivez les réinitialisations de mot de passe sur ce serveur avant de le supprimer.';

  @override
  String get boEmailServerRequired => 'Saisissez un nom et un hôte';

  @override
  String get boEmailServerNotYours =>
      'Quelqu\'un d\'autre a ajouté ce serveur. Seule cette personne peut le modifier.';

  @override
  String get boEmailTemplatesEmpty => 'Aucun modèle pour l\'instant.';

  @override
  String get boEmailNewTemplate => 'Nouveau modèle';

  @override
  String get boEmailTemplateSubject => 'Objet';

  @override
  String get boEmailTemplateMessage => 'Message';

  @override
  String get boEmailTemplateInsert => 'Insérer';

  @override
  String get boEmailTemplateInsertHint =>
      'S\'insère à l\'endroit du curseur. Les détails qu\'un livre n\'a pas restent vides.';

  @override
  String get boEmailVarBook => 'Livre';

  @override
  String get boEmailVarFile => 'Fichier';

  @override
  String get boEmailVarOther => 'Autre';

  @override
  String get boEmailTemplatePreview => 'Aperçu';

  @override
  String get boEmailTemplatePreviewNone =>
      'Envoyez un livre une fois pour voir l\'aperçu d\'un modèle avec lui.';

  @override
  String boEmailTemplateAttached(String name) {
    return 'En pièce jointe : $name';
  }

  @override
  String get boEmailTemplateBuiltIn =>
      'Intégré. Seul un admin peut le modifier.';

  @override
  String get boEmailTemplateKindleNote =>
      'Kindle n\'affiche jamais de modèle. Elle reçoit toujours l\'objet \"convert\".';

  @override
  String get boEmailTemplateDelete => 'Supprimer le modèle';

  @override
  String get boEmailTemplateDeleteBody =>
      'Les appareils qui l\'utilisent reviennent à votre modèle par défaut.';

  @override
  String get boEmailTemplateRequired => 'Saisissez un nom et un objet';

  @override
  String get boEmailHistoryEmpty => 'Rien d\'envoyé pour l\'instant.';

  @override
  String get boEmailHistoryAll => 'Tout';

  @override
  String get boEmailHistoryEveryone => 'Tout le monde';

  @override
  String get boEmailStatusSent => 'Envoyé';

  @override
  String get boEmailStatusSending => 'Envoi en cours';

  @override
  String boEmailStatusRetrying(int attempt) {
    return 'Nouvel essai ($attempt)';
  }

  @override
  String get boEmailStatusFailed => 'Échec';

  @override
  String boEmailTo(String name) {
    return 'À $name';
  }

  @override
  String get boEmailResend => 'Renvoyer';

  @override
  String get boEmailResent => 'Renvoi en cours';

  @override
  String get boEmailForget => 'Retirer de l\'historique';

  @override
  String get boEmailLoadMore => 'Charger plus';

  @override
  String get boEmailUnknownBook => 'Livre supprimé';

  @override
  String get boEmailSendNoServer =>
      'Aucun serveur de messagerie n\'est encore configuré sur ce serveur.';

  @override
  String get boEmailSendAskAdmin => 'Demandez à un admin d\'en ajouter un.';

  @override
  String get boEmailSendNoDevices =>
      'Ajoutez un appareil auquel envoyer ce livre.';

  @override
  String get boEmailSendOptions => 'Options';

  @override
  String get boEmailSendFormatEach => 'Celui de chaque appareil';

  @override
  String get boEmailSendServer => 'Serveur de messagerie';

  @override
  String get boEmailSendButton => 'Envoyer';

  @override
  String boEmailSendGets(String format, String size) {
    return 'Reçoit $format · $size';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return 'Pas de $format, reçoit le $got';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindle n\'accepte pas le $format par email';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size, au-dessus de la limite de 50 Mo de Kindle';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size, au-dessus de la limite de 25 Mo de Gmail';
  }

  @override
  String get boEmailSendTextOnly =>
      'Reçoit l\'EPUB texte seul, sans la narration';

  @override
  String boEmailSendNarrated(String size) {
    return 'Reçoit la copie avec narration · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return 'Envoi via $server';
  }

  @override
  String boEmailSendAccepted(String server) {
    return 'Envoyé via $server';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return 'Non envoyé : $error';
  }

  @override
  String get boEmailSendStillGoing =>
      'Envoi toujours en cours. Vous recevrez une notification quand ce sera terminé.';

  @override
  String get boEmailKindleOriginal =>
      'Une Kindle ne peut pas recevoir la copie avec narration. Réglez-la sur texte seul.';

  @override
  String get boEmailNoCopy =>
      'Impossible de créer une copie sans la narration.';

  @override
  String get boForgotLink => 'Mot de passe oublié ?';

  @override
  String get boForgotTitle => 'Réinitialiser votre mot de passe';

  @override
  String get boForgotBody =>
      'Saisissez l\'email de votre compte et le serveur vous enverra un lien pour choisir un nouveau mot de passe.';

  @override
  String get boForgotSend => 'Envoyer le lien';

  @override
  String get boForgotSent =>
      'Si cet email est associé à un compte, un lien est en route. Ouvrez-le pour choisir un nouveau mot de passe, puis connectez-vous ici.';

  @override
  String get boForgotNotSetUp =>
      'Ce serveur n\'est pas configuré pour envoyer des emails. Demandez un lien de mot de passe à la personne qui le gère.';

  @override
  String get boForgotTooMany =>
      'Trop d\'essais. Attendez un moment et réessayez.';

  @override
  String get boActivityTitle => 'Activité de lecture';

  @override
  String get boActivityPrivate => 'Garde son activité de lecture privée';

  @override
  String get boActivitySharesSummary =>
      'Partage un résumé. Cette personne peut voir quand vous le consultez.';

  @override
  String get boActivitySharesDetails =>
      'Partage les détails, y compris les livres. Cette personne peut voir quand vous les consultez.';

  @override
  String get boActivityNotice =>
      'Cette personne peut voir que vous avez consulté ceci.';

  @override
  String get boActivityNowPrivate =>
      'Cette personne ne partage plus son activité de lecture.';

  @override
  String get boActivityLoadFailed =>
      'Impossible de charger l\'activité de lecture.';

  @override
  String get boActivityEmpty => 'Aucune lecture sur cette période';

  @override
  String get boActivityReadingTime => 'Temps de lecture';

  @override
  String get boActivitySessions => 'Sessions';

  @override
  String get boActivityActiveDays => 'Jours actifs';

  @override
  String get boActivityStarted => 'Livres commencés';

  @override
  String get boActivityFinished => 'Livres terminés';

  @override
  String get boActivityTrend => 'Lecture quotidienne';

  @override
  String get boActivitySources => 'Lu sur';

  @override
  String get boActivityFormats => 'Formats';

  @override
  String get boActivityGenres => 'Genres';

  @override
  String get boActivityTopBooks => 'Les plus lus';

  @override
  String get boActivityRecentBooks => 'Lus récemment';

  @override
  String get boActivityTopAuthors => 'Auteurs les plus lus';

  @override
  String get boActivityTopGenres => 'Genres les plus lus';

  @override
  String get boActivityTopSeries => 'Séries les plus lues';

  @override
  String get boActivityTopNarrators => 'Narrateurs les plus écoutés';

  @override
  String get boActivityUntitled => 'Livre sans titre';

  @override
  String get boActivitySourceWeb => 'Lecteur web';

  @override
  String get boActivitySourceIos => 'App iOS';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'App Android';

  @override
  String get boActivitySourceManual => 'Manuel';

  @override
  String get boActivitySourceUnknown => 'Inconnu';

  @override
  String get boActivityGenreSciFi => 'Science-fiction';

  @override
  String get boActivityGenreFantasy => 'Fantasy';

  @override
  String get boActivityGenreMystery => 'Mystère et thriller';

  @override
  String get boActivityGenreRomance => 'Romance';

  @override
  String get boActivityGenreHorror => 'Horreur';

  @override
  String get boActivityGenreHistory => 'Histoire et biographie';

  @override
  String get boActivityGenreScience => 'Sciences et technologie';

  @override
  String get boActivityGenreBusiness => 'Affaires et économie';

  @override
  String get boActivityGenreSelf => 'Développement personnel';

  @override
  String get boActivityGenreSociety => 'Société et culture';

  @override
  String get boActivityGenreChildren => 'Jeunesse et jeunes adultes';

  @override
  String get boActivityGenreComics => 'BD et romans graphiques';

  @override
  String get boActivityGenrePoetry => 'Poésie';

  @override
  String get boActivityGenreOther => 'Autre';

  @override
  String boActivityDays(int count) {
    return '$count jours';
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
  String get loginBoKeyOrLink => 'Clé API ou lien magique';

  @override
  String get loginBoKeyOrLinkDescription =>
      'Connectez-vous avec une clé API de BookOrbit, un lien magique, ou collez un lien de mot de passe pour définir votre mot de passe.';

  @override
  String get boPermLibraryMergeBooks => 'Fusionner et lier des livres';

  @override
  String get boPermLibraryGenerateReadAloud =>
      'Générer des livres lus à voix haute';

  @override
  String get boPermLibraryGenerateStoryGuide => 'Build story guides';

  @override
  String get boPermDiscoverExternal => 'Discover books beyond the library';

  @override
  String get boPermApiKeys => 'Créer des clés API';

  @override
  String get boAdminApiKeysSubtitle =>
      'Autoriser les clés sur ce serveur et plafonner leur durée';

  @override
  String get boAccountApiKeysSubtitle =>
      'Des clés qui connectent sans votre mot de passe';

  @override
  String get boAccountKeySession => 'Connecté avec une clé API';

  @override
  String get boAccountKeySessionSubtitle =>
      'Changer votre mot de passe ou vos clés demande d\'abord une connexion par mot de passe';

  @override
  String get boAccountKeyReadOnly =>
      'Cette clé est en lecture seule, rien de ce que vous faites n\'est enregistré sur le serveur';

  @override
  String get boUserApiKeysSubtitle =>
      'Créer une clé qui connecte cette personne à Absorb, ou révoquer les siennes';

  @override
  String get boApiKeysTitle => 'Clés API';

  @override
  String boApiKeysForUser(String name) {
    return 'Clés API de $name';
  }

  @override
  String get boApiKeysIntro =>
      'Une clé connecte sans votre mot de passe, pour un script ou un autre Absorb. Elle ne peut pas faire plus que vous, et vous pouvez la restreindre davantage.';

  @override
  String boApiKeysIntroAdmin(String name) {
    return 'Une clé connecte $name sans son mot de passe. Elle ne peut pas faire plus que cette personne, et agit en son nom.';
  }

  @override
  String get boApiKeysDisabled =>
      'Les clés API sont désactivées sur ce serveur';

  @override
  String get boApiKeysNoPermission =>
      'Votre compte n\'est pas autorisé à créer des clés API. Un administrateur peut vous l\'accorder, ou en créer une pour vous.';

  @override
  String boApiKeysLimit(int count) {
    return 'Une personne peut avoir $count clés actives au maximum. Révoquez-en une pour faire de la place.';
  }

  @override
  String get boApiKeysEmpty => 'Aucune clé API pour l\'instant';

  @override
  String get boApiKeyCreate => 'Nouvelle clé';

  @override
  String get boApiKeyIssue => 'Créer une clé';

  @override
  String boApiKeyIssueFor(String name) {
    return 'Créer une clé pour $name';
  }

  @override
  String get boApiKeyCreateHint =>
      'La clé n\'est affichée qu\'une fois, juste après sa création.';

  @override
  String get boApiKeyName => 'Nom';

  @override
  String get boApiKeyNameHint => 'À quoi sert cette clé ?';

  @override
  String get boApiKeyAccess => 'Accès';

  @override
  String get boApiKeyAccessRead => 'Lecture';

  @override
  String get boApiKeyAccessWrite => 'Lecture et écriture';

  @override
  String get boApiKeyAccessReadHint =>
      'Peut consulter mais ne rien modifier. Absorb ne peut pas enregistrer la progression avec une clé en lecture.';

  @override
  String get boApiKeyAccessWriteHint =>
      'Ce dont Absorb a besoin pour enregistrer la progression, les signets et les paramètres.';

  @override
  String get boApiKeyExpires => 'Expire';

  @override
  String get boApiKeyExpiryNever => 'Jamais';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count jours';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return 'Ce serveur plafonne les clés à $count jours.';
  }

  @override
  String get boApiKeyAdmin => 'Accès administrateur';

  @override
  String get boApiKeyAdminHint =>
      'La clé peut tout faire comme un administrateur. Elle ne peut pas être limitée à des bibliothèques.';

  @override
  String get boApiKeyPermissions => 'Permissions';

  @override
  String get boApiKeyPermissionsHint =>
      'Choisissez ce que la clé peut utiliser. Sans rien, elle peut quand même lire les bibliothèques et les données personnelles.';

  @override
  String get boApiKeyAdminHasAll =>
      'Une clé d\'administrateur a toutes les permissions.';

  @override
  String get boApiKeyNoGrantable =>
      'Le compte n\'a aucune permission qu\'une clé pourrait porter.';

  @override
  String get boApiKeyLibraries => 'Bibliothèques';

  @override
  String get boApiKeyAllLibraries => 'Toutes les bibliothèques';

  @override
  String get boApiKeyRename => 'Renommer';

  @override
  String get boApiKeyRegenerate => 'Régénérer';

  @override
  String get boApiKeyRegenerateTitle => 'Régénérer cette clé ?';

  @override
  String boApiKeyRegenerateBody(String name) {
    return '\"$name\" reçoit un nouveau secret et l\'ancien cesse de fonctionner tout de suite. Tout ce qui utilise l\'ancien doit être mis à jour.';
  }

  @override
  String get boApiKeyRevoke => 'Révoquer';

  @override
  String get boApiKeyRevokeTitle => 'Révoquer cette clé ?';

  @override
  String boApiKeyRevokeBody(String name) {
    return '\"$name\" cesse de fonctionner tout de suite. Tout ce qui est connecté avec elle est déconnecté.';
  }

  @override
  String get boApiKeyRevoked => 'Clé révoquée';

  @override
  String get boApiKeyRevokeAll => 'Tout révoquer';

  @override
  String get boApiKeyRevokeAllTitle => 'Révoquer toutes les clés ?';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return '$count clés cessent de fonctionner tout de suite. Tout ce qui est connecté avec elles est déconnecté.';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return '$count clés révoquées';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return 'Révoquée le $date';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return 'Expirée le $date';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return 'Expire bientôt, le $date';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return 'Expire le $date';
  }

  @override
  String get boApiKeyNeverExpires => 'N\'expire jamais';

  @override
  String get boApiKeyNeverUsed => 'Jamais utilisée';

  @override
  String boApiKeyLastUsed(String date) {
    return 'Dernière utilisation le $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return 'Dernière utilisation le $date depuis $ip';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return 'Seulement $names';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return 'Créée par $name';
  }

  @override
  String get boApiKeyAdminBadge => 'Admin';

  @override
  String get boApiKeyExpiringBadge => 'Bientôt expirée';

  @override
  String get boApiKeyExpiredBadge => 'Expirée';

  @override
  String get boApiKeyRevokedBadge => 'Révoquée';

  @override
  String get boApiKeyRevealHint =>
      'Copiez-la maintenant ou envoyez-la à l\'autre appareil. Elle ne s\'affiche plus ensuite.';

  @override
  String get boApiKeyCopy => 'Copier la clé';

  @override
  String get boApiKeyCopied => 'Clé copiée';

  @override
  String get boApiKeySignInElsewhere => 'Se connecter sur un autre appareil';

  @override
  String get boApiKeyRevealWarning =>
      'C\'est la seule fois où la clé est affichée. Si vous la perdez, régénérez-la.';

  @override
  String boApiKeyShareDescription(String username) {
    return 'Ouvrez ce lien ou scannez le code QR sur l\'autre appareil pour vous connecter à Absorb en tant que $username avec cette clé.';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return 'Toute personne qui a ce lien peut utiliser la clé \"$name\" jusqu\'à sa révocation.';
  }

  @override
  String get boApiKeyErrorExpiryCap =>
      'Cette durée dépasse ce que ce serveur autorise';

  @override
  String get boApiKeyErrorOwner =>
      'Ce compte ne peut pas avoir de clés pour le moment : il est suspendu ou n\'a pas le droit d\'en créer';

  @override
  String get boApiKeyErrorAdminLibraries =>
      'Une clé d\'administrateur ne peut pas être limitée à des bibliothèques';

  @override
  String get boApiKeyErrorScope =>
      'La clé a demandé plus que ce que possède son propriétaire';

  @override
  String get boApiKeyErrorKeySession =>
      'Les clés ne peuvent pas être gérées depuis une session connectée avec une clé';

  @override
  String get boPasswordSessionTitle => 'Connectez-vous pour continuer';

  @override
  String get boPasswordSessionBody =>
      'BookOrbit ne permet pas à une clé API de faire cela. Connectez-vous une fois et Absorb s\'en souvient pour la prochaine fois.';

  @override
  String get boPasswordSessionSignIn => 'Se connecter';

  @override
  String boPasswordSessionWith(String provider) {
    return 'Se connecter avec $provider';
  }

  @override
  String get boPasswordSessionWrongPassword =>
      'Ce mot de passe n\'a pas fonctionné';

  @override
  String get boPasswordSessionOtherAccount => 'C\'est un autre compte';

  @override
  String get boPasswordSessionFailed => 'Impossible de se connecter';

  @override
  String get boPasswordSessionNoMethods =>
      'Ce serveur n\'a ni mot de passe ni authentification unique pour se connecter';

  @override
  String get boPasswordSessionUsed =>
      'Utilisation de votre connexion par mot de passe';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return 'Utilisation de votre connexion $provider';
  }

  @override
  String get boPasswordSessionNeeded =>
      'Cela demande une connexion par mot de passe';

  @override
  String get coverNotSavedYet =>
      'Touchez Enregistrer pour utiliser cette couverture';

  @override
  String get boApiKeySettingsSaved => 'Paramètres des clés API enregistrés';

  @override
  String get boApiKeySettingsIntro =>
      'Ils s\'appliquent à toutes les clés du serveur.';

  @override
  String get boApiKeySettingsEnabled => 'Autoriser les clés API';

  @override
  String get boApiKeySettingsEnabledHint =>
      'Désactivé, toutes les clés sont refusées sans qu\'aucune soit révoquée, et aucune nouvelle ne peut être créée';

  @override
  String get boApiKeySettingsMaxLifetime => 'Durée maximale';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      'Les clés nouvelles et régénérées ne peuvent pas durer plus longtemps. Les clés existantes gardent leur expiration.';

  @override
  String get boApiKeySettingsNoLimit => 'Aucune limite';

  @override
  String get boApiKeySettingsCustom => 'Autre';

  @override
  String get boApiKeySettingsCustomDays => 'Jours';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return 'Entre 1 et $max jours';
  }

  @override
  String get boUserKeyLink => 'Lien de connexion avec une clé API';

  @override
  String get boUserKeyLinkSubtitle =>
      'Crée une clé avec tout ce que cette personne possède et affiche un code QR qui la connecte à Absorb';

  @override
  String get boApiKeyLinkName => 'Connexion à Absorb';

  @override
  String boApiKeyLinkFor(String name) {
    return 'Lien de connexion pour $name';
  }

  @override
  String get tvSignInTitle => 'Connectez-vous depuis votre téléphone';

  @override
  String get tvSignInStep1 =>
      'Pointez l\'appareil photo de votre téléphone vers ce code';

  @override
  String get tvSignInStep2 =>
      'Touchez \"Open in Absorb\", puis \"Connecter la TV\"';

  @override
  String get tvSignInNeedsPhone =>
      'Absorb sur votre téléphone doit être connecté, sur le même Wi-Fi que cette TV.';

  @override
  String get tvSignInHere => 'Se connecter sur la TV à la place';

  @override
  String get tvSignInNoNetwork =>
      'Cette TV n\'est pas sur un réseau. Connectez-la au Wi-Fi pour vous connecter depuis votre téléphone.';

  @override
  String get tvSignInRetry => 'Réessayer';

  @override
  String get tvHomeEmpty =>
      'Rien à continuer pour l\'instant. Trouvez quelque chose dans Bibliothèque ou Rechercher, et cela apparaîtra ici.';

  @override
  String get signInTvTitle => 'Connecter votre TV';

  @override
  String get signInTvKeyNote =>
      'La TV reçoit sa propre clé API nommée Absorb TV. Vous pourrez la retirer plus tard dans Clés API.';

  @override
  String get signInTvPasswordNote =>
      'Saisissez votre mot de passe pour connecter la TV. Il va directement à la TV et n\'est pas conservé sur ce téléphone.';

  @override
  String get signInTvSameKeyNote =>
      'The TV signs in with the same key as this phone.';

  @override
  String get signInTvButton => 'Connecter la TV';

  @override
  String get signInTvDone => 'Votre TV est connectée';

  @override
  String get signInTvNotSignedIn =>
      'Connectez-vous d\'abord sur ce téléphone, puis scannez à nouveau le code sur la TV.';

  @override
  String get signInTvRefused =>
      'La TV a refusé. Scannez à nouveau le code sur la TV.';

  @override
  String get signInTvBusy => 'La TV est déjà en train de se connecter';

  @override
  String get signInTvNoAnswer => 'La TV n\'a pas répondu';

  @override
  String get signInTvUnreachable =>
      'Impossible de joindre la TV. Vérifiez que ce téléphone est sur le même Wi-Fi.';

  @override
  String get signInTvFailed => 'La TV n\'a pas pu se connecter';

  @override
  String get signInTvKeyFailed => 'Impossible de créer une clé pour la TV';

  @override
  String get signInTvKeyName => 'Absorb TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server en tant que $username';
  }

  @override
  String get tvHome => 'Accueil';

  @override
  String get tvLibrary => 'Bibliothèque';

  @override
  String get tvSearch => 'Rechercher';

  @override
  String get tvLibraries => 'Bibliothèques';

  @override
  String get tvSortAdded => 'Ajoutés récemment';

  @override
  String get tvSortTitle => 'Titre';

  @override
  String get tvSortAuthor => 'Auteur';

  @override
  String get tvSortListened => 'Écoutés récemment';

  @override
  String get tvNothingHere => 'Rien ici';

  @override
  String get tvSearchHint => 'Rechercher dans cette bibliothèque';

  @override
  String get tvPlay => 'Lire';

  @override
  String get tvContinue => 'Continuer';

  @override
  String get tvNoAudio => 'Pas d\'audio';

  @override
  String get tvSignedInAs => 'Connecté';

  @override
  String get tvSignOut => 'Se déconnecter';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count livres',
      one: '1 livre',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => 'Maintenez OK pour ouvrir';

  @override
  String get tvStartOver => 'Recommencer';

  @override
  String get tvFinished => 'Terminé';

  @override
  String tvNarratedBy(String name) {
    return 'Narré par $name';
  }

  @override
  String tvTimeLeft(String time) {
    return '$time restantes';
  }

  @override
  String get tvNightMode => 'Mode nuit';

  @override
  String get tvAccounts => 'Comptes';

  @override
  String get tvLayoutHint =>
      'Maintenez OK pour prendre un bouton, déplacez-le avec haut et bas, puis appuyez sur OK pour le poser';

  @override
  String get tvRead => 'Lire';

  @override
  String get tvOpenInReader => 'Open in reader';

  @override
  String get tvRefreshed => 'À jour avec le serveur';

  @override
  String get tvStop => 'Arrêter';

  @override
  String tvSignOutQuestion(String name) {
    return 'Déconnecter $name sur cette TV ?';
  }

  @override
  String get tvBooks => 'Livres';

  @override
  String get tvLists => 'Listes';

  @override
  String get tvMoreInSeries => 'Plus dans la série';

  @override
  String get tvPlayback => 'Lecture';

  @override
  String tvSkipBack(int seconds) {
    return 'Reculer de $seconds s';
  }

  @override
  String tvSkipForward(int seconds) {
    return 'Avancer de $seconds s';
  }

  @override
  String get tvSleep => 'Veille';

  @override
  String get tvRewindOff => 'Pas de rembobinage à la reprise';

  @override
  String get tvAutoSleepOn => 'Minuteur de veille automatique activé';

  @override
  String get tvAutoSleepOff => 'Minuteur de veille automatique désactivé';

  @override
  String get tvAutoNightOff => 'Pas de mode nuit avec le minuteur de veille';

  @override
  String get tvAutoNightHint =>
      'Quand un minuteur de veille tourne, le mode nuit s\'active si la télécommande n\'a pas bougé pendant ce temps.';

  @override
  String tvDefaultSpeed(String speed) {
    return 'Vitesse ${speed}x pour les nouveaux livres';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return 'Rembobiner de $seconds s à la reprise';
  }

  @override
  String tvSleepDefault(int minutes) {
    return 'Minuteur de veille de $minutes min';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return 'À partir de $time';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return 'Jusqu\'à $time';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return 'Mode nuit après $minutes min';
  }

  @override
  String get tvLoginTitle => 'Se connecter sur cette TV';

  @override
  String get tvLoginServerHint =>
      'Adresse du serveur, comme 192.168.1.10:13378';

  @override
  String get tvLoginUsername => 'Nom d\'utilisateur';

  @override
  String get tvLoginFillIn =>
      'Saisissez l\'adresse du serveur et votre nom d\'utilisateur';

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
  String get tvPodcastDetails => 'Détails du podcast';

  @override
  String get settingsGroupSpeed => 'Vitesse';

  @override
  String get settingsGroupSkipping => 'Sauts';

  @override
  String get settingsGroupRewind => 'Rembobinage à la reprise';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x, reculer de $back s, avancer de $forward s';
  }

  @override
  String get settingsGroupApp => 'App';

  @override
  String get settingsGroupLook => 'Apparence';

  @override
  String get settingsGroupColor => 'Couleur';

  @override
  String get settingsGroupCoversAndText => 'Couvertures et texte';

  @override
  String get settingsGroupGoals => 'Objectifs';

  @override
  String get settingsGroupCharts => 'Graphiques';

  @override
  String get settingsGroupPlayer => 'Lecteur';

  @override
  String get settingsGroupQueue => 'File d\'attente';

  @override
  String get settingsGroupLockScreen => 'Notification et écran de verrouillage';

  @override
  String get settingsGroupSorting => 'Tri';

  @override
  String get settingsGroupSleepTriggers => 'Secouer et boutons';

  @override
  String get settingsGroupSleepEnd => 'Quand le minuteur se termine';

  @override
  String get settingsGroupSleepSchedule => 'Planification';

  @override
  String get settingsGroupDownloading => 'Téléchargement';

  @override
  String get settingsGroupAutoDownloads => 'Téléchargements automatiques';

  @override
  String get settingsGroupStorage => 'Stockage';

  @override
  String get settingsGroupBrowsing => 'Navigation';

  @override
  String get settingsGroupBadges => 'Badges et boutons';

  @override
  String get settingsGroupLibraries => 'Bibliothèques';

  @override
  String get settingsGroupHelp => 'Aide';

  @override
  String get settingsGroupContact => 'Nous contacter';

  @override
  String get settingsGroupLogs => 'Logs';

  @override
  String get settingsGroupConnection => 'Connexion';

  @override
  String get settingsGroupTools => 'Outils';

  @override
  String get trueCoverColorsLabel => 'Vraies couleurs des couvertures';

  @override
  String get trueCoverColorsSubtitle =>
      'Garder la couleur de chaque livre proche de sa couverture au lieu de l\'adoucir';

  @override
  String get sectionGeneral => 'Général';

  @override
  String get settingsGroupGlow => 'Halo';

  @override
  String get settingsGroupStyle => 'Style';

  @override
  String get settingsGroupPlayerCard => 'Carte du lecteur';

  @override
  String get settingsClassicWording => 'Termes classiques';

  @override
  String get settingsClassicWordingOnSubtitle =>
      'Utilise \"Play\", \"Now Playing\", \"Finished\"';

  @override
  String get settingsClassicWordingOffSubtitle =>
      'Utilise \"Absorb\", \"Lecture\", \"Entièrement absorbé\"';

  @override
  String get settingsLockRotation => 'Verrouiller la rotation';

  @override
  String get settingsLockRotationOnSubtitle => 'L\'écran reste en portrait';

  @override
  String get settingsLockRotationOffSubtitle =>
      'L\'écran peut pivoter avec l\'appareil';

  @override
  String get settingsDuckInterruptions =>
      'Baisser le son lors des brèves interruptions';

  @override
  String get settingsDuckInterruptionsOnSubtitle =>
      'Les notifications et annonces baissent le volume au lieu de mettre en pause';

  @override
  String get settingsDuckInterruptionsOffSubtitle =>
      'Les notifications et annonces mettent la lecture en pause';

  @override
  String get settingsAutoDownloadSeries => 'Téléchargement auto des séries';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle =>
      'Commencer un livre d\'une série garde les livres suivants téléchargés';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle =>
      'Activez vous-même le téléchargement des séries depuis le menu de la série';

  @override
  String get settingsAutoDownloadShows => 'Auto-download podcasts';

  @override
  String get settingsAutoDownloadShowsOnSubtitle =>
      'Starting an episode keeps that podcast\'s next episodes downloaded';

  @override
  String get settingsAutoDownloadShowsOffSubtitle =>
      'Turn on downloads yourself from each podcast\'s episode list';

  @override
  String get backgroundLabel => 'Arrière-plan';

  @override
  String get expressiveShapesLabel => 'Formes expressives';

  @override
  String get expressiveShapesOnSubtitle =>
      'Formes plus arrondies qui s\'écrasent quand on appuie';

  @override
  String get expressiveShapesOffSubtitle => 'Boutons et formes standard';

  @override
  String get backgroundPlain => 'Uni';

  @override
  String get glowStrengthLabel => 'Intensité du halo';

  @override
  String get appColorLabel => 'Couleur de l\'app';

  @override
  String get appColorSoftCover => 'Couverture adoucie';

  @override
  String get appColorTrueCover => 'Couverture fidèle';

  @override
  String get appColorMine => 'Ma couleur';

  @override
  String get appColorSoftCoverDescription =>
      'Suit la couverture du livre en cours de lecture, atténuée';

  @override
  String get appColorTrueCoverDescription =>
      'Suit la couverture du livre en cours de lecture, proche de sa vraie couleur';

  @override
  String get appColorMineDescription =>
      'Une couleur que vous choisissez, quoi qu\'il y ait en lecture';

  @override
  String get appColorCover => 'Couverture';

  @override
  String get appColorCoverDescription =>
      'Suit la couverture du livre en cours de lecture. L\'intensité du tonal règle la part de sa couleur affichée';

  @override
  String get bookDockJoinTitle => 'Nouveau livre ou un que vous avez ?';

  @override
  String get bookDockJoinHint =>
      'Ajouter à un livre que vous avez place ce fichier dans le dossier de ce livre comme un autre format.';

  @override
  String get bookDockJoinNewBook => 'Ajouter comme nouveau livre';

  @override
  String get bookDockJoinSameIsbn => 'Même ISBN';

  @override
  String get bookDockJoinSameTitle => 'Même titre et même auteur';

  @override
  String get bookDockJoinLooksSame => 'Semble être le même livre';

  @override
  String bookDockJoinSearch(String library) {
    return 'Chercher dans $library';
  }

  @override
  String get bookDockJoinSearchFailed =>
      'Impossible de chercher dans cette bibliothèque';

  @override
  String get bookDockJoinNoMatch => 'Aucun livre ne correspond';

  @override
  String bookDockJoined(String title) {
    return 'Ajouté à $title comme autre format';
  }

  @override
  String get breqHoldForReview => 'Garder pour vérification';

  @override
  String get breqHoldForReviewHint =>
      'Attendre votre vérification au lieu d\'aller directement dans la bibliothèque';

  @override
  String get breqGrabbedHeld =>
      'Téléchargement lancé. Il attendra votre vérification';

  @override
  String get boSettingsSaved => 'Paramètres enregistrés';

  @override
  String get boDestinationNone => 'Aucune';

  @override
  String get boDestinationPick => 'Choisir une bibliothèque';

  @override
  String get boReqSettingsTitle => 'Paramètres des demandes';

  @override
  String get boReqSettingsSubtitle =>
      'Téléchargement, vérification et destination des demandes';

  @override
  String get boReqAutoSection => 'Téléchargement sans demander';

  @override
  String get boReqAutoGrab => 'Télécharger sans demander';

  @override
  String get boReqAutoGrabHint =>
      'Pour une demande approuvée, BookOrbit télécharge la meilleure version qu\'il trouve, sans que personne la choisisse';

  @override
  String boReqAutoGrabScore(int score) {
    return 'Score minimal pour télécharger : $score';
  }

  @override
  String get boReqAutoRetry => 'Essayer la version suivante en cas d\'échec';

  @override
  String boReqAttempts(int count) {
    return 'Essais par demande : $count';
  }

  @override
  String get boReqSearchSection => 'Nouvelle recherche';

  @override
  String get boReqAutoSearch => 'Continuer à chercher quand rien n\'est trouvé';

  @override
  String get boReqAutoSearchHint =>
      'Ne fait rien si \"Télécharger sans demander\" est désactivé';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours heures',
      one: 'heures',
    );
    return 'Chercher à nouveau toutes les $_temp0';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days jours',
      one: '1 jour',
    );
    return 'Arrêter de chercher après $_temp0';
  }

  @override
  String get boReqVerifySection => 'Vérification d\'un téléchargement';

  @override
  String get boReqVerify =>
      'Vérifier les téléchargements par rapport à la demande';

  @override
  String get boReqVerifyHint =>
      'Une mauvaise correspondance attend dans Book Dock au lieu d\'aller dans la bibliothèque';

  @override
  String boReqVerifyThreshold(int percent) {
    return 'Correspondance nécessaire pour l\'ajouter : $percent %';
  }

  @override
  String get boReqFormatsSection => 'Un téléchargement avec plusieurs formats';

  @override
  String get boReqFormatsAll => 'Garder tous les formats';

  @override
  String get boReqFormatsPreferred => 'Garder seulement le format préféré';

  @override
  String get boReqDestSection => 'Destination des demandes';

  @override
  String get boReqDestHint =>
      'Utilisée quand personne ne choisit de bibliothèque pour une demande';

  @override
  String get boReqDestEbooks => 'eBooks';

  @override
  String get boReqDestAudiobooks => 'Livres audio';

  @override
  String get boReqProfilesNote =>
      'Les profils de version se règlent sur la page web de BookOrbit.';

  @override
  String get boDockSettingsTitle => 'Paramètres de Book Dock';

  @override
  String get boDockSettingsSubtitle =>
      'Ce qui arrive à un fichier quand il atterrit dans Book Dock';

  @override
  String get boDockPaused => 'Mettre Book Dock en pause';

  @override
  String get boDockPausedHint =>
      'Arrête la prise en charge et l\'ajout de fichiers jusqu\'à ce que vous le désactiviez';

  @override
  String get boDockFolder => 'Dossier sur le serveur';

  @override
  String get boDockLookUp => 'Rechercher les détails en ligne';

  @override
  String get boDockLookUpHint =>
      'Recherche les détails d\'un fichier à son arrivée';

  @override
  String get boDockAutoSection => 'Ajout à une bibliothèque sans demander';

  @override
  String get boDockAutoFile =>
      'Ajouter les bonnes correspondances sans demander';

  @override
  String get boDockAutoFileHint =>
      'Désactivé, chaque fichier attend dans Book Dock jusqu\'à ce que vous l\'ajoutiez';

  @override
  String boDockAutoThreshold(int percent) {
    return 'Correspondance nécessaire : $percent %';
  }

  @override
  String get boDockAutoLibrary =>
      'Bibliothèque pour les fichiers sans destination';

  @override
  String get boDockAutoLibraryNone => 'Aucune, ils vous attendent';

  @override
  String get boDockModeSection => 'Détails à utiliser';

  @override
  String get boDockModeSafe =>
      'D\'abord les détails trouvés, ceux du fichier pour le reste';

  @override
  String get boDockModeFound => 'Seulement les détails trouvés en ligne';

  @override
  String get boDockModeFile => 'Seulement les détails du fichier';

  @override
  String get boDockModeFileHint =>
      'Ajoute chaque fichier prêt, quelle que soit sa correspondance';

  @override
  String get boDockUnsortedSection => 'Fichiers sans bibliothèque';

  @override
  String get boDockAutoJoin => 'Ajouter à un livre correspondant';

  @override
  String get boDockAutoJoinHint =>
      'Seulement quand ils partagent un ISBN, un ASIN ou un identifiant de fournisseur. Le titre et l\'auteur seuls ne comptent jamais.';

  @override
  String get boDockKeepOriginal => 'Garder le fichier d\'origine';

  @override
  String get boDockKeepOriginalHint =>
      'Laisse le fichier dans le dossier de Book Dock, pour un client de téléchargement qui le partage encore';

  @override
  String get upcomingReleasesBulkRescanDates => 'Rescanner les dates';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dates vérifiées',
      one: '1 date vérifiée',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return '$count échecs';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => 'Ajouter aux sorties à venir';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajoutés aux sorties à venir',
      one: '1 ajouté aux sorties à venir',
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
  String get deleteFinishedElsewhere => 'Aussi quand terminé ailleurs';

  @override
  String get deleteFinishedElsewhereSubtitle =>
      'Supprimer un téléchargement quand il a été terminé sur le web ou un autre appareil';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count téléchargements terminés ailleurs supprimés',
      one: '1 téléchargement terminé ailleurs supprimé',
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
