// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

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
  String get online => 'Подключен';

  @override
  String get offline => 'Не в сети';

  @override
  String get stillOffline =>
      'Не удается подключиться. Нажмите, чтобы попробовать еще раз.';

  @override
  String get retry => 'Повторить';

  @override
  String get listsNone => 'Нет коллекций или плейлистов';

  @override
  String get listsNoneHint =>
      'Коллекции и плейлисты создаются на вашем сервере Audiobookshelf и появляются здесь.';

  @override
  String get listsLoadFailed => 'Не удалось загрузить ваши списки';

  @override
  String get listsLoadFailedHint =>
      'Absorb не смог достичь вашего сервера для коллекций и плейлистов.';

  @override
  String get listsNoneBookOrbit => 'Нет коллекций или Smart Scopes';

  @override
  String get listsNoneHintBookOrbit =>
      'Коллекции и Smart Scopes сделаны на вашем сервере BookOrbit и отображаются здесь.';

  @override
  String get listsLoadFailedHintBookOrbit =>
      'Absorb не смог связаться с вашим сервером для коллекций и Smart Scope.';

  @override
  String get cancel => 'Отменить';

  @override
  String get delete => 'Удалить';

  @override
  String get remove => 'Убрать';

  @override
  String get save => 'Сохранить';

  @override
  String get done => 'Выполнено';

  @override
  String get edit => 'Править';

  @override
  String get search => 'Поиск';

  @override
  String get apply => 'Применить';

  @override
  String get enable => 'Включить';

  @override
  String get clear => 'Очистить';

  @override
  String get off => 'Выкл';

  @override
  String get disabled => 'Отключено';

  @override
  String get later => 'Позже';

  @override
  String get whatsNewTitle => 'Absorb было обновлено';

  @override
  String whatsNewContent(String version) {
    return 'Теперь ты на $version.';
  }

  @override
  String get whatsNewButton => 'Узнать, что нового';

  @override
  String get whatsNewKeepShowing => 'Показывать после каждого обновления';

  @override
  String get whatsNewKeepShowingHint => 'Снова включить это можно в настройках';

  @override
  String get settingsWhatsNew => 'Показывать, что нового, после обновлений';

  @override
  String get settingsWhatsNewSubtitle =>
      'После обновления Absorb появится окно со ссылкой на примечания к выпуску';

  @override
  String get gotIt => 'Понятно';

  @override
  String get betaLoggingTitle => 'Журналы включены';

  @override
  String get betaLoggingContent =>
      'Это бета-версия, поэтому Absorb теперь ведёт журналы, чтобы легче находить проблемы. Они остаются на этом устройстве, пока вы ими не поделитесь.\n\nОтправить их или выключить можно в настройках, в разделе «Проблемы и поддержка». Если выключить, в следующих бета-версиях они останутся выключенными.';

  @override
  String get preview => 'Предпросмотр';

  @override
  String get or => 'или';

  @override
  String get file => 'Файл';

  @override
  String get more => 'Больше';

  @override
  String get unknown => 'Неизвестно';

  @override
  String get untitled => 'Без названия';

  @override
  String get noThanks => 'Нет, спасибо';

  @override
  String get stay => 'Остаться';

  @override
  String get homeTitle => 'Главная';

  @override
  String get continueListening => 'Продолжить Слушать';

  @override
  String get continueReading => 'Продолжить чтение';

  @override
  String get continueSeries => 'Продолжить Серию';

  @override
  String get recentlyAdded => 'Недавно Добавлено';

  @override
  String get listenAgain => 'Послушать Ещё Раз';

  @override
  String get discover => 'Подборка';

  @override
  String get newEpisodes => 'Новые Выпуски';

  @override
  String get downloads => 'Сохраненные';

  @override
  String get noDownloadedBooks => 'Нет загруженных книг';

  @override
  String get yourLibraryIsEmpty => 'Ваша библиотека пуста';

  @override
  String get downloadBooksWhileOnline =>
      'Скачивать книги пока в сети, чтобы слушать офлайн';

  @override
  String get customizeHome => 'Настроить Главную';

  @override
  String get dragToReorderTapEye =>
      'Перетащи для сортировки, нажми на глаза, чтобы показать/скрыть';

  @override
  String get loginTagline => 'Начать Поглощение';

  @override
  String get loginConnectToServer => 'Подключиться к вашему серверу';

  @override
  String get loginServerAddress => 'Адрес сервера';

  @override
  String get loginServerHint => 'my.server.com';

  @override
  String get loginServerHelper =>
      'IP:port тоже работает (например 192.168.1.5:13378)';

  @override
  String get loginCouldNotReachServer => 'Не удалось подключиться к серверу';

  @override
  String get loginAdvanced => 'Расширенные';

  @override
  String get loginCustomHttpHeaders => 'Пользовательские HTTP-заголовки';

  @override
  String get loginCustomHeadersDescription =>
      'Для Cloudflare туннелей или обратных прокси для которых требуются дополнительные заголовки. Добавьте заголовки перед введением URL вашего сервера.';

  @override
  String get loginHeaderName => 'Имя заголовка';

  @override
  String get loginHeaderValue => 'Значение';

  @override
  String get loginAddHeader => 'Добавить заголовок';

  @override
  String get loginSelfSignedCertificates => 'Самоподписанные сертификаты';

  @override
  String get loginTrustAllCertificates =>
      'Доверять всем сертификатам (для самоподписанных / пользовательских настроек ЦС)';

  @override
  String get loginApiKey => 'Ключ API';

  @override
  String get loginApiKeyDescription =>
      'Использовать созданный администратором API ключ вместо имени пользователя/пароля. Полезно при сбое обновления токена для вашей учетной записи.';

  @override
  String get loginWaitingForSso => 'Ожидаем SSO...';

  @override
  String get loginRedirectUri => 'Редирект URI: absorb://oauth';

  @override
  String get loginOrSignInManually => 'или войти вручную';

  @override
  String get loginUsername => 'Логин';

  @override
  String get loginUsernameRequired => 'Пожалуйста, введите логин';

  @override
  String get loginPassword => 'Пароль';

  @override
  String get loginSignIn => 'Войти';

  @override
  String loginSignInAs(String username) {
    return 'Войти как $username?';
  }

  @override
  String get loginSignInToServer => 'Войти на этот сервер?';

  @override
  String loginSignedInAs(String username) {
    return 'Вы вошли как $username.';
  }

  @override
  String get adminCreateSetupFile => 'Поделиться входом';

  @override
  String adminSetupFileDescription(String username) {
    return 'Создает приватную ссылку для $username, которая работает только в приложении Absorb.';
  }

  @override
  String get adminSetupFileServerUrl =>
      'URL сервера, который будет использовать новый пользователь';

  @override
  String get adminSetupFileNoteWithHeaders =>
      'Выделенный ключ API и пользовательские заголовки будут включены, чтобы они могли получить доступ к серверу. Считайте ссылку, как пароль.';

  @override
  String get adminSetupFileNote =>
      'Выделенный ключ API будет включен. Считать ссылку, как пароль.';

  @override
  String get adminSetupFileCreate => 'Создать ссылку';

  @override
  String get adminSetupFileSaveTitle => 'Сохранить конфигурационный файл';

  @override
  String get adminSetupFileKeyError =>
      'Не удалось создать ключ API для этого пользователя';

  @override
  String adminSetupFileSaved(String username) {
    return 'Файл настройки для $username сохранен';
  }

  @override
  String adminSetupFileFailed(String error) {
    return 'Не удалось войти: $error';
  }

  @override
  String get setupLinkShareTitle => 'Поделиться входом';

  @override
  String setupLinkShareDescription(String username) {
    return 'Отправьте эту приватную ссылку или отсканируйте QR-код, чтобы войти как $username.';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return 'Любой пользователь по этой ссылке может войти как $username. Считайте это как пароль.';
  }

  @override
  String get setupLinkShare => 'Поделиться ссылкой';

  @override
  String get setupLinkCopy => 'Копировать ссылку';

  @override
  String get setupLinkCopied => 'Ссылка для входа скопирована';

  @override
  String get setupLinkSaveFile => 'Сохранить файл настроек';

  @override
  String get setupLinkQrError =>
      'Эта ссылка слишком большая для QR-кода. Поделитесь ссылкой.';

  @override
  String setupLinkShareSubject(String username) {
    return 'Absorb вход для $username';
  }

  @override
  String get setupLinkConfirmTitle => 'Войти с этой ссылкой?';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return 'Войдите в $server как $username? Продолжайте только если вы доверяете этой ссылке.';
  }

  @override
  String get setupLinkInvalid =>
      'Эта ссылка на вход недействительна или неполная';

  @override
  String get setupLinkSigningIn => 'Проверка ссылки для входа...';

  @override
  String get loginPlayDownloads => 'Воспроизвести загрузки';

  @override
  String signedOutDownloadsNote(String username) {
    return 'Вы вышли. Всё, что вы слушаете здесь, синхронизируется с $username , когда вы снова войдете.';
  }

  @override
  String get loginPasteLink => 'Вставить ссылку для входа';

  @override
  String get loginPasteLinkHelp =>
      'Вставьте полученную вами ссылку для входа. Считайте ее паролем.';

  @override
  String get loginFailed => 'Не удалось войти';

  @override
  String get loginSsoFailed => 'Вход по SSO не удался или был отменен';

  @override
  String get loginSsoAuthFailed =>
      'Ошибка аутентификации SSO. Пожалуйста, попробуй еще раз.';

  @override
  String get loginRestoreFromBackup => 'Импорт';

  @override
  String get loginInvalidBackupFile => 'Недопустимый файл резервной копии';

  @override
  String get loginRestoreBackupTitle => 'Восстановить бэкап?';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return 'Это восстановит все настройки и $count сохраненный(х) аккаунт(а/ов). Вы будете автоматически авторизованы.';
  }

  @override
  String get loginRestoreBackupNoAccounts =>
      'Будут восстановлены все настройки. Учетные записи не были включены в эту резервную копию.';

  @override
  String get loginRestore => 'Восстановить';

  @override
  String loginRestoredAndSignedIn(String username) {
    return 'Восстановлены настройки и авторизованы как $username';
  }

  @override
  String get loginSessionExpired =>
      'Настройки восстановлены. Сессия истекла - войдите, чтобы продолжить.';

  @override
  String get loginSettingsRestored => 'Настройки восстановлены';

  @override
  String loginRestoreFailed(String error) {
    return 'Ошибка восстановления: $error';
  }

  @override
  String get loginSavedAccounts => 'сохранённые аккаунты';

  @override
  String get libraryTitle => 'Библиотека';

  @override
  String get librarySearchBooksHint => 'Поиск книг, серий, авторов, чтецов...';

  @override
  String get librarySearchShowsHint => 'Поиск Шоу и Выпусков...';

  @override
  String get libraryTabLibrary => 'Библиотека';

  @override
  String get libraryTabSeries => 'Серии';

  @override
  String get libraryTabAuthors => 'Авторы';

  @override
  String get libraryTabNarrators => 'Чтецы';

  @override
  String get libraryNoBooks => 'Книги не найдены';

  @override
  String get libraryNoUnfinishedBooks => 'Нет не прослушанных книг';

  @override
  String get libraryNoBooksInProgress => 'Нет начатых книг';

  @override
  String get libraryNoFinishedBooks => 'Нет прослушанных книг';

  @override
  String get libraryAllBooksStarted => 'Все книги начаты';

  @override
  String get libraryNoDownloadedBooks => 'Нет скачанных книг';

  @override
  String get libraryNoSeriesFound => 'Серии не найдены';

  @override
  String get libraryNoBooksWithEbooks => 'Нет книг с eBook';

  @override
  String get libraryNoBooksMissingMetadata => 'Нет книг без этих метаданных';

  @override
  String get libraryNoItemsMatchingFilter =>
      'Нет элементов, соответствующих этому фильтру';

  @override
  String libraryNoBooksInGenre(String genre) {
    return 'Нет книг с жанром \"$genre\"';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return 'Нет книг с тегом \"$tag\"';
  }

  @override
  String get libraryClearFilter => 'Сбросить фильтр';

  @override
  String get libraryNoAuthorsFound => 'Авторы не найдены';

  @override
  String get libraryNoNarratorsFound => 'Чтецы не найдены';

  @override
  String get libraryNoResults => 'Результаты не найдены';

  @override
  String get librarySearchBooks => 'Книги';

  @override
  String get librarySearchShows => 'Шоу';

  @override
  String get librarySearchEpisodes => 'Выпуски';

  @override
  String get librarySearchSeries => 'Серии';

  @override
  String get librarySearchAuthors => 'Авторы';

  @override
  String get librarySearchTags => 'Теги';

  @override
  String get librarySearchGenres => 'Жанры';

  @override
  String librarySeriesCount(int count) {
    return '$count серии';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count авторы';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count чтецы';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '$loaded/$total книги';
  }

  @override
  String get sort => 'Сортировка';

  @override
  String get filter => 'Фильтр';

  @override
  String get libraryViewGrid => 'Сетка';

  @override
  String get libraryViewList => 'Список';

  @override
  String get filterActive => 'Фильтр ●';

  @override
  String get name => 'Название';

  @override
  String get title => 'Название';

  @override
  String get author => 'Автор';

  @override
  String get dateAdded => 'Дата добавления';

  @override
  String get numberOfBooks => 'Количество книг';

  @override
  String get sortTotalDuration => 'Общее время';

  @override
  String get sortLastBookAdded => 'Последняя добавленная книга';

  @override
  String get sortLastBookUpdated => 'Последняя обновленная книга';

  @override
  String get publishedYear => 'Год публикации';

  @override
  String get duration => 'Длительность';

  @override
  String get random => 'Случайно';

  @override
  String get collapseSeries => 'Свернуть серии';

  @override
  String get notFinished => 'Не Прослушано';

  @override
  String get inProgress => 'В процессе';

  @override
  String get filterFinished => 'Прослушано';

  @override
  String get notStarted => 'Не начато';

  @override
  String get downloaded => 'Скачано';

  @override
  String get hasEbook => 'Имеет eBook';

  @override
  String get noEbook => 'Без eBook';

  @override
  String get hasSupplementaryEbook => 'С дополнительным eBook';

  @override
  String get noSupplementaryEbook => 'Без дополнительным eBook';

  @override
  String get noSeries => 'Без серии';

  @override
  String get publishedDecade => 'Десятилетие';

  @override
  String get tracks => 'Треки';

  @override
  String get noTracks => 'Нет треков';

  @override
  String get singleTrack => 'Один трек';

  @override
  String get multipleTracks => 'Несколько треков';

  @override
  String get abridged => 'Сокращено';

  @override
  String get issues => 'Вопросы';

  @override
  String get rssFeedOpen => 'Открытый RSS канал';

  @override
  String get explicitContent => 'Ненорм. лексика';

  @override
  String get missingMetadata => 'Отсутствуют метаданные';

  @override
  String get genre => 'Жанр';

  @override
  String get tag => 'Тег';

  @override
  String get clearFilter => 'Очистить фильтр';

  @override
  String get noGenresFound => 'Жанры не найдены';

  @override
  String get noTagsFound => 'Теги не найдены';

  @override
  String get asc => 'ВОЗР';

  @override
  String get desc => 'УБЫВ';

  @override
  String get fileSize => 'Размер файла';

  @override
  String get lastUpdated => 'Последнее обновление';

  @override
  String get fileCreated => 'Файл создан';

  @override
  String get lastModified => 'Последнее изменение';

  @override
  String get authorFirstLast => 'Автор (Имя Фамилия)';

  @override
  String get authorLastFirst => 'Автор (Фамилия, Имя)';

  @override
  String get progressSort => 'Прогресс';

  @override
  String get dateStarted => 'Дата начала';

  @override
  String get dateFinished => 'Дата завершения прослушивание';

  @override
  String get episodeCount => 'Число выпусков';

  @override
  String get sequence => 'Последовательность серии';

  @override
  String get absorbingTitle => 'Поглощение';

  @override
  String get absorbingStop => 'Стоп';

  @override
  String get absorbingManageQueue => 'Управление очередью';

  @override
  String get absorbingPanelPin => 'Держать открытой рядом с плеером';

  @override
  String get absorbingPanelUnpin => 'Показывать поверх плеера';

  @override
  String get miniPlayer => 'Мини-плеер';

  @override
  String get fullScreenWindow => 'Во весь экран';

  @override
  String get fullScreenLeave => 'Выйти из полноэкранного режима';

  @override
  String get miniPlayerBack => 'Вернуться в Absorb';

  @override
  String get desktopAbsorbingQueueHint =>
      'Выберите «Добавить в Поглощение» у книги или выпуска, чтобы они появились здесь. Элементы воспроизводятся в этом порядке.';

  @override
  String get desktopUnknownAuthor => 'Неизвестный автор';

  @override
  String get desktopMute => 'Выключить звук';

  @override
  String get desktopUnmute => 'Включить звук';

  @override
  String desktopVolumePercent(int percent) {
    return 'Громкость $percent процентов';
  }

  @override
  String get desktopReplaceCovers => 'Заменить обложки';

  @override
  String get desktopReplaceDetails => 'Заменить сведения';

  @override
  String get workspaceAccount => 'Аккаунт';

  @override
  String get workspaceDeselect => 'Снять выбор';

  @override
  String get workspaceSmallerCovers => 'Обложки меньше';

  @override
  String get workspaceBiggerCovers => 'Обложки больше';

  @override
  String get workspaceKeepSidebarOpen => 'Не сворачивать боковую панель';

  @override
  String get workspaceUnpinSidebar => 'Открепить боковую панель';

  @override
  String get workspaceSmartScope => 'Smart Scope';

  @override
  String get absorbingDone => 'Готово';

  @override
  String get absorbingNoDownloadedEpisodes => 'Нет скачанных выпусков';

  @override
  String get absorbingNoDownloadedBooks => 'Нет скачанных книг';

  @override
  String get absorbingNothingPlayingYet => 'Пока ничего не играет';

  @override
  String get absorbingNothingAbsorbingYet => 'Пока ничего не поглощается';

  @override
  String get absorbingDownloadEpisodesToListen =>
      'Скачать выпуски для прослушивания офлайн';

  @override
  String get absorbingDownloadBooksToListen =>
      'Скачать книги для прослушивания офлайн';

  @override
  String get absorbingStartEpisodeFromShows => 'Начать эпизод на вкладке «Шоу»';

  @override
  String get absorbingStartBookFromLibrary =>
      'Начать книгу на вкладке «Библиотека»';

  @override
  String get carModeTitle => 'Режим \"Авто\"';

  @override
  String get carModeNoBookLoaded => 'Нет загруженных книг';

  @override
  String get carModeBookLabel => 'Книга';

  @override
  String get carModeChapterLabel => 'Глава';

  @override
  String get carModeBookmarkDefault => 'Закладка';

  @override
  String get carModeBookmarkAdded => 'Закладка добавлена';

  @override
  String get downloadsTitle => 'Сохраненные';

  @override
  String get downloadsCancelSelection => 'Отменить загрузку';

  @override
  String get downloadsSelect => 'Выберите';

  @override
  String get downloadsNoDownloads => 'Нет загрузок';

  @override
  String get downloadsDownloading => 'Идёт загрузка';

  @override
  String get downloadsQueued => 'Очередь';

  @override
  String get downloadsCompleted => 'Завершено';

  @override
  String get downloadsEbooks => 'Ebooks';

  @override
  String get downloadsWaiting => 'Подождите...';

  @override
  String get downloadsCancel => 'Отменить';

  @override
  String get downloadsDelete => 'Удалить';

  @override
  String downloadsDeleteCount(int count) {
    return 'Удалить $count загрузку(ок)?';
  }

  @override
  String get downloadsFreeUpSpace => 'Освободить место';

  @override
  String get downloadsPickFinished => 'Прослушано';

  @override
  String get downloadsPickUnopened => 'Не открывались месяц';

  @override
  String get downloadsPickLarge => 'Больше 500 МБ';

  @override
  String get downloadsDeleteContent => 'Загруженные файлы будут удалены.';

  @override
  String downloadsDeletedCount(int count) {
    return 'Удалено $count загрузка(ок)';
  }

  @override
  String get downloadsRemoveTitle => 'Удалить из загруженных?';

  @override
  String downloadsRemoveContent(String title) {
    return 'Удалить \"$title\" из памяти?';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '\"$title\" удалено';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return 'Не удалось скачать \"$title\" - один из файлов не на сервере. Попробуйте пересканировать библиотеку.';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return 'Не удалось скачать \"$title\" - Не хватает памяти';
  }

  @override
  String downloadFailedPermission(String title) {
    return '';
  }

  @override
  String downloadFailedGeneric(String title) {
    return 'Не удалось скачать \"$title\"';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '$count выбрано';
  }

  @override
  String get bookmarksTitle => 'Все закладки';

  @override
  String get bookmarksTabBookmarks => 'Закладки';

  @override
  String get bookmarksTabHighlights => 'Выделение';

  @override
  String get highlightOpenInBook => 'Открыть в книге';

  @override
  String get bookmarksTabWords => 'Слова';

  @override
  String get wordsEmpty =>
      'Здесь хранятся слова, которые вы ищете во время чтения.';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторить $count слова',
      many: 'Повторить $count слов',
      few: 'Повторить $count слова',
      one: 'Повторить $count слово',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => 'Повторение слов';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count слова',
      many: 'Осталось $count слов',
      few: 'Осталось $count слова',
      one: 'Осталось $count слово',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => 'Всё повторено';

  @override
  String get wordsShowMeaning => 'Показать значение';

  @override
  String get wordsForgot => 'Не помню';

  @override
  String get wordsGotIt => 'Помню';

  @override
  String get wordsSave => 'Сохранить слово';

  @override
  String get wordsRemoveFromSaved => 'Удалить из сохранённых слов';

  @override
  String wordsRemoved(String word) {
    return 'Удалено: «$word»';
  }

  @override
  String get highlightDeleteAction => 'Удалить выделение';

  @override
  String get highlightDeleted => 'Выделение удалено';

  @override
  String highlightsDeleteCount(int count) {
    return 'Удалить $count выделение(ий)?';
  }

  @override
  String highlightsDeletedCount(int count) {
    return 'Удалено $count выделение(я)';
  }

  @override
  String get quoteShareTitle => 'Поделиться цитатой';

  @override
  String get quoteShareAction => 'Поделиться';

  @override
  String get quoteShareFailed => 'Не удалось создать изображение цитаты';

  @override
  String get quoteShapePortrait => 'Вертикально';

  @override
  String get quoteShapeSquare => 'Квадрат';

  @override
  String get quoteShapeStory => 'История';

  @override
  String get quoteStyleBlur => 'Размытие';

  @override
  String get quoteStyleDim => 'Затемнение';

  @override
  String get quoteStyleNone => 'Обложка';

  @override
  String get quoteTextLight => 'Светлый текст';

  @override
  String get quoteTextDark => 'Темный текст';

  @override
  String get quoteFieldTitle => 'Заголовок';

  @override
  String get quoteFieldDetail => 'Подробности';

  @override
  String get quoteFieldDetailHint =>
      'Автор главы, страницы, который сказал это';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => 'Отменить выбранное';

  @override
  String get bookmarksSortedByNewest => 'Сортировка по последним';

  @override
  String get bookmarksSortedByPosition => 'Сортировка по позиции';

  @override
  String get bookmarksSelect => 'Выберите закладку';

  @override
  String get bookmarksNoBookmarks => 'Закладок пока нет';

  @override
  String get bookmarksSearchHint => 'Поиск закладок';

  @override
  String get bookmarksNoMatches => 'По вашему запросу закладок не найдено';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скачиваются $count книги',
      one: 'Скачивается $count книга',
      many: 'Скачиваются $count книг',
      few: 'Скачиваются $count книги',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => 'Уже загружено';

  @override
  String bookmarksDeleteCount(int count) {
    return 'Удалить $count закладку(ок)?';
  }

  @override
  String get bookmarksDeleteContent => 'Это невозможно отменить.';

  @override
  String bookmarksDeletedCount(int count) {
    return 'Удалено $count закладка(ок)';
  }

  @override
  String get bookmarksJumpTitle => 'Перейти к закладкам?';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '\"$title\" на $position\nв $bookTitle';
  }

  @override
  String get bookmarksJump => 'Перейти';

  @override
  String get bookmarksNotConnected => 'Нет подключения к серверу';

  @override
  String get bookmarksCouldNotLoad => 'Не удается загрузить книгу';

  @override
  String bookmarksSelectedCount(int count) {
    return '$count выбрано';
  }

  @override
  String get statsTitle => 'Ваша Статистика';

  @override
  String get statsCouldNotLoad => 'Не удается загрузить статистику';

  @override
  String get statsTotalListeningTime => 'ОБЩЕЕ ВРЕМЯ ПРОСЛУШИВАНИЯ';

  @override
  String get statsHoursUnit => 'ч';

  @override
  String get statsMinutesUnit => 'м';

  @override
  String get statsSecondsUnit => 'с';

  @override
  String statsDaysOfAudio(String days) {
    return 'Это $days дней звучания';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return 'Это $hours часов звучания';
  }

  @override
  String get statsToday => 'Сегодня';

  @override
  String get statsThisWeek => 'За эту неделю';

  @override
  String get statsThisMonth => 'За этот месяц';

  @override
  String get statsActivity => 'Действия';

  @override
  String get statsCurrentStreak => 'Текущая Серия';

  @override
  String get statsBestStreak => 'Лучшая Серия';

  @override
  String get statsFinished => 'Прослушано';

  @override
  String get statsBooksFinished => 'Книги';

  @override
  String get statsEpisodesFinished => 'Серии';

  @override
  String get statsBooksThisYear => 'Книги в этом году';

  @override
  String get statsEpisodesThisYear => 'Серии в этом году';

  @override
  String get statsRemoveFromYearTitle => 'Удалить за этот год';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return 'Завершенная дата $date останется на сервере. Это только удаляет \"$title\" из вашего Absorb списка книг за этот год.';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return 'Дата завершения останется на сервере. Это только удаляет \"$title\" из твоего Absorb списка \"Книги за этот год\".';
  }

  @override
  String get statsRemovedFromYear => 'Удалено за этот год';

  @override
  String get statsAddBackToYearTitle => 'Добавить к этому году';

  @override
  String statsAddBackToYearBody(String title) {
    return 'Добавить \"$title\" обратно в список Absorb \"Книги за этот год\"?';
  }

  @override
  String get statsAddBack => 'Добавить';

  @override
  String get statsAddedBackToYear => 'Добавлено в этот год';

  @override
  String get statsHiddenFromYear => 'Скрыто за этот год';

  @override
  String get statsNothingHidden => 'Ничего не скрыто';

  @override
  String get settingsCustomizeStats => 'Изменить статистику';

  @override
  String get statsGoalTitle => 'Цель прослушивания';

  @override
  String get statsGoalOff => 'Выкл';

  @override
  String get statsGoalDaily => 'Ежедневно';

  @override
  String get statsGoalWeekly => 'Еженедельно';

  @override
  String get statsGoalMonthly => 'Ежемесячно';

  @override
  String get statsGoalTarget => 'Цель';

  @override
  String get statsGoalEnterTitle => 'Задать цель';

  @override
  String get statsGoalEnterTimeHint => 'Минут или ч:мм';

  @override
  String statsBooksShort(int count) {
    return '$count книг';
  }

  @override
  String get statsBookChallengeTitle => 'Челлендж по чтению';

  @override
  String get statsBookChallengeDesc => 'Книги для завершения в этом году';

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
  String get statsDailyGoal => 'Ежедневная цель';

  @override
  String get statsWeeklyGoal => 'Еженедельная цель';

  @override
  String get statsMonthlyGoal => 'Ежемесячная цель';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done из $target книг';
  }

  @override
  String get statsGoalReached => 'Цель достигнута';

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
  String get statsChartTitle => 'График прослушивания';

  @override
  String get statsChartBar => 'Столб';

  @override
  String get statsChartLine => 'Линия';

  @override
  String get statsChartHeatmap => 'Тепловая карта';

  @override
  String get statsChartDays7 => '7 дней';

  @override
  String get statsChartDays30 => '30 дней';

  @override
  String get statsLast30Days => 'Последние 30 дней';

  @override
  String get statsThisYearTitle => 'Текущий год';

  @override
  String get statsSectionsTitle => 'Разделы';

  @override
  String get statsSectionTimePeriods => 'Временные периоды';

  @override
  String get statsHeatmapLess => 'Меньше';

  @override
  String get statsHeatmapMore => 'Больше';

  @override
  String get statsDayOfWeek => 'В среднем по дням недели';

  @override
  String get statsTimeSavedLabel => 'Сэкономлено по скорости';

  @override
  String statsTimeSavedSince(String date) {
    return 'начиная с $date';
  }

  @override
  String get statsTimeSavedReset => 'Сброс времени сохранён';

  @override
  String get statsTimeSavedResetConfirm =>
      'Сохраненное время начнет подсчет с сегодняшнего дня';

  @override
  String get statsTimeSavedResetDone => 'Время сброшено';

  @override
  String statsOnPaceFor(int count) {
    return 'В соответствии с планом, $count книг';
  }

  @override
  String get statsDaysActive => 'Дней Активности';

  @override
  String get statsDailyAverage => 'В среднем за день';

  @override
  String get statsLast7Days => 'Последние 7 дней';

  @override
  String get statsMostListened => 'Самые слушаемые';

  @override
  String get statsRecentSessions => 'Недавние сессии';

  @override
  String get appShellHomeTab => 'Главная';

  @override
  String get appShellLibraryTab => 'Библиотека';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Finished on another device';

  @override
  String get appShellAbsorbingTab => 'Поглощение';

  @override
  String get appShellStatsTab => 'Статистика';

  @override
  String get appShellSettingsTab => 'Настройки';

  @override
  String get appShellDiscoverTab => 'Подборка';

  @override
  String get appShellShowsTab => 'Шоу';

  @override
  String get appShellPodcastsTab => 'Подкасты';

  @override
  String get libraryTabEpisodes => 'Выпуски';

  @override
  String get filterAllEpisodes => 'Все';

  @override
  String get filterUnplayed => 'Непрослушано';

  @override
  String get episodeFeedEmpty => 'Нет эпизодов, соответствующих этому фильтру';

  @override
  String get podcastFilterUpNext => 'Следующий';

  @override
  String get podcastFilterNew => 'Новый ';

  @override
  String get settingsPodcastTab => 'Подкасты';

  @override
  String get settingsPodcastTabDesc =>
      'Дать одной библиотеке подкастов свою собственную вкладку в нижней панели';

  @override
  String get settingsPodcastTabLibrary => 'Библиотека вкладок подкастов';

  @override
  String get settingsStatsTab => 'Вкладка «Статистика»';

  @override
  String get settingsStatsTabDesc =>
      'Оставить «Статистику» в нижней панели. Выключите, чтобы освободить место на маленьком экране';

  @override
  String get settingsOpenStats => 'Открыть статистику';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle =>
      'Стеклянный стиль iOS для панели вкладок, плашек библиотеки и уведомлений';

  @override
  String get materialExpressiveLabel => 'Material 3 Expressive';

  @override
  String get materialExpressiveSubtitle =>
      'Игривые формы в панели вкладок, кнопке воспроизведения и переключателях';

  @override
  String get settingsMergeImpliedByPodcastTab =>
      'Всегда включено, пока включена вкладка Подкастов';

  @override
  String get settingsEpisodeNotifs => 'Настройки уведомлений';

  @override
  String get settingsEpisodeNotifsDesc =>
      'Новые выпуски подкастов, скорые выходы книг и уведомления BookOrbit, проверяются в фоне';

  @override
  String get notifIntervalOff => 'Выключить';

  @override
  String notifIntervalMinutes(int n) {
    return 'Каждые $n минут';
  }

  @override
  String get notifIntervalHour => 'Каждый час';

  @override
  String notifIntervalHours(int n) {
    return 'Каждые $n часов';
  }

  @override
  String get settingsBatteryUnrestricted =>
      'Разрешить неограниченное использование заряда батареи';

  @override
  String get settingsBatteryUnrestrictedDesc =>
      'Защищает систему от паузы в фоновом режиме на некоторых телефонах';

  @override
  String get appShellPressBackToExit => 'Нажмите «Назад» ещё раз, чтобы выйти';

  @override
  String get settingsTitle => 'Настройки';

  @override
  String get sectionAppearance => 'Внешний вид';

  @override
  String get appIconLabel => 'Значок приложения';

  @override
  String get appIconClassic => 'Классический';

  @override
  String get appIconAurora => 'Аврора';

  @override
  String get appIconLight => 'Светлый';

  @override
  String get appIconTeal => 'Бирюзовый';

  @override
  String get appIconBlue => 'Синий';

  @override
  String get appIconSky => 'Небесный';

  @override
  String get appIconPurple => 'Фиолетовый';

  @override
  String get appIconPink => 'Розовый';

  @override
  String get appIconRed => 'Красный';

  @override
  String get appIconOrange => 'Оранжевый';

  @override
  String get appIconYellow => 'Жёлтый';

  @override
  String get appIconGreen => 'Зелёный';

  @override
  String get appIconFailed => 'Не удалось сменить значок приложения';

  @override
  String get appIconAndroidNote =>
      'Лаунчеру может понадобиться время, чтобы показать новый значок, а ярлык Absorb на главном экране, возможно, придётся добавить заново.';

  @override
  String get languageLabel => 'Язык';

  @override
  String get languageSystemDefault => 'По умолчанию системы';

  @override
  String get languageHelpTranslateInvite =>
      'Хотите помочь перевести Absorb на ваш язык?';

  @override
  String get themeLabel => 'Тема';

  @override
  String get themeDark => 'Тёмная';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => 'Светлая';

  @override
  String get themeAuto => 'Авто';

  @override
  String get colorSourceLabel => 'Источник цвета';

  @override
  String get colorSourceCoverDescription =>
      'Цвета приложения следуют за обложкой текущей книги';

  @override
  String get colorSourceWallpaperDescription =>
      'Цвета приложения следуют вашим системным обоям';

  @override
  String get colorSourceWallpaper => 'Обои';

  @override
  String get colorSourceNowPlaying => 'Сейчас Играет';

  @override
  String get colorSourceDynamic => 'Динамичный';

  @override
  String get colorSourceManual => 'Вручную';

  @override
  String get colorSourceManualDescription =>
      'Использовать фиксированный цвет приложения';

  @override
  String get colorSourceCustom => 'По выбору';

  @override
  String get useColorEverywhereLabel => 'Использовать этот цвет везде';

  @override
  String get useColorEverywhereSubtitle =>
      'Также раскрасьте страницы с описанием книг и карточку игрока в выбранный вами цвет вместо обложки каждой книги';

  @override
  String get flatBackgroundLabel => 'Плоский фон';

  @override
  String get flatBackgroundSubtitle =>
      'Удалите фоновый градиент. Чистый чёрный в темном режиме для OLED экранов.';

  @override
  String get appStyleLabel => 'Стиль';

  @override
  String get appStyleGlow => 'Свечение';

  @override
  String get appStyleTonal => 'Тональный';

  @override
  String get appStyleFlat => 'Плоский';

  @override
  String get appStyleGlowDescription =>
      'Серые страницы с мягким цветным свечением сверху';

  @override
  String get appStyleTonalDescription =>
      'Страницы, панели и окна окрашиваются в выбранный цвет';

  @override
  String get tonalStrengthLabel => 'Сила тона';

  @override
  String get windowBackground => 'Фон окна';

  @override
  String get windowBackgroundSubtitle =>
      'Что видно за боковой панелью, строкой заголовка и панелью воспроизведения';

  @override
  String get windowBackgroundSolid => 'Сплошной';

  @override
  String get windowBackgroundMica => 'Mica';

  @override
  String get windowBackgroundFrosted => 'Матовое стекло';

  @override
  String get popupLook => 'Всплывающие окна и панели';

  @override
  String get popupLookSubtitle =>
      'Матовое стекло размывает то, что находится за всплывающими окнами, боковой панелью и заголовком библиотеки';

  @override
  String get einkModeLabel => 'E-ink режим';

  @override
  String get einkModeSubtitle =>
      'Высококонтрастный черно-белый без анимации, сделанный для экранов с электронным чернилами';

  @override
  String get einkModeIntroBody =>
      'Сделано для экранов e-link. Приложение переключается на плоский черно-белый вид с высокой контрастностью, анимация выключена, проигрываемая карта теряет свой фон, а соединение с сервером остается выключенным, чтобы сэкономить заряд батареи. Воспроизведение и прогресс все еще синхронизируются нормально. Ваши настройки внешнего вида сохраняются и возвращаются, когда вы выключите это.';

  @override
  String get einkModeIntroConfirm => 'Включить';

  @override
  String get backgroundIntensityLabel => 'Интенсивность фона';

  @override
  String get startScreenLabel => 'Начальный экран';

  @override
  String get startScreenSubtitle =>
      'Какая вкладка открывается при запуске приложения';

  @override
  String get startScreenHome => 'Главная';

  @override
  String get startScreenLibrary => 'Библиотека';

  @override
  String get startScreenAbsorb => 'Absorb';

  @override
  String get startScreenStats => 'Статистика';

  @override
  String get animationsLabel => 'Анимации';

  @override
  String get animationsDefault => 'Стандартные';

  @override
  String get animationsFaster => 'Быстрее';

  @override
  String get animationsOff => 'Выкл';

  @override
  String get animationsDefaultSubtitle =>
      'Страницы сдвигаются, карточки растут и переворачиваются';

  @override
  String get animationsFasterSubtitle =>
      'Те же движения примерно вдвое быстрее';

  @override
  String get animationsOffSubtitle =>
      'Всё открывается и переключается мгновенно';

  @override
  String get hapticFeedback => 'Виброотклик';

  @override
  String get hapticFeedbackOnSubtitle =>
      'Лёгкая вибрация при нажатии или перетаскивании';

  @override
  String get hapticFeedbackOffSubtitle =>
      'Без вибрации при нажатии или перетаскивании';

  @override
  String get rectangleBookCovers => 'Прямоугольные обложки для книг';

  @override
  String get progressTextSize => 'Размер текста прогресса';

  @override
  String get rectangleBookCoversOnSubtitle =>
      'Обложки отображаются в книжной пропорции 2:3';

  @override
  String get rectangleBookCoversOffSubtitle => 'Обложки в виде квадрата';

  @override
  String get coverSize => 'Размер обложек';

  @override
  String get coverSizeSubtitle =>
      'Сколько обложек помещаются на сетке библиотеки';

  @override
  String get coverSizeSmall => 'Маленький';

  @override
  String get coverSizeMedium => 'Средний';

  @override
  String get coverSizeLarge => 'Большой';

  @override
  String get sectionAbsorbingCards => 'Карты Поглощение';

  @override
  String get fullScreenPlayer => 'Полно экранный плеер';

  @override
  String get fullScreenPlayerOnSubtitle =>
      'Вкл - книги открываются в полноэкранном режиме при воспроизведении';

  @override
  String get fullScreenPlayerOffSubtitle => 'Выкл. - играть в режиме карт';

  @override
  String get fullBookScrubber => 'Полосы прокрутки';

  @override
  String get fullBookScrubberOnSubtitle =>
      'Вкл - видимый слайдер по всей книге';

  @override
  String get fullBookScrubberOffSubtitle =>
      'Выкл. - только индикатор прогресса';

  @override
  String get cardScrubbers => 'Полосы прогресса';

  @override
  String get cardScrubbersBoth => 'Оба';

  @override
  String get cardScrubbersChapter => 'Глава';

  @override
  String get cardScrubbersLocked => 'Заблокировано';

  @override
  String get cardScrubbersBothSubtitle =>
      'Полосы прокрутки всей книги и отдельных глав поддерживают перемотку';

  @override
  String get cardScrubbersChapterSubtitle => 'Полоса прокрутки только для глав';

  @override
  String get cardScrubbersLockedSubtitle =>
      'Отображать прогресс без полосы прокрутки';

  @override
  String get bookBarChapterMarks => 'Отметки глав';

  @override
  String get bookBarChapterMarksSubtitle =>
      'Показывать на полосе прогресса книги, где заканчивается каждая глава';

  @override
  String get cardControlShapes => 'Формы вокруг кнопок';

  @override
  String get cardControlShapesSubtitle =>
      'Добавить фон под кнопками перемотки и глав на карточке';

  @override
  String get cardTitleUnderCover => 'Название под обложкой';

  @override
  String get cardTitleUnderCoverSubtitle =>
      'Показывать название и автора на карточке под обложкой';

  @override
  String get chapterButtonsOnBar => 'Кнопки глав на полосе глав';

  @override
  String get chapterButtonsOnBarSubtitle =>
      'Разместить кнопки предыдущей и следующей главы по краям полосы глав';

  @override
  String get chapterButtonsOnBarHint => 'Освободить место для кнопок перемотки';

  @override
  String get chapterButtonsOnBarHintSubtitle =>
      'Кнопки глав можно разместить по краям полосы глав';

  @override
  String get chapterButtonsOnBarHintAction => 'Переместить';

  @override
  String get speedAdjustedTime => 'Время с поправкой на скорость';

  @override
  String get speedAdjustedTimeOnSubtitle =>
      'Вкл - все время отражает скорость воспроизведения';

  @override
  String get speedAdjustedTimeOffSubtitle =>
      'Выкл - показывать исходную длительность аудио';

  @override
  String get buttonLayout => 'Раскладка кнопок';

  @override
  String get buttonLayoutSubtitle =>
      'Как распределяются кнопки действий на карте';

  @override
  String get whenAbsorbed => 'При поглощении';

  @override
  String get whenAbsorbedInfoTitle => 'При поглощении';

  @override
  String get whenAbsorbedInfoContent =>
      'Управляет что случается с Картой Поглощение когда книга или выпуск прослушан.\n\nПрослушанные карты автоматически удаляются с экрана Поглощение.';

  @override
  String get whenAbsorbedSubtitle =>
      'Что происходит с поглощающей картой после завершения книги или эпизода';

  @override
  String get whenAbsorbedShowOverlay => 'Показать оверлей';

  @override
  String get whenAbsorbedAutoRelease => 'Авторелиз';

  @override
  String get mergeLibraries => 'Единая страница Поглощения';

  @override
  String get mergeLibrariesInfoTitle => 'Главная Поглощающая Страница';

  @override
  String get mergeLibrariesInfoContent =>
      'Если включено, в одном окне отображаются все ваши текущие книги и подкасты из каждой библиотеки. Когда отключено, отображаются только элементы из выбранной вами библиотеки.';

  @override
  String get mergeLibrariesOnSubtitle =>
      'Показывать элементы из всех библиотек';

  @override
  String get mergeLibrariesOffSubtitle =>
      'Показывать элементы из текущей библиотеки';

  @override
  String get queueMode => 'Режим очереди';

  @override
  String get queueModeInfoTitle => 'Режим Очереди';

  @override
  String get queueModeInfoOff => 'Выкл';

  @override
  String get queueModeInfoOffDesc =>
      'Плеер остановится после текущей книги или серии.';

  @override
  String get queueModeInfoManual => 'Очередь Вручную';

  @override
  String get queueModeInfoManualDesc =>
      'Ваши поглощающие карты действуют в качестве плейлиста. По завершении одной следующая незавершённая карта запуститься автоматически. Добавьте элементы нажав на кнопку «Добавить в абсорбцию» на книге или серии и измените порядок с экрана поглощения.';

  @override
  String get queueModeOff => 'Выкл';

  @override
  String get queueModeManual => 'Вручную';

  @override
  String get queueModeAuto => 'Авто';

  @override
  String get queueModePlaylist => 'Плейлист';

  @override
  String get queueModeCollection => 'Коллекция';

  @override
  String get queueModeInfoPlaylist => 'Плейлист очереди';

  @override
  String get queueModeInfoPlaylistDesc =>
      'Воспроизведение элементов плейлиста, кроме прослушанных книг или серий. Остановка в конце списка.';

  @override
  String get queuePlaylistPickerTitle => 'Выберите плейлист';

  @override
  String get queuePlaylistNone => 'Не выбран плейлист';

  @override
  String queuePlaylistActiveLabel(String name) {
    return 'Плейлист: $name';
  }

  @override
  String get queueModePlaylistHint =>
      'Запустите плейлист очереди, открыв плейлист на главной странице.';

  @override
  String get exit => 'Выход';

  @override
  String upNext(String label) {
    return 'Далее: $label';
  }

  @override
  String get nothingUpNext => 'Далее ничего нет';

  @override
  String get showUpNextLabel => 'Показывать следующую на странице поглощения';

  @override
  String get openSeries => 'Открыть серию';

  @override
  String get openPlaylist => 'Открыть плейлист';

  @override
  String get openCollection => 'Открыть коллекцию';

  @override
  String get playlistPlayAction => 'Играть плейлист';

  @override
  String get playlistAllFinished => 'Все завершено';

  @override
  String get queueModeBooks => 'Книги';

  @override
  String get queueModePodcasts => 'Подкасты';

  @override
  String get autoDownloadQueue => 'Автозагрузка очереди';

  @override
  String get autoDownloadThisSeriesLabel => 'Автозагрузка этой серии';

  @override
  String get autoDownloadThisShowLabel => 'Автозагрузка этого подкаста';

  @override
  String get autoDownloadThisPlaylistLabel => 'Автозагрузка этого плейлиста';

  @override
  String get autoDownloadThisCollectionLabel => 'Автозагрузка этой коллекции';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return 'Оставить следующие $count загруженных элементов';
  }

  @override
  String get autoDownloadQueueOffSubtitle => 'Выкл. - загрузки вручную';

  @override
  String get sectionPlayback => 'Воспроизведение';

  @override
  String get sectionMediaControls => 'Управление медиа';

  @override
  String get defaultSpeed => 'Стандартная скорость';

  @override
  String get defaultSpeedSubtitle =>
      'Новые книги начинаются с этой скоростью - каждая книга сохранит эту настройку';

  @override
  String get skipBack => 'Перейти назад';

  @override
  String get skipForward => 'Перейти вперед';

  @override
  String get iosLockScreenSkipHint =>
      'Блокирующий экран рисует только числа iOS иконок для (5, 10, 15, 30, 45, 60, 75, 90). Остальные суммы показывают + на кнопке, но при этом все равно пропускать по вашим настройкам.';

  @override
  String get longSkipButtons => 'Длинные кнопки пропуска';

  @override
  String get longSkipButtonsOnSubtitle =>
      'Вкл - проигрыватель показывает секунды, большую пару пропуска ';

  @override
  String get longSkipButtonsOffSubtitle => 'Выкл - обычные кнопки пропуска';

  @override
  String get longSkipBack => 'Длинный пропуск назад';

  @override
  String get longSkipForward => 'Длинный пропуск вперёд';

  @override
  String get coverShapeDefault => 'Стандартная';

  @override
  String get coverShapeSquare => 'Квадратная';

  @override
  String get coverShapeRectangle => 'Прямоугольная';

  @override
  String get coverShapeLabel => 'Форма обложек';

  @override
  String get showSubtitles => 'Показывать субтитры';

  @override
  String get showSubtitlesOnSubtitle =>
      'Субтитры показываются под названиями книг в библиотеке и на главной';

  @override
  String get showSubtitlesOffSubtitle =>
      'Выкл. - субтитры только в таблице с подробностями книги';

  @override
  String get subtitleVisibilityLabel => 'Субтитры';

  @override
  String get subtitleVisibilityDefault => 'По умолчанию';

  @override
  String get subtitleVisibilityShow => 'Показать';

  @override
  String get subtitleVisibilityHide => 'Скрыть';

  @override
  String currentLibrarySettingsTitle(String name) {
    return 'Текущая библиотека: $name';
  }

  @override
  String get currentLibrarySkipOverride => 'Пользовательские суммы пропуска';

  @override
  String get currentLibrarySkipOverrideOnSubtitle =>
      'Вкл - эта библиотека использует свои собственные пропускаемые суммы';

  @override
  String get currentLibrarySkipOverrideOffSubtitle =>
      'Выкл. - эта библиотека использует общие пропущенные суммы';

  @override
  String get currentLibrarySpeedOverride => 'Своя скорость по умолчанию';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      'Вкл. - новые элементы этой библиотеки начинают воспроизводиться на своей скорости';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      'Выкл. - новые элементы этой библиотеки начинают воспроизводиться на общей скорости по умолчанию';

  @override
  String get currentLibrarySpeed => 'Скорость по умолчанию';

  @override
  String get currentLibrarySkipBack => 'Перейти назад';

  @override
  String get currentLibrarySkipForward => 'Перейти вперед';

  @override
  String get chapterProgressInNotification =>
      'Прогресс главы в уведомлении и в Android Auto';

  @override
  String get chapterProgressOnSubtitle =>
      'Вкл. - уведомление и Android Auto покажут прогресс главы';

  @override
  String get chapterProgressOffSubtitle =>
      'Выкл. - они покажут прогресс всей книги';

  @override
  String get chapterProgressInNotificationIos =>
      'Прогресс главы на экране блокировки и CarPlay';

  @override
  String get chapterProgressOnSubtitleIos =>
      'Вкл. - блокировка экрана и CarPlay покажут прогресс главы';

  @override
  String get chapterProgressInNowPlayingBar =>
      'Прогресс главы в панели воспроизведения';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle =>
      'Вкл. - нижний плеер показывает прогресс текущей главы';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle =>
      'Выкл. - нижний плеер показывает прогресс всей книги';

  @override
  String get nowPlayingText => 'Сейчас проигрывается текст';

  @override
  String get nowPlayingTextSubtitle =>
      'Выберите какие элементы управления мультимедиа отображаются в каждой строке';

  @override
  String get nowPlayingTopLine => 'Верхняя линия';

  @override
  String get nowPlayingSecondLine => 'Вторая линия';

  @override
  String get nowPlayingNotShown => 'Не отображать';

  @override
  String get nowPlayingTopLineRequired =>
      'Верхняя строка должна иметь хотя бы одну позицию';

  @override
  String get nowPlayingPieceChapter => 'Глава';

  @override
  String get nowPlayingPieceTitle => 'Название книги';

  @override
  String get nowPlayingPieceNarrator => 'Чтец';

  @override
  String get nowPlayingPieceSeries => 'Серии';

  @override
  String get nowPlayingPiecePercent => 'Процент книги';

  @override
  String get nowPlayingPieceChapterNumber => 'Номер главы';

  @override
  String get nowPlayingPieceTimeLeft => 'Оставшееся время';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return 'Гл. $number/$total';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get bookDockBadgePending => 'Ожидание';

  @override
  String get bookDockBadgeExtracting => 'Чтение файла';

  @override
  String get bookDockBadgeFetching => 'Искать';

  @override
  String get bookDockBadgeError => 'Ошибка';

  @override
  String get bookDockNeedsReview => 'Требуется проверка';

  @override
  String get bookDockNoMatch => 'Нет совпадений';

  @override
  String get bookDockApplied => 'Применено';

  @override
  String get bookDockNotApplied => 'Обнаруженные детали не используются';

  @override
  String get bookDockNoDestination => 'Назначение не установлено';

  @override
  String get bookDockNoAuthor => 'Пока нет автора';

  @override
  String get bookDockLookUpAgain => 'Искать снова';

  @override
  String get bookDockLookingUp => 'Поиск деталей еще раз';

  @override
  String get bookDockLookUpFailed => 'Не удалось найти детали';

  @override
  String get bookDockProposedChanges => 'Предлагаемые изменения';

  @override
  String get bookDockNoChanges => 'Детали не найдены онлайн';

  @override
  String get bookDockStillReading => 'Сервер все еще читает этот файл';

  @override
  String get bookDockRoleBook => 'Книга';

  @override
  String get bookDockRoleCover => 'Обложка';

  @override
  String get bookDockRoleMetadata => 'Метаданные';

  @override
  String get bookDockRoleExtra => 'Дополнительно';

  @override
  String get bookDockFieldTitle => 'Заголовок';

  @override
  String get bookDockFieldSubtitle => 'Субтитры';

  @override
  String get bookDockFieldAuthors => 'Авторы';

  @override
  String get bookDockFieldSeries => 'Серии';

  @override
  String get bookDockFieldPublisher => 'Издатель';

  @override
  String get bookDockFieldYear => 'Год';

  @override
  String get bookDockFieldLanguage => 'Язык';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '$percent% совпадения';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return 'Перейти к $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count поля',
      many: '$count полей',
      few: '$count поля',
      one: '$count поле',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла в этой записи',
      many: '$count файлов в этой записи',
      few: '$count файла в этой записи',
      one: '$count файл в этой записи',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return 'Добавлено $date';
  }

  @override
  String get bookDockAddToLibrary => 'Добавить в библиотеку';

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
  String get bookDockUseFound => 'Использовать найденные подробности';

  @override
  String get bookDockRemoveTitle => 'Убрать из Book Dock?';

  @override
  String get bookDockRemoveFailed => 'Невозможно удалить этот файл';

  @override
  String get bookDockPickLibrary => 'Добавить в какую библиотеку?';

  @override
  String get bookDockNoLibraries =>
      'Ваш аккаунт не может добавить книги в библиотеку';

  @override
  String get bookDockFileFailed => 'Невозможно добавить этот файл в библиотеку';

  @override
  String get bookDockDuplicateBody =>
      'Файл с таким именем уже есть в этой библиотеке. Удалить его из Book Dock?';

  @override
  String get bookDockDetailsUpdated => 'Подробности обновлены';

  @override
  String get bookDockUseFoundFailed =>
      'Не найдено подробностей для использования';

  @override
  String bookDockRemoveBody(String title) {
    return 'Это удалит $title с сервера.';
  }

  @override
  String bookDockRemoved(String title) {
    return '$title удален из Book Dock';
  }

  @override
  String bookDockFiled(String title, String library) {
    return 'Добавлено $title в $library';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return 'Не удалось добавить этот файл: $reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return 'Уже в $library';
  }

  @override
  String get bomatchSearchAll => 'Поиск по всем источникам';

  @override
  String get bomatchSearching => 'Поиск...';

  @override
  String get bomatchSearchFailed =>
      'Не удалось найти совпадения. Проверьте подключение и повторите попытку.';

  @override
  String get bomatchNoResults => 'Совпадений не найдено';

  @override
  String get bomatchStrong => 'Точные совпадения';

  @override
  String get bomatchPossible => 'Возможные совпадения';

  @override
  String get bomatchSourceTimeout => 'истекло время ожидания';

  @override
  String get bomatchSourceBusy => 'занято';

  @override
  String get bomatchSourceFailed => 'ошибка';

  @override
  String get bomatchLinked => 'Связан';

  @override
  String get bomatchSameIsbn => 'Такой же ISBN';

  @override
  String get bomatchFewDetails => 'Больше подробностей';

  @override
  String get bomatchBack => 'Все результаты';

  @override
  String get bomatchFillEmpty => 'Заполнить пустым';

  @override
  String get bomatchTakeAll => 'Взять всё';

  @override
  String get bomatchOnlyDifferences => 'Только различия';

  @override
  String get bomatchNow => 'Сейчас';

  @override
  String get bomatchEmpty => 'Пустой';

  @override
  String get bomatchKindNew => 'Новый ';

  @override
  String get bomatchKindChange => 'Изменить';

  @override
  String get bomatchKindSmall => 'Небольшое изменение';

  @override
  String get bomatchKindSame => 'То же';

  @override
  String get bomatchKindNone => 'Не в результате';

  @override
  String get bomatchKeep => 'Оставить';

  @override
  String get bomatchUse => 'Использовать';

  @override
  String get bomatchMerge => 'Объединение';

  @override
  String get bomatchReplace => 'Заменить';

  @override
  String get bomatchUseThis => 'Использовать это';

  @override
  String get bomatchChosen => 'Выбран';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count книги',
      many: 'Ещё $count книг',
      few: 'Ещё $count книги',
      one: 'Ещё $count книга',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count изменения',
      many: '$count изменений',
      few: '$count изменения',
      one: '$count изменение',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count новой',
      many: '$count новых',
      few: '$count новые',
      one: '$count новая',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Применить $count изменения',
      many: 'Применить $count изменений',
      few: 'Применить $count изменения',
      one: 'Применить $count изменение',
      zero: 'Применить',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count источника',
      many: 'Ещё $count источников',
      few: 'Ещё $count источника',
      one: 'Ещё $count источник',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return 'Из $source';
  }

  @override
  String get breqTitle => 'Запросы на книги';

  @override
  String get breqTabRequest => 'Запросить книгу';

  @override
  String get breqTabMine => 'Mои запросы';

  @override
  String get breqTabAll => 'Все запросы';

  @override
  String get breqNoAccess =>
      'Ваша учетная запись не может запрашивать книги на этом сервере.';

  @override
  String get breqTitleHint => 'Заголовок книги';

  @override
  String get breqAuthorHint => 'Автор';

  @override
  String get breqKindAudiobook => 'Аудиокнига';

  @override
  String get breqKindEbook => 'E-book';

  @override
  String get breqKindComic => 'Комикс';

  @override
  String get breqSearch => 'Поиск';

  @override
  String get breqSearching => 'Поиск...';

  @override
  String get breqSearchFailed =>
      'Не удалось найти. Проверьте подключение и повторите попытку.';

  @override
  String get breqSearchPrompt =>
      'Найдите книгу, которой еще нет в библиотеке, и запросите ее.';

  @override
  String get breqNoResults => 'Подходящих книг не найдено';

  @override
  String get breqInLibrary => 'В вашей библиотеке';

  @override
  String get breqYouAsked => 'Вы запрашивали это';

  @override
  String get breqSomeoneAsked => 'Уже запрошен кем-то другим';

  @override
  String get breqView => 'Просмотр';

  @override
  String get breqRequest => 'Запрос';

  @override
  String get breqRequested => 'Запрошено';

  @override
  String get breqAddMeToo => 'Добавить меня тоже';

  @override
  String get breqLibrary => 'Библиотека';

  @override
  String get breqLibraryApprover => 'По решению утверждающего';

  @override
  String get breqLibraryChoose => 'Выбрать библиотеку';

  @override
  String get breqNote => 'Примечание для утверждающего';

  @override
  String get breqNoteHint => 'Всё, что стоит знать об этом запросе';

  @override
  String get breqAutoApproved => 'Ваши запросы одобрены прямо сейчас.';

  @override
  String get breqSubmitted => 'Запрос отправлен';

  @override
  String get breqJoined => 'Вы добавлены в существующий запрос';

  @override
  String get breqFailed => 'Не удалось отправить запрос';

  @override
  String get breqStatusPending => 'В обработке';

  @override
  String get breqStatusApproved => 'Одобрено';

  @override
  String get breqStatusRejected => 'Отклонено';

  @override
  String get breqStatusCancelled => 'Отменено';

  @override
  String get breqStatusSearching => 'Поиск';

  @override
  String get breqStatusGrabbed => 'Найден релиз';

  @override
  String get breqStatusDownloading => 'Скачивание';

  @override
  String get breqStatusImporting => 'Импортирование';

  @override
  String get breqStatusNeedsReview => 'Требуется ревью';

  @override
  String get breqStatusAvailable => 'Доступен';

  @override
  String get breqStatusFailed => 'Ошибка';

  @override
  String get breqWaitingApproval => 'В ожидании одобрения';

  @override
  String get breqWaitingRelease => 'Ожидание выбора релиза';

  @override
  String get breqLookingForRelease => 'Поиск релиза';

  @override
  String get breqStartingDownload => 'Запуск скачивания';

  @override
  String get breqAddingToLibrary => 'Добавление в библиотеку';

  @override
  String get breqWaitingCheck => 'Ожидание проверки вручную';

  @override
  String get breqReady => 'Готово в вашей библиотеке';

  @override
  String get breqSomethingWrong => 'Что-то пошло не так';

  @override
  String get breqShowHidden => 'Показывать скрытые';

  @override
  String get yirShareWeek => 'Поделиться неделей';

  @override
  String get yirShareMonth => 'Поделиться месяцем';

  @override
  String get yirShareYear => 'Поделиться своим годом';

  @override
  String get yirTotalTime => 'Всего времени';

  @override
  String get yirDailyAverage => 'В среднем за день';

  @override
  String get yirSessions => 'Сеансы';

  @override
  String get yirParts => 'Что показать';

  @override
  String get yirPartsHint => 'Перетащите, чтобы изменить порядок';

  @override
  String get yirNumbers => 'Цифры';

  @override
  String get yirChart => 'График';

  @override
  String get yirHowManyBooks => 'Сколько книг';

  @override
  String get yirBackground => 'Фон';

  @override
  String get yirBackgroundColor => 'Цвет';

  @override
  String get yirBackgroundCover => 'Обложка книги';

  @override
  String get yirBackgroundPlain => 'Простой';

  @override
  String get yirOwnTitle => 'Свой заголовок';

  @override
  String get yirBookOrder => 'Порядок книг';

  @override
  String get yirOrderTime => 'По времени';

  @override
  String get yirOrderRating => 'По вашей оценке';

  @override
  String get yirOrderMine => 'Мой порядок';

  @override
  String get yirArrangeBooks => 'Расставить книги';

  @override
  String get yirArrangeHint => 'Перетащите любимые наверх';

  @override
  String get yirMoveToTop => 'Переместить наверх';

  @override
  String get yirShareStats => 'Поделиться статистикой';

  @override
  String get yirWeek => 'Неделя';

  @override
  String get yirMonth => 'Месяц';

  @override
  String get yirYear => 'Год';

  @override
  String get yirPastWeek => 'Последние 7 дней';

  @override
  String get yirPastMonth => 'Последние 30 дней';

  @override
  String get yirPastYear => 'Последние 12 месяцев';

  @override
  String get yirWeekInReview => 'Итоги недели';

  @override
  String get yirMonthInReview => 'Итоги месяца';

  @override
  String get yirLayoutDays => 'Дни';

  @override
  String get yirTopDay => 'Самый активный день';

  @override
  String get yirBooks => 'Книги';

  @override
  String get yirLoadFailedHere => 'Не удалось загрузить статистику';

  @override
  String get yirNothingHere => 'За эти даты пока ничего нет';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n книги',
      many: '$n книг',
      few: '$n книги',
      one: '$n книга',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'минуты прослушивания',
      many: 'минут прослушивания',
      few: 'минуты прослушивания',
      one: 'минута прослушивания',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'минуты чтения',
      many: 'минут чтения',
      few: 'минуты чтения',
      one: 'минута чтения',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'минуты прослушивания и чтения',
      many: 'минут прослушивания и чтения',
      few: 'минуты прослушивания и чтения',
      one: 'минута прослушивания и чтения',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => 'Макет';

  @override
  String get yirLayoutHighlights => 'Главное';

  @override
  String get yirLayoutCovers => 'Обложки';

  @override
  String get yirLayoutTopBooks => 'Лучшие книги';

  @override
  String get yirLayoutMonths => 'Месяцы';

  @override
  String get yirShape => 'Форма';

  @override
  String get yirShapeSquare => 'Квадрат';

  @override
  String get yirShapeTall => 'Высокая';

  @override
  String get yirColor => 'Цвет';

  @override
  String get yirColorApp => 'Цвет приложения';

  @override
  String get yirLightBackground => 'Светлый фон';

  @override
  String get yirShow => 'Показывать';

  @override
  String get yirShowSplit => 'Разделение на прослушивание и чтение';

  @override
  String get yirShowMark => 'Название Absorb';

  @override
  String get yirCount => 'Учитывать';

  @override
  String get yirCountAll => 'Всё';

  @override
  String get yirCountListening => 'Прослушивание';

  @override
  String get yirCountReading => 'Чтение';

  @override
  String get yirCountPodcasts => 'Учитывать подкасты';

  @override
  String get yirShortBooks => 'Не учитывать короткие книги';

  @override
  String get yirShortBooksHelp =>
      'Книги, на которые за год ушло меньше этого времени, не учитываются.';

  @override
  String get yirShortOff => 'Оставить все';

  @override
  String get yirHoursListened => 'ч прослушивания';

  @override
  String get yirHoursRead => 'ч чтения';

  @override
  String get yirHoursBoth => 'ч прослушивания и чтения';

  @override
  String get yirBooksFinished => 'Завершено книг';

  @override
  String get yirDaysActive => 'Активных дней';

  @override
  String get yirLongestStreak => 'Самая длинная серия дней';

  @override
  String get yirTopMonth => 'Лучший месяц';

  @override
  String get yirListened => 'Прослушано';

  @override
  String get yirTopAuthors => 'Лучшие авторы';

  @override
  String get yirTopBook => 'Лучшая книга';

  @override
  String get yirBooksListened => 'Прослушано книг';

  @override
  String get yirTopNarrator => 'Любимый чтец';

  @override
  String get yirLongestFinished => 'Самая длинная из завершённых';

  @override
  String get yirShare => 'Поделиться';

  @override
  String get yirSavePicture => 'Сохранить картинку';

  @override
  String get yirSaved => 'Сохранено в «Загрузки»';

  @override
  String get yirPictureFailed => 'Не удалось создать картинку';

  @override
  String get yirMissingWeeks =>
      'Некоторые недели не загрузились, поэтому время может быть занижено.';

  @override
  String yirUnderMinutes(int n) {
    return 'Меньше $n мин';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Меньше $n часа',
      many: 'Меньше $n часов',
      few: 'Меньше $n часов',
      one: 'Меньше $n часа',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n дня',
      many: '$n дней',
      few: '$n дня',
      one: '$n день',
    );
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'Завершено $n книги',
      many: 'Завершено $n книг',
      few: 'Завершено $n книги',
      one: 'Завершена $n книга',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '$h ч';
  }

  @override
  String yirDurHM(int h, int m) {
    return '$h ч $m мин';
  }

  @override
  String yirDurM(int m) {
    return '$m мин';
  }

  @override
  String get breqSort => 'Сортировка';

  @override
  String get breqSortStatus => 'По статусу';

  @override
  String get breqSortDate => 'По дате';

  @override
  String get breqHidden => 'Скрыто';

  @override
  String get breqMineEmpty => 'Вы еще не запросили ни одной книги.';

  @override
  String get breqAllEmpty => 'Пока что нет запросов.';

  @override
  String get breqLoadFailed => 'Не удалось загрузить запросы.';

  @override
  String get breqLoadMore => 'Загрузить ещё';

  @override
  String get breqApprove => 'Одобрить';

  @override
  String get breqReject => 'Отклонить';

  @override
  String get breqCancel => 'Отменить запрос';

  @override
  String get breqHide => 'Скрыть из списка';

  @override
  String get breqUnhide => 'Показать в списке';

  @override
  String get breqLeave => 'Запрос на выход';

  @override
  String get breqDelete => 'Удалить запрос';

  @override
  String get breqOpenBook => 'Открыть книгу';

  @override
  String get breqInLibraryAction => 'Уже в библиотеке';

  @override
  String get breqInLibraryTitle => 'Уже в библиотеке';

  @override
  String get breqInLibraryBody =>
      'Выберите книгу, которая закрывает этот запрос. Запрос будет закрыт, а все связанные с ним загрузки остановлены.';

  @override
  String get breqInLibraryNothing => 'Книги не найдены';

  @override
  String get breqInLibraryConfirm => 'Закрыть запрос';

  @override
  String get breqInLibraryToast => 'Запрос закрыт';

  @override
  String get breqCancelConfirm =>
      'Отменить этот запрос? Загрузка в процессе работы также прекращается.';

  @override
  String get breqDeleteConfirm =>
      'Удалить данный запрос? Это действие не может быть отменено.';

  @override
  String get breqRejectTitle => 'Отклонить запрос';

  @override
  String get breqRejectReason => 'Причина (опционально)';

  @override
  String get breqApproveTitle => 'Одобрить запрос';

  @override
  String get breqApproveLibraryNeeded => 'Выберите библиотеку для этой книги.';

  @override
  String get breqApprovedToast => 'Запрос одобрен';

  @override
  String get breqRejectedToast => 'Запрос отклонен';

  @override
  String get breqCancelledToast => 'Запрос отменён';

  @override
  String get breqHiddenToast => 'Скрыть из списка';

  @override
  String get breqRestoredToast => 'Назад в список';

  @override
  String get breqDeletedToast => 'Запрос отклонен';

  @override
  String get breqLeftToast => 'Вы покинули этот запрос';

  @override
  String get breqActionFailed => 'Не удалось обновить запрос';

  @override
  String get breqFactRequestedBy => 'По запросу';

  @override
  String get breqFactRequestedOn => 'Запрошено';

  @override
  String get breqFactLibrary => 'Библиотека';

  @override
  String get breqFactDecidedBy => 'Утверждено';

  @override
  String get breqFactNote => 'Заметка инициатора';

  @override
  String get breqFactDecisionNote => 'Примечание к решению';

  @override
  String get breqFactAlsoWanted => 'Также хотят';

  @override
  String get breqLibraryCta => 'Запросить книгу';

  @override
  String get breqSettingsSubtitle =>
      'Запрашивайте книги, которых пока нет в библиотеке';

  @override
  String get navHoldBookRequests => 'Запросы на книги';

  @override
  String breqLibraryDefault(String library) {
    return 'По умолчанию ($library)';
  }

  @override
  String breqFailedReason(String reason) {
    return 'Не удалось отправить запрос: $reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return 'Загружено: $percent%';
  }

  @override
  String breqAddedTo(String library) {
    return 'Добавлено в \"$library';
  }

  @override
  String breqRejectedWithNote(String note) {
    return 'Отклонено: $note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return 'Ошибка: $reason';
  }

  @override
  String breqRequestedBy(String name) {
    return 'Запрошено: $name';
  }

  @override
  String breqActionFailedReason(String reason) {
    return 'Не удалось обновить запрос: $reason';
  }

  @override
  String breqFooterCta(String query) {
    return 'Запрос \"$query\"';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count запроса',
      many: '$count запросов',
      few: '$count запроса',
      one: '$count запрос',
      zero: 'Нет запросов',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => 'Поиск релиза';

  @override
  String get breqTryAnotherRelease => 'Попробуйте другой релиз';

  @override
  String get breqApproveAndFind => 'Одобрить и найти релиз';

  @override
  String get breqReviewButton => 'Обзор скачанных';

  @override
  String get breqStopDownload => 'Остановить загрузку';

  @override
  String get breqStopDownloadConfirm =>
      'Остановить эту загрузку? Запрос возвращается к утвержденному релизу, чтобы можно было выбрать другой.';

  @override
  String get breqDiscardImport => 'Отменить загрузку';

  @override
  String get breqDiscardConfirm =>
      'Отменить эту загрузку? Запрос помечен как не удавшийся и может быть повторен в другой версии.';

  @override
  String get breqFileAnyway => 'Добавить в библиотеку';

  @override
  String get breqFiledToast => 'Добавлено в библиотеку';

  @override
  String get breqDiscardedToast => 'Скачивание отменено';

  @override
  String get breqStoppedToast => 'Загрузка остановлена';

  @override
  String get breqGrabTitle => 'Скачать этот релиз?';

  @override
  String get breqGrab => 'Скачать';

  @override
  String get breqGrabbed => 'Скачивание началось';

  @override
  String get breqGrabFailed => 'Не удалось запустить эту загрузку';

  @override
  String get breqReleaseVipWarning =>
      'Этот трекер позволяет скачивать только VIP-аккаунтам.';

  @override
  String get breqReleaseNoBookFile =>
      'В этом выпуске нет книжного файла BookOrbit который можно добавить в библиотеку.';

  @override
  String get breqReleaseCheckFailed =>
      'Не удалось проверить, что находится в этом выпуске. Попробуйте еще раз или выберите другой.';

  @override
  String get breqCheckingRelease => 'Проверка файлов...';

  @override
  String get breqSearchAgain => 'Повторный поиск';

  @override
  String get breqSearchTerms => 'Условия поиска';

  @override
  String get breqIsbnHint => 'Оставьте пустым для поиска по названию и автору';

  @override
  String get breqSearchingIndexers =>
      'Поиск по индексаторам. Это может занять до минуты.';

  @override
  String get breqReleasesFailed => 'Не удалось найти релизы.';

  @override
  String get breqNoSourcesSetUp => 'В BookOrbit не настроены источники поиска.';

  @override
  String get breqNoSourcesOn => 'В BookOrbit все источники поиска выключены.';

  @override
  String get breqNoSourceCarries =>
      'Ни один из ваших поисковых источников не содержит такой книги.';

  @override
  String get breqNoReleases =>
      'Релизы не найдены. Попробуйте другие условия поиска.';

  @override
  String get breqFromCache => 'из недавнего поиска';

  @override
  String get breqIndexerUnauthorized => 'ошибка входа';

  @override
  String get breqIndexerThrottled => 'занято';

  @override
  String get breqIndexerTimeout => 'время ожидания истекло';

  @override
  String get breqIndexerUnreachable => 'недоступно';

  @override
  String get breqIndexerNoMedium => 'такого формата нет';

  @override
  String get breqIndexerError => 'ошибка';

  @override
  String get breqSortBest => 'Лучшее совпадение';

  @override
  String get breqSortSeeders => 'Сидеры';

  @override
  String get breqSortSize => 'Размер';

  @override
  String get breqSortNewest => 'Сначала новые';

  @override
  String get breqFreeleech => 'Freeleech';

  @override
  String get breqVipOnly => 'Только VIP';

  @override
  String get breqAlreadyGrabbed => 'Загружено до';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => 'Заголовок';

  @override
  String get breqReasonAuthor => 'Автор';

  @override
  String get breqReasonUnknownFormat => 'Неизвестный формат';

  @override
  String get breqReasonExpectedSize => 'Размер';

  @override
  String get breqReasonSuspiciousSize => 'Нестандартный размер';

  @override
  String get breqReasonFreeleech => 'Freeleech';

  @override
  String get breqReasonSeveralBooks => 'Ряд книг';

  @override
  String get breqReviewTitle => 'Загрузка ожидает проверки';

  @override
  String get breqReviewFailed => 'Не удалось загрузить подробности.';

  @override
  String get breqReviewDockGone =>
      'Загруженные файлы больше не отображаются в Book Dock.';

  @override
  String get breqReviewNoLibrary =>
      'Этот запрос не содержит библиотеки для добавления книги.';

  @override
  String breqGrabFailedReason(String reason) {
    return 'Не удалось запустить эту загрузку: $reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return 'Не удалось проверить, что находится в этом выпуске: $reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return 'Не удалось найти релизы: $reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return 'Не удалось загрузить данные загрузки: $reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раздачи',
      many: '$count раздач',
      few: '$count раздачи',
      one: '$count раздача',
      zero: 'Нет раздач',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String breqSeeders(int seeders, int leechers) {
    return 'Сидов: $seeders, личей: $leechers';
  }

  @override
  String breqScore(int score) {
    return 'Оценка $score';
  }

  @override
  String breqReasonPreferredFormat(String format) {
    return 'Предпочитаемый $format';
  }

  @override
  String breqReasonFormat(String format) {
    return '$format';
  }

  @override
  String breqReasonSeeders(String count) {
    return '$count сидеров';
  }

  @override
  String breqReviewScore(int score, int threshold) {
    return 'Оценка совпадения: $score. Загрузки с оценкой $threshold и выше добавляются автоматически.';
  }

  @override
  String breqReviewRequested(String value) {
    return 'Запрошено: $value';
  }

  @override
  String breqReviewImported(String value) {
    return 'Загружено: $value';
  }

  @override
  String get breqKindBoth => 'Оба';

  @override
  String get breqEbookLibrary => 'Библиотека e-book';

  @override
  String get breqAudiobookLibrary => 'Библиотека аудиокниг';

  @override
  String get breqRequestBoth => 'Запросить оба';

  @override
  String get breqAddMeToBoth => 'Добавить меня в оба';

  @override
  String get breqRequestEbook => 'Запрос e-book';

  @override
  String get breqRequestAudiobook => 'Запросить аудиокнигу';

  @override
  String get breqAddMeEbook => 'Добавить меня в запрос на e-book';

  @override
  String get breqAddMeAudiobook => 'Добавить меня в запрос на аудиокнигу';

  @override
  String get breqPairSubmitted => 'Запрос e-book и аудиокниги';

  @override
  String get breqPairOneJoined =>
      'Запрошено оба. Один из них уже на пути, поэтому вы были добавлены к этому запросу';

  @override
  String get breqJoinedBoth => 'Вы добавлены к обоим запросам';

  @override
  String get breqJoinsOwned =>
      'Запрошено. Оно присоединится к копии уже в вашей библиотеке';

  @override
  String get speedBookmarkInControls =>
      'Скорость и закладки в панели управления медиа';

  @override
  String get speedBookmarkOnSubtitle =>
      'Вкл. - уведомление покажет скорость и закладку; в Android Auto переключатели глав';

  @override
  String get speedBookmarkOffSubtitle =>
      'Выкл. - в уведомлении переключатели глав; в Android Auto скорость и закладка';

  @override
  String get lockSeekBar => 'Заблокировать ползунок на панели';

  @override
  String get lockSeekBarOnSubtitle =>
      'Вкл. - уведомление покажет прогресс, на экране блокировки и Android Auto, но ползунок переместить невозможно';

  @override
  String get lockSeekBarOffSubtitle =>
      'Выкл. - ползунок прогресса перемещается в уведомлении, на экране блокировки и Android Auto';

  @override
  String get autoRewindOnResume => 'Автоперемотка после возобновления';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return 'Вкл - $minс до $maxв зависимости от длины паузы';
  }

  @override
  String get autoRewindOffSubtitle => 'Выкл';

  @override
  String get rewindRange => 'Диапазон перемотки';

  @override
  String get rewindAfterPausedFor => 'Перемотка после паузы на';

  @override
  String get rewindAnyPause => 'Любая пауза';

  @override
  String get rewindAlwaysLabel => 'Всегда';

  @override
  String get rewindAlwaysDescription =>
      'Перематывает назад при каждом возобновлении, даже после коротких перерывов';

  @override
  String rewindAfterDescription(String seconds) {
    return 'Перематывает, только если пауза длилась $seconds+ с';
  }

  @override
  String get chapterBarrier => 'Граница главы';

  @override
  String get chapterBarrierSubtitle =>
      'Не перематывать автоматически за начало текущей главы';

  @override
  String get rewindInstant => 'Немедленно';

  @override
  String rewindPause(String duration) {
    return 'Пауза $duration';
  }

  @override
  String get rewindNoRewind => 'без перемотки';

  @override
  String rewindSeconds(String seconds) {
    return '${seconds}s перемотки';
  }

  @override
  String get sectionSleepTimer => 'Таймер сна';

  @override
  String get sleep => 'Спящий режим';

  @override
  String get sleepTimer => 'Таймер сна';

  @override
  String get shakeDuringSleepTimer => 'Встряхнуть во время таймера сна';

  @override
  String get shakeOff => 'Выключить';

  @override
  String get shakeAddTime => 'Добавить время';

  @override
  String get shakeReset => 'Сброс';

  @override
  String get shakeAdds => 'Добавляет встряхивание';

  @override
  String get sleepAddAmount => 'Добавить время';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes мин';
  }

  @override
  String get shakeSensitivity => 'Чувствительность встряхивания';

  @override
  String get shakeSensitivityVeryLow => 'Очень низкая';

  @override
  String get shakeSensitivityLow => 'Низкая';

  @override
  String get shakeSensitivityMedium => 'Средняя';

  @override
  String get shakeSensitivityHigh => 'Высокая';

  @override
  String get shakeSensitivityVeryHigh => 'Очень высокая';

  @override
  String get buttonDuringSleepTimer =>
      'Кнопка наушников во время завершения работы';

  @override
  String get buttonDuringSleepTimerHint =>
      'В заключительных моментах завершения работы одно нажатие сбрасывает таймер вместо паузы. Двойное нажатие по-прежнему пропускает.';

  @override
  String get resetTimerOnPause => 'Сброс таймера при паузе';

  @override
  String get resetTimerOnPauseOnSubtitle =>
      'Таймер перезапустится с полной продолжительностью при возобновлении';

  @override
  String get resetTimerOnPauseOffSubtitle =>
      'Таймер продолжится с предыдущего места';

  @override
  String get fadeVolumeBeforeSleep => 'Затухание громкости перед сном';

  @override
  String get fadeVolumeOnSubtitle =>
      'Постепенно снижать громкость в течение последних 30 секунд';

  @override
  String get fadeVolumeOffSubtitle =>
      'Воспроизведение прекращается сразу после окончания таймера';

  @override
  String get autoSleepTimer => 'Автоматический таймер сна';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start – $end · $duration';
  }

  @override
  String get autoSleepTimerOffSubtitle =>
      'Автоматически запускать таймер сна в заданном временном интервале';

  @override
  String get windowStart => 'Начало окна';

  @override
  String get windowEnd => 'Конец окна';

  @override
  String get timerDuration => 'Продолжительность таймера';

  @override
  String get timer => 'Таймер';

  @override
  String get endOfChapter => 'Конец главы';

  @override
  String startMinTimer(int minutes) {
    return 'Запустить таймер $minutes минут';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return 'Сон после $count $label';
  }

  @override
  String get addMoreTime => 'Добавить время';

  @override
  String get cancelTimer => 'Сбросить таймер';

  @override
  String chaptersLeftCount(int count) {
    return '$count Гл. осталось';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count гл';
  }

  @override
  String get sectionDownloadsAndStorage => 'Загрузки и хранилище';

  @override
  String get downloadOverWifiOnly => 'Сеть для скачивания';

  @override
  String get downloadOverWifiOnSubtitle => 'Только Wi-Fi';

  @override
  String get downloadOverWifiOffSubtitle => 'Любая связь';

  @override
  String get autoDownloadOnWifi => 'Автозагрузка начатых книг';

  @override
  String get autoDownloadOnWifiInfoTitle => 'Автозагрузка начатых книг';

  @override
  String get autoDownloadOnWifiInfoContent =>
      'Когда вы начинаете стримить книгу, полная книга скачивается в фоновом режиме, так что вы будете иметь к ней доступ автономном режиме без ручной загрузки. Эти загрузки следуют вашим настройкам сети загрузок, так что установите в \"Любые подключения\", если вы хотите, чтобы они запускались на мобильной сети.';

  @override
  String get autoDownloadOnWifiOnSubtitle =>
      'Загрузка потоковых книг в фоне автоматически';

  @override
  String get autoDownloadOnWifiOffSubtitle => 'Выключить';

  @override
  String get concurrentDownloads => 'Одновременные загрузки';

  @override
  String get autoDownload => 'Авто-скачивание';

  @override
  String get autoDownloadSubtitle =>
      'Включить для каждой серии, подкаста, плейлиста или коллекции с их страниц деталей';

  @override
  String get autoDownloadEnabledFor => 'Включено для';

  @override
  String get autoDownloadEnabledForNone => 'Пока ничего';

  @override
  String get autoDownloadSourceUnnamed => 'Ещё не загружено';

  @override
  String get keepNext => 'Продолжить далее';

  @override
  String get keepNextInfoTitle => 'Продолжить Далее';

  @override
  String get keepNextInfoContent =>
      'Количество загружаемых элементов, включая тот, который вы сейчас слушаете. Например, «Сохранить следующие 3» означает текущую книгу плюс следующие 2 в этой серии, подкаст, плейлист или коллекция останутся загруженными. Это применимо к каждой автоматической загрузке, которую вы включаете.';

  @override
  String get deleteAbsorbedDownloads => 'Удалить поглощенные загрузки';

  @override
  String get deleteAbsorbedDownloadsInfoTitle => 'Удалить поглощенные загрузки';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      'Когда включено, загруженные книги или эпизоды автоматически удаляются с этого устройства после их завершения в Absorb. Завершение установки в Интернете или на другом устройстве не приведет к удалению загрузки здесь.';

  @override
  String get deleteAbsorbedOnSubtitle =>
      'Скачанное удаляется после прослушивание';

  @override
  String get deleteAbsorbedOffSubtitle =>
      'Выкл. - скачанное после прослушивание не удаляется';

  @override
  String get downloadLocation => 'Папка скачивания';

  @override
  String get storageUsed => 'Использовано памяти';

  @override
  String storageUsedByDownloads(String size) {
    return '$size используется для скачивания';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '$free из $total';
  }

  @override
  String get manageDownloads => 'Управление загрузками';

  @override
  String get streamingCache => 'Потоковый кэш';

  @override
  String get streamingCacheInfoTitle => 'Потоковый Кэш';

  @override
  String get streamingCacheInfoContent =>
      'Кэширует потоковый аудио на диск, чтобы он скачивался снова, если вы прокручиваете назад или повторно прослушиваете разделы. Кэш автоматически управляется - старые файлы удаляются по достижении лимита размера. Это отделяется от полностью загруженных книг.';

  @override
  String get streamingCacheOff => 'Выключить';

  @override
  String get streamingCacheOffSubtitle =>
      'Выкл - звук транслируется без кэширования';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size MB - недавно кэшированный потоковый аудио на диск';
  }

  @override
  String get clearCache => 'Очистить кэш';

  @override
  String get streamingCacheCleared => 'Кэш вещания очищен';

  @override
  String get sectionLibrary => 'Библиотека';

  @override
  String get hideEbookOnlyTitles => 'Скрыть заголовки только для eBooks';

  @override
  String get hideEbookOnlyOnSubtitle => 'Книги без аудио файлов скрыты';

  @override
  String get hideEbookOnlyOffSubtitle =>
      'Выкл - все элементы библиотеки показаны';

  @override
  String get audibleRatings => 'Рейтинги Audible';

  @override
  String get audibleRatingsOnSubtitle =>
      'Вкл. - в сведениях о книге показывается рейтинг Audible';

  @override
  String get audibleRatingsOffSubtitle =>
      'Выкл. - без запросов к Audible и без звёзд';

  @override
  String get homeCardsOpenDetails => 'Открыть детали из Главной';

  @override
  String get homeCardsOpenDetailsOnSubtitle =>
      'Нажатие кнопки Продолжить Слушать или Продолжить Чтение раскрывает детали';

  @override
  String get homeCardsOpenDetailsOffSubtitle =>
      'Нажатие кнопки Продолжить Слушать или Продолжить Чтение раскрывает детали';

  @override
  String get showGoodreadsButton => 'Показать кнопку \'Goodreads\'';

  @override
  String get showGoodreadsOnSubtitle =>
      'Подробная информация о книге показывает ссылку на Goodreads';

  @override
  String get showGoodreadsOffSubtitle => 'Выкл. - кнопка с Goodreads скрыта';

  @override
  String get sectionPermissions => 'Разрешения';

  @override
  String get notifications => 'Уведомления';

  @override
  String get notificationsSubtitle =>
      'Для загрузки прогресса и управления воспроизведением';

  @override
  String get notificationsAlreadyEnabled => 'Уведомления уже включены';

  @override
  String get unrestrictedBattery => 'Не ограничивать заряд батареи';

  @override
  String get unrestrictedBatterySubtitle =>
      'Запрещает Android закрывать фоновое воспроизведение';

  @override
  String get batteryAlreadyUnrestricted => 'Батарея уже не ограничена';

  @override
  String get sectionIssuesAndSupport => 'Проблемы и поддержка';

  @override
  String get bugsAndFeatureRequests => 'Ошибки и пожелания функций';

  @override
  String get bugsAndFeatureRequestsSubtitle => 'Открыть issue на GitHub';

  @override
  String get joinDiscord => 'Присоединиться в Discord';

  @override
  String get joinDiscordSubtitle => 'Сообщество, поддержка и обновления';

  @override
  String get contact => 'Контакт';

  @override
  String get contactSubtitle => 'Отправить информацию об устройстве на email';

  @override
  String get enableLogging => 'Включить логи';

  @override
  String get enableLoggingOnSubtitle =>
      'Вкл. - журналы записываются (перезапустите, чтобы применить)';

  @override
  String get enableLoggingOffSubtitle => 'Вкл - логи не сохраняются';

  @override
  String get loggingEnabledSnackbar =>
      'Логирование включено - перезапустите приложение, чтобы начать захват';

  @override
  String get loggingDisabledSnackbar =>
      'Логирование выключено - перезапустите приложение, чтобы остановить захват';

  @override
  String get sendLogs => 'Экспортировать журналы';

  @override
  String get sendLogsSubtitle => 'Скачать или отправить файл журнала .txt';

  @override
  String failedToShare(String error) {
    return 'Не удалось экспортировать: $error';
  }

  @override
  String get clearLogs => 'Очистить логи';

  @override
  String get logsCleared => 'Логи очищены';

  @override
  String get clearLogsQuestion => 'Очистить логи?';

  @override
  String get clearLogsContent =>
      'Это нельзя отменить. Отправьте их первыми, если они вам могут понадобиться.';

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
  String get sectionAdvanced => 'Расширенные';

  @override
  String get localServer => 'Локальный сервер';

  @override
  String get localServerInfoTitle => 'Локальный Сервер';

  @override
  String get localServerInfoContent =>
      'Если вы используете сервер Audiobookshelf дома, здесь можно указать локальный URL-адрес или адрес в локальной сети. Absorb автоматически переключится на более быстрое локальное соединение, когда определит, что вы находитесь в домашней сети, и вернется к удаленному URL-адресу, когда вы окажетесь вне зоны доступа.';

  @override
  String get localServerOnConnectedSubtitle =>
      'Подключено через локальный сервер';

  @override
  String get localServerOnRemoteSubtitle =>
      'Включено - используется удаленный сервер';

  @override
  String get localServerOffSubtitle =>
      'Автопереключение на сервер LAN на домашнем WiFi';

  @override
  String get localServerUrlLabel => 'URL локального сервера';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar =>
      'Указан URL локального сервера — подключение будет происходить автоматически при входе в домашнюю сеть';

  @override
  String get disableAudioFocus => 'Отключить аудиофокус';

  @override
  String get disableAudioFocusInfoTitle => 'Аудиофокус';

  @override
  String get disableAudioFocusInfoContent =>
      'По умолчанию Android предоставляет аудио \"фокус\" одному приложению одновременно - когда Absorb проигрывается, другие аудио (музыка, видео) будут приостанавливаться. Отключение аудиофокуса позволяет Absorb проигрывать вместе с другими приложениями. Телефонные звонки будут приостановлены независимо от этой настройки.';

  @override
  String get disableAudioFocusOnSubtitle =>
      'Вкл - воспроизводится вместе с другим аудио (по-прежнему приостанавливается во время звонков)';

  @override
  String get disableAudioFocusOffSubtitle =>
      'Выкл - остальные проигрыватели ставятся на паузу при воспроизведении Absorb';

  @override
  String get restartRequired => 'Требуется перезапуск';

  @override
  String get restartRequiredContent =>
      'Для изменения аудиофокуса требуется перезапустить приложение. Закрыть приложение сейчас?';

  @override
  String get closeApp => 'Закрыть приложение';

  @override
  String get trustAllCertificates => 'Доверять всем сертификатам';

  @override
  String get trustAllCertificatesInfoTitle => 'Самоподписанные сертификаты';

  @override
  String get mp3IndexSeeking => 'Поиск по индексу MP3';

  @override
  String get mp3IndexSeekingInfoTitle => 'Поиск по индексу MP3';

  @override
  String get mp3IndexSeekingInfoContent =>
      'Включите эту опцию, только если у вас есть MP3-файлы, которые не стремятся к правильной позиции. Неточный поиск обычно происходит от переменного битрейта (VBR) MP3. Индексировать для построения точной временной карты по мере чтения файла, так что прыгая рядом с концом большого MP3 может занять минуту - особенно при стриминге, так как файл должен быть прочитан до этой точки. Вступает в силу следующего запуска эпизода книги или подкаста.';

  @override
  String get mp3IndexSeekingOnSubtitle =>
      'Включен - точный поиск VBR MP3 файлов';

  @override
  String get mp3IndexSeekingOffSubtitle => 'Выкл - обычный поиск';

  @override
  String get trustAllCertificatesInfoContent =>
      'Включите, если ваш сервер Audiobookshelf использует самоподписанный сертификат или кастомный корневой. Если включено, Absorb пропустит проверку сертификата TLS для всех подключений. Включите это только если вы доверяете сети.';

  @override
  String get trustAllCertificatesOnSubtitle =>
      'Вкл - принимать все сертификаты';

  @override
  String get trustAllCertificatesOffSubtitle =>
      'Выкл - только доверенные сертификаты';

  @override
  String get supportTheDev => 'Поддержать разработчика';

  @override
  String get buyMeACoffee => 'Поддержать проект';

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
    return 'Absorb v$version  - Сервер $serverVersion';
  }

  @override
  String get backupAndRestore => 'Бэкап и Восстановление';

  @override
  String get backupAndRestoreSubtitle =>
      'Сохранить или восстановить все ваши настройки из файла';

  @override
  String get backUp => 'Бэкап';

  @override
  String get restore => 'Восстановить';

  @override
  String get allBookmarks => 'Все закладки';

  @override
  String get allBookmarksSubtitle => 'Показать закладки во всех книгах';

  @override
  String get switchAccount => 'Сменить аккаунт';

  @override
  String get addAccount => 'Добавить аккаунт';

  @override
  String get logOut => 'Выйти';

  @override
  String get includeLoginInfoTitle => 'Включить данные для входа?';

  @override
  String get includeLoginInfoContent =>
      'Вы хотите включить учетные данные для всех сохраненных учетных записей в резервную копию?\n\nЭто упрощает восстановление на новом устройстве, но файл будет содержать ваши токены авторизации.';

  @override
  String get noSettingsOnly => 'Нет, только настройки';

  @override
  String get yesIncludeAccounts => 'Да, включить аккаунты';

  @override
  String get backupSavedWithAccounts =>
      'Резервная копия сохранена (с учетными записями)';

  @override
  String get backupSavedSettingsOnly =>
      'Резервная копия сохранена (только настройки)';

  @override
  String backupFailed(String error) {
    return 'Не удалось создать резервную копию: $error';
  }

  @override
  String get restoreBackupTitle => 'Восстановить резервную копию?';

  @override
  String get restoreBackupContent =>
      'Это заменит все ваши текущие настройки на значения из резервной копии.';

  @override
  String fromAbsorbVersion(String version) {
    return 'Absorb v$version';
  }

  @override
  String restoreAccountsChip(int count) {
    return 'Аккаунт(ы) $count';
  }

  @override
  String restoreBookmarksChip(int count) {
    return 'Закладки для книг(и) $count';
  }

  @override
  String get restoreCustomHeadersChip => 'Пользовательские заголовки';

  @override
  String get invalidBackupFile => 'Недопустимый файл резервной копии';

  @override
  String get settingsRestoredSuccessfully => 'Настройки успешно восстановлены';

  @override
  String restoreFailed(String error) {
    return 'Ошибка восстановления: $error';
  }

  @override
  String get logOutTitle => 'Выйти?';

  @override
  String get logOutContent =>
      'Вы выйдете из системы. Ваши загрузки будут сохранены на этом устройстве.';

  @override
  String get signOut => 'Выйти';

  @override
  String get changePasswordTitle => 'Сменить пароль';

  @override
  String get changePasswordSubtitle =>
      'Безопасно обновить пароль Audiobookshelf';

  @override
  String get currentPassword => 'Текущий пароль';

  @override
  String get newPassword => 'Новый пароль';

  @override
  String get confirmNewPassword => 'Подтверди новый пароль';

  @override
  String get passwordChangeEffect =>
      'Смена пароля завершает все текущие сеансы Audiobookshelf. Данное устройство останется в состоянии авторизации.';

  @override
  String get passwordFieldsRequired => 'Заполни все поля пароля';

  @override
  String get passwordsDoNotMatch => 'Новые пароли не совпадают';

  @override
  String get passwordChanged =>
      'Пароль изменен. Все другие устройства, на которых был авторизован пользователь, были отключены.';

  @override
  String get passwordInvalid => 'Текущий пароль неверный';

  @override
  String get passwordChangeUnsupported =>
      'Эта версия сервера не поддерживает безопасное изменение пароля в Absorb';

  @override
  String get passwordChangeFailed => 'Не удалось сменить пароль';

  @override
  String get otherUserPasswordResetWarning =>
      'Смена этого пароля приведет к выходу из учетной записи на всех устройствах.';

  @override
  String get manageSessionsTitle => 'Подключенные устройства';

  @override
  String get manageSessionsSubtitle =>
      'Просмотр и удаление сеансов Audiobookshelf';

  @override
  String get sessionsCurrent => 'Это устройство';

  @override
  String get sessionsUnknownDevice => 'Неизвестное устройство';

  @override
  String sessionsLastActive(String date) {
    return 'Последняя активность: $date';
  }

  @override
  String get sessionsNone => 'Нет активных сеансов';

  @override
  String get sessionsLoadMore => 'Загрузить ещё';

  @override
  String get sessionsUnsupported =>
      'Управление сессиями требует Audiobookshelf 2.36 или новее.';

  @override
  String get sessionsLoadFailed =>
      'Не удалось загрузить устройства, на которых выполнен вход';

  @override
  String get sessionsLegacyNotice =>
      'У этого входа нет сессии обновления, поэтому Absorb не может определить это устройство в списке.';

  @override
  String get sessionsRemove => 'Выход из устройства';

  @override
  String get sessionsRemoveTitle => 'Выйти из устройства?';

  @override
  String get sessionsRemoveContent =>
      'Это удаляет сеанс обновления. Текущий доступ может продолжать работать, пока этот короткий токен не истечет.';

  @override
  String get sessionsRemoved => 'Вы вышли на этом устройстве';

  @override
  String get sessionsRemoveFailed => 'Не удалось выйти из устройства';

  @override
  String get sessionsSignOutAll => 'Выйти из всех устройств';

  @override
  String get sessionsSignOutAllTitle => 'Выйти из системы везде?';

  @override
  String get sessionsSignOutAllContent =>
      'Это удаляет каждую сессию обновления, включая это устройство. Существующие токены доступа могут работать, пока они не закончится.';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return 'Планировщик использует время сервера ($timeZone)';
  }

  @override
  String get podcastScheduleServerTimeUnknown =>
      'Планировщик использует время сервера';

  @override
  String get editServerAddressTitle => 'Редактировать адрес сервера';

  @override
  String editServerAddressSubtitle(String username) {
    return 'Обновите адрес для $username. Используйте это, если ваш сервер изменил адрес - это все равно тот же сервер, просто новый URL. Ваша статистика и загрузки сохраняются.';
  }

  @override
  String get editServerAddressField => 'Адрес сервера';

  @override
  String get editServerAddressUpdated => 'Адрес сервера обновлён';

  @override
  String get editServerAddressFailed => 'Не удалось обновить адрес сервера';

  @override
  String get editServerAddressAction => 'Редактировать адрес сервера';

  @override
  String get editServerConnectionTitle => 'Редактировать подключение к серверу';

  @override
  String editServerConnectionSubtitle(String username) {
    return 'Обновите адрес сервера и пользовательские заголовки для $username. Ваша статистика и загрузки сохраняются.';
  }

  @override
  String get editServerConnectionAction =>
      'Редактировать подключение к серверу';

  @override
  String get editServerConnectionUpdated => 'Подключение к серверу обновлено';

  @override
  String get editServerConnectionFailed =>
      'Не удалось обновить соединение с сервером';

  @override
  String get editCustomHeadersDescription =>
      'Используется для Cloudflare туннелей или обратных прокси. Эти заголовки применяются только к этой сохраненной учетной записи.';

  @override
  String get removeAccountAction => 'Удаление учётной записи';

  @override
  String get removeAccountTitle => 'Удалить аккаунт?';

  @override
  String removeAccountContent(String username, String server) {
    return 'Удалить $username на $server из сохраненных аккаунтов?\n\nВы всегда можете добавить его обратно позже, войдя в систему снова.';
  }

  @override
  String get switchAccountTitle => 'Сменить аккаунт?';

  @override
  String switchAccountContent(String username, String server) {
    return 'Переключиться на $username на $server?\n\nВаше воспроизведение будет остановлено и приложение перезагрузится с другими данными учетной записи.';
  }

  @override
  String get switchButton => 'Переключить';

  @override
  String get downloadLocationSheetTitle => 'Загрузить местоположение';

  @override
  String get downloadLocationSheetSubtitle =>
      'Выберите, где сохраняются аудиокниги';

  @override
  String get currentLocation => 'Текущее местоположение';

  @override
  String get existingDownloadsWarning =>
      'Существующие загрузки сохраняются в их текущем местоположении. Новый путь используется только для новых загрузок.';

  @override
  String get chooseFolder => 'Выбрать папку';

  @override
  String get openFolder => 'Открыть папку';

  @override
  String get chooseDownloadFolder => 'Выбрать папку для скачивания';

  @override
  String get storagePermissionDenied =>
      'Разрешение на доступ к памяти отклонено - включите его в настройках приложения';

  @override
  String get openSettings => 'Открыть настройки';

  @override
  String get storagePermissionRequired =>
      'Для своих мест загрузки нужно разрешение на доступ к хранилищу';

  @override
  String get cannotWriteToFolder =>
      'Запись в эту папку невозможна - выберите другое место или предоставьте доступ к файлам в настройках системы';

  @override
  String downloadLocationSetTo(String label) {
    return 'Место загрузки: $label';
  }

  @override
  String get resetToDefault => 'Сбросить по умолчанию';

  @override
  String get resetToDefaultStorage => 'Сбросить к хранилищу по умолчанию';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count загрузки находятся в старой пользовательской папке, которую больше нельзя открыть. Скачайте их заново или скройте это уведомление.',
      many:
          '$count загрузок находятся в старой пользовательской папке, которую больше нельзя открыть. Скачайте их заново или скройте это уведомление.',
      few:
          '$count загрузки находятся в старой пользовательской папке, которую больше нельзя открыть. Скачайте их заново или скройте это уведомление.',
      one:
          '$count загрузка находится в старой пользовательской папке, которую больше нельзя открыть. Скачайте её заново или скройте это уведомление.',
    );
    return '$_temp0';
  }

  @override
  String get redownload => 'Скачать снова';

  @override
  String get redownloadStarted => 'Скачать снова';

  @override
  String get dismiss => 'Отменить';

  @override
  String get tipsAndHiddenFeatures => 'Советы и скрытые возможности';

  @override
  String get tipsSubtitle => 'Получите максимум от Absorb';

  @override
  String get adminTitle => 'Админ сервера';

  @override
  String get adminTasksTitle => 'Активность сервера';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count задачи выполняются',
      many: '$count задач выполняются',
      few: '$count задачи выполняются',
      one: '$count задача выполняется',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => 'Недавняя активность сервера';

  @override
  String get adminTasksEmpty => 'Нет запущенных задач сервера';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '$added добавлено - $updated обновлено - $missing отсутствует';
  }

  @override
  String get adminServer => 'Сервер';

  @override
  String get adminVersion => 'Версия';

  @override
  String get adminUsers => 'Пользователи';

  @override
  String get adminOnline => 'Онлайн';

  @override
  String get adminBackup => 'Бэкап';

  @override
  String get adminPurgeCache => 'Очистить кеш';

  @override
  String get adminManage => 'Управление';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount аккаунты - $onlineCount онлайн';
  }

  @override
  String get adminPodcasts => 'Подкасты';

  @override
  String get adminPodcastsSubtitle => 'Поиск, добавление и управление шоу';

  @override
  String get adminScan => 'Сканировать';

  @override
  String get adminScanning => 'Сканирование...';

  @override
  String get adminMatchAll => 'Полное совпадение';

  @override
  String get adminMatching => 'Поиск совпадений...';

  @override
  String get adminMatchAllTitle => 'Совпадение со всеми элементами?';

  @override
  String adminMatchAllContent(String name) {
    return 'Сопоставить метаданные для всех элементов в $name? Это может занять некоторое время.';
  }

  @override
  String adminScanStarted(String name) {
    return 'Сканирование началось для $name';
  }

  @override
  String get adminBackupCreated => 'Резервная копия создана';

  @override
  String get adminBackupFailed => 'Не удалось создать резервную копию';

  @override
  String get adminCachePurged => 'Кэш очищен';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => 'Открыть в приложении';

  @override
  String get adminRmabAdd => 'Добавить интеграцию с ReadMeABook';

  @override
  String get adminRmabUrlTitle => 'ReadMeABook URL';

  @override
  String get adminRmabUrlHelp =>
      'Вставьте URL токена входа. Создайте его в RMAB, Admin, Users.';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get adminRmabInvalidUrl => 'Введите корректный URL с http(s)';

  @override
  String get adminRmabSaved => 'ReadMeABook сохранён';

  @override
  String get adminRmabRemoved => 'ReadMeABook удалён';

  @override
  String get adminRmabReload => 'Обновить';

  @override
  String get adminRmabLoadFailed =>
      'Не удалось загрузить ReadMeABook. Проверьте свой URL.';

  @override
  String get adminRmabConnected => 'Подключено';

  @override
  String get adminRmabAskAdmin =>
      'Получите URL входа от администратора сервера';

  @override
  String get adminRmabUrlHelpUser =>
      'Получите URL входа от администратора сервера. Он генерируется в RMAB > Администратор > Пользователи.';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABook - это сервис для запроса и скачивания аудиокниг. Он должен быть установлен и настроен администратором вашего сервера.';

  @override
  String get rmabConfigTitle => 'Подключение ReadMeABook';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABook - это самохостинг для запроса аудиокниг. Генерируйте ключ API в RMAB под Admin Dashboard > Settings > API, затем вставьте ниже URL сервера и токен. Absorb не поддерживает или не загружает какой-либо контент, он просто посылает запросы на ваш сервер.';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABook — это самохостинг для запроса аудиокниг. Запросите администратора вашего сервера для RMAB URL и API токен. Absorb не размещает или не загружает какие-либо материалы, он просто отправляет запросы на ваш сервер.';

  @override
  String get rmabConfigLearnMore => 'Подробнее о ReadMeABook';

  @override
  String get rmabConfigBaseUrlLabel => 'URL-адрес RMAB сервера';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.example.com';

  @override
  String get rmabConfigTokenLabel => 'API токен';

  @override
  String get rmabConfigTokenHint => 'rmab_...';

  @override
  String get rmabConfigLegacyUrlLabel =>
      'URL входа в веб-интерфейс (необязательно)';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get rmabConfigLegacyUrlHelp =>
      'Вставьте ваш URL автовхода, так что «Открыть в просмотре браузера» вы вошли в систему. Оставьте пустым, чтобы использовать обычный вход.';

  @override
  String get rmabConfigHeadersHelp =>
      'Дополнительные заголовки, посылаемые с каждым запросом ReadMeABook, для обратных прокси типа доступа Cloudflare Access.';

  @override
  String get rmabConfigConnect => 'Подключиться';

  @override
  String get rmabConfigDisconnect => 'Отключиться';

  @override
  String get rmabConfigOpenWebView => 'Открыть в просмотре браузера';

  @override
  String rmabConfigConnectedAs(String name) {
    return 'Подключено как $name';
  }

  @override
  String get rmabConfigErrorInvalidUrl => 'Введите корректный URL с http(s)';

  @override
  String get rmabConfigErrorMissingToken => 'Введите свой API-токен';

  @override
  String get rmabConfigErrorUnauthorized => 'Токен отклонён сервером';

  @override
  String get rmabConfigErrorForbidden =>
      'Этот токен не допускается для этого действия';

  @override
  String get rmabConfigErrorNetwork =>
      'Не удалось подключиться к RMAB. Проверьте URL-адрес.';

  @override
  String get rmabConfigErrorGeneric => 'Невозможно подключиться';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABook подключён';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABook отключён';

  @override
  String get rmabRequestCta => 'Запрос через ReadMeABook';

  @override
  String get rmabSearchHeader => 'Запрос через ReadMeABook';

  @override
  String get rmabSearchHint => 'Поиск по названию или автору';

  @override
  String get rmabSearchEmpty => 'Нет совпадений на вашем сервере ReadMeABook';

  @override
  String get rmabSearchError => 'Не удалось найти ReadMeABook';

  @override
  String get rmabSearchPrompt => 'Введите название или автора для поиска';

  @override
  String get rmabSearchFooterPrompt => 'Ищете что-то еще?';

  @override
  String rmabSearchFooterCta(String query) {
    return 'Поиск в ReadMeABook для \"$query\"';
  }

  @override
  String get rmabBookDetailExplainer =>
      'Этот запрос будет отправлен через ваш сервер ReadMeABook. Администратор будет проверять и обрабатывать его. Вы можете отслеживать его под My Requests на плитке ReadMeABook.';

  @override
  String get rmabBookAlreadyAvailable => 'Уже в вашей библиотеке';

  @override
  String get rmabBookAlreadyRequested => 'Уже запрошено';

  @override
  String get rmabRequestSubmitting => 'Отправляем…';

  @override
  String get rmabRequestSent => 'Запрос отправлен';

  @override
  String get rmabRequestErrorAlreadyAvailable => 'Уже в вашей библиотеке';

  @override
  String get rmabRequestErrorBeingProcessed => 'Уже в обработке';

  @override
  String get rmabRequestErrorDuplicate => 'Вы уже запрашивали это';

  @override
  String get rmabRequestErrorValidation => 'Не удалось отправить запрос';

  @override
  String get rmabRequestErrorUserNotFound =>
      'Токен пользователя больше не существует. Переподключение ReadMeABook.';

  @override
  String get rmabRequestErrorIgnored =>
      'Эта книга находится в вашем списке игнор';

  @override
  String get rmabRequestErrorGeneric => 'Не удалось отправить запрос';

  @override
  String get rmabRequestErrorTokenRejected =>
      'Токен отклонен сервером. Переподключение ReadMeABook.';

  @override
  String get rmabMyRequestsTab => 'Мои Запросы';

  @override
  String get rmabSetupTab => 'Настройки';

  @override
  String get rmabMyRequestsEmpty => 'Вы еще не запросили ни одной книги';

  @override
  String get rmabMyRequestsError => 'Не удалось загрузить запросы';

  @override
  String get rmabMyRequestsRefresh => 'Обновить';

  @override
  String get rmabRequestDetailTitle => 'Детали запроса';

  @override
  String get rmabRequestDetailStatus => 'Статус';

  @override
  String get rmabRequestDetailRequestedOn => 'Запрошено';

  @override
  String get rmabRequestDetailCompletedOn => 'Выполнено';

  @override
  String get rmabRequestDetailProgress => 'Прогресс';

  @override
  String get rmabStatusActive => 'В процессе';

  @override
  String get rmabStatusWaiting => 'Ожидание';

  @override
  String get rmabStatusAvailable => 'Доступно';

  @override
  String get rmabStatusDownloaded => 'Загружено';

  @override
  String get rmabStatusFailed => 'Ошибка';

  @override
  String get rmabStatusCancelled => 'Отменено';

  @override
  String get rmabStatusDenied => 'Отказано';

  @override
  String get rmabStatusUnknown => 'Неизвестно';

  @override
  String narratedBy(String narrator) {
    return 'Распространяется $narrator';
  }

  @override
  String get onAudible => 'на Audible';

  @override
  String percentComplete(String percent) {
    return '$percent% выполнено';
  }

  @override
  String get absorbing => 'Поглощение...';

  @override
  String get absorbAgain => 'Поглощение снова';

  @override
  String get absorb => 'Поглощение';

  @override
  String get ebookOnlyNoAudio => 'только eBook - без аудио';

  @override
  String get absorbAudioNotDownloaded => 'Аудио не загружено';

  @override
  String get absorbAudioNotDownloadedEbookOnly =>
      'Аудио не загружено, только ebook';

  @override
  String get fullyAbsorbed => 'Полностью Поглощено';

  @override
  String get fullyAbsorbAction => 'Полное Поглощение';

  @override
  String get fullyAbsorbAllAction => 'Полностью поглотить все';

  @override
  String get removeFromAbsorbing => 'Удалить из Поглощения';

  @override
  String get addToAbsorbing => 'Добавить в Поглощение';

  @override
  String get absorbNext => 'Поглощение след';

  @override
  String get absorbNextAdded => 'Следующий в Поглощении';

  @override
  String get absorbLast => 'Поглощение последнего';

  @override
  String get absorbNextHint => 'Сразу после того, что сейчас играет';

  @override
  String get absorbLastHint => 'В конец списка';

  @override
  String get removedFromAbsorbing => 'Удалено из Поглощения';

  @override
  String get addedToAbsorbing => 'Добавлено в Поглощение';

  @override
  String get removeFromContinueListening => 'Удалить из Продолжить слушать';

  @override
  String get removedFromContinueListening => 'Удалить из Продолжить слушать';

  @override
  String get removeFromContinueReading => 'Убрать из «Продолжить чтение»';

  @override
  String get removedFromContinueReading => 'Убрано из «Продолжить чтение»';

  @override
  String get sessionAdd => 'Добавить сессию';

  @override
  String sessionListenedFor(String duration) {
    return 'Прослушано: $duration';
  }

  @override
  String sessionReadFor(String duration) {
    return 'Прочитано: $duration';
  }

  @override
  String get sessionStartLabel => 'Начало в';

  @override
  String get sessionAdded => 'Сессия добавлена';

  @override
  String get sessionAddFailed => 'Не удалось добавить сессию';

  @override
  String get removeSeriesFromContinueSeries => 'Удалить из Продолжить серию';

  @override
  String get removedSeriesFromContinueSeries => 'Убрано из «Продолжить серию»';

  @override
  String get couldNotUpdate => 'Не удалось обновить, попробуйте ещё раз';

  @override
  String get addToPlaylist => 'Добавить в плейлист';

  @override
  String get addToCollection => 'Добавить в коллекцию';

  @override
  String get downloadEbook => 'Скачать eBook';

  @override
  String get downloadEbookAgain => 'Скачать eBook снова';

  @override
  String get resetProgress => 'Сбросить прогресс';

  @override
  String get lookupLocalMetadata => 'Найти локальные метаданные';

  @override
  String get reLookupLocalMetadata => 'Найти локальные метаданные заново';

  @override
  String get clearLocalMetadata => 'Очистить локальные метаданные';

  @override
  String get searchOnGoodreads => 'Искать на Goodreads';

  @override
  String get editServerDetails => 'Изменить данные сервера';

  @override
  String get encodeTab => 'Кодирование';

  @override
  String get codec => 'Кодек';

  @override
  String get bitrate => 'Битрейт';

  @override
  String get channels => 'Каналы';

  @override
  String get mono => 'Моно';

  @override
  String get stereo => 'Стерео';

  @override
  String get startM4bEncode => 'Запустить кодирование M4B';

  @override
  String get encodeStarted => 'M4B кодирование запущено';

  @override
  String get encodeFailed => 'Не удалось запустить кодирование';

  @override
  String get encodeFinished => 'Завершено кодирование M4B';

  @override
  String get currentlyLabel => 'Сейчас:';

  @override
  String encodeOutputPathNote(String path) {
    return 'Готовый файл M4B будет помещен в папку аудиокниг: $path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return 'Резервная копия исходных аудиофайлов будет сохранена в: /metadata/cache/items/$itemId/. Не забывайте периодически очищать кэш элементов.';
  }

  @override
  String get encodeTimeNote => 'Кодирование может занять до 30 минут.';

  @override
  String get encodeRescanNote =>
      'Если слежение за папками отключено, после этого нужно будет заново просканировать эту аудиокнигу.';

  @override
  String get aboutSection => 'О приложении';

  @override
  String chaptersCount(int count) {
    return 'Главы ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return 'Аудио треки ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return 'Файлы библиотеки ($count)';
  }

  @override
  String get chapters => 'Главы';

  @override
  String get noChaptersBook => 'В этой книге нет глав';

  @override
  String get noChaptersPodcast => 'В этом подкасте нет глав';

  @override
  String get failedToLoad => 'Не удалось загрузить';

  @override
  String startedDate(String date) {
    return 'Начато $date';
  }

  @override
  String finishedDate(String date) {
    return 'Прослушано $date';
  }

  @override
  String andCountMore(int count) {
    return 'и ещё $count';
  }

  @override
  String get markAsFullyAbsorbedQuestion =>
      'Отметить как полностью поглощённое?';

  @override
  String get markAsFullyAbsorbedContent =>
      'Это установит ваш прогресс на 100% и прекратит воспроизведение, если эта книга проигрывается.';

  @override
  String get markedAsFinishedNiceWork =>
      'Помечено как прослушано - красивая работа!';

  @override
  String get failedToUpdateCheckConnection =>
      'Не удалось обновить - проверьте ваше соединение';

  @override
  String get markedFinishedWillSync =>
      'Отмечено как завершённое, синхронизируется, когда вы снова будете в сети';

  @override
  String get markAsNotFinishedQuestion => 'Пометить как не прослушано?';

  @override
  String get markAsNotFinishedContent =>
      'Это очистит статус прослушано и вернет вашу позицию на начало.';

  @override
  String get unmark => 'Снять метку';

  @override
  String get markedAsNotFinishedBackAtIt =>
      'Помечено как не прослушано - Ещё разок!';

  @override
  String get resetProgressQuestion => 'Сбросить прогресс?';

  @override
  String get resetProgressListeningAndReading =>
      'Прогресс прослушивания и чтения будет сброшен до 0%.';

  @override
  String get resetProgressListening =>
      'Прогресс прослушивания будет сброшен до 0%.';

  @override
  String get resetProgressReading => 'Прогресс чтения будет сброшен до 0%.';

  @override
  String get resetProgressMarksUnread =>
      'Книга также будет отмечена как непрочитанная.';

  @override
  String get resetProgressCantUndo => 'Это нельзя отменить.';

  @override
  String get progressResetFreshStart => 'Прогресс сброшен - свежий старт!';

  @override
  String get clearLocalMetadataQuestion => 'Очистить локальные метаданные?';

  @override
  String get clearLocalMetadataContent =>
      'Это удалит локально сохраненные метаданные и вернется к данным от сервера.';

  @override
  String get localMetadataCleared => 'Локальные метаданные удалены';

  @override
  String get saveEbook => 'Сохранить eBook';

  @override
  String get noEbookFileFound => 'Не найден файл ebook';

  @override
  String get bookmark => 'Закладка';

  @override
  String get bookmarks => 'Закладки';

  @override
  String bookmarksWithCount(int count) {
    return 'Закладки ($count)';
  }

  @override
  String get playbackSpeed => 'Скорость воспроизведения';

  @override
  String get noBookmarksYet => 'Пока нет закладок';

  @override
  String get longPressBookmarkHint =>
      'Долгое нажатие на кнопку закладки для быстрого сохранения';

  @override
  String get addBookmark => 'Добавить закладку';

  @override
  String get editBookmark => 'Изменить закладку';

  @override
  String get titleLabel => 'Название';

  @override
  String get noteOptionalLabel => 'Заметка (необязательно)';

  @override
  String get editLayout => 'Редактировать макет';

  @override
  String get inMenu => 'В меню';

  @override
  String get bookmarkAdded => 'Закладка добавлена';

  @override
  String get startPlayingSomethingFirst => 'Начните играть что-то вначале';

  @override
  String get playbackHistory => 'История воспроизведения';

  @override
  String get historyLocalTab => 'История';

  @override
  String get historyServerTab => 'Сессии';

  @override
  String get historyNoServerSessions =>
      'Сессий сервера для этого элемента пока нет';

  @override
  String get historyServerLoadFailed => 'Не удалось загрузить сессии сервера';

  @override
  String get clearHistoryTooltip => 'Очистить историю';

  @override
  String get tapEventToJump =>
      'Коснитесь события, чтобы перейти к этой позиции';

  @override
  String get noHistoryYet => 'Истории пока нет';

  @override
  String jumpedToPosition(String position) {
    return 'Переход к $position';
  }

  @override
  String get jumpUndoMessage => 'Место изменено';

  @override
  String get jumpUndoAction => 'Отменить';

  @override
  String booksInSeriesCount(int count) {
    return '$count книг в этой серии';
  }

  @override
  String bookNumber(String number) {
    return 'Книга $number';
  }

  @override
  String downloadRemainingCount(int count) {
    return 'Осталось загрузок ($count)';
  }

  @override
  String get downloadAll => 'Скачать все';

  @override
  String get markAllNotFinished => 'Отметить всё как не прослушано';

  @override
  String get markAllFinished => 'Отметить всё как прослушано';

  @override
  String get markAllNotFinishedQuestion => 'Отметить всё как не прослушано?';

  @override
  String get fullyAbsorbSeries => 'Полностью Absorb серии?';

  @override
  String get turnAutoDownloadOff => 'Выключить автозагрузку';

  @override
  String get turnAutoDownloadOn => 'Включить автозагрузку';

  @override
  String get autoDownloadThisSeries => 'Автозагрузка этой серии?';

  @override
  String get autoDownloadSeriesContent =>
      'Автоматически загружать следующие книги по мере прослушивания.';

  @override
  String get standalone => 'Автономно';

  @override
  String get episodes => 'Выпуски';

  @override
  String get noEpisodesFound => 'Эпизоды не найдены';

  @override
  String get markFinished => 'Отметить как прослушано';

  @override
  String get markUnfinished => 'Отметить как не прослушано';

  @override
  String get allEpisodes => 'Все эпизоды';

  @override
  String get aboutThisEpisode => 'Об этом эпизоде';

  @override
  String get reversePlayOrder => 'Обратный порядок воспроизведения';

  @override
  String selectedCount(int count) {
    return '$count выбрано';
  }

  @override
  String get selectAll => 'Выбрать все';

  @override
  String get deselectAll => 'Отменить всё';

  @override
  String get autoDownloadThisPodcast => 'Автозагрузка этого подкаста?';

  @override
  String get autoDownloadPodcastContent =>
      'Автоматически загружать следующие эпизоды по мере прослушивания.';

  @override
  String get download => 'Скачать';

  @override
  String get deleteDownload => 'Удалить загруженные';

  @override
  String get casting => 'Трансляция';

  @override
  String get castingTo => 'Транслировать на';

  @override
  String get editDetails => 'Редактировать сведения';

  @override
  String get quickMatch => 'Быстрое совпадение';

  @override
  String get quickMatchNoUpdates => 'Обновления не требуется';

  @override
  String get custom => 'Кастомный';

  @override
  String get authorOptionalLabel => 'Автор (необязательно)';

  @override
  String get noResultsFound =>
      'Нет результатов.\nПопробуйте изменить запрос или поставщика.';

  @override
  String get searchForMetadataAbove => 'Искать метаданные выше';

  @override
  String get applyThisMatch => 'Применить это совпадение?';

  @override
  String get metadataUpdated => 'Метаданные обновлены';

  @override
  String get failedToUpdateMetadata => 'Не удалось обновить метаданные';

  @override
  String get subtitleLabel => 'Субтитры';

  @override
  String get authorLabel => 'Автор';

  @override
  String get narratorLabel => 'Чтец';

  @override
  String get seriesLabel => 'Серия';

  @override
  String get addSeries => 'Добавить серию';

  @override
  String get removeSeries => 'Удалить серию';

  @override
  String get descriptionLabel => 'Описание';

  @override
  String get publisherLabel => 'Издатель';

  @override
  String get yearLabel => 'Год';

  @override
  String get genresLabel => 'Жанры';

  @override
  String get tagsLabel => 'Теги';

  @override
  String get commaSeparated => 'Разделенные запятой';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => 'Обложка';

  @override
  String get coverRemove => 'Удалить обложку';

  @override
  String get coverRemoveConfirm =>
      'Удалить обложку этой книги? Вместо нее будет показана сгенерированная карта.';

  @override
  String get coverRemoved => 'Обложка удалена';

  @override
  String get coverRemoveFailed => 'Не удалось удалить обложку';

  @override
  String get coverUrlLabel => 'URL обложки';

  @override
  String get coverUrlHint => 'https://...';

  @override
  String get localMetadata => 'Локальные метаданные';

  @override
  String get overrideLocalDisplay => 'Переопределить локальное отображение';

  @override
  String get metadataSavedLocally => 'Метаданные сохранены локально';

  @override
  String get notes => 'Заметки';

  @override
  String get newNote => 'Новая заметка';

  @override
  String get editNote => 'Редактировать заметку';

  @override
  String get noNotesYet => 'Заметок пока нет';

  @override
  String get markdownIsSupported => 'Поддерживается Markdown';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => 'Сохраняет форматирование нетронутым';

  @override
  String get plainTextTxt => 'Простой текст (.txt)';

  @override
  String get simpleTextNoFormatting => 'Простой текст, без форматирования';

  @override
  String get untitledNote => 'Заметка без названия';

  @override
  String get titleHint => 'Название';

  @override
  String get noteBodyHint => 'Напиши заметку... (поддерживает markdown)';

  @override
  String get nothingToPreview => 'Нет ничего для предосмотра';

  @override
  String get audioEnhancements => 'Улучшение звука';

  @override
  String get presets => 'ПРЕСЕТЫ';

  @override
  String get equalizer => 'ЭКВАЛАЙЗЕР';

  @override
  String get effects => 'ЭФФЕКТЫ';

  @override
  String get bassBoost => 'Усиление Басов';

  @override
  String get surround => 'Объёмный';

  @override
  String get loudness => 'Громкость';

  @override
  String get pitch => 'Высота тона';

  @override
  String get monoAudio => 'Монозвук';

  @override
  String get skipSilence => 'Пропускать тишину';

  @override
  String get resetAll => 'Сбросить все';

  @override
  String get collectionNotFound => 'Коллекция не найдена';

  @override
  String get deleteCollection => 'Удалить коллекцию';

  @override
  String get deleteCollectionContent =>
      'Ты действительно хочешь удалить эту коллекцию?';

  @override
  String get deleteCollectionFailed => 'Не удалось удалить коллекцию';

  @override
  String get deletePermissionRequired =>
      'Требуется разрешение на удаление. Попросите root администратора предоставить вам разрешение на удаление.';

  @override
  String get deleteFilesCheckbox => 'Также удалить файлы на сервере';

  @override
  String get deleteFilesCheckedHint => 'Файлы удалены с сервера безвозвратно.';

  @override
  String get deleteFilesUncheckedHint =>
      'Файлы остаются на сервере, поэтому при следующем сканировании библиотеки их можно будет вернуть.';

  @override
  String get deleteFromServerAction => 'Удалить с сервера';

  @override
  String get deleteFromServerTitle => 'Удалить с сервера';

  @override
  String deleteFromServerContent(String title) {
    return 'Удалить \"$title\" из Audiobookshelf?';
  }

  @override
  String deletedFromServer(String title) {
    return 'Удалено \"$title\"';
  }

  @override
  String get deleteFromServerFailed =>
      'Не удалось удалить это. Проверьте логи сервера.';

  @override
  String get playlistNotFound => 'Плейлист не найден';

  @override
  String get deletePlaylist => 'Удалить плейлист';

  @override
  String get deletePlaylistContent =>
      'Вы уверены, что хотите удалить этот плейлист?';

  @override
  String get newPlaylist => 'Новый плейлист';

  @override
  String get playlistNameHint => 'Название плейлиста';

  @override
  String addedToName(String name) {
    return 'Добавлено в \"$name\"';
  }

  @override
  String get failedToAdd => 'Ошибка добавления';

  @override
  String get newCollection => 'Новая коллекция';

  @override
  String get collectionNameHint => 'Название коллекции';

  @override
  String get listsNewCollectionSubtitle =>
      'Группируйте книги в хранящийся список';

  @override
  String get listsNewCollectionNeedsBookSubtitle =>
      'Начать с хотя бы одной книгой';

  @override
  String get listsNewPlaylistSubtitle => 'Построeние книг для прослушивания';

  @override
  String get listsAddBooksNow => 'Добавить книги сейчас';

  @override
  String get listsPickBooksNext =>
      'Далее вы выберете книги. Коллекция на этом сервере должна иметь хотя бы одну книгу.';

  @override
  String get listsCreate => 'Создать';

  @override
  String get listsCollectionNeedsBook =>
      'Коллекция должна иметь хотя бы одну книгу, так что ничего не было создано.';

  @override
  String get listsCreateFailed => 'Не удалось создать';

  @override
  String get castToDevice => 'Передача на устройство';

  @override
  String get settingsGroupCasting => 'Трансляция';

  @override
  String get castThroughPhoneLabel => 'Транслировать через этот телефон';

  @override
  String get castThroughPhoneSubtitle =>
      'Для сервера, до которого устройство трансляции не может добраться само. Во время трансляции телефон должен оставаться в той же сети Wi-Fi';

  @override
  String get castNarratedUnavailable =>
      'Книгу с озвучкой из e-book нельзя транслировать';

  @override
  String get searchingForCastDevices => 'Поиск Cast устройств...';

  @override
  String get castDevice => 'Устройство для трансляции';

  @override
  String get stopCasting => 'Остановить трансляцию';

  @override
  String get disconnect => 'Отключиться';

  @override
  String get audioOutput => 'Аудиовыход';

  @override
  String get noOutputDevicesFound => 'Устройства вывода не найдены';

  @override
  String get welcomeToAbsorb => 'Добро пожаловать в Absorb';

  @override
  String get welcomeTagline => 'Клиент Audiobookshelf.';

  @override
  String get welcomeAbsorbingTitle => 'Поглощение';

  @override
  String get welcomeAbsorbingIntro =>
      'Мы говорим «поглощать» вместо «играть» и «слушать». Больше нравятся привычные слова? Переключить можно в настройках.';

  @override
  String get welcomeAbsorbingTabBullet =>
      'Вкладка «Поглощение» - то, что вы сейчас слушаете';

  @override
  String get welcomeAbsorbButtonBullet =>
      'Кнопка «Поглощение» - запустить воспроизведение';

  @override
  String get welcomeFullyAbsorbBullet =>
      'Полное Поглощение - отметить как прослушано';

  @override
  String get welcomeGettingAroundTitle => 'Как тут ориентироваться';

  @override
  String get welcomeGettingAroundBody =>
      'Нажмите на любую обложку, чтобы открыть подробности. Карточки «Продолжить слушать» работают иначе: нажмите, чтобы сразу начать воспроизведение, или нажмите и удерживайте, чтобы открыть подробности.';

  @override
  String get welcomeMakeItYoursTitle => 'Настройте под себя';

  @override
  String get welcomeMakeItYoursBody =>
      'Поэкспериментируйте с настройками, чтобы подстроить Absorb под себя. Раздел «Советы и скрытые возможности» стоит посмотреть.';

  @override
  String get getStarted => 'Приступить к работе';

  @override
  String get showMore => 'Показать еще';

  @override
  String get showLess => 'Показать меньше';

  @override
  String get readMore => 'Подробнее';

  @override
  String get removeDownloadQuestion => 'Удалить загрузки?';

  @override
  String get removeDownloadContent => 'Это будет удалено с вашего устройства.';

  @override
  String get removeWhichDownload =>
      'Аудиокнига и e-book сохранены на этом устройстве. Выберите, что удалить.';

  @override
  String get downloadRemoved => 'Загрузка удалена';

  @override
  String get finished => 'Прослушано';

  @override
  String get saved => 'Скачано';

  @override
  String get selectLibrary => 'Выбери библиотеку';

  @override
  String get switchLibraryTooltip => 'Переключить библиотеку';

  @override
  String get refreshTooltip => 'Обновить';

  @override
  String get openNowPlayingTooltip => 'Открыть «Поглощение»';

  @override
  String get previousChapterTooltip => 'Предыдущая глава';

  @override
  String get nextChapterTooltip => 'Следующая глава';

  @override
  String get noBooksFound => 'Книги не найдены';

  @override
  String get userFallback => 'Пользователь';

  @override
  String get rootAdmin => 'Корневой админ';

  @override
  String get admin => 'Админ';

  @override
  String get serverAdmin => 'Админ сервера';

  @override
  String get serverAdminSubtitle =>
      'Управление пользователями, библиотеками и настройками сервера';

  @override
  String serverUpdateAvailable(String version) {
    return 'Доступно обновление сервера $version';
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
  String get justNow => 'Только что';

  @override
  String minutesAgo(int count) {
    return '$countм назад';
  }

  @override
  String hoursAgo(int count) {
    return '$count ч назад';
  }

  @override
  String daysAgo(int count) {
    return '$countд назад';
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
  String get coverPlayPause => 'Обложка воспроизведение/пауза';

  @override
  String get coverPlayPauseOnSubtitle =>
      'Вкл - нажмите на обложку для воспроизведения/паузы';

  @override
  String get coverPlayPauseOffSubtitle =>
      'Выкл - выделенная кнопка воспроизведения/паузы в панели управления';

  @override
  String get cardBackground => 'Фон карточки';

  @override
  String get bookCardsBackground => 'Карточки книг';

  @override
  String get bookCardsBackgroundSubtitle =>
      'За карточкой плеера и сведениями о книге';

  @override
  String get cardBackgroundBlurred => 'Размытый';

  @override
  String get cardBackgroundGradient => 'Градиент';

  @override
  String get cardBackgroundSolid => 'Сплошной';

  @override
  String get cardMotionTitle => 'While playing';

  @override
  String get cardMotionSubtitle => 'On the card of the book that is playing';

  @override
  String get cardMotionGlow => 'Glow';

  @override
  String get cardMotionFireflies => 'Fireflies';

  @override
  String get cardBackgroundTonal => 'Тональный';

  @override
  String get watchVersionMismatchTitle => 'Часы и телефон не совпадают';

  @override
  String get keyboardShortcuts => 'Сочетания клавиш';

  @override
  String get startWithWindowsLabel => 'Start with Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Open the app when you sign in to this computer';

  @override
  String get startWithWindowsFailed => 'Could not change this in Windows';

  @override
  String get shortcutPlayPause => 'Воспроизведение или пауза';

  @override
  String get shortcutSkip => 'Перемотка назад или вперёд';

  @override
  String get shortcutChapter => 'Предыдущая или следующая глава';

  @override
  String get shortcutTabs => 'Переключение вкладок';

  @override
  String get shortcutSearch => 'Поиск';

  @override
  String get shortcutBack => 'Назад';

  @override
  String get shortcutKeysPlayPause => 'Пробел';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + Влево или Вправо';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Shift + Влево или Вправо';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + от 1 до 5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + запятая';
  }

  @override
  String get shortcutKeysBack => 'Alt + Влево или кнопка «Назад» на мыши';

  @override
  String get watchVersionOlderBody =>
      'Absorb на ваших часах старее, чем на этом телефоне. Включите автообновление в настройках приложения на часах или установите новое приложение для часов.';

  @override
  String get watchVersionNewerBody =>
      'Absorb на ваших часах новее, чем на этом телефоне. Обновите Absorb на этом телефоне, чтобы версии совпадали.';

  @override
  String get cardBackgroundHydroDip => 'Аквапринт';

  @override
  String get cardBackgroundSoak => 'Пропитка';

  @override
  String get cardBackgroundSoakIn => 'Впитывание';

  @override
  String get cardSwipeStyle => 'Стиль смахивания карточек';

  @override
  String get cardSwipeStyleClassic => 'Классический';

  @override
  String get cardSwipeStyleCarousel => 'Карусель';

  @override
  String get cardSwipeStyleStack => 'Стопка';

  @override
  String get queueModeMergedSubtitle =>
      'Воспроизведение останавливается, очередь вручную или автоматическое воспроизведение следующего элемента';

  @override
  String get queueModeSeriesLabel => 'Серии';

  @override
  String get queueModeShowLabel => 'Показать';

  @override
  String get queueModeInfoSeries => 'Серии';

  @override
  String get queueModeInfoSeriesDesc =>
      'Автоматически проигрывает следующую книгу в серии или в следующем эпизоде в подкасте.';

  @override
  String get resetButtonGridQuestion => 'Сбросить сетку кнопок?';

  @override
  String get resetButtonGridContent =>
      'Это восстановит стандартную раскладку кнопок, порядок и настройки переключателей.';

  @override
  String get reset => 'Сбросить';

  @override
  String get buttonGridReset => 'Сброс сетки кнопок';

  @override
  String get resetButtonGrid => 'Сбросить сетку кнопок';

  @override
  String get chapterBarrierOnRewind => 'Барьер на перемотке';

  @override
  String get chapterBarrierInfoTitle => 'Барьер глав';

  @override
  String get chapterBarrierInfoContent =>
      'При переходе назад, воспроизведение будет переходить к началу текущей главы, а не к предыдущей.\n\nЧтобы обойти барьер, нажмите на кнопку \"назад\" дважды в течение 2 секунд.';

  @override
  String get chapterBarrierOnRewindOnSubtitle =>
      'Вкл - перемотать назад в начало главы';

  @override
  String get chapterBarrierOnRewindOffSubtitle =>
      'Выкл - перемотка пересекает границы глав';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return 'Вкл - $minс до $maxв зависимости от длины паузы';
  }

  @override
  String get rewindOnSessionStart => 'Перемотка при запуске сессии';

  @override
  String get rewindOnSessionStartInfoContent =>
      'Обычная автоматическая перемотка назад запускается при возобновлении воспроизведения после паузы в рамках активного сеанса. Этот параметр добавляет перемотку назад при запуске совершенно нового сеанса — например, после закрытия приложения, остановки воспроизведения или повторного открытия приложения. \n\n Если эта функция включена, при каждом новом сеансе воспроизведения происходит полная перемотка назад на максимальное количество секунд, чтобы вы могли продолжить с того места, на котором остановились.';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return 'Включен - перемотка $secondsс при запуске новой сессии';
  }

  @override
  String rewindActivationDelayValue(String seconds) {
    return '${seconds}s+';
  }

  @override
  String rewindRangeValue(String min, String max) {
    return '$minс – $maxс';
  }

  @override
  String rewindSecondsPause(String seconds) {
    return 'Приостановить $seconds';
  }

  @override
  String rewindMinPause(String minutes) {
    return '$minutes мин. пауза';
  }

  @override
  String rewindHrPause(String hours) {
    return 'Приостановить $hours';
  }

  @override
  String get rewindOneHrPause => '1 час паузы';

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
    return '$minutes мин';
  }

  @override
  String get chimeBeforeSleep => 'Колокольчик перед сном';

  @override
  String get chimeBeforeSleepOnSubtitle =>
      'Проигрывает мягкое оповещение перед окончанием таймера';

  @override
  String get chimeBeforeSleepOffSubtitle =>
      'Без звукового оповещения перед сном';

  @override
  String get windDownDuration => 'Длительность затухания';

  @override
  String windDownDurationSubtitle(int seconds) {
    return 'Нарастание и звон начинаются за $seconds до сна';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return 'Постепенно снижать громкость последние $secondsс';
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
  String get endOfChapterShort => 'Конец главы';

  @override
  String get endOfChapterOnSubtitle => 'Остановка в конце текущей главы';

  @override
  String get endOfChapterOffSubtitle => 'Использовать таймер сна';

  @override
  String get showExplicitBadge => 'Показать явный значок';

  @override
  String get showExplicitBadgeOnSubtitle =>
      'Чрезмерные элементы показывают значок \"E\"';

  @override
  String get showExplicitBadgeOffSubtitle => 'Выкл - явный значок скрыт';

  @override
  String get showEbookBadge => 'Показать значок ebook';

  @override
  String get showEbookBadgeOnSubtitle =>
      'Книги с ebook отображают значок книги на обложке';

  @override
  String get showEbookBadgeOffSubtitle => 'Выкл - значок скрыт';

  @override
  String get libraryFallback => 'Библиотека';

  @override
  String get preReleaseUpdatesInfoTitle => 'Пред-релизные обновления';

  @override
  String get preReleaseUpdatesInfoContent =>
      'Когда включено, проверка обновлений также уведомит вас о альфа-релизных сборках с GitHub. Они могут быть менее стабильными, но включают в себя последние функции и исправления.';

  @override
  String get includePreReleases => 'Включить предрелизы';

  @override
  String get includePreReleasesOnSubtitle =>
      'Вкл - проверка на альфа и предварительные релизы';

  @override
  String get includePreReleasesOffSubtitle => 'Выкл - только стабильные версии';

  @override
  String get setTooltip => 'Задать';

  @override
  String get saveAbsorbBackup => 'Сохранить резервную копию Absorb';

  @override
  String get checkForUpdate => 'Проверить наличие обновлений';

  @override
  String get onLatestVersion => 'Установлена последняя версия';

  @override
  String get updateAvailable => 'Доступно обновление';

  @override
  String get preReleaseAvailable => 'Доступен предварительный релиз';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'Доступен новый $kind от Absorb: $latest\n\nВы используете $current.';
  }

  @override
  String get updateKindPreRelease => 'предварительный релиз';

  @override
  String get updateKindVersion => 'версия';

  @override
  String get downloadButton => 'Скачать';

  @override
  String get updateDownloading => 'Загрузка обновления...';

  @override
  String get updateInstallPermissionDenied =>
      'Доступ запрещен. Включите \"Установить из неизвестных источников\" для Absorb в настройках системы.';

  @override
  String get updateOpeningInBrowser =>
      'Не удалось обновить приложение, открытие браузера';

  @override
  String get sendToEreader => 'Отправить в E-Reader';

  @override
  String sendingToEreader(String device) {
    return 'Отправка на $device...';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return 'Отправлено на $device';
  }

  @override
  String get sendToEreaderFailed => 'Не удалось отправить на eBook';

  @override
  String get pickEreaderDevice => 'Выбрать устройство';

  @override
  String get adminEmail => 'Почта';

  @override
  String get adminEmailSubtitle => 'Устройства SMTP и e-reader';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => 'Инструкция по настройке';

  @override
  String get smtpHost => 'Хост';

  @override
  String get smtpPort => 'Порт';

  @override
  String get smtpSecure => 'Безопасность';

  @override
  String get smtpRejectUnauthorized => 'Отклонить несанкционированный TLS';

  @override
  String get smtpUser => 'Логин';

  @override
  String get smtpPass => 'Пароль';

  @override
  String get smtpFromAddress => 'С адреса';

  @override
  String get smtpTestAddress => 'Адрес теста';

  @override
  String get smtpSendTest => 'Отправить тест';

  @override
  String get smtpSaveSettings => 'Сохранить';

  @override
  String get smtpSaved => 'Настройки Email сохранены';

  @override
  String get smtpSaveFailed => 'Не удалось сохранить настройки email';

  @override
  String get smtpTestSent => 'Тестовый email отправлен';

  @override
  String get smtpTestFailed => 'Тестовый email не удался';

  @override
  String get ereaderDevicesTitle => 'Устройства E-Reader';

  @override
  String get ereaderDevicesEmpty => 'Нет устройств. Добавьте ниже.';

  @override
  String get addEreaderDevice => 'Добавить устройство';

  @override
  String get editEreaderDevice => 'Редактировать устройство';

  @override
  String get deleteEreaderDevice => 'Удалить';

  @override
  String get ereaderDeviceName => 'Название';

  @override
  String get ereaderDeviceEmail => 'Адрес электронной почты';

  @override
  String get ereaderAvailability => 'Кто может использовать данное устройство';

  @override
  String get ereaderAvailAdminOrUp => 'Только администраторы';

  @override
  String get ereaderAvailUserOrUp => 'Все пользователи';

  @override
  String get ereaderAvailGuestOrUp => 'Кто угодно';

  @override
  String get ereaderAvailSpecificUsers => 'Определенные пользователи';

  @override
  String ereaderSpecificUsersN(int count) {
    return 'Определенных пользователей ($count)';
  }

  @override
  String get ereaderDevicesSaved => 'Устройства сохранены';

  @override
  String get ereaderDevicesSaveFailed => 'Не удалось сохранить устройства';

  @override
  String libraryCountOne(int count) {
    return 'Библиотеки $count';
  }

  @override
  String libraryCountOther(int count) {
    return 'Библиотеки $count';
  }

  @override
  String serverVersionLabel(String version) {
    return 'Сервер $version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  Сервер $version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$day/$month/$year';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed =>
      'Сортировка по позиции (обратный)';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '\"$title\" на $position';
  }

  @override
  String get deleteBookmarkQuestion => 'Удалить закладку?';

  @override
  String get cardIconsOnlyChip => 'Только иконки';

  @override
  String get cardMoreInGridChip => '\"Еще\" в сетке';

  @override
  String get cardLayoutHidden => 'Скрыто';

  @override
  String get roundNameWake => 'Экран вкл';

  @override
  String get roundNameFind => 'Найти';

  @override
  String get roundNameTranscript => 'Расшифровка';

  @override
  String cardLayoutLimit(int count) {
    return 'До $count кнопок на карточке';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return 'До $count кнопок на панели, включая «Больше»';
  }

  @override
  String get speed => 'Скорость';

  @override
  String get details => 'Подробности';

  @override
  String get episodeDetailsLabel => 'Подробности эпизода';

  @override
  String get bookDetailsLabel => 'Детали книги';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => 'Эквалайзер';

  @override
  String get cast => 'Актеры';

  @override
  String castingToDevice(String device) {
    return 'Занесение в $device';
  }

  @override
  String castToDeviceNamed(String device) {
    return 'Отправлено на $device';
  }

  @override
  String get historyShort => 'История';

  @override
  String atPosition(String position) {
    return 'на $position';
  }

  @override
  String chaptersChip(int count) {
    return 'Главы $count';
  }

  @override
  String chapterNumber(int number) {
    return 'Глава $number';
  }

  @override
  String kbpsValue(int value) {
    return '$value кбит/с';
  }

  @override
  String get fileInfoTitle => 'Сведения о файле';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => 'У этой книги нет сведений о файлах.';

  @override
  String get fileInfoAudio => 'Аудио';

  @override
  String get fileInfoEbook => 'E-book';

  @override
  String get fileInfoOther => 'Другие файлы';

  @override
  String get fileInfoBookOrbitNote => 'BookOrbit не сообщает кодек и битрейт.';

  @override
  String fileInfoChannels(int count) {
    return 'Каналов: $count';
  }

  @override
  String get fileInfoCover => 'Обложка';

  @override
  String get fileInfoMetadata => 'Метаданные';

  @override
  String get fileInfoSupplement => 'Доп.';

  @override
  String get fileInfoPathCopied => 'Путь скопирован';

  @override
  String get resetMayNotHaveSynced =>
      'Возможно не синхронизировано - проверьте ваш сервер';

  @override
  String failedToDownloadEbook(int code) {
    return 'Не удалось загрузить ebook ($code)';
  }

  @override
  String get serverReturnedErrorPage =>
      'Сервер вернул страницу ошибки вместо файла ebook';

  @override
  String ebookSaved(String filename) {
    return 'Сохранено: $filename';
  }

  @override
  String errorSavingEbook(String error) {
    return 'Ошибка при сохранении ebook: $error';
  }

  @override
  String failedToSaveError(String error) {
    return 'Ошибка сохранения: $error';
  }

  @override
  String get adminBackupsLabel => 'Резервные копии';

  @override
  String get adminListeningNow => 'Сейчас играет';

  @override
  String get adminLibraries => 'Библиотеки';

  @override
  String get adminLibraryShows => 'шоу';

  @override
  String get adminLibraryBooks => 'книги';

  @override
  String get adminLibraryFolders => 'папки';

  @override
  String get adminLibrarySize => 'размер';

  @override
  String get adminLibraryDuration => 'длительность';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count отсутствующего или недопустимого элемента',
      many: '$count отсутствующих или недопустимых элементов',
      few: '$count отсутствующих или недопустимых элемента',
      one: '$count отсутствующий или недопустимый элемент',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => 'Обзор';

  @override
  String get adminMissingTitle => 'Отсутствующие элементы';

  @override
  String adminMissingSubtitle(String library) {
    return 'Записи в $library, чьи файлы отсутствуют или не читаются';
  }

  @override
  String get adminMissingNone => 'Нет отсутствующих или недопустимых элементов';

  @override
  String get adminMissingBadge => 'Отсутствует';

  @override
  String get adminInvalidBadge => 'Недопустимый';

  @override
  String get adminMissingDeleteTitle => 'Удалить запись';

  @override
  String adminMissingDeleteOneContent(String title) {
    return 'Удалить \"$title\" из Audiobookshelf?';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return 'Удалить \"$count\" из Audiobookshelf?';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return 'Удалено \"$count';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return 'Удалено $title';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count записи',
      many: 'Удалено $count записей',
      few: 'Удалено $count записи',
      one: 'Удалена $count запись',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => 'Не удалось удалить запись';

  @override
  String get adminMatchAction => 'Совпадение';

  @override
  String adminMatchingStarted(String name) {
    return 'Начато сопоставление для $name';
  }

  @override
  String get adminMatchFailed => 'Ошибка';

  @override
  String adminScanFailed(String name) {
    return 'Ошибка сканирования $name';
  }

  @override
  String get adminPurgeCacheFailed => 'Ошибка';

  @override
  String get adminUsersRootBadge => 'root';

  @override
  String get adminUsersAdminBadge => 'admin';

  @override
  String get adminUsersDisabledBadge => 'отключено';

  @override
  String get adminUsersEditUserTooltip => 'Редактировать пользователя';

  @override
  String get adminUsersOnlineNow => 'Сейчас онлайн';

  @override
  String adminUsersLastSeen(String time) {
    return 'Последний онлайн $time';
  }

  @override
  String get adminUsersNever => 'Никогда';

  @override
  String get adminUsersTotal => 'Всего';

  @override
  String get adminUsersNoReadingActivity => 'Нет активности чтения';

  @override
  String get adminUsersLoadingDots => 'Загрузка...';

  @override
  String get adminUsersLoadMoreSessions => 'Загрузить больше сессий';

  @override
  String get adminUsersNoRecentSessions => 'Недавние сессии';

  @override
  String get adminUsersLibraryProgress => 'Прогресс библиотеки';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return 'Загрузить больше ($count осталось)';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return '${count}mo назад';
  }

  @override
  String get adminUsersNewUser => 'Новый пользователь';

  @override
  String get adminUsersEditUser => 'Редактировать пользователя';

  @override
  String get adminUsersUsername => 'Логин';

  @override
  String get adminUsersEnterUsername => 'Введите логин';

  @override
  String get adminUsersPassword => 'Пароль';

  @override
  String get adminUsersNewPassword => 'Новый пароль';

  @override
  String get adminUsersEnterPassword => 'Введи пароль';

  @override
  String get adminUsersLeaveBlankToKeep =>
      'Оставьте пустым, чтобы сохранить текущий';

  @override
  String get adminUsersAccountType => 'Тип Аккаунта';

  @override
  String get adminUsersTypeGuest => 'Гость';

  @override
  String get adminUsersTypeUser => 'Пользователь';

  @override
  String get adminUsersTypeAdmin => 'Админ';

  @override
  String get adminUsersStatus => 'Статус';

  @override
  String get adminUsersAccountActive => 'Аккаунт активен';

  @override
  String get adminUsersAccountActiveSub =>
      'Отключенные аккаунты не могут войти';

  @override
  String get adminUsersLocked => 'Заблокировано';

  @override
  String get adminUsersLockedSub => 'Запрещает изменение пароля';

  @override
  String get adminUsersPermissions => 'Разрешения';

  @override
  String get adminUsersPermDownload => 'Скачать';

  @override
  String get adminUsersPermUpdate => 'Обновить';

  @override
  String get adminUsersPermUpdateSub =>
      'Редактировать метаданные и элементы библиотеки';

  @override
  String get adminUsersPermDelete => 'Удалить';

  @override
  String get adminUsersPermUpload => 'Загрузить';

  @override
  String get adminUsersPermExplicit => 'Явное содержимое';

  @override
  String get adminUsersLibraryAccess => 'Доступ к библиотеке';

  @override
  String get adminUsersAccessAllLibraries => 'Доступ ко всем библиотекам';

  @override
  String get adminUsersCreateUser => 'Создать пользователя';

  @override
  String get adminUsersSaveChanges => 'Сохранить изменения';

  @override
  String get adminUsersUsernameRequired => 'Требуется имя пользователя';

  @override
  String get adminUsersPickLibrary =>
      'Выберите хотя бы одну библиотеку или включите доступ ко всем библиотекам';

  @override
  String get adminUsersPasswordRequired => 'Требуется пароль';

  @override
  String get adminUsersUserCreated => 'Пользователь создан';

  @override
  String get adminUsersUserUpdated => 'Пользователь обновлён';

  @override
  String get adminUsersFailedCreate => 'Не удалось создать пользователя';

  @override
  String get adminUsersFailedUpdate => 'Не удалось обновить пользователя';

  @override
  String get adminUsersThisUser => 'этот пользователь';

  @override
  String get adminUsersDeleteUserTitle => 'Удалить пользователя?';

  @override
  String adminUsersDeleteUserContent(String name) {
    return 'Окончательно удалить $name?';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$name удален';
  }

  @override
  String get adminUsersFailedDelete => 'Не удалось удалить пользователя';

  @override
  String get adminUsersUnlinkOpenId => 'Отвязать OpenID';

  @override
  String get adminUsersUnlinkOpenIdTitle => 'Отвязать OpenID?';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return 'Удалить OpenID соединение для $name? Они должны войти с OpenID снова для повторной ссылки.';
  }

  @override
  String get adminUsersOpenIdUnlinked => 'OpenID отвязан';

  @override
  String get adminUsersFailedUnlinkOpenId => 'Не удалось отвязать OpenID';

  @override
  String adminUsersByAuthor(String author) {
    return 'автор: $author';
  }

  @override
  String get adminUsersListened => 'Прослушано';

  @override
  String get adminUsersStartedAtPosition => 'Начальная позиция';

  @override
  String get adminUsersEndedAtPosition => 'Конечная позиция';

  @override
  String get adminUsersTotalDuration => 'Общая длительность';

  @override
  String get adminUsersStarted => 'Начало';

  @override
  String get adminUsersUpdated => 'Обновлено';

  @override
  String get adminUsersClient => 'Клиент';

  @override
  String get adminUsersDevice => 'Устройство';

  @override
  String get adminUsersOs => 'ОС';

  @override
  String get adminUsersPlayMethod => 'Способ воспроизведения';

  @override
  String get adminUsersPlayDirect => 'Прямое воспроизведение';

  @override
  String get adminUsersPlayDirectStream => 'Прямой поток';

  @override
  String get adminUsersPlayTranscode => 'Перекодирование';

  @override
  String get adminUsersPlayLocal => 'Локально';

  @override
  String get adminPodcastsCheckNewEpisodesTitle => 'Проверить новые выпуски';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      'Будут проверены RSS-ленты всех подкастов, а найденные новые выпуски скачаны (если включена автозагрузка).';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle =>
      'Проверить RSS-ленту и скачать новые выпуски';

  @override
  String get adminPodcastsCheck => 'Проверить';

  @override
  String get adminPodcastsCheckingForNew => 'Проверка новых выпусков…';

  @override
  String get adminPodcastsCheckingForNewDots => 'Проверка новых выпусков...';

  @override
  String get adminPodcastsFailedCheckEpisodes => 'Не удалось проверить выпуски';

  @override
  String get adminPodcastsCheckFeedsTooltip =>
      'Проверить ленты на новые выпуски';

  @override
  String get adminPodcastsNoPodcastsYet => 'Подкастов пока нет';

  @override
  String get adminPodcastsTapPlusHint =>
      'Нажмите +, чтобы найти и добавить шоу';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return 'Выпусков: $count';
  }

  @override
  String get adminPodcastsAddPodcast => 'Добавить подкаст';

  @override
  String get adminPodcastsCouldNotFindFeed => 'Не удалось найти ленту подкаста';

  @override
  String get adminPodcastsSearchHint => 'Поиск подкастов…';

  @override
  String get adminPodcastsSearchItunesHint => 'Поиск в iTunes...';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return 'Искать в iTunes: «$query»';
  }

  @override
  String get adminPodcastsNoPodcastsFound => 'Подкасты не найдены';

  @override
  String get adminPodcastsRelToday => 'Сегодня';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return '$count нед. назад';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return '$count мес. назад';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return '$count г. назад';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return 'Обновлено: $when';
  }

  @override
  String get adminPodcastsGenreAll => 'Все';

  @override
  String get adminPodcastsGenreTrending => 'В тренде';

  @override
  String get adminPodcastsGenreArts => 'Искусство';

  @override
  String get adminPodcastsGenreComedy => 'Комедия';

  @override
  String get adminPodcastsGenreEducation => 'Образование';

  @override
  String get adminPodcastsGenreTvFilm => 'ТВ и Кино';

  @override
  String get adminPodcastsGenreMusic => 'Музыка';

  @override
  String get adminPodcastsGenreNews => 'Новости';

  @override
  String get adminPodcastsGenreReligion => 'Религия';

  @override
  String get adminPodcastsGenreScience => 'Наука';

  @override
  String get adminPodcastsGenreSports => 'Спорт';

  @override
  String get adminPodcastsGenreTechnology => 'Технология';

  @override
  String get adminPodcastsGenreBusiness => 'Бизнес';

  @override
  String get adminPodcastsGenreFiction => 'Художественная литература';

  @override
  String get adminPodcastsGenreSocietyCulture => 'Общество и Культура';

  @override
  String get adminPodcastsGenreHealthFitness => 'Здоровье и Фитнес';

  @override
  String get adminPodcastsGenreTrueCrime => 'Криминал';

  @override
  String get adminPodcastsGenreHistory => 'История';

  @override
  String get adminPodcastsGenreKidsFamily => 'Дети & Семья';

  @override
  String get adminPodcastsPodcastFallback => 'Подкаст';

  @override
  String get adminPodcastsEpisodeFallback => 'Эпизод';

  @override
  String get adminPodcastsNoFeedFound => 'URL ленты не найден';

  @override
  String get adminPodcastsNoFeedAvailable => 'URL ленты недоступен';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return 'Добавлено в библиотеку: $title';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return 'Не удалось добавить: $title';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return 'Выпусков в ленте: $count';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '+ ещё выпусков: $count';
  }

  @override
  String get adminPodcastsAdding => 'Добавляем…';

  @override
  String get adminPodcastsAddToLibrary => 'Добавить в библиотеку';

  @override
  String get adminPodcastsRemoveShowTitle => 'Удалить шоу?';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return 'Удалить с сервера «$title» и все его выпуски? Это нельзя отменить.';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return 'Удалено: «$title»';
  }

  @override
  String get adminPodcastsFailedRemoveShow => 'Не удалось удалить шоу';

  @override
  String get adminPodcastsRemoveShowTooltip => 'Удалить шоу';

  @override
  String get adminPodcastsSelectMultipleTooltip => 'Выбрать несколько';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return 'Скачано: $count';
  }

  @override
  String get adminPodcastsTabDownloaded => 'Загружено';

  @override
  String get adminPodcastsTabFeed => 'Лента';

  @override
  String get adminPodcastsTabSettings => 'Настройки';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return 'Скачивание: «$title»';
  }

  @override
  String get adminPodcastsFailedDownload => 'Не удалось загрузить';

  @override
  String get adminPodcastsDeleteEpisodeTitle => 'Удалить эпизод?';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return 'Удалить \"$title\"?';
  }

  @override
  String get adminPodcastsDeleted => 'Удалено';

  @override
  String get adminPodcastsFailed => 'Ошибка';

  @override
  String get adminPodcastsDeleteEpisodesTitle => 'Удалить эпизоды?';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return 'Удалить $count эпизод(ов) с сервера?';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return 'Удалено $count эпизод(ов)';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload =>
      'Просмотреть ленту для скачивания';

  @override
  String get adminPodcastsDownloadingDots => 'Скачивание...';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return 'Удалить $count эпизод(ов)';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return 'Загружается $count эпизода(ов)';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return 'Загрузка $count эпизода(ов)';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter => 'Искать эпизоды после';

  @override
  String get adminPodcastsSelectDate => 'Выберите дату';

  @override
  String get adminPodcastsMaxEpisodes => 'Максимум эпизодов для загрузки';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return 'Не найдено новых эпизодов после $date';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return 'Найдено $count новых эпизодов(ов) - загрузка';
  }

  @override
  String get adminPodcastsFailedToCheckNew =>
      'Не удалось проверить наличие новых эпизодов';

  @override
  String get adminPodcastsCheckAndDownload => 'Проверить и загрузить';

  @override
  String get adminPodcastsMatchPodcast => 'Сопоставить подкаст';

  @override
  String get adminPodcastsMatchPodcastSubtitle =>
      'Поиск в iTunes для обновления обложки и метаданных';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes =>
      'Автозагрузка новых эпизодов';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle =>
      'Сервер автоматически загружает новые эпизоды';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle =>
      'Новые эпизоды не загружаюся автоматически';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate =>
      'Не удалось обновить настройки автозагрузки';

  @override
  String get adminPodcastsMaxEpisodesToKeep =>
      'Максимальное количество эпизодов для сохранения';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      '0 сохраняет каждый эпизод. После автозагрузки нового эпизода, Audiobookshelf удаляет самый старый эпизод, когда шоу превысит этот лимит.';

  @override
  String get adminPodcastsNoEpisodeLimit => 'Без ограничения';

  @override
  String get adminPodcastsEpisodeLimitInvalid => 'Введите 0 или целое число';

  @override
  String get adminPodcastsCheckSchedule => 'Расписание проверки';

  @override
  String get adminPodcastsFrequency => 'Частота';

  @override
  String get adminPodcastsFreqHourly => 'Ежечасно';

  @override
  String get adminPodcastsFreqDaily => 'Ежедневно';

  @override
  String get adminPodcastsFreqWeekly => 'Еженедельно';

  @override
  String get adminPodcastsDay => 'День';

  @override
  String get adminPodcastsTime => 'Время';

  @override
  String get adminPodcastsDaySun => 'Вск';

  @override
  String get adminPodcastsDayMon => 'Пон';

  @override
  String get adminPodcastsDayTue => 'Втр';

  @override
  String get adminPodcastsDayWed => 'Срд';

  @override
  String get adminPodcastsDayThu => 'Чтв';

  @override
  String get adminPodcastsDayFri => 'Птн';

  @override
  String get adminPodcastsDaySat => 'Сбт';

  @override
  String get adminPodcastsFeedUrl => 'URL ленты';

  @override
  String get adminPodcastsBack => 'Назад ';

  @override
  String get adminPodcastsRootOnly => 'Только root';

  @override
  String get adminPodcastsDeleting => 'Удаляется...';

  @override
  String get adminPodcastsDeleteEpisode => 'Удалить выпуск';

  @override
  String adminPodcastsSeasonChip(String season) {
    return 'Сезон $season';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return 'Вып. $number';
  }

  @override
  String get adminPodcastsApplyingMatch => 'Применение совпадения...';

  @override
  String get adminPodcastsNoResults => 'Нет результатов';

  @override
  String get adminPodcastsPodcastMatched => 'Подкаст сопоставлен и обновлён';

  @override
  String get adminPodcastsFailedMatch => 'Не удалось сопоставить подкаст';

  @override
  String get adminPodcastsSelectAll => 'Выбрать все';

  @override
  String get adminPodcastsSelectAllNew => 'Только новые';

  @override
  String get adminPodcastsSortNewestFirst => 'Сначала новые';

  @override
  String get adminPodcastsSortOldestFirst => 'Сначала старые';

  @override
  String get adminPodcastsEditInfo => 'Изменить сведения';

  @override
  String get adminPodcastsEditInfoSubtitle =>
      'Изменить название, описание, обложку и другое';

  @override
  String get adminPodcastsEditTitle => 'Изменить подкаст';

  @override
  String get adminPodcastsReleaseDate => 'Дата выхода';

  @override
  String get adminPodcastsExplicit => '18+';

  @override
  String get adminPodcastsExplicitSubtitle =>
      'Отметить этот подкаст как содержащий ненормативную лексику';

  @override
  String get episodeListEpisodeFallback => 'Выпуск';

  @override
  String get episodeListUnknownPodcast => 'Неизвестный подкаст';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count выпусков помечены как прослушанные',
      many: '$count выпусков помечены как прослушанные',
      few: '$count выпуска помечены как прослушанные',
      one: '$count выпуск помечен как прослушанный',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count выпусков помечены как не прослушанные',
      many: '$count выпусков помечены как не прослушанные',
      few: '$count выпуска помечены как не прослушанные',
      one: '$count выпуск помечен как не прослушанный',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes =>
      'Отписаться от новых выпусков';

  @override
  String get episodeListSubscribeToNewEpisodes =>
      'Подписаться на новые выпуски';

  @override
  String get episodeListSubscribeTitle => 'Подписаться на этот подкаст?';

  @override
  String get episodeListSubscribeContent =>
      'Новые выпуски будут автоматически скачиваться и добавляться в очередь «Поглощения», когда появятся на сервере.';

  @override
  String get episodeListSubscribe => 'Подписаться';

  @override
  String get episodeListShowFinishedEpisodes => 'Показать завершенные эпизоды';

  @override
  String get episodeListHideFinishedEpisodes => 'Скрыть завершенные эпизоды';

  @override
  String get episodeListHideFinished => 'Скрыть прослушанные';

  @override
  String get episodeListShowSettings => 'Настройки шоу';

  @override
  String get episodeListPlaysNewerToOlder =>
      'Воспроизводятся от новых выпусков к старым';

  @override
  String get episodeListPlaysOlderToNewer =>
      'Воспроизводятся от старых выпусков к новым';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count выпуска',
      many: '$count выпусков',
      few: '$count выпуска',
      one: '$count выпуск',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count не прослушано',
      many: '$count не прослушано',
      few: '$count не прослушаны',
      one: '$count не прослушан',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => 'Автозагрузка';

  @override
  String get episodeListSubscribedChip => 'Подписка';

  @override
  String get episodeListExplicitChip => '18+';

  @override
  String get episodeListSortNewest => 'Новые';

  @override
  String get episodeListSortOldest => 'Старые';

  @override
  String get episodeListSortBy => 'Сортировка выпусков';

  @override
  String get episodeListSortPubDate => 'Дата публикации';

  @override
  String get episodeListSortTitle => 'Название';

  @override
  String get episodeListSortSeason => 'Сезон';

  @override
  String get episodeListSortEpisode => 'Номер выпуска';

  @override
  String get episodeListSortFileName => 'Название файла';

  @override
  String get episodeListSortReverseHint =>
      'Нажмите ещё раз, чтобы изменить порядок';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return 'Добавлено в «Поглощение»: «$title»';
  }

  @override
  String get episodeDetailEpisodeFallback => 'Выпуск';

  @override
  String get episodeDetailMarkedNotFinished => 'Отмечено как не прослушанное';

  @override
  String get episodeDetailMarkedFinishedNice =>
      'Отметить как прослушано - круто!';

  @override
  String get episodeDetailMarkAbsorbedContent =>
      'Прогресс этого выпуска будет установлен на 100%.';

  @override
  String get episodeDetailResetProgressContent =>
      'Весь прогресс этого выпуска будет стёрт, и он вернётся к началу. Это нельзя отменить.';

  @override
  String get episodeDetailToday => 'Сегодня';

  @override
  String get episodeDetailYesterday => 'Вчера';

  @override
  String episodeDetailDaysAgo(int count) {
    return '$countд назад';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return '$count нед. назад';
  }

  @override
  String episodeDetailDurationHm(int hours, int minutes) {
    return '$hoursч $minutesм';
  }

  @override
  String episodeDetailDurationM(int minutes) {
    return '$minutesм';
  }

  @override
  String get episodeDetailResume => 'Продолжить';

  @override
  String get episodeDetailPlayEpisode => 'Воспроизвести выпуск';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return 'Выпуск $number';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return 'Сезон $number';
  }

  @override
  String get editMetadataUpdatedFromMatch =>
      'Метаданные обновлены по совпадению';

  @override
  String editMetadataConfirmMatch(String title) {
    return 'Метаданные этой книги на сервере будут обновлены по:\n\n«$title»\n\nВсе поля и обложка на сервере будут перезаписаны.';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return 'Метаданные этой книги на сервере будут обновлены по:\n\n«$title», автор: $author\n\nВсе поля и обложка на сервере будут перезаписаны.';
  }

  @override
  String get seriesBooksFindMissingTitle => 'Найти недостающие книги';

  @override
  String get seriesBooksFindMissingContent =>
      'Поиск на Audible найдёт книги этой серии, которых может не хватать в вашей библиотеке.\n\nКниги сначала сопоставляются по ASIN (если на вашем сервере есть ASIN для книг), затем по названию. Результаты могут быть не совсем точными.';

  @override
  String get seriesBooksCouldNotFindOnAudible =>
      'Не удалось найти эту серию на Audible';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Статус «завершено» будет снят со всех $count книг этой серии.',
      many: 'Статус «завершено» будет снят со всех $count книг этой серии.',
      few: 'Статус «завершено» будет снят со всех $count книг этой серии.',
      one: 'Статус «завершено» будет снят с $count книги этой серии.',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Все $count книги этой серии будут отмечены как завершённые.',
      many: 'Все $count книг этой серии будут отмечены как завершённые.',
      few: 'Все $count книги этой серии будут отмечены как завершённые.',
      one: '$count книга этой серии будет отмечена как завершённая.',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => 'Снять отметки со всех';

  @override
  String get seriesBooksShowAllBooks => 'Показать все книги';

  @override
  String get seriesBooksGroupBySubSeries => 'Группировать по подсериям';

  @override
  String get seriesBooksLoadingSubSeries => 'Загрузка подсерий...';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => 'Готово';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => 'Трансляция';

  @override
  String get expandedCardDeviceFallback => 'Устройство';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '$position в «$bookTitle»';
  }

  @override
  String get bookmarksScreenClose => 'Закрыть';

  @override
  String get bookmarksScreenSortNewest => 'Новые';

  @override
  String get bookmarksScreenSortPosition => 'Позиция';

  @override
  String statsScreenStreakDays(int count) {
    return '$countд';
  }

  @override
  String statsScreenSessionCountOne(int count) {
    return '$count сессия';
  }

  @override
  String statsScreenSessionCountOther(int count) {
    return '$count сессий';
  }

  @override
  String get statsScreenDayMon => 'Пон';

  @override
  String get statsScreenDayTue => 'Втр';

  @override
  String get statsScreenDayWed => 'Срд';

  @override
  String get statsScreenDayThu => 'Чтв';

  @override
  String get statsScreenDayFri => 'Птн';

  @override
  String get statsScreenDaySat => 'Сбт';

  @override
  String get statsScreenDaySun => 'Вск';

  @override
  String statsScreenDurationHm(int h, int m) {
    return '$hч $mм';
  }

  @override
  String statsScreenDurationM(int m) {
    return '$mм';
  }

  @override
  String get statsScreenDurationLessThanMin => '<1м';

  @override
  String get statsScreenDurationZero => '0м';

  @override
  String statsScreenDurationShortH(int h) {
    return '$hч';
  }

  @override
  String statsScreenDurationShortM(int m) {
    return '$mм';
  }

  @override
  String get statsScreenCouldNotLoadItem => 'Не удалось загрузить элемент';

  @override
  String get statsScreenCouldNotFindEpisode => 'Не удалось найти эпизод';

  @override
  String statsScreenByAuthor(String author) {
    return 'от $author';
  }

  @override
  String get statsScreenListened => 'Прослушано';

  @override
  String get sessionEditTitle => 'Изменить сессию';

  @override
  String get sessionDayLabel => 'День';

  @override
  String get sessionEndPosition => 'Конечная позиция';

  @override
  String get sessionEndPositionHint =>
      'Это изменение может также обновить ваш текущий прогресс.';

  @override
  String get statsViewSessions => 'Посмотреть сессии';

  @override
  String statsSessionsForDate(String date) {
    return 'Сессии за $date';
  }

  @override
  String get statsNoSessionsForDate =>
      'За этот день сессий прослушивания не найдено';

  @override
  String get statsSearchSessions => 'Поиск сессий';

  @override
  String get statsNoSessionSearchResults =>
      'По вашему запросу сессий не найдено';

  @override
  String get statsSessionsLoadFailed =>
      'Не удалось загрузить сессии за этот день';

  @override
  String get sessionDeleteConfirmTitle => 'Удалить сессию?';

  @override
  String get sessionDeleteConfirmBody =>
      'Сессия будет удалена, а общее время прослушивания уменьшится на её длительность. Это нельзя отменить.';

  @override
  String get sessionSaved => 'Сессия обновлена';

  @override
  String get sessionDeleted => 'Сессия удалена';

  @override
  String get sessionSaveFailed => 'Не удалось сохранить изменения';

  @override
  String get sessionDeleteFailed => 'Не удалось удалить эту сессию';

  @override
  String get statsScreenStartedAtPosition => 'Начальная позиция';

  @override
  String get statsScreenEndedAtPosition => 'Конечная позиция';

  @override
  String get statsScreenTotalDuration => 'Общая длительность';

  @override
  String get statsScreenStarted => 'Начало';

  @override
  String get statsScreenUpdated => 'Обновлено';

  @override
  String get statsScreenClient => 'Клиент';

  @override
  String get statsScreenDevice => 'Устройство';

  @override
  String get statsScreenOs => 'ОС';

  @override
  String get statsScreenPlayMethod => 'Способ воспроизведения';

  @override
  String get statsScreenLoading => 'Загрузка...';

  @override
  String get statsScreenJumpToStart => 'Перейти к началу';

  @override
  String get statsScreenJumpToEnd => 'Перейти к концу';

  @override
  String get statsScreenPlayMethodDirect => 'Прямое воспроизведение';

  @override
  String get statsScreenPlayMethodDirectStream => 'Прямой поток';

  @override
  String get statsScreenPlayMethodTranscode => 'Транскодирование';

  @override
  String get statsScreenPlayMethodLocal => 'Локально';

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
    return '$day $month $year, $hour:$minute $ampm';
  }

  @override
  String get statsScreenMonthJan => 'Янв';

  @override
  String get statsScreenMonthFeb => 'Фев';

  @override
  String get statsScreenMonthMar => 'Мар';

  @override
  String get statsScreenMonthApr => 'Апр';

  @override
  String get statsScreenMonthMay => 'Май';

  @override
  String get statsScreenMonthJun => 'Июн';

  @override
  String get statsScreenMonthJul => 'Июл';

  @override
  String get statsScreenMonthAug => 'Авг';

  @override
  String get statsScreenMonthSep => 'Сен';

  @override
  String get statsScreenMonthOct => 'Окт';

  @override
  String get statsScreenMonthNov => 'Ноя';

  @override
  String get statsScreenMonthDec => 'Дек';

  @override
  String get upcomingReleasesTitle => 'Скоро выйдут';

  @override
  String get upcomingReleasesRescanTitle => 'Просканировать заново?';

  @override
  String upcomingReleasesRescanContent(int days) {
    return 'Этим результатам $days дн. Даты выхода могли измениться. Просканировать заново?';
  }

  @override
  String get upcomingReleasesNotNow => 'Не сейчас';

  @override
  String get upcomingReleasesRescan => 'Пересканировать';

  @override
  String get upcomingReleasesRescanReleaseDate =>
      'Заново проверить дату выхода';

  @override
  String get upcomingReleasesRescanning => 'Пересканирование...';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return 'Обновлено - $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound => 'Дата выхода не найдена';

  @override
  String get upcomingReleasesRescanFailed => 'Не удалось просканировать заново';

  @override
  String get upcomingReleasesRemoveFromList => 'Убрать из списка';

  @override
  String get upcomingReleasesRemovedFromList => 'Убрано из списка';

  @override
  String get upcomingReleasesDateChip => 'Дата';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return 'Проверка: $name... ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => 'Загрузка серий...';

  @override
  String get upcomingReleasesScannedToday => '(сканировалось сегодня)';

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
  String get upcomingReleasesScannedYesterday => '(сканировалось вчера)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '(сканировалось $days дн. назад)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return 'Скоро выйдут: $count';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return 'Недавних: $count';
  }

  @override
  String get upcomingReleasesNoneFound =>
      'Скорых и недавних выходов не найдено';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$summary, серий: $count';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return 'Проверено серий на Audible: $count';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$day $month $year';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return '№$sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => 'СКОРО';

  @override
  String get upcomingReleasesBadgeAdded => 'ДОБАВЛЕНО';

  @override
  String get upcomingReleasesBadgeMissing => 'НЕТ';

  @override
  String get upcomingReleasesScanSettingsTitle => 'Настройки сканирования';

  @override
  String get upcomingReleasesFinishedAfterTitle =>
      'Считать серию завершённой через';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      'Серии, у которых последняя книга старше этого срока, пропускаются при сканировании и перепроверяются только раз в месяц-два.';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count годов',
      many: '$count лет',
      few: '$count года',
      one: '$count год',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => 'Никогда';

  @override
  String get upcomingReleasesSkippedTitle => 'Пропущенные серии';

  @override
  String get upcomingReleasesSkippedNone => 'Пока ничего не пропущено';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count пропущено',
      many: '$count пропущено',
      few: '$count пропущены',
      one: '$count пропущена',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Последняя книга вышла $count года назад',
      many: 'Последняя книга вышла $count лет назад',
      few: 'Последняя книга вышла $count года назад',
      one: 'Последняя книга вышла $count год назад',
      zero: 'Последняя книга вышла меньше года назад',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched =>
      'Не удалось сопоставить эту серию на Audible';

  @override
  String get upcomingReleasesSkippedScanNow => 'Сканировать сейчас';

  @override
  String get upcomingReleasesSkippedAlwaysScan => 'Всегда сканировать';

  @override
  String get upcomingReleasesSkippedNeverScan => 'Никогда не сканировать';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return 'Найдены новые выходы: $name';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return 'Ничего нового: $name';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary =>
      'Этот список получен из другой библиотеки. Просканируйте заново, чтобы обновить его.';

  @override
  String get upcomingReleasesChipUpcoming => 'Скоро';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count нет в библиотеке',
      many: '$count нет в библиотеке',
      few: '$count нет в библиотеке',
      one: '$count нет в библиотеке',
      zero: 'Нет в библиотеке',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => 'Недостающих книг не найдено';

  @override
  String get upcomingReleasesScanSeries => 'Сканировать серии';

  @override
  String get upcomingReleasesScanUpcomingOption => 'Скорые выходы';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc =>
      'Быстрая проверка новых и скорых книг';

  @override
  String get upcomingReleasesScanDeepOption => 'Глубокое сканирование';

  @override
  String get upcomingReleasesScanDeepOptionDesc =>
      'Также ищет недостающие книги в каждой серии, занимает больше времени';

  @override
  String get upcomingReleasesFirstScanNote =>
      'Первое сканирование проверяет каждую серию на Audible и может занять несколько минут. Последующие будут намного быстрее, когда серии будут рассортированы.';

  @override
  String get upcomingReleasesLastScanReport => 'Отчёт о последнем сканировании';

  @override
  String upcomingReleasesReportChecked(int count) {
    return 'Проверено на Audible: $count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return 'Пропущено: $count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return 'Не удалось сопоставить на Audible: $count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return 'Не удалось проверить: $count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return 'Найдено: скорых $upcoming, недавних $recent';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return 'Найдено: скорых $upcoming, недавних $recent, недостающих $missing';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '+ ещё $count';
  }

  @override
  String get upcomingReleasesBadgeNew => 'НОВОЕ';

  @override
  String get upcomingReleasesOpenSeries => 'Открыть серию на Audible';

  @override
  String get upcomingReleasesOpenLibrarySeries => 'Открыть серию в библиотеке';

  @override
  String get upcomingReleasesAsinCopied => 'ASIN серии скопирован';

  @override
  String get upcomingReleasesSetSeriesAsin => 'Задать ASIN серии';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      'Найдите серию на audible.com и скопируйте ссылку на страницу. ASIN - это 10-значный код, начинающийся с B0 (например, B08S2YN3YS). Можно вставить и всю ссылку целиком.';

  @override
  String get upcomingReleasesSetAsinHint => 'B0… или ссылка audible.com';

  @override
  String get upcomingReleasesSetAsinSave => 'Сохранить';

  @override
  String get upcomingReleasesSetAsinInvalid => 'В этом тексте ASIN не найден';

  @override
  String get upcomingReleasesSetAsinSaved => 'Серия связана, идёт сканирование';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрать $count книги',
      many: 'Убрать $count книг',
      few: 'Убрать $count книги',
      one: 'Убрать $count книгу',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => 'Убрать из этого сканирования';

  @override
  String get upcomingReleasesRemoveThisScanDesc =>
      'Может вернуться при следующем сканировании';

  @override
  String get upcomingReleasesRemoveForever =>
      'Убрать из этого и будущих сканирований';

  @override
  String get upcomingReleasesRemoveForeverDesc =>
      'Попадёт в список убранных, можно восстановить в любой момент';

  @override
  String get upcomingReleasesRemovedForeverToast =>
      'Убрано, в будущих сканированиях не появится';

  @override
  String get upcomingReleasesRemovedBooksTitle => 'Убранные книги';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => 'Убранных книг нет';

  @override
  String get upcomingReleasesRestore => 'Восстановить';

  @override
  String get upcomingReleasesRestoredToast => 'Восстановлено';

  @override
  String get upcomingReleasesRestoredNextScan =>
      'Восстановлено, появится после следующего сканирования';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Выбрано $count',
      many: 'Выбрано $count',
      few: 'Выбрано $count',
      one: 'Выбран $count',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => 'Запросить';

  @override
  String get upcomingReleasesBulkRemove => 'Убрать';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Убрано $count',
      many: 'Убрано $count',
      few: 'Убрано $count',
      one: 'Убран $count',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Отправлено $count запроса',
      many: 'Отправлено $count запросов',
      few: 'Отправлено $count запроса',
      one: 'Отправлен $count запрос',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return 'Пропущено: $count';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Повторно просканировано $count серии',
      many: 'Повторно просканировано $count серий',
      few: 'Повторно просканировано $count серии',
      one: 'Повторно просканирована $count серия',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return 'С новыми книгами: $count';
  }

  @override
  String get seriesExcludeFromScan => 'Исключить из сканирования серий';

  @override
  String get seriesIncludeInScan => 'Включить в сканирование серий';

  @override
  String get homeScreenEpisodeFallback => 'Выпуск';

  @override
  String get libraryScreenUnknownTitle => 'Неизвестное название';

  @override
  String get playlistDetailDefaultName => 'Плейлист';

  @override
  String playlistDetailItemCount(int count) {
    return 'Элементов: $count';
  }

  @override
  String get playlistDetailUnfinished => 'Не завершены';

  @override
  String get playlistDetailRemoveFromPlaylist => 'Убрать из плейлиста';

  @override
  String get playlistDetailDone => 'Готово';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return 'Отмечено как завершённые: $count';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return 'Отмечено как не завершённые: $count';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return 'Убрано элементов: $count';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return 'Добавлено в «Поглощение»: «$title»';
  }

  @override
  String get collectionDetailDefaultName => 'Коллекция';

  @override
  String smartScopeBookCount(int count) {
    return 'Smart Scope · книг: $count';
  }

  @override
  String get smartScopeNew => 'Новый Smart Scope';

  @override
  String get smartScopeNewSubtitle =>
      'Сохраните набор фильтров как список, который сам остаётся актуальным';

  @override
  String get smartScopeEditTitle => 'Изменить Smart Scope';

  @override
  String get smartScopeIcon => 'Значок';

  @override
  String get smartScopePublic => 'Видно всем пользователям';

  @override
  String get smartScopeKobo => 'Синхронизировать с Kobo';

  @override
  String get smartScopeRules => 'Правила';

  @override
  String get smartScopeMatchAll => 'Все условия';

  @override
  String get smartScopeMatchAny => 'Любое условие';

  @override
  String get smartScopeAddRule => 'Добавить правило';

  @override
  String get smartScopeAddGroup => 'Добавить группу';

  @override
  String get smartScopeGroup => 'Группа';

  @override
  String get smartScopeStartFrom => 'Начать с';

  @override
  String get smartScopeFromScratch => 'Создать с нуля';

  @override
  String get smartScopeTplHasSeries => 'Есть серия';

  @override
  String get smartScopeTplRecent => 'Недавно добавленные';

  @override
  String get smartScopeTplPdf => 'Только PDF';

  @override
  String get smartScopeTplNoGenres => 'Без жанров';

  @override
  String get smartScopeTplEpub => 'Только EPUB';

  @override
  String get smartScopeCounting => 'Подсчёт...';

  @override
  String get smartScopeSort => 'Сортировка по умолчанию';

  @override
  String get smartScopeAddSort => 'Добавить уровень сортировки';

  @override
  String get smartScopeSortNone =>
      'Сортировка не задана, книги сортируются по названию.';

  @override
  String get smartScopeAscending => 'По возрастанию';

  @override
  String get smartScopeDescending => 'По убыванию';

  @override
  String get smartScopeDelete => 'Удалить Smart Scope';

  @override
  String get smartScopeSaveFailed => 'Не удалось сохранить Smart Scope';

  @override
  String get smartScopeDeleteFailed => 'Не удалось удалить Smart Scope';

  @override
  String get smartScopeLoadFailed => 'Не удалось загрузить Smart Scope';

  @override
  String get smartScopeUnsupportedRule =>
      'Это правило можно изменить только в веб-версии BookOrbit. Оно остаётся как есть.';

  @override
  String get smartScopeAnd => 'и';

  @override
  String get smartScopeDays => 'дн.';

  @override
  String get smartScopeWeeks => 'нед.';

  @override
  String get smartScopeMonths => 'мес.';

  @override
  String get smartScopePickDate => 'Выберите дату';

  @override
  String get smartScopeAddValue => 'Добавить значение';

  @override
  String get smartScopeValue => 'Значение';

  @override
  String get smartScopeCustomFields => 'Свои поля';

  @override
  String get smartScopeAnyProvider => 'Любой источник';

  @override
  String get smartScopeScoreOutstanding => 'Отлично';

  @override
  String get smartScopeScoreGood => 'Хорошо';

  @override
  String get smartScopeScoreFair => 'Средне';

  @override
  String get smartScopeScorePoor => 'Плохо';

  @override
  String get smartScopeMb => 'МБ';

  @override
  String get smartScopeMaxValues => 'До 20 значений';

  @override
  String get scopeFieldTitle => 'Название';

  @override
  String get scopeFieldAuthor => 'Автор';

  @override
  String get scopeFieldSeries => 'Серия';

  @override
  String get scopeFieldSeriesIndex => 'Номер в серии';

  @override
  String get scopeFieldGenre => 'Жанр';

  @override
  String get scopeFieldTag => 'Тег';

  @override
  String get scopeFieldReadStatus => 'Статус чтения';

  @override
  String get scopeFieldReadProgress => 'Прогресс чтения';

  @override
  String get scopeFieldRating => 'Ваша оценка';

  @override
  String get scopeFieldFormat => 'Формат';

  @override
  String get scopeFieldLibrary => 'Библиотека';

  @override
  String get scopeFieldCollection => 'Коллекция';

  @override
  String get scopeFieldPublisher => 'Издатель';

  @override
  String get scopeFieldLanguage => 'Язык';

  @override
  String get scopeFieldPublishedDate => 'Дата публикации';

  @override
  String get scopeFieldPublishedYear => 'Год публикации';

  @override
  String get scopeFieldAddedAt => 'Дата добавления';

  @override
  String get scopeFieldStartedAt => 'Дата начала';

  @override
  String get scopeFieldFinishedAt => 'Дата завершения';

  @override
  String get scopeFieldPageCount => 'Количество страниц';

  @override
  String get scopeFieldFileSize => 'Размер файла';

  @override
  String get scopeFieldCommunityRating => 'Рейтинг сообщества';

  @override
  String get scopeFieldCommunityRatingCount => 'Количество отзывов сообщества';

  @override
  String get scopeFieldMetadataScore => 'Оценка метаданных';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => 'Описание';

  @override
  String get scopeFieldCover => 'Обложка';

  @override
  String get scopeFieldAudioCover => 'Обложка аудиокниги';

  @override
  String get scopeFieldFileAvailability => 'Наличие файла';

  @override
  String get scopeFieldLockStatus => 'Статус блокировки';

  @override
  String get scopeFieldSeriesStatus => 'Статус серии';

  @override
  String get scopeSortUpdatedAt => 'Дата обновления';

  @override
  String get scopeSortLastReadAt => 'Последнее чтение';

  @override
  String get scopeSortRandom => 'Случайно';

  @override
  String get scopeOpContains => 'содержит';

  @override
  String get scopeOpNotContains => 'не содержит';

  @override
  String get scopeOpStartsWith => 'начинается с';

  @override
  String get scopeOpEndsWith => 'заканчивается на';

  @override
  String get scopeOpEq => 'равно';

  @override
  String get scopeOpNotEq => 'не равно';

  @override
  String get scopeOpIsEmpty => 'пусто';

  @override
  String get scopeOpIsNotEmpty => 'не пусто';

  @override
  String get scopeOpGt => 'больше';

  @override
  String get scopeOpGte => 'не меньше';

  @override
  String get scopeOpLt => 'меньше';

  @override
  String get scopeOpLte => 'не больше';

  @override
  String get scopeOpBetween => 'между';

  @override
  String get scopeOpIncludesAny => 'включает любое из';

  @override
  String get scopeOpIncludesAll => 'включает все из';

  @override
  String get scopeOpExcludesAll => 'исключает все из';

  @override
  String get scopeOpBefore => 'до';

  @override
  String get scopeOpAfter => 'после';

  @override
  String get scopeOpWithinLast => 'за последние';

  @override
  String get scopeOpIsMissing => 'отсутствует';

  @override
  String get scopeOpIsPresent => 'есть';

  @override
  String get scopeOpIsUnread => 'не прочитано';

  @override
  String get scopeOpIsInProgress => 'в процессе';

  @override
  String get scopeOpIsFinished => 'завершено';

  @override
  String get scopeOpIsLocked => 'заблокировано';

  @override
  String get scopeOpIsUnlocked => 'разблокировано';

  @override
  String get scopeOpIsUpNext => 'следующее по очереди';

  @override
  String get scopeOpIsTrue => 'да';

  @override
  String get scopeOpIsFalse => 'нет';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Подходят $count книги',
      many: 'Подходят $count книг',
      few: 'Подходят $count книги',
      one: 'Подходит $count книга',
      zero: 'Нет подходящих книг',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return 'Удалить «$name»? Это нельзя отменить.';
  }

  @override
  String collectionDetailBookCount(int count) {
    return 'Книг: $count';
  }

  @override
  String get collectionDetailDone => 'Готово';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return 'Добавлено в «Поглощение»: «$title»';
  }

  @override
  String get audibleSeriesNoBooksFound => 'Книги на Audible не найдены';

  @override
  String get audibleSeriesFailedToLoad =>
      'Не удалось загрузить серию с Audible';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return 'На Audible: $total · не хватает: $missing';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return 'На Audible: $total · не хватает: $missing · скоро выйдут: $upcoming';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return 'Не хватает ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return 'Скоро ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return 'Все ($count)';
  }

  @override
  String get audibleSeriesSearching => 'Поиск на Audible...';

  @override
  String get audibleSeriesCompleteSeries => 'У вас есть вся серия!';

  @override
  String get audibleSeriesNoUpcoming => 'Скорых выходов не найдено';

  @override
  String get audibleSeriesUpcomingBadge => 'СКОРО';

  @override
  String get audibleSeriesAbridged => 'Сокращённая';

  @override
  String get audibleSeriesRegionTitle => 'Регион Audible';

  @override
  String get audibleSeriesOpenOnAudible => 'Открыть на Audible';

  @override
  String get audibleSeriesAddToCalendar => 'Добавить в календарь';

  @override
  String get audibleSeriesAddToUpcoming => 'Добавить в скорые выходы';

  @override
  String get audibleSeriesAddedToUpcoming => 'Добавлено в скорые выходы';

  @override
  String get audibleSeriesAlreadyInUpcoming => 'Уже на странице скорых выходов';

  @override
  String get audibleSeriesCouldNotOpenAudible => 'Не удалось открыть Audible';

  @override
  String get audibleSeriesCouldNotOpenCalendar =>
      'Не удалось открыть календарь';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return 'Новая аудиокнига в серии «$seriesName»';
  }

  @override
  String get authorBooksGroupBySeries => 'Группировать по сериям';

  @override
  String get authorBooksList => 'Список';

  @override
  String get authorBooksGrid => 'Сетка';

  @override
  String authorBooksBookCount(int count) {
    return 'Книг: $count';
  }

  @override
  String get metadataLookupCover => 'Обложка';

  @override
  String get metadataLookupChooseFields => 'Выберите поля для применения';

  @override
  String metadataLookupApplyFields(int count) {
    return 'Применить полей: $count';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return 'Полей сохранено локально: $count';
  }

  @override
  String get metadataLookupOverrideLocalDisplay =>
      'Заменить локальное отображение';

  @override
  String get equalizerPresetFlat => 'Плоский';

  @override
  String get equalizerPresetVoiceBoost => 'Голосовое Усиление';

  @override
  String get equalizerPresetBassBoost => 'Усиление Басов';

  @override
  String get equalizerPresetTrebleBoost => 'Усиление Высоких Частот';

  @override
  String get equalizerPresetPodcast => 'Подкаст';

  @override
  String get equalizerPresetAudiobook => 'Аудиокнига';

  @override
  String get equalizerPresetReduceNoise => 'Снижение шума';

  @override
  String get equalizerPresetLoudness => 'Громкость';

  @override
  String equalizerEditingSavedNamed(String title) {
    return 'Изменение сохранённого эквалайзера: «$title»';
  }

  @override
  String get equalizerEditingSavedGeneric =>
      'Изменение сохранённого эквалайзера';

  @override
  String get equalizerPerBookEq => 'Эквалайзер для каждой книги';

  @override
  String get notesDeleteNoteQuestion => 'Удалить заметку?';

  @override
  String notesDeleteNoteContent(String title) {
    return 'Удалить «$title»?';
  }

  @override
  String get notesExport => 'Экспорт';

  @override
  String get notesNewNote => 'Новая заметка';

  @override
  String get librarySortFilterUpcomingReleases => 'Сканировать серии';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle =>
      'Получить фото и биографию каждого автора от поставщика метаданных';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle =>
      'Проверить на Audible скорые и недостающие книги в ваших сериях';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось $count главы',
      many: 'Осталось $count глав',
      few: 'Осталось $count главы',
      one: 'Осталась $count глава',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetAddMinutesChip(int minutes) {
    return '+$minutes мин';
  }

  @override
  String sleepTimerSheetAddChaptersChip(int count) {
    return '+$count гл.';
  }

  @override
  String sleepTimerSheetMinShort(int minutes) {
    return '$minutes мин';
  }

  @override
  String sleepTimerSheetSecondsShort(int seconds) {
    return '$seconds с';
  }

  @override
  String sleepTimerSheetMinSecShort(int minutes, int seconds) {
    return '$minutes мин $seconds с';
  }

  @override
  String sleepTimerSheetChaptersValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы',
      many: '$count глав',
      few: '$count главы',
      one: '$count глава',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetChaptersChip(int count) {
    return '$count гл.';
  }

  @override
  String sleepTimerSheetStartChapterSleep(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Уснуть после $count главы',
      many: 'Уснуть после $count глав',
      few: 'Уснуть после $count глав',
      one: 'Уснуть после $count главы',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => 'Перемотка при засыпании';

  @override
  String get sleepTimerSheetShake => 'Встряхивание';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return 'Добавит $minutes мин';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => 'Добавит 1 главу';

  @override
  String get sleepTimerSheetResetsToFull => 'Вернёт полную длительность';

  @override
  String get sleepTimerSheetTabSpecificChapter => 'Глава';

  @override
  String get sleepTimerSheetSpecificNoChapters => 'Глав нет';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return 'Глава $number';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => 'пройдено';

  @override
  String get sleepTimerSheetSpecificStart => 'Начало главы';

  @override
  String get sleepTimerSheetSpecificEnd => 'Конец главы';

  @override
  String get sleepTimerSheetSpecificEndsAt => 'Таймер сна закончится в';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return 'через $countdown';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed => 'Этот момент уже прошёл';

  @override
  String get sleepTimerSheetSpecificStartButton => 'Запустить таймер';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => 'Уже прошло';

  @override
  String get timeAm => 'AM';

  @override
  String get timePm => 'PM';

  @override
  String get collectionPickerCollectionFallback => 'Коллекция';

  @override
  String collectionPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get playlistPickerPlaylistFallback => 'Плейлист';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle => 'Воспроизвести с этой главы?';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return 'Начать воспроизведение с «$title»?';
  }

  @override
  String get cardChaptersPlay => 'Воспроизвести';

  @override
  String get absorbingSharedToday => 'Сегодня';

  @override
  String get absorbingSharedYesterday => 'Вчера';

  @override
  String get absorbingSharedMonday => 'Понедельник';

  @override
  String get absorbingSharedTuesday => 'Вторник';

  @override
  String get absorbingSharedWednesday => 'Среда';

  @override
  String get absorbingSharedThursday => 'Четверг';

  @override
  String get absorbingSharedFriday => 'Пятница';

  @override
  String get absorbingSharedSaturday => 'Суббота';

  @override
  String get absorbingSharedSunday => 'Воскресенье';

  @override
  String get absorbingSharedAm => 'AM';

  @override
  String get absorbingSharedPm => 'PM';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return 'Добавлено в «Поглощение»: «$title»';
  }

  @override
  String get sectionDetailDoneBadge => 'Готово';

  @override
  String get homeCustomizeAddGenreTitle => 'Добавить раздел жанра';

  @override
  String get homeCustomizeAddGenreSubtitle =>
      'Выберите жанр для показа на главном экране';

  @override
  String get homeSectionDoneBadge => 'Готово';

  @override
  String get tipsSheetQuickBookmarksTitle => 'Быстрые закладки';

  @override
  String get tipsSheetQuickBookmarksDesc =>
      'Нажмите и удерживайте кнопку закладки на любой карточке, чтобы мгновенно поставить закладку в текущей позиции, не открывая окно закладок.';

  @override
  String get tipsSheetCoverPlayPauseTitle =>
      'Пауза и воспроизведение по обложке';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      'Коснись обложки на любой карте для игры или паузы. Включи это в Настройках в разделе Карты Поглощение. Тусклый значок паузы отображается при воспроизведении, чтобы ты знал, что обложка кнопка.';

  @override
  String get tipsSheetFullScreenPlayerTitle => 'Полноэкранный плеер';

  @override
  String get tipsSheetFullScreenPlayerDesc =>
      'Проведите вверх по любой карточке «Поглощения», чтобы открыть полноэкранный плеер. Проведите вниз, чтобы закрыть его.';

  @override
  String get tipsSheetQuickAddAbsorbingTitle =>
      'Быстрое добавление в «Поглощение»';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      'Проведите вправо по любой книге в списке (серия, автор, результаты поиска), чтобы сразу добавить её в очередь «Поглощения».';

  @override
  String get tipsSheetShakeExtendSleepTitle => 'Встряхните, чтобы продлить сон';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      'Если работает таймер сна и вы встряхнёте телефон, добавится несколько минут. Их количество настраивается в настройках, в разделе «Таймер сна».';

  @override
  String get tipsSheetSeriesNavigationTitle => 'Переход по серии';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      'Нажмите на название серии в окне сведений о любой книге, чтобы увидеть все книги серии в порядке чтения, с номером на каждой обложке.';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => 'Смахивание между книгами';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      'Проведи пальцем влево и вправо на экране Поглощение для переключения между текущих книг. В режиме ручной очереди карты действуют как очередь, так что следующая автоматически играет, когда текущая карта закончится.';

  @override
  String get tipsSheetTapToSeekTitle => 'Нажатие для перемотки';

  @override
  String get tipsSheetTapToSeekDesc =>
      'Нажмите в любом месте полосы прогресса главы или книги, чтобы сразу перейти в эту позицию. Для точной настройки полосы можно ещё и перетаскивать.';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => 'Время с учётом скорости';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      'Всё показываемое время (позиция, остаток, главы, закладки) подстраивается под скорость воспроизведения. Слушаете на 1.5x? Время показывает, сколько всё это займёт на самом деле.';

  @override
  String get tipsSheetPlaybackHistoryTitle => 'История воспроизведения';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      'Нажмите кнопку «История» на любой карточке, чтобы увидеть хронологию всех запусков, пауз, перемоток и смен скорости. Нажмите на любое событие, чтобы вернуться в эту позицию.';

  @override
  String get tipsSheetAutoRewindTitle => 'Авто-перемотка';

  @override
  String get tipsSheetAutoRewindDesc =>
      'Когда вы возобновляете воспроизведение после паузы, Absorb автоматически перематывает на несколько секунд назад, чтобы вы не потеряли место. Величина перемотки зависит от длительности перерыва. Настраивается в настройках.';

  @override
  String get tipsSheetSeriesQueueModeTitle => 'Режим очереди по серии';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      'Когда вы завершаете книгу из серии, Absorb может автоматически включить следующую. Выберите в настройках режим очереди «Серии».';

  @override
  String get tipsSheetOfflineModeTitle => 'Офлайн Режим';

  @override
  String get tipsSheetOfflineModeDesc =>
      'Нажмите на зелёное облако вверху экрана «Поглощение», чтобы перейти в офлайн. Синхронизация остановится, трафик не расходуется, видны только ваши загрузки. В офлайне облако оранжевое, повторное нажатие снова подключает. Красное облако значит, что вы вышли из аккаунта: загрузки по-прежнему воспроизводятся, а прослушанное синхронизируется после повторного входа. Офлайн-режим можно переключать и удержанием вкладки, в настройках, в разделе «Быстрые действия вкладок».';

  @override
  String get tipsSheetUpcomingReleasesTitle => 'Предстоящие Релизы';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      'На вкладке «Серии» нажмите вкладку ещё раз, чтобы открыть окно сортировки и фильтров, и выберите «Сканировать серии», чтобы увидеть новые и скорые книги ваших серий по дате выхода.';

  @override
  String get tipsSheetPerBookEqTitle => 'Эквалайзер для каждой книги';

  @override
  String get tipsSheetPerBookEqDesc =>
      'Каждая книга запоминает свои настройки эквалайзера. Настройте звук один раз для фантастической саги, и при следующем запуске она будет звучать так же.';

  @override
  String get tipsSheetPerBookSpeedTitle => 'Скорость для каждой книги';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      'Скорость воспроизведения сохраняется для каждой книги. Слушайте нон-фикшн на 1.5x, а драматическую прозу на 1.0x, не настраивая каждый раз.';

  @override
  String get tipsSheetAutoSleepWindowTitle => 'Автоматическое окно сна';

  @override
  String get tipsSheetAutoSleepWindowDesc =>
      'Выберите часы, в которые вы обычно засыпаете, и таймер сна запустится сам, когда вы начнёте слушать в это время.';

  @override
  String get tipsSheetSleepFadeChimeTitle => 'Затухание и сигнал сна';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      'Когда таймер сна заканчивается, звук плавно затухает, а по желанию играет сигнал, чтобы запись не обрывалась на полуслове.';

  @override
  String get tipsSheetCarModeTitle => 'Режим \"В автомобиле\"';

  @override
  String get tipsSheetCarModeDesc =>
      'Нажмите на значок машины, чтобы переключиться в режим с огромными кнопками, удобный и безопасный за рулём.';

  @override
  String get tipsSheetAudibleSeriesTitle => 'Поиск серий на Audible';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      'Откройте серию и в меню (три точки) выберите получение полного списка серии с Audible, включая недостающие выпуски и книги, которые вы не начинали.';

  @override
  String get tipsSheetTranscribeBookmarkTitle => 'Расшифровка закладок';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      'Превратите звук у любой закладки в текст прямо на устройстве. Включите это в настройках, в разделе «Расширенные > Транскрипция», скачайте модель, затем нажмите «Расшифровать» у закладки: текст попадёт в её заметку, и его можно поправить или отправить.';

  @override
  String get tipsSheetFindBetweenFormatsTitle =>
      'Переход между аудиокнигой и e-book';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      'Если включена транскрипция и книга скачана, поставьте паузу и нажмите «Найти в e-book» в плеере, чтобы открыть e-book на только что услышанном отрывке. В читалке выделите текст и нажмите на наушники, чтобы запустить аудиокнигу прямо с этого места.';

  @override
  String get tipsSheetShareQuoteTitle => 'Отправка цитат';

  @override
  String get tipsSheetShareQuoteDesc =>
      'Отправьте выделение из e-book или заметку к закладке как картинку с цитатой поверх обложки книги. Ищите пункт «Поделиться» у выделений и в окне закладок.';

  @override
  String get tipsSheetClipExportTitle => 'Экспорт аудиофрагментов';

  @override
  String get tipsSheetClipExportDesc =>
      'Откройте закладку и нажмите «Экспортировать фрагмент», чтобы обрезать и сохранить короткий аудиофрагмент книги вместе с обложкой, например, чтобы поделиться любимой сценой.';

  @override
  String get tipsSheetAllHighlightsTitle => 'Все выделения в одном месте';

  @override
  String get tipsSheetAllHighlightsDesc =>
      'На странице «Все закладки» есть вкладка «Выделение», где собраны все выделения e-book из всех книг. Нажмите на выделение, чтобы поделиться им или вернуться в книгу.';

  @override
  String get tipsSheetVolumeKeyPagesTitle => 'Листание клавишами громкости';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      'Листайте страницы e-book клавишами громкости. Включается в настройках читалки: обычное или зеркальное направление, и это может работать, даже когда играет звук.';

  @override
  String get tipsSheetSettingsSyncTitle => 'Синхронизация настроек';

  @override
  String get tipsSheetSettingsSyncDesc =>
      'Держите настройки, скорости для каждой книги и порядок «Поглощения» одинаковыми на всех устройствах через ваш собственный сервер WebDAV. Настраивается в настройках, в разделе «Резервное копирование и синхронизация».';

  @override
  String get tipsSheetNavLongPressTitle => 'Удержание нижних вкладок';

  @override
  String get tipsSheetNavLongPressDesc =>
      'Удерживайте вкладку «Главная», чтобы переключать библиотеки с любой страницы. Удерживайте вкладку «Библиотека», чтобы сразу перейти к поиску.';

  @override
  String get tipsSheetReadAlongTitle => 'Чтение вместе с аудио на карточке';

  @override
  String get tipsSheetReadAlongDesc =>
      'Нажмите «Чтение вместе с аудио» на карточке, и вместо обложки появится текст, который сейчас читают. EPUB с озвучкой работает сразу, а для других аудиокниг нужно включить транскрипцию. Размер, цвет и место открытия находятся в настройках, в разделе «Расширенные».';

  @override
  String get tipsSheetJumpUndoTitle => 'Отмена перехода';

  @override
  String get tipsSheetJumpUndoDesc =>
      'Случайно задели полосу прогресса? Сразу нажмите «Отменить» на карточке, и вы вернётесь туда, где были.';

  @override
  String get tipsSheetReaderSwipeTitle => 'Свайпы по плееру в читалке';

  @override
  String get tipsSheetReaderSwipeDesc =>
      'Пока книга играет в читалке, проведите по маленькому плееру вправо или влево, чтобы перемотать. Проведите вверх, чтобы увидеть остальные кнопки.';

  @override
  String get tipsSheetSentenceModeTitle => 'Режим предложений';

  @override
  String get tipsSheetSentenceModeDesc =>
      'Читайте по одному предложению, без ничего лишнего на странице. Включается в настройках читалки.';

  @override
  String get tipsSheetTapZonesTitle => 'Свои зоны нажатия';

  @override
  String get tipsSheetTapZonesDesc =>
      'Выберите, что делает нажатие на каждую часть страницы, и перетаскивайте линии, чтобы менять размер квадратов. Ищите «Зоны нажатия» в настройках читалки.';

  @override
  String get tipsSheetAutoScrollTitle => 'Автопрокрутка';

  @override
  String get tipsSheetAutoScrollDesc =>
      'Нажмите «Автопрокрутка» в читалке, и страницы будут двигаться сами. Проведите по середине экрана, чтобы изменить скорость, и нажмите, чтобы остановить. Удерживайте кнопку, чтобы задать для неё таймер сна.';

  @override
  String get tipsSheetQuickMenuTitle => 'Удержание книги';

  @override
  String get tipsSheetQuickMenuDesc =>
      'Нажмите и удерживайте книгу на главной или в библиотеке, чтобы открыть быстрые действия, не заходя в сведения о ней.';

  @override
  String get tipsSheetShareStatsTitle => 'Поделитесь статистикой';

  @override
  String get tipsSheetShareStatsDesc =>
      'Нажмите кнопку «Поделиться» на странице «Статистика», чтобы превратить вашу неделю, месяц или год прослушивания и чтения в картинки. Что в них попадёт, решаете вы.';

  @override
  String get tipsSheetLibrarySpeedTitle =>
      'Своя скорость для каждой библиотеки';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      'Задайте каждой библиотеке свою скорость по умолчанию и шаги перемотки, чтобы подкасты играли быстрее аудиокниг. Это в настройках, в разделе «Библиотека».';

  @override
  String get tipsSheetEditLayoutTitle => 'Кнопки на карточке';

  @override
  String get tipsSheetEditLayoutDesc =>
      'Откройте «Больше» на карточке и нажмите карандаш, чтобы выбрать, какие кнопки показывать на карточке и в каком порядке.';

  @override
  String get tipsSheetAppLookTitle => 'Цвет из обложки';

  @override
  String get tipsSheetAppLookDesc =>
      'В настройках, в разделе «Внешний вид», можно брать цвет приложения из книги, которая сейчас играет. Тональный фон переносит этот цвет на все страницы.';

  @override
  String get tipsSectionListening => 'Прослушивание';

  @override
  String get tipsSectionReading => 'Чтение';

  @override
  String get tipsSectionFinding => 'Поиск книг';

  @override
  String get tipsSectionSaving => 'Закладки и обмен';

  @override
  String get tipsSectionYours => 'Под себя';

  @override
  String get bookCardUnknownTitle => 'Неизвестное название';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => 'Готово';

  @override
  String get bookCardSaved => 'Сохранено';

  @override
  String get episodeRowEpisode => 'Выпуск';

  @override
  String get episodeRowToday => 'Сегодня';

  @override
  String get episodeRowYesterday => 'Вчера';

  @override
  String episodeRowDaysAgo(int count) {
    return '$count дн. назад';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return '$count нед. назад';
  }

  @override
  String episodeRowDurationHm(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String episodeRowDurationM(int minutes) {
    return '$minutes мин';
  }

  @override
  String episodeRowSeasonShort(String number) {
    return 'С$number';
  }

  @override
  String episodeRowEpisodeShort(String number) {
    return 'В$number';
  }

  @override
  String get librarySearchResultsExplicitBadge => 'E';

  @override
  String get librarySearchResultsDone => 'Готово';

  @override
  String get librarySearchResultsSaved => 'Сохранено';

  @override
  String librarySearchResultsSequence(String number) {
    return '№$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => 'Неизвестная серия';

  @override
  String get librarySearchResultsUnknownEpisode => 'Неизвестный выпуск';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => 'Готово';

  @override
  String get libraryGridTilesSaved => 'Сохранено';

  @override
  String libraryGridTilesSequence(String number) {
    return '№$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => 'Неизвестная серия';

  @override
  String get seriesCardUnknownSeries => 'Неизвестная серия';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => 'Точная перемотка';

  @override
  String get cardProgressQuarterSpeed => 'Четверть скорости';

  @override
  String get cardProgressHalfSpeed => 'Половина скорости';

  @override
  String cardProgressChapterPrefix(String number) {
    return 'Глава $number';
  }

  @override
  String get cardEdgeProgressFineScrubbing => 'Точная перемотка';

  @override
  String get cardEdgeProgressQuarterSpeed => 'Четверть скорости';

  @override
  String get cardEdgeProgressHalfSpeed => 'Половина скорости';

  @override
  String get authSessionExpired => 'Сессия истекла. Войдите снова.';

  @override
  String authCannotReachServer(String url) {
    return 'Не удается подключиться к серверу $url';
  }

  @override
  String get authInvalidUsernameOrPassword => 'Неверный логин или пароль';

  @override
  String get authTooManyTries =>
      'Слишком много попыток входа. Подождите несколько минут и попробуйте снова.';

  @override
  String get authInvalidApiKey => 'Недопустимый ключ API';

  @override
  String get authLoginFailedDetail =>
      'Не удалось войти. Проверьте адрес сервера и учётные данные';

  @override
  String get authUnexpectedServerResponse => 'Неожиданный ответ сервера';

  @override
  String get authSsoUnexpectedResponse => 'SSO вернул неожиданный ответ';

  @override
  String get authSwitchedToLocalServer => 'Переключено на локальный сервер';

  @override
  String get authSwitchedToRemoteServer => 'Переключено на удаленный сервер';

  @override
  String get lpDeletedFinishedDownload => 'Завершённая загрузка удалена';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'скачиваются $count новых выпуска',
      many: 'скачиваются $count новых выпусков',
      few: 'скачиваются $count новых выпуска',
      one: 'скачивается $count новый выпуск',
    );
    return '$showTitle: $_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return 'В начало очереди добавлено: $showTitle';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return 'Вторым в очередь добавлено: $showTitle';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return 'В конец очереди добавлено: $showTitle';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return 'Скачан новый выпуск: $showTitle';
  }

  @override
  String get statsWeekStartsOn => 'Начало недели в';

  @override
  String get episodeListNewEpisodePosition => 'Место нового выпуска';

  @override
  String get episodeListPositionTop => 'В начале очереди';

  @override
  String get episodeListPositionSecond => 'Вторым в очереди';

  @override
  String get episodeListPositionEnd => 'В конце очереди';

  @override
  String get episodeListPositionNone => 'Не добавлять в очередь';

  @override
  String get episodeListPositionNoneDesc =>
      'Уведомления и скачивание сохраняются';

  @override
  String sleepRewindUndoNote(int minutes) {
    return 'Нажмите воспроизведение в течение $minutes мин, и перемотка будет отменена';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Очередь: скачиваются $count элемента',
      many: 'Очередь: скачиваются $count элементов',
      few: 'Очередь: скачиваются $count элемента',
      one: 'Очередь: скачивается $count элемент',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скачиваются $count книги',
      many: 'Скачиваются $count книг',
      few: 'Скачиваются $count книги',
      one: 'Скачивается $count книга',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Скачиваются $count выпуска',
      many: 'Скачиваются $count выпусков',
      few: 'Скачиваются $count выпуска',
      one: 'Скачивается $count выпуск',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName => 'Прогресс загрузки';

  @override
  String get downloadNotifProgressChannelDesc =>
      'Показывает прогресс во время скачивания аудиокниги';

  @override
  String get downloadNotifAlertChannelName => 'Уведомления о загрузках';

  @override
  String get downloadNotifAlertChannelDesc =>
      'Уведомления о завершении или сбое загрузок';

  @override
  String get downloadNotifDownloadingTitle => 'Скачивание…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count активной загрузки',
      many: '$count активных загрузок',
      few: '$count активные загрузки',
      one: '$count активная загрузка',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return 'Скачивание: $title';
  }

  @override
  String get downloadNotifStartingLabel => 'Запуск…';

  @override
  String get downloadNotifCompleteTitle => 'Загрузка завершена';

  @override
  String downloadNotifCompleteBody(String title) {
    return 'Можно слушать офлайн: $title';
  }

  @override
  String get downloadNotifFailedTitle => 'Сбой загрузки';

  @override
  String get upcomingNotifChannelName => 'Сканирование скорых выходов';

  @override
  String get upcomingNotifChannelDesc =>
      'Показывает ход сканирования скорых выходов';

  @override
  String get upcomingNotifScanTitle => 'Сканирование скорых выходов';

  @override
  String get upcomingNotifStartingScan => 'Запуск сканирования…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return 'Проверка: $seriesName… ($current/$total)';
  }

  @override
  String get upcomingNotifFoundTitle => 'Найдены скорые выходы!';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: 'в $series серии',
      many: 'в $series сериях',
      few: 'в $series сериях',
      one: 'в $series серии',
    );
    return 'Скоро выйдет: $books, $_temp0';
  }

  @override
  String get androidAutoTabContinue => 'Продолжить';

  @override
  String get androidAutoTabLibrary => 'Библиотека';

  @override
  String get androidAutoTabDownloads => 'Загрузки';

  @override
  String get settingsSearchHint => 'Поиск настроек...';

  @override
  String get settingsSearchNoResults => 'Подходящих настроек нет';

  @override
  String get carConnectAutoplay =>
      'Запускать воспроизведение при подключении Android Auto';

  @override
  String get carConnectAutoplayIos =>
      'Запускать воспроизведение при подключении CarPlay';

  @override
  String get carConnectAutoplayOnSubtitle =>
      'Последняя книга, которую вы слушали, запускается сама при подключении к машине';

  @override
  String get carConnectAutoplayOffSubtitle =>
      'Воспроизведение ждёт, пока вы нажмёте «Воспроизвести»';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => 'Использовать с Siri';

  @override
  String get siriStatusOn =>
      'Включено. Siri может найти и включить ваши книги и подкасты по названию.';

  @override
  String get siriStatusAsk =>
      'Разрешите Siri находить и включать ваши книги и подкасты по названию.';

  @override
  String get siriStatusOff =>
      'Siri выключена для Absorb. Включите её в настройках iOS.';

  @override
  String get siriAllow => 'Разрешить';

  @override
  String get siriOpenSettings => 'Открыть настройки';

  @override
  String get siriThingsToSay => 'Что можно сказать';

  @override
  String get siriExamples =>
      '«Включи [название книги] в Absorb»\n«Включи [название серии] в Absorb»\n«Включи что-нибудь от [автор] в Absorb»\n«Включи последний выпуск [подкаст] в Absorb»\n«Продолжи Absorb»\n«Перемотай назад в Absorb»\n«Следующая глава в Absorb»\n«Поставь таймер сна в Absorb»\n«Добавь закладку в Absorb»\n«Что я слушаю в Absorb»';

  @override
  String get siriShortcutsNote =>
      'Продолжение, пауза, перемотка, главы, таймер сна, закладки и «что играет» работают и без этого разрешения. Они есть и в приложении «Команды» для автоматизаций и кнопки действия.';

  @override
  String get carBookOrder => 'Порядок книг в машине';

  @override
  String get carBookOrderReverse => 'Обратный порядок книг';

  @override
  String get carBookOrderReverseSubtitle =>
      'От Я до А или сначала самые давние';

  @override
  String get carPodcastOrder => 'Порядок подкастов в машине';

  @override
  String get carEpisodesOldestFirst => 'Сначала старые выпуски';

  @override
  String get carEpisodesOldestFirstSubtitle =>
      'Для шоу, которые вы слушаете с самого начала';

  @override
  String get carGroupContinue => 'Группировать «Продолжить» по библиотекам';

  @override
  String get carGroupContinueSubtitle =>
      'Сначала папка для каждой библиотеки, затем 10 последних';

  @override
  String get androidAutoCatBooks => 'Книги';

  @override
  String get androidAutoCatSeries => 'Серии';

  @override
  String get androidAutoCatAuthors => 'Авторы';

  @override
  String get androidAutoCatCollections => 'Коллекции';

  @override
  String get androidAutoCatPlaylists => 'Плейлисты';

  @override
  String get showTipsAgain => 'Показать подсказки снова';

  @override
  String get showTipsAgainSubtitle =>
      'Вернуть подсказки о функциях, которые вы закрыли';

  @override
  String get tipsRestored => 'Подсказки восстановлены';

  @override
  String get resetSpeedPresets => 'Сбросить пресеты скорости';

  @override
  String get resetSpeedPresetsSubtitle =>
      'Вернуть стандартные кнопки скорости воспроизведения';

  @override
  String get speedPresetsReset => 'Пресеты скорости сброшены';

  @override
  String get editAuthor => 'Изменить автора';

  @override
  String get authorName => 'Имя';

  @override
  String get authorImage => 'Изображение автора';

  @override
  String get authorRemoveImage => 'Удалить изображение';

  @override
  String get authorRemoveImageTitle => 'Удалить изображение автора?';

  @override
  String get authorRemoveImageConfirm => 'Это удаляет изображение на сервере.';

  @override
  String get authorImageRemoved => 'Изображение удалено';

  @override
  String get authorImageFailed => 'Не удалось обновить изображение автора';

  @override
  String get authorUpdated => 'Автор обновлён';

  @override
  String get authorUpdateFailed => 'Не удалось обновить автора';

  @override
  String get authorMatched => 'Автор обновлён по совпадению';

  @override
  String get authorNoMatchFound => 'Совпадений не найдено';

  @override
  String authorMergedInto(String name) {
    return 'Объединено с $name';
  }

  @override
  String get authorQuickMatchHint =>
      'Получить имя, ASIN, описание и изображение с Audible для выбранного региона.';

  @override
  String get region => 'Регион';

  @override
  String get editTabDetails => 'Подробности';

  @override
  String get editTabCover => 'Обложка';

  @override
  String get editTabMatch => 'Совпадение';

  @override
  String get editTabEmbed => 'Встроить';

  @override
  String get chapterEditorTitle => 'Изменить главы';

  @override
  String get chapterNotConnected => 'Нет подключения к серверу';

  @override
  String get chapterErrorFirstNotZero =>
      'Первая глава должна начинаться с 0:00';

  @override
  String get chapterErrorStartAfterPrevious =>
      'Начало должно быть позже предыдущей главы';

  @override
  String get chapterErrorStartBeforeEnd =>
      'Начало должно быть раньше конца книги';

  @override
  String get chapterErrorTitleRequired => 'Нужно название';

  @override
  String get chapterEditStartTitle => 'Изменить время начала';

  @override
  String get chapterTimeHintSeconds => 'Секунды';

  @override
  String get chapterTimeHintFull => 'ЧЧ:ММ:СС или секунд';

  @override
  String get chapterInvalidTime => 'Неверное время';

  @override
  String get chapterLocked => 'Глава заблокирована';

  @override
  String get chapterAllLocked => 'Все главы заблокированы';

  @override
  String chapterTrackTitle(int number) {
    return 'Трек $number';
  }

  @override
  String get chapterNoAudioForPosition => 'Для этой позиции нет аудио';

  @override
  String get chapterCouldNotPlayPreview => 'Предпросмотр не удался';

  @override
  String chapterStartSetTo(String time) {
    return 'Начало установлено на $time';
  }

  @override
  String get chapterAddNumberedTitle => 'Добавить нумерацию глав';

  @override
  String chapterNextPreview(String first, String second) {
    return 'Далее: «$first», «$second», ...';
  }

  @override
  String get chapterHowMany => 'Сколько глав';

  @override
  String get add => 'Добавить';

  @override
  String get chapterCountRange => 'Введите число от 1 до 150';

  @override
  String get chapterTitlesUpdated => 'Названия глав обновлены';

  @override
  String get chaptersApplied => 'Главы применены';

  @override
  String get chapterDiscardTitle => 'Отменить изменения?';

  @override
  String get chapterDiscardMessage => 'Вернуться к сохранённым главам.';

  @override
  String get chapterRemoveAllTitle => 'Удалить все главы?';

  @override
  String get chapterRemoveAllMessage => 'Все главы этой книги будут удалены.';

  @override
  String get chapterAllRemoved => 'Все главы удалены';

  @override
  String get chapterFixHighlighted => 'Сначала исправьте выделенные главы';

  @override
  String get chaptersUpdated => 'Главы обновлены';

  @override
  String get chapterReadAlongOnly =>
      'Главы этой книги берутся из её e-book для чтения вместе с аудио, и их нельзя изменить';

  @override
  String get ok => 'ОК';

  @override
  String get chapterSaveButton => 'Сохранить главы';

  @override
  String get chapterAddHint => 'Добавить главу (например, «Глава 01»)';

  @override
  String get chapterAddTooltip => 'Добавить главы';

  @override
  String get chapterRemoveAll => 'Удалить все';

  @override
  String get chapterShiftTimes => 'Сдвинуть время';

  @override
  String get chapterFromTracks => 'Из треков';

  @override
  String get chapterLookup => 'Найти';

  @override
  String get chapterShowSeconds => 'Показывать секунды';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String get chapterLoopCut => 'Повторять фрагмент';

  @override
  String get chapterFindStart => 'Найти начало';

  @override
  String get chapterFindStartListening => 'Прослушивание возле отметки';

  @override
  String get chapterFindStartNone => 'Ничто здесь не похоже на начало главы';

  @override
  String get chapterFindStartWider => 'Искать шире';

  @override
  String get chapterFindStartCeiling =>
      'Поиск шёл в пределах получаса вокруг отметки. Начало находится дальше, либо в записи нет объявления главы.';

  @override
  String get chapterFindStartStrong => 'Похоже на эту главу';

  @override
  String get chapterFindStartMaybe => 'Слова, похожие на главу';

  @override
  String chapterFindStartGap(String seconds) {
    return 'Пауза $seconds с';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return 'Поиск: от $from до $to';
  }

  @override
  String get chapterFindStartNeedsModel =>
      'Сначала включите транскрипцию в настройках и скачайте модель';

  @override
  String get chapterFindStartUseThis => 'Использовать';

  @override
  String chapterFindStartTitle(String title) {
    return 'Название: $title';
  }

  @override
  String get chapterShiftBySeconds => 'Сдвинуть на (секунд)';

  @override
  String get chapterShiftHint =>
      'Сдвигает все незаблокированные главы. Чтобы сдвинуть раньше, введите отрицательное значение.';

  @override
  String get chapterTitleHint => 'Название главы';

  @override
  String get chapterStopPreview => 'Остановить предпросмотр';

  @override
  String get chapterPreviewFromHere => 'Предпросмотр отсюда';

  @override
  String get chapterScrubHint =>
      'Перетащите или сдвиньте, чтобы переместить начало';

  @override
  String chapterStartAt(String time) {
    return 'Начало в $time';
  }

  @override
  String get chapterUnlock => 'Разблокировать';

  @override
  String get chapterLock => 'Заблокировать';

  @override
  String get chapterInsertBelow => 'Вставить ниже';

  @override
  String get chapterFindTitle => 'Найти главы';

  @override
  String get chapterFindSubtitle => 'Ищет главы на Audible/Audnexus по ASIN.';

  @override
  String get chapterEnterAsin => 'Введите ASIN';

  @override
  String get chapterLookupFailed => 'Поиск не удался. Проверьте ASIN';

  @override
  String get chapterNoChaptersFound => 'Для этого ASIN главы не найдены';

  @override
  String get chapterRemoveBranding =>
      'Удалить брендинг Audible (вступление/заключение)';

  @override
  String chapterFoundCount(int count) {
    return '$count Глав найдено';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible $audible  -  Книга $book';
  }

  @override
  String get chapterAudibleLonger =>
      'Версия Audible длиннее вашего файла - более поздние главы могут не совпадать.';

  @override
  String get chapterAudibleShorter =>
      'Версия Audible короче, чем ваш файл - главы могут не совпадать.';

  @override
  String get chapterTitlesOnly => 'Только заголовки';

  @override
  String get chapterApplyChapters => 'Применить главы';

  @override
  String get coverSearchTitle => 'Поиск обложек';

  @override
  String get coverSearchRefineHint =>
      'Уточните название/автор для очистки результата - это не меняет книгу.';

  @override
  String get coverNoneFound => 'Обложки не найдены';

  @override
  String get coverEnterTitleFirst => 'Введите сначала название';

  @override
  String get coverUpdated => 'Обложка обновлена';

  @override
  String get coverCouldNotUpdate => 'Не удается обновить обложку';

  @override
  String get coverApply => 'Применить обложку';

  @override
  String get coverUnknownResolution => 'Неизвестное разрешение';

  @override
  String get embedIntro =>
      'Вставить метаданные в аудио файлы, включая обложку и главы.';

  @override
  String get embedBackupOption =>
      'Сначала сделайте резервную копию аудио файлов';

  @override
  String get embedNoteInFolder =>
      'Метаданные будут встроены в аудиофайлы в папку аудиокниг.';

  @override
  String get embedNoteMultiTrack =>
      'Главы не встроить в мульти-трековые аудиокниги.';

  @override
  String get embedNoteNavigateAway =>
      'После запуска задачи вы можете уйти с этой страницы.';

  @override
  String get embedStartButton => 'Запустить вставку метаданных';

  @override
  String embedProgress(String percent) {
    return 'Встраивание $percent%';
  }

  @override
  String get embedProgressIndeterminate => 'Встраивание...';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent% - продолжит запуск, если вы покинете эту страницу';
  }

  @override
  String get taskStarting => 'Запуск...';

  @override
  String get embedBackupNoteIntro =>
      'Резервная копия ваших оригинальных аудиофайлов будет сохранена на сервере в ';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro => '. Периодически очищайте кэш элементов.';

  @override
  String get embedDialogTitle => 'Встроенные метаданные';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# audio files',
      one: '# audio file',
    );
    return 'Встроить метаданные в $_temp0? Аудиофайлы будут перезаписаны$backup.';
  }

  @override
  String get embedConfirmBackupClause => ' (оригиналы резервных копий сначала)';

  @override
  String get embedConfirmAction => 'Встроить';

  @override
  String get embedCouldNotStart => 'Невозможно начать вставку';

  @override
  String get embedStarted => 'Встраивание начато';

  @override
  String get embedComplete => 'Встраивание завершено';

  @override
  String get embedFailed => 'Не удалось встроить';

  @override
  String get encodeComplete => 'Кодирование завершено';

  @override
  String get encodeFailedTask => 'Ошибка кодирования';

  @override
  String encodeProgress(String percent) {
    return 'Кодирование $percent%';
  }

  @override
  String get encodeProgressIndeterminate => 'Кодирование...';

  @override
  String get adminApiKeys => 'API-ключи';

  @override
  String get adminApiKeysSubtitle => 'Программные токены доступа';

  @override
  String get adminApiKeysNewTitle => 'Новый API-ключ';

  @override
  String get adminApiKeysName => 'Название';

  @override
  String get adminApiKeysNameHint => 'например Home Assistant';

  @override
  String get adminApiKeysOwner => 'Пользователь';

  @override
  String get adminApiKeysExpiration => 'Срок действия';

  @override
  String get adminApiKeysActive => 'Активный';

  @override
  String get adminApiKeysActiveSub => 'Ключ работает сразу же после создания';

  @override
  String get adminApiKeysInactive => 'Неактивен';

  @override
  String get adminApiKeysExpired => 'Истек срок';

  @override
  String get adminApiKeysCreate => 'Создать ключ';

  @override
  String get adminApiKeysCreated => 'API-ключ создан';

  @override
  String get adminApiKeysTokenLabel => 'Ваш новый API-ключ';

  @override
  String get adminApiKeysCopyWarning =>
      'Скопируйте этот ключ сейчас. Для безопасности он не будет показан снова.';

  @override
  String get adminApiKeysCopy => 'Копировать';

  @override
  String get adminApiKeysCopied => 'Скопирован в буфер обмена';

  @override
  String get adminApiKeysDone => 'Готово';

  @override
  String get adminApiKeysDeleteTitle => 'Отозвать API-ключ?';

  @override
  String get adminApiKeysDeleted => 'API-ключ отозван';

  @override
  String get adminApiKeysRevoke => 'Отозвать';

  @override
  String get adminApiKeysSetActive => 'Активировать';

  @override
  String get adminApiKeysSetInactive => 'Деактивировать';

  @override
  String get adminApiKeysFailedCreate => 'Не удалось создать API-ключ';

  @override
  String get adminApiKeysFailedDelete => 'Не удалось отозвать API ключ';

  @override
  String get adminApiKeysFailedUpdate => 'Не удалось обновить API-ключ';

  @override
  String get adminApiKeysEmpty => 'API-ключей еще нет';

  @override
  String get adminApiKeysEmptySub =>
      'Создайте, чтобы приложения и скрипты дошли до вашего сервера';

  @override
  String get adminApiKeysNeverUsed => 'Не использовался';

  @override
  String get adminApiKeysNeverExpires => 'Без срока действия';

  @override
  String get adminApiKeysNameRequired => 'Введите имя';

  @override
  String get adminApiKeysUserRequired => 'Выберите пользователя';

  @override
  String get adminApiKeysExpNever => 'Не ограничен';

  @override
  String get adminApiKeysExp7d => '7 дней';

  @override
  String get adminApiKeysExp30d => '30 дней';

  @override
  String get adminApiKeysExp90d => '90 дней';

  @override
  String get adminApiKeysExp1y => '1 год';

  @override
  String adminApiKeysLastUsed(String time) {
    return 'Последнее использование $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return 'Отозвать \"$name\"? Приложения с этим ключом немедленно потеряют доступ.';
  }

  @override
  String get endOfEpisode => 'Окончание серии';

  @override
  String get sleepTimerSheetEpisodeSleepStart => 'Сон в конце серии';

  @override
  String get bookmarkListen => 'Прослушать';

  @override
  String get bookmarkPause => 'Пауза';

  @override
  String get bookmarkPreviewFailed => 'Не удалось воспроизвести это место.';

  @override
  String get clipExport => 'Экспортировать фрагмент';

  @override
  String get clipJumpToStart => 'Перейти к началу';

  @override
  String get clipJumpToEnd => 'Перейти к концу';

  @override
  String get clipSetStart => 'Задать начало';

  @override
  String get clipSetEnd => 'Задать конец';

  @override
  String get clipInLabel => 'Начало';

  @override
  String get clipOutLabel => 'Конец';

  @override
  String get clipSave => 'Сохранить фрагмент';

  @override
  String clipExportSaved(String filename) {
    return 'Сохранено: $filename';
  }

  @override
  String get clipExportClamped =>
      'Фрагмент сохранён, сокращён до конца этой дорожки';

  @override
  String get clipExportFailed => 'Не удалось экспортировать фрагмент.';

  @override
  String get clipDownloadToExport =>
      'Чтобы экспортировать фрагмент на iPhone, сначала скачайте эту книгу.';

  @override
  String get fsPickerTitle => 'Выбор папки';

  @override
  String get fsServerRoot => 'Корень сервера';

  @override
  String get fsEmptyFolder => 'Вложенных папок нет';

  @override
  String get fsUseThisFolder => 'Использовать эту папку';

  @override
  String get adminLibrariesManage => 'Библиотеки';

  @override
  String get adminLibrariesManageSubtitle => 'Создание, изменение и порядок';

  @override
  String get adminUploadTitle => 'Загрузка медиа';

  @override
  String get adminUploadSubtitle => 'Добавление книг и подкастов из файлов';

  @override
  String get adminUploadNoLibraries =>
      'Создайте библиотеку, прежде чем загружать медиа.';

  @override
  String get adminUploadDestination => 'Назначение';

  @override
  String get adminUploadFolder => 'Папка библиотеки';

  @override
  String get adminUploadDetails => 'Сведения об элементе';

  @override
  String get adminUploadOptional => 'Необязательно';

  @override
  String get adminUploadAutoMetadata => 'Получать метаданные автоматически';

  @override
  String get adminUploadAutoMetadataSubtitle =>
      'Заполнить название, автора и серию по лучшему совпадению';

  @override
  String get adminUploadMetadataProvider => 'Поставщик метаданных';

  @override
  String get adminUploadMetadataSearching => 'Поиск метаданных...';

  @override
  String get adminUploadMetadataNoResults =>
      'Совпадений метаданных не найдено. Элемент всё равно можно загрузить.';

  @override
  String get adminUploadMetadataFailed =>
      'Не удалось найти метаданные. Элемент всё равно можно загрузить.';

  @override
  String get adminUploadDestinationPreview => 'Назначение на сервере';

  @override
  String get adminUploadFiles => 'Файлы';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => 'Выбрать файлы';

  @override
  String get adminUploadAddFiles => 'Добавить файлы';

  @override
  String get adminUploadBookFilesHint =>
      'Выберите аудио- или e-book файлы. Можно также добавить обложки и файлы метаданных.';

  @override
  String get adminUploadPodcastFilesHint =>
      'Выберите один или несколько аудиофайлов. Можно также добавить обложки и файлы метаданных.';

  @override
  String get adminUploadUnsupportedFiles =>
      'Некоторые выбранные файлы не поддерживаются Audiobookshelf.';

  @override
  String get adminUploadFilePickerFailed =>
      'Не удалось открыть выбранные файлы.';

  @override
  String get adminUploadTitleRequired => 'Введите название';

  @override
  String get adminUploadLibraryRequired => 'Выберите библиотеку';

  @override
  String get adminUploadFolderRequired => 'Выберите папку библиотеки';

  @override
  String get adminUploadFilesRequired => 'Выберите хотя бы один файл';

  @override
  String get adminUploadPodcastFileRequired =>
      'Выберите хотя бы один аудиофайл для этого подкаста.';

  @override
  String get adminUploadBookFileRequired =>
      'Выберите хотя бы один аудио- или e-book файл для этой книги.';

  @override
  String get adminUploadPathCheckFailed =>
      'Не удалось проверить папку назначения. Ничего не загружено.';

  @override
  String get adminUploadDestinationExists =>
      'Такая папка назначения уже есть на сервере.';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return 'Это назначение уже используется: «$title».';
  }

  @override
  String get adminUploadAddToExistingTitle => 'Папка уже существует';

  @override
  String adminUploadAddToExisting(String title) {
    return 'Эта папка принадлежит «$title». Добавить в неё файлы? Сервер подхватит их при следующем сканировании.';
  }

  @override
  String get adminUploadAddToExistingNoItem =>
      'Такая папка уже есть на сервере. Добавить в неё файлы?';

  @override
  String get adminUploadAddToBook => 'Добавить к существующей книге';

  @override
  String get adminUploadAddToBookHint => 'Искать в этой библиотеке';

  @override
  String get adminUploadNoBooksFound => 'Книги не найдены';

  @override
  String adminUploadAddingTo(String title) {
    return 'Добавление файлов к «$title»';
  }

  @override
  String adminUploadAddedTo(String title) {
    return 'Файлы добавлены к «$title»';
  }

  @override
  String get adminUploadTargetNoFolder =>
      'Не удалось найти папку этой книги на сервере.';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return 'Сервер поместил бы эти файлы в «$preview», а не в папку этой книги «$folder». Ничего не загружено.';
  }

  @override
  String get adminUploadUploading => 'Загрузка...';

  @override
  String adminUploadProgress(int percent) {
    return 'Загрузка $percent%';
  }

  @override
  String get adminUploadButton => 'Загрузить';

  @override
  String adminUploadComplete(String title) {
    return 'Загружено: «$title»';
  }

  @override
  String get adminUploadFailed => 'Не удалось загрузить';

  @override
  String adminUploadFailedReason(String error) {
    return 'Не удалось загрузить: $error';
  }

  @override
  String get adminUploadReselectFiles =>
      'Прежде чем повторить, выберите файлы заново.';

  @override
  String get adminServerSettings => 'Настройки сервера';

  @override
  String get adminServerSettingsSubtitle => 'Сканер, хранилище и сортировка';

  @override
  String get adminAuthentication => 'Аутентификация';

  @override
  String get adminAuthenticationSubtitle =>
      'Пароль и вход через OpenID Connect';

  @override
  String get adminStats => 'Статистика';

  @override
  String get adminStatsSubtitle => 'Итоги по библиотеке и прослушиванию';

  @override
  String get adminAllSessions => 'Все сессии';

  @override
  String get adminAllSessionsSubtitle =>
      'Просмотр и управление всеми сессиями прослушивания';

  @override
  String get adminSessionsAllUsers => 'Все пользователи';

  @override
  String get adminSessionsEmpty => 'Сессий нет';

  @override
  String get statsLibraryTotals => 'Итоги по библиотеке';

  @override
  String get statsTotalItems => 'Элементы';

  @override
  String get statsAudioFiles => 'Аудио файлы';

  @override
  String get statsTotalSize => 'Общий размер';

  @override
  String get statsBooks => 'Книги';

  @override
  String get statsPodcasts => 'Подкасты';

  @override
  String get statsBooksSize => 'Размер книг';

  @override
  String get statsYearReview => 'Обзор года';

  @override
  String get statsNoYearData => 'Нет данных за этот год';

  @override
  String get statsListeningTime => 'Время прослушивания';

  @override
  String get statsSessions => 'Сеансы';

  @override
  String get statsBooksAdded => 'Добавлено книг';

  @override
  String get statsAuthorsAdded => 'Добавлено авторов';

  @override
  String get statsTopAuthors => 'Топ авторы';

  @override
  String get statsTopNarrators => 'Топ чтецы';

  @override
  String get statsTopGenres => 'Топ жанры';

  @override
  String get srvScannerSection => 'Сканер';

  @override
  String get srvFindCovers => 'Искать обложки';

  @override
  String get srvCoverProvider => 'Поставщик обложек';

  @override
  String get srvParseSubtitles => 'Брать подзаголовки из имени файла';

  @override
  String get srvPreferMatched => 'Предпочитать сопоставленные метаданные';

  @override
  String get srvDisableWatcher => 'Отключить слежение за папками';

  @override
  String get srvStorageSection => 'Хранилище';

  @override
  String get srvStoreCover => 'Хранить обложку вместе с элементом';

  @override
  String get srvStoreMetadata => 'Хранить метаданные вместе с элементом';

  @override
  String get srvMetadataFormat => 'Формат файла метаданных';

  @override
  String get srvFormatSection => 'Отображение и формат';

  @override
  String get srvDateFormat => 'Формат даты';

  @override
  String get srvTimeFormat => 'Формат времени';

  @override
  String get srvLanguage => 'Язык сервера';

  @override
  String get srvChromecast => 'Поддержка Chromecast';

  @override
  String get srvAllowIframe => 'Разрешить встраивание через iframe';

  @override
  String get srvSortingSection => 'Сортировка';

  @override
  String get srvIgnorePrefixes => 'Игнорировать приставки при сортировке';

  @override
  String get srvSortingPrefixes => 'Приставки для сортировки';

  @override
  String get srvAddPrefix => 'Добавить приставку';

  @override
  String get srvSave => 'Сохранить настройки';

  @override
  String get srvSavePrefixes => 'Сохранить приставки';

  @override
  String get srvSaved => 'Настройки сохранены';

  @override
  String get srvSaveFailed => 'Не удалось сохранить настройки';

  @override
  String get srvPrefixesSaved => 'Приставки для сортировки обновлены';

  @override
  String get authSetLoadFailed =>
      'Не удалось загрузить настройки аутентификации';

  @override
  String get authSetCustomMessage => 'Своё сообщение при входе';

  @override
  String get authSetMessage => 'Сообщение';

  @override
  String get authSetPasswordAuth => 'Аутентификация по паролю';

  @override
  String get authSetOpenId => 'Аутентификация OpenID Connect';

  @override
  String get authSetGuide => 'Руководство по настройке';

  @override
  String get authSetIssuerUrl => 'URL эмитента';

  @override
  String get authSetAutoPopulate => 'Автозаполнение';

  @override
  String get authSetAuthorizeUrl => 'URL авторизации';

  @override
  String get authSetTokenUrl => 'URL токена';

  @override
  String get authSetUserinfoUrl => 'URL userinfo';

  @override
  String get authSetJwksUrl => 'URL JWKS';

  @override
  String get authSetLogoutUrl => 'URL выхода';

  @override
  String get authSetClientId => 'ID клиента';

  @override
  String get authSetClientSecret => 'Секрет клиента';

  @override
  String get authSetSigningAlgorithm => 'Алгоритм подписи';

  @override
  String get authSetRedirectUris => 'Разрешённые мобильные URI перенаправления';

  @override
  String get authSetRedirectUrisInfo =>
      'После входа приложения могут возвращаться только по этим адресам. Absorb использует absorb://oauth. Звёздочка (*) в качестве единственной записи разрешает любой адрес.';

  @override
  String get authSetAddRedirectUri => 'Добавить URI';

  @override
  String get authSetAddAbsorbRedirect => 'Добавить absorb://oauth';

  @override
  String get authSetSubfolder => 'Подпапка для URL перенаправления';

  @override
  String get authSetSubfolderNone => 'Нет';

  @override
  String get authSetWebRedirectInfo =>
      'Разрешите эти URL у вашего провайдера OAuth, чтобы вход мог вернуться в веб-приложение:';

  @override
  String get authSetButtonText => 'Текст кнопки';

  @override
  String get authSetMatchExisting =>
      'Сопоставлять существующих пользователей по';

  @override
  String get authSetMatchNone => 'Не сопоставлять';

  @override
  String get authSetMatchEmail => 'Эл. почте';

  @override
  String get authSetMatchUsername => 'Имени пользователя';

  @override
  String get authSetMatchExistingInfo =>
      'Используется для связывания существующих пользователей. После связывания пользователи сопоставляются по уникальному ID от провайдера.';

  @override
  String get authSetAutoLaunch => 'Автозапуск';

  @override
  String get authSetAutoLaunchInfo =>
      'Открывать провайдера автоматически со страницы веб-входа. /login?autoLaunch=0 отключает это.';

  @override
  String get authSetAutoRegister => 'Автоматическая регистрация';

  @override
  String get authSetAutoRegisterInfo =>
      'Автоматически создавать новых пользователей после их входа';

  @override
  String get authSetClaimsInfo =>
      'Оставьте эти поля пустыми, чтобы отключить назначение групп и разрешений. Тогда новые пользователи получают роль «Пользователь».';

  @override
  String get authSetGroupClaim => 'Claim групп';

  @override
  String get authSetGroupClaimInfo =>
      'Claim со списком групп пользователя, обычно groups. Группы с именами admin, user или guest задают роль, побеждает наивысшая. Если ни одна группа не подходит, во входе отказывается.';

  @override
  String get authSetPermsClaim => 'Claim расширенных разрешений';

  @override
  String get authSetPermsClaimInfo =>
      'Claim с разрешениями для пользователей без прав администратора. Если claim отсутствует, во входе отказывается, а отсутствующий параметр считается выключенным. Ожидаемый формат:';

  @override
  String get authSetRestartNote =>
      'Чтобы применить изменения OpenID Connect, перезапустите сервер после сохранения.';

  @override
  String get authSetNoChanges => 'Нет изменений для сохранения';

  @override
  String get authSetNeedOneMethod => 'Включите хотя бы один способ входа';

  @override
  String authSetFieldRequired(String field) {
    return '$field: обязательное поле';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return 'Недопустимый URI перенаправления: $uri';
  }

  @override
  String get authSetAsteriskAlone =>
      'Звёздочка (*) должна быть единственным URI перенаправления';

  @override
  String authSetInvalidClaim(String field) {
    return '$field: недопустимое имя claim';
  }

  @override
  String authSetIssuerFailed(String error) {
    return 'Не удалось прочитать эмитента: $error';
  }

  @override
  String get libNoneYet => 'Библиотек пока нет';

  @override
  String get libReorderFailed => 'Не удалось сохранить новый порядок';

  @override
  String get libDeleteTitle => 'Удалить библиотеку?';

  @override
  String get libDeleteBody =>
      'Библиотека и все её элементы будут безвозвратно удалены с сервера.';

  @override
  String get libDeleted => 'Библиотека удалена';

  @override
  String get libDeleteFailed => 'Не удалось удалить библиотеку';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count папки',
      many: '$count папок',
      few: '$count папки',
      one: '$count папка',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => 'Новая библиотека';

  @override
  String get libEditTitle => 'Изменить библиотеку';

  @override
  String get libName => 'Название библиотеки';

  @override
  String get libMediaType => 'Тип медиа';

  @override
  String get libMediaBook => 'Книги';

  @override
  String get libMediaPodcast => 'Подкасты';

  @override
  String get libProvider => 'Поставщик метаданных';

  @override
  String get libIcon => 'Значок';

  @override
  String get libFolders => 'Папки';

  @override
  String get libAddFolder => 'Добавить папку';

  @override
  String get libNoFolders => 'Добавь хотя бы одну папку';

  @override
  String get libAdvanced => 'Расширенные настройки';

  @override
  String get libCoverShape => 'Форма обложек';

  @override
  String get libCoverSquare => 'Квадрат';

  @override
  String get libCoverStandard => 'Стандарт';

  @override
  String get libDisableWatcher => 'Отключить слежение за папками';

  @override
  String get libSkipAsin => 'Не сопоставлять книги с ASIN';

  @override
  String get libSkipIsbn => 'Не сопоставлять книги с ISBN';

  @override
  String get libHideSingleSeries => 'Скрывать серии из одной книги';

  @override
  String get libAudiobooksOnly => 'Только аудиокниги';

  @override
  String get libEpubScripted => 'Разрешить скрипты в EPUB';

  @override
  String get libLaterBooksOnly =>
      'Показывать в «Продолжить серию» только более поздние книги';

  @override
  String get libPodcastRegion => 'Регион поиска подкастов';

  @override
  String get libMarkPercent => 'Прослушано когда готово на %';

  @override
  String get libMarkTime => 'Прослушано когда останется секунд';

  @override
  String get libAutoScan => 'Расписание автосканирования (cron)';

  @override
  String get libCreate => 'Создать библиотеку';

  @override
  String get libUpdate => 'Сохранить изменения';

  @override
  String get libNameRequired => 'Введите название библиотеки';

  @override
  String get libCreated => 'Библиотека создана';

  @override
  String get libCreateFailed => 'Не удалось создать библиотеку';

  @override
  String get libUpdated => 'Библиотека обновлена';

  @override
  String get libUpdateFailed => 'Не удалось обновить библиотеку';

  @override
  String get libRemoveFoldersTitle => 'Убрать папки?';

  @override
  String get libRemoveFoldersBody =>
      'При удалении папки её элементы удаляются из библиотеки. Это нельзя отменить.';

  @override
  String get readEbook => 'Читать';

  @override
  String get ebookDownload => 'Скачать';

  @override
  String get ebookDownloaded => 'Скачано';

  @override
  String get ebookSavedOffline => 'Сохранено для чтения офлайн';

  @override
  String get ebookRemovedOffline => 'Убрано из офлайна';

  @override
  String get ebookOfflineFailed => 'Не удалось скачать e-book';

  @override
  String get ebookSaveToDevice => 'Сохранить на устройство';

  @override
  String get ebookSaveToDeviceTitle => 'Сохранить на устройство?';

  @override
  String get ebookSaveToDeviceBody =>
      'Копия файла e-book будет сохранена в выбранном вами месте на устройстве. Книга не станет доступной офлайн в читалке, для этого используйте «Скачать».';

  @override
  String get ebookSaveNarratedBody =>
      'В этом EPUB встроена озвучка, поэтому файл целиком большой. «Только текст» сохраняет лишь текст и картинки книги, это намного меньше.';

  @override
  String get ebookSaveTextOnly => 'Только текст';

  @override
  String get ebookSaveWithNarration => 'С озвучкой';

  @override
  String get readerFormatUnsupported =>
      'Этот формат e-book пока нельзя открыть в читалке';

  @override
  String get readerCouldNotOpen =>
      'Не удалось открыть этот e-book. Возможно, файл повреждён.';

  @override
  String get moreActions => 'Больше';

  @override
  String get readerChapters => 'Главы';

  @override
  String get readerAudioChapters => 'Главы аудио';

  @override
  String get readerSettings => 'Настройки читалки';

  @override
  String get readerFontSize => 'Размер шрифта';

  @override
  String get readerLineSpacing => 'Межстрочный интервал';

  @override
  String get readerTextAlignment => 'Выравнивание';

  @override
  String get readerAlignJustified => 'По ширине';

  @override
  String get readerAlignLeft => 'По левому краю';

  @override
  String get readerSideMargins => 'Боковые поля';

  @override
  String get readerTopBottom => 'Сверху и снизу';

  @override
  String get readerPageLayout => 'Макет страницы';

  @override
  String get readerPinTopBar => 'Не скрывать название и полосу прогресса';

  @override
  String get readerPinTopBarHint =>
      'Закрепляет их над страницей вместо показа по нажатию. Страница становится чуть короче, чтобы не закрывать текст.';

  @override
  String get readerTopBarProgress => 'Прогресс в верхней панели';

  @override
  String get readerTopBarProgressBook => 'Книга';

  @override
  String get readerTopBarProgressChapter => 'Глава';

  @override
  String get readerTopBarProgressBoth => 'Оба';

  @override
  String get readerSectionText => 'Текст';

  @override
  String get readerSectionPage => 'Страница';

  @override
  String get readerSectionTopBar => 'Верхняя панель и экран';

  @override
  String get readerSectionControls => 'Управление';

  @override
  String get readerSectionStats => 'Статистика';

  @override
  String get readerSectionReading => 'Чтение';

  @override
  String get readerSectionScreen => 'Экран';

  @override
  String get readerParagraphSpacing => 'Интервал между абзацами';

  @override
  String get readerParagraphSpacingBook => 'Как в книге';

  @override
  String get readerTapZones => 'Зоны нажатия';

  @override
  String get readerTapZonesHint =>
      'Перетащите линии, чтобы изменить размер квадратов. Нажмите на квадрат, чтобы изменить его действие, или начните с готового макета.';

  @override
  String get readerTapZonesCardTop => 'Переместить вверх';

  @override
  String get readerTapZonesCardBottom => 'Переместить вниз';

  @override
  String get readerTapZonesCardHide => 'Свернуть карточку';

  @override
  String get readerTapZonesCardShow => 'Показать карточку';

  @override
  String get readerTapPrev => 'Предыдущая страница';

  @override
  String get readerTapNext => 'Следующая страница';

  @override
  String get readerTapMenu => 'Показать элементы управления';

  @override
  String get readerTapNothing => 'Ничего';

  @override
  String get readerTapKeepMenu =>
      'Один квадрат должен показывать элементы управления';

  @override
  String get readerHideControls => 'Скрывать элементы управления через';

  @override
  String get readerHideControlsNever => 'Никогда';

  @override
  String get readerBarNotes => 'Заметки и выделения';

  @override
  String readerHideControlsAfter(int seconds) {
    return '$seconds с';
  }

  @override
  String get playerDownloadStreamingInstead =>
      'Эту загрузку не удалось воспроизвести, поэтому играет поток с сервера. Возможно, поможет повторная загрузка.';

  @override
  String get readerPageTurn => 'Перелистывание';

  @override
  String get readerTurnInput => 'Листать';

  @override
  String get readerTurnInputBoth => 'Нажатиями и смахиванием';

  @override
  String get readerTurnInputTap => 'Нажатиями';

  @override
  String get readerTurnInputSwipe => 'Смахиванием';

  @override
  String get readerPageTurnNone => 'Нет';

  @override
  String get readerPageTurnSlide => 'Сдвиг';

  @override
  String get readerPageTurnCurl => 'Загиб';

  @override
  String get readerPageTurnRipple => 'Рябь';

  @override
  String get readerScrollMode => 'Режим прокрутки';

  @override
  String get readerSentenceMode => 'Режим предложений';

  @override
  String get readerSentenceModeHint =>
      'По одному предложению, нажмите или смахните, чтобы перейти дальше. Действует для всех книг.';

  @override
  String get readerSentencesAtATime => 'Предложений за раз';

  @override
  String get readerSentenceTransition => 'Переход';

  @override
  String get readerSentenceTransitionFade => 'Затухание';

  @override
  String get readerSentenceTransitionBurst => 'Вспышка';

  @override
  String get readerSentenceSpeed => 'Скорость';

  @override
  String get readerSentenceAutoAdvance => 'Автопереход';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '$wpm слов в минуту';
  }

  @override
  String get readerSentencePreparing => 'Подготовка предложений';

  @override
  String get readerSentenceEnd => 'Это конец книги';

  @override
  String get readerScrollModeHint =>
      'Прокручивайте книгу вниз вместо перелистывания страниц. Действует для всех книг.';

  @override
  String get readerKeepAwake => 'Не гасить экран';

  @override
  String get readerKeepAwakeHint =>
      'Экран не гаснет, пока вы читаете в своём темпе. Автопрокрутка и чтение вместе с аудио всегда держат его включённым.';

  @override
  String get readerLayoutAuto => 'Авто';

  @override
  String get readerLayoutSingle => 'Одна';

  @override
  String get readerLayoutTwoPage => 'Две';

  @override
  String get readerTheme => 'Тема';

  @override
  String get readerFont => 'Шрифт';

  @override
  String get readerVolumeNav => 'Переключение страниц кнопками громкости';

  @override
  String get readerVolumeNavOff => 'Выкл';

  @override
  String get readerVolumeNavNormal => 'Нормально';

  @override
  String get readerVolumeNavMirrored => 'Зеркально';

  @override
  String get readerAutoScroll => 'Автопрокрутка';

  @override
  String get readerAutoScrollSubtitle =>
      'Следующая страница проявляется поверх этой сверху вниз. Перетаскивайте середину экрана, чтобы менять скорость, нажмите, чтобы остановить';

  @override
  String get readerAutoScrollStarted => 'Автопрокрутка началась';

  @override
  String get readerAutoScrollLook => 'Вид автопрокрутки';

  @override
  String get readerAutoScrollLookHint =>
      '«Рулонная штора» проявляет следующую страницу поверх этой сверху вниз. «Исчезающие чернила» вписывают страницу в вашем темпе чтения и стирают её позади.';

  @override
  String get readerAutoScrollLookBlind => 'Рулонная штора';

  @override
  String get readerAutoScrollPaused =>
      'Пауза, нажмите и удерживайте, чтобы остановить';

  @override
  String get readerAutoScrollResumed => 'Автопрокрутка возобновлена';

  @override
  String get readerAutoScrollStopped => 'Автопрокрутка выкл';

  @override
  String get readerAutoScrollEndOfBook =>
      'Конец книги, автопрокрутка выключена';

  @override
  String get readerMoreControls => 'Другие элементы управления';

  @override
  String get readerTuckPlayer => 'Скрыть плеер';

  @override
  String get readerShowPlayer => 'Показать плеер';

  @override
  String get readerSwipeToSkip =>
      'Проведите по плееру вправо или влево, чтобы перемотать. Проведите вверх, чтобы увидеть остальные кнопки.';

  @override
  String get readerAutoScrollSleep => 'Таймер сна автопрокрутки';

  @override
  String get readerAutoScrollSleepHint =>
      'Через некоторое время останавливает прокрутку и позволяет экрану погаснуть.';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return '$minutes мин осталось';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return 'Автопрокрутка остановится через $minutes мин';
  }

  @override
  String get readerAutoScrollSleepOff => 'Таймер сна автопрокрутки выключен';

  @override
  String get readerAutoScrollSleepEnded =>
      'Таймер сна, автопрокрутка выключена';

  @override
  String get readerDownloadStarted => 'Скачивание началось';

  @override
  String get detailChaptersJumpTitle => 'Перейти к этой главе?';

  @override
  String detailChaptersJumpContent(String title) {
    return 'Воспроизведение перейдёт к «$title».';
  }

  @override
  String get detailChaptersJump => 'Перейти';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count главы прослушаны',
      many: '$count глав прослушанные',
      few: '$count главы прослушанные',
      one: '$count глава прослушана',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count другого слушателя',
      many: '$count других слушателей',
      few: '$count других слушателя',
      one: '$count другой слушатель',
      zero: 'Других слушателей нет',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => 'Следующая';

  @override
  String get seriesJumpToUpNext => 'Перейти к следующей';

  @override
  String get seriesStatsFinished => 'Прослушано';

  @override
  String get seriesStatsListened => 'Прослушано';

  @override
  String get seriesStatsLeft => 'Осталось';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done из $total';
  }

  @override
  String get detailSessionsNone => 'Сессий прослушивания пока нет';

  @override
  String detailSessionsAll(int count) {
    return 'Все сессии: $count';
  }

  @override
  String get readerVolumeNavWhilePlaying => 'Даже во время воспроизведения';

  @override
  String get readerTranslateWith => 'Переводить через';

  @override
  String get readerTranslateApp => 'Приложение на этом устройстве';

  @override
  String get readerTranslateApple => 'Встроено в iOS';

  @override
  String get readerTranslateWeb => 'Открывается в браузере';

  @override
  String get readerTranslateHint =>
      'Выделенный текст отправляется выбранному переводчику.';

  @override
  String get readerMoreFonts => 'Скачать больше шрифтов';

  @override
  String get readerFontRemove => 'Удалить загрузку';

  @override
  String get readerServerFonts => 'С вашего сервера';

  @override
  String readerFontNewerVersion(String name) {
    return 'A newer version is out: $name';
  }

  @override
  String get readerFontGetNewer => 'Get the newer version';

  @override
  String get readerFontTooLarge => 'Слишком большой для читалки';

  @override
  String readerFontDownloadFailed(String font) {
    return 'Не удалось скачать $font';
  }

  @override
  String get readerAnnotations => 'Аннотации';

  @override
  String readerHighlights(int count) {
    return 'Выделения ($count)';
  }

  @override
  String readerBookmarks(int count) {
    return 'Закладки ($count)';
  }

  @override
  String get readerNoHighlights => 'Выделений пока нет';

  @override
  String readerWords(int count) {
    return 'Слова ($count)';
  }

  @override
  String get readerHistory => 'История';

  @override
  String get sessionReading => 'Чтение';

  @override
  String get readerHistoryEmpty =>
      'Страницы, которые вы покидаете, перечислены здесь, чтобы к ним всегда можно было вернуться.';

  @override
  String get readerHistoryClosed => 'Книга закрыта';

  @override
  String get readerHistoryBeforeJump => 'Перед переходом';

  @override
  String get readerHistoryBeforeSync => 'Перед сопоставлением с аудио';

  @override
  String get readerLogReading => 'Учитывать время чтения в статистике';

  @override
  String get readerLogReadingHint =>
      'Записывает ваше время в читалке как сессию, чтобы оно отображалось в статистике. В Audiobookshelf оно считается временем прослушивания.';

  @override
  String get readerNoBookmarks => 'Закладок пока нет';

  @override
  String get readerBookmarkDefault => 'Закладка';

  @override
  String get readerNoteTitle => 'Заметка';

  @override
  String get readerNoteHint => 'Добавить заметку...';

  @override
  String get backupAndSync => 'Резервное копирование и синхронизация';

  @override
  String get backupAndSyncSubtitle =>
      'Сохраните файл резервной копии или синхронизируйте настройки между устройствами';

  @override
  String get syncSettingsNeedServer => 'Нужен сервер?';

  @override
  String get syncSettingsNeedServerSub =>
      'Подойдёт любой сервер WebDAV. Nextcloud - бесплатный вариант для самостоятельного размещения.';

  @override
  String get syncSettingsConnection => 'Подключение';

  @override
  String get syncSettingsConnectionNotSet => 'Ещё не настроено';

  @override
  String get syncSettingsBackupFile => 'Файл резервной копии';

  @override
  String get syncSettingsBackupFilePlain =>
      'Сохраните всё в файл, который останется у вас.';

  @override
  String get syncSettingsBackupFileWithSync =>
      'Сохраните всё в файл, который останется у вас. Если включить данные для входа, при восстановлении на другом телефоне синхронизация там тоже включится.';

  @override
  String get syncSettingsStatusOff => 'Не синхронизируется';

  @override
  String get syncSettingsStatusProblem =>
      'Не удалось подключиться к вашему серверу';

  @override
  String get syncSettings => 'Синхронизация настроек между устройствами';

  @override
  String get syncSettingsExtras => 'Также синхронизировать';

  @override
  String get syncSettingsIncludeLook => 'Тема и вид';

  @override
  String get syncSettingsIncludeLookSub =>
      'Выключите, чтобы оставить на этом устройстве свою тему, цвета и фон карточек';

  @override
  String get syncSettingsIncludeRmab => 'Настройки ReadMeABook';

  @override
  String get syncSettingsIncludeRmabSub =>
      'Добавляет токен API ReadMeABook в синхронизируемый файл';

  @override
  String get syncSettingsSubtitle =>
      'Синхронизируйте настройки через ваш собственный сервер WebDAV';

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
  String get syncSettingsEnable => 'Синхронизировать настройки';

  @override
  String get syncSettingsServerUrl => 'URL папки WebDAV';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => 'Логин';

  @override
  String get syncSettingsPassword => 'Пароль';

  @override
  String get syncSettingsHeaders => 'Свои заголовки (необязательно)';

  @override
  String get syncSettingsHeadersHint =>
      'По одному на строку, например CF-Access-Client-Id: abc123';

  @override
  String get syncSettingsTest => 'Проверить подключение';

  @override
  String get syncSettingsHoldToUpload => 'Удерживайте, чтобы загрузить сейчас';

  @override
  String get syncSettingsUploadNow => 'Загрузить сейчас';

  @override
  String get syncSettingsDownloadNow => 'Скачать сейчас';

  @override
  String get syncSettingsOk => 'Подключено';

  @override
  String get syncSettingsNoRemote =>
      'Подключено - пока ничего не синхронизировано';

  @override
  String get syncSettingsAuthFailed => 'Неверный логин или пароль';

  @override
  String get syncSettingsNetworkError => 'Не удалось достичь этого адреса';

  @override
  String get syncSettingsNotConfigured =>
      'Сначала заполните адрес, имя пользователя и пароль';

  @override
  String get syncSettingsTooLarge =>
      'Ваши настройки слишком велики для синхронизации';

  @override
  String get syncSettingsUploaded => 'Настройки загружены';

  @override
  String get syncSettingsApplied => 'Настройки обновлены с другого устройства';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Обновлено $count настройки с другого устройства',
      many: 'Обновлено $count настроек с другого устройства',
      few: 'Обновлено $count настройки с другого устройства',
      one: 'Обновлена $count настройка с другого устройства',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => 'Уже актуально';

  @override
  String syncSettingsLastSynced(String when) {
    return 'Последняя синхронизация: $when';
  }

  @override
  String get syncSettingsNever => 'Ещё не синхронизировано';

  @override
  String navHoldPickTitle(String tab) {
    return 'Удержание «$tab» будет...';
  }

  @override
  String get navHoldPickBody =>
      'Выберите, что делает долгое нажатие на эту вкладку. Позже это можно изменить в настройках.';

  @override
  String get navHoldSettingTitle => 'Быстрые действия вкладок';

  @override
  String get navHoldSettingSubtitle => 'Что делает удержание каждой вкладки';

  @override
  String get navHoldAskNextTime => 'Спросить в следующий раз';

  @override
  String get navHoldNothing => 'Ничего';

  @override
  String get navHoldPlayPause => 'Воспроизведение / пауза';

  @override
  String get navHoldOfflineMode => 'Оафлайн режим';

  @override
  String get navHoldOfflineOn => 'Автономный режим вкл';

  @override
  String get navHoldOfflineOff => 'Оффлайн режим выкл';

  @override
  String get navHoldMenu => 'Всегда показывать меню';

  @override
  String get navHoldStop => 'Остановить воспроизведение';

  @override
  String get navHoldRmabSearch => 'Поиск ReadMeABook';

  @override
  String get navHoldRmabRequests => 'Мои запросы книг';

  @override
  String get navHoldRmabWeb => 'Сайт ReadMeABook';

  @override
  String get navHoldAdd => 'Добавить';

  @override
  String get navHoldMoveLeft => 'Сдвинуть влево';

  @override
  String get navHoldMoveRight => 'Сдвинуть вправо';

  @override
  String get navHoldRemoveFromMenu => 'Удалить из меню';

  @override
  String get navHoldEditHint =>
      'Удерживайте элемент для перемещения или удаления';

  @override
  String get navHoldResetMenu => 'Сбросить пункты меню удержания';

  @override
  String get navHoldMenuReset => 'Пункты меню сброшены';

  @override
  String get bookStatsAction => 'Статистика прослушивания';

  @override
  String get bookStatsYou => 'Ты';

  @override
  String get bookStatsEveryone => 'Все';

  @override
  String get bookStatsListened => 'Время прослушано';

  @override
  String get bookStatsSessions => 'Сеансы';

  @override
  String get bookStatsFirst => 'Первое прослушивание';

  @override
  String get bookStatsLast => 'Последнее прослушивание';

  @override
  String get bookStatsListeners => 'Начали слушать';

  @override
  String get bookStatsFinishedCount => 'Дослушали до конца';

  @override
  String get bookStatsTotalTime => 'Общее время прослушивания';

  @override
  String get bookStatsNobody => 'Эту книгу пока никто не начинал';

  @override
  String get bookStatsScanning =>
      'Просмотр сессий, это может занять некоторое время...';

  @override
  String bookStatsScanningCount(int done, int total) {
    return 'Просмотр сессий, $done из $total человек...';
  }

  @override
  String bookStatsLastChecked(String when) {
    return 'Проверено $when';
  }

  @override
  String get activityYourReading => 'Ваше чтение';

  @override
  String get activityYourListening => 'Ваше прослушивание';

  @override
  String activityLastRead(String when) {
    return 'Последнее чтение: $when';
  }

  @override
  String activityLastListened(String when) {
    return 'Последнее прослушивание: $when';
  }

  @override
  String get activityNotStarted => 'Не начато';

  @override
  String get activityNoReading => 'Сессий чтения пока нет';

  @override
  String get activityTime => 'Время';

  @override
  String get activityAverage => 'Сред.';

  @override
  String get activityProgress => 'Прогресс';

  @override
  String activityReached(String percent) {
    return 'Достигнуто: $percent';
  }

  @override
  String get readingLogTitle => 'Журнал чтения';

  @override
  String get readingLogTotalTime => 'Общее время';

  @override
  String get readingLogAverageSession => 'Средняя сессия';

  @override
  String get readingLogActiveDays => 'Активных дней';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active из $total';
  }

  @override
  String get readingLogPace => 'Темп';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent%/ч';
  }

  @override
  String get readingLogLastRead => 'Последнее чтение';

  @override
  String get readingLogStarted => 'Начато';

  @override
  String get readingLogFinished => 'Завершено';

  @override
  String get readingLogNotSet => 'Не задано';

  @override
  String readingLogLeftMinutes(int m) {
    return 'До конца примерно $m мин';
  }

  @override
  String readingLogLeftHours(int h) {
    return 'До конца примерно $h ч';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return 'До конца примерно $h ч $m мин';
  }

  @override
  String get readingLogLeftMax => 'До конца более 99 ч';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return 'На $percent% больше, чем неделей раньше';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return 'На $percent% меньше, чем неделей раньше';
  }

  @override
  String get readingLogNewThisWeek => 'Новое на этой неделе';

  @override
  String get readingLogSameAsLastWeek => 'Как и неделей раньше';

  @override
  String get readingLogQuietTwoWeeks => 'За последние две недели ничего нет';

  @override
  String get readingLogWhereYouRead => 'Где вы это читали';

  @override
  String get readingLogSourceIos => 'Приложение iOS';

  @override
  String get readingLogSourceAndroid => 'Приложение Android';

  @override
  String get readingLogChartTitle => 'Прогресс по времени';

  @override
  String get readingLogChartPosition => 'Достигнутая позиция';

  @override
  String get readingLogChartMinutes => 'Минуты';

  @override
  String get readingLogRecords => 'Рекорды';

  @override
  String get readingLogLongestSession => 'Самая длинная сессия';

  @override
  String get readingLogBestDay => 'Лучший день';

  @override
  String get readingLogLongestStreak => 'Самая длинная серия дней';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => 'Возвраты назад';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count раза',
      many: '$count раз',
      few: '$count раза',
      one: '$count раз',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => 'Впервые открыто';

  @override
  String get readingLogAttempts => 'Попытки';

  @override
  String readingLogAttempt(int index) {
    return 'Попытка $index';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return 'Начало попытки $index';
  }

  @override
  String get readingLogOutcomeCompleted => 'Завершено';

  @override
  String get readingLogOutcomeSkimmed => 'Пролистано';

  @override
  String get readingLogOutcomeAbandoned => 'Брошено';

  @override
  String get readingLogOutcomeInProgress => 'В процессе';

  @override
  String readingLogSpanRange(String from, String to) {
    return '$from - $to';
  }

  @override
  String readingLogSpanSince(String from) {
    return 'С $from';
  }

  @override
  String readingLogSpanEnded(String to) {
    return 'Закончено $to';
  }

  @override
  String get readingLogSpanUnknown => 'Даты не записаны';

  @override
  String readingLogSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count сессии',
      many: '$count сессий',
      few: '$count сессии',
      one: '$count сессия',
    );
    return '$_temp0';
  }

  @override
  String readingLogShowing(int shown, int total) {
    return '$shown из $total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня без чтения',
      many: '$count дней без чтения',
      few: '$count дня без чтения',
      one: '$count день без чтения',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => 'Сессий пока не записано';

  @override
  String get readingLogEmptyHint =>
      'Сессии появляются здесь, когда вы читаете или слушаете, из любого приложения или устройства, синхронизирующихся с BookOrbit.';

  @override
  String get readingLogNoMatches => 'В этом промежутке сессий нет';

  @override
  String get readingLogAllTime => 'Всё время';

  @override
  String get readingLogLast30 => 'Последние 30 дней';

  @override
  String get readingLogLast90 => 'Последние 90 дней';

  @override
  String get readingLogThisYear => 'Этот год';

  @override
  String get readingLogAllFormats => 'Все форматы';

  @override
  String get readingLogSortBy => 'Сортировка';

  @override
  String get readingLogSortDay => 'День';

  @override
  String get readingLogSortLength => 'Длительность';

  @override
  String get readingLogSortChange => 'Изменение';

  @override
  String get readingLogSortReached => 'Достигнуто';

  @override
  String get readingLogNewestFirst => 'Сначала новые';

  @override
  String get readingLogOldestFirst => 'Сначала старые';

  @override
  String get readingLogMostFirst => 'Сначала больше';

  @override
  String get readingLogLeastFirst => 'Сначала меньше';

  @override
  String get readingLogDeleteTitle => 'Удалить эту сессию?';

  @override
  String get readingLogDeleteBody =>
      'Она будет убрана из журнала чтения книги и из вашей статистики в BookOrbit.';

  @override
  String get readingLogDeleteFailed => 'Не удалось удалить сессию';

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
  String get readingLogLoadFailed => 'Не удалось загрузить журнал чтения';

  @override
  String get navHoldServerScan => 'Сканирование сервера';

  @override
  String get navHoldScanAll => 'Сканировать все библиотеки';

  @override
  String navHoldScanLibrary(String name) {
    return 'Сканировать $name';
  }

  @override
  String get navHoldScanStarted => 'Сканирование запущено';

  @override
  String get navHoldScanFailed => 'Не удалось запустить сканирование';

  @override
  String get navHoldAdminLogs => 'Журналы сервера';

  @override
  String navHoldAdminPage(String page) {
    return 'Админ: $page';
  }

  @override
  String get navHoldNothingPlaying => 'Пока нечего воспроизводить';

  @override
  String get navHoldReadBook => 'Читать текущую книгу';

  @override
  String get navHoldBookDetails => 'Сведения о текущей книге';

  @override
  String get syncSourceTitle => 'Какую копию оставить при синхронизации?';

  @override
  String get syncSourceBody =>
      'Эта резервная копия включила синхронизацию настроек. Использовать последнюю синхронизацию с сервера или сделать источником эту копию? Если выбрать копию, она заменит версию на сервере для всех ваших синхронизируемых устройств.';

  @override
  String get syncSourceUseServer => 'Последняя синхронизация с сервера';

  @override
  String get syncSourceUseBackup => 'Эта копия';

  @override
  String get syncSettingsWhatTravels =>
      'Синхронизируются ваши предпочтения, скорости для каждой книги, макет главной, порядок «Поглощения», заметки и выделения e-book. Данные для входа, папки загрузок, переключатели автозагрузки, внешний вид читалки и всё, что ещё не отправлено на сервер, остаются на этом устройстве.';

  @override
  String get syncSettingsDownloadWarnTitle =>
      'Заменить настройки этого устройства?';

  @override
  String get syncSettingsDownloadWarnBody =>
      'Синхронизированная копия перезапишет настройки на этом устройстве.';

  @override
  String get syncSettingsDownloadWarnConfirm => 'Заменить';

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
  String get readerCopied => 'Скопировано в буфер обмена';

  @override
  String get dictionaryNotFound => 'Для этого слова определение не найдено.';

  @override
  String get dictionaryError =>
      'Не удалось связаться со словарём. Проверьте подключение.';

  @override
  String get dictionaryRetry => 'Повторить';

  @override
  String get dictionarySearchWeb => 'Искать в интернете';

  @override
  String get readerTooltipCopy => 'Копировать';

  @override
  String get readerTooltipSearch => 'Искать';

  @override
  String get readerTooltipDefine => 'Определение';

  @override
  String get readerTooltipTranslate => 'Перевести';

  @override
  String get readerSearchHint => 'Поиск по книге…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count совпадения для «$query»',
      many: '$count совпадений для «$query»',
      few: '$count совпадения для «$query»',
      one: '$count совпадение для «$query»',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty => 'Введите слово или фразу и нажмите «Поиск».';

  @override
  String readerSearchNoResults(String query) {
    return 'Совпадений для «$query» нет.';
  }

  @override
  String get transcriptionTitle => 'Транскрипция';

  @override
  String get transcriptionAdvancedSubtitle =>
      'Для расшифровки закладок и поиска вашего места между аудиокнигой и e-book';

  @override
  String get transcriptionEnable => 'Включить транскрипцию';

  @override
  String get transcriptionEnableSubtitle =>
      'Добавляет «Расшифровать» к закладкам, «Найти в e-book» в плеер и «Найти в аудиокниге» в читалку';

  @override
  String get transcriptionDisclaimer =>
      'Работает полностью на вашем устройстве, ничего никуда не отправляется. Во время работы расходует больше заряда и ресурсов, а расшифровывать можно только скачанные книги.';

  @override
  String get transcriptionNeedModelHint =>
      'Скачайте модель ниже, чтобы начать расшифровку.';

  @override
  String get transcriptionModelSection => 'Модели';

  @override
  String get transcriptionModelTiny => 'Крошечная';

  @override
  String get transcriptionModelTinyDesc =>
      'Самая быстрая, менее точная. Около 31 МБ.';

  @override
  String get transcriptionModelBase => 'Базовая';

  @override
  String get transcriptionModelBaseDesc => 'Хороший компромисс. Около 57 МБ.';

  @override
  String get transcriptionModelSmall => 'Малая';

  @override
  String get transcriptionModelSmallDesc =>
      'Медленнее, но самая точная, лучше всего на мощном телефоне. Около 182 МБ.';

  @override
  String get transcriptionAutoHint =>
      'Если скачано несколько моделей, для каждой задачи выбирается одна из них. Для книг с e-book берётся самая быстрая, ведь точные слова всё равно берутся из e-book. Для книг без него берётся самая точная, кроме чтения вместе с аудио: там модель остаётся меньше «Малой», чтобы успевать за озвучкой.';

  @override
  String get transcriptionDownload => 'Скачать';

  @override
  String get transcriptionDownloadFailed =>
      'Не удалось скачать. Проверьте подключение и попробуйте ещё раз.';

  @override
  String get transcribe => 'Расшифровать';

  @override
  String get transcribing => 'Расшифровка...';

  @override
  String get transcriptionResultTitle => 'Расшифровка';

  @override
  String get transcriptionSaveToNote => 'Сохранить в заметку';

  @override
  String get transcriptionSavedToNote => 'Сохранено в заметку закладки';

  @override
  String get transcriptionDisabledHint =>
      'Включите расшифровку закладок в настройках, в разделе «Расширенные».';

  @override
  String get transcriptionNoModelDownloaded =>
      'Сначала скачайте модель транскрипции в настройках.';

  @override
  String get transcriptionNotDownloadedBook =>
      'Скачайте эту книгу или подключитесь к серверу, чтобы расшифровать её.';

  @override
  String get transcriptionNoMetadataMsg =>
      'Не удаётся найти это место в загруженном файле. Попробуйте скачать книгу заново.';

  @override
  String get transcriptionBusyMsg =>
      'Уже идёт другая расшифровка. Подождите немного.';

  @override
  String get transcriptionEmptyMsg => 'В этом месте речь не найдена.';

  @override
  String get transcriptionFailedMsg =>
      'Не удалось расшифровать это место. Попробуйте ещё раз.';

  @override
  String get transcriptionPlaySnippet => 'Слушать';

  @override
  String get transcriptionPauseSnippet => 'Пауза';

  @override
  String get transcriptionIntroBody =>
      'Выбранный объём звука, начиная чуть раньше закладки, прослушивается и превращается в текст на вашем устройстве. Чем длиннее фрагмент, тем дольше это занимает, а расшифровка не бывает точной на 100%. По завершении текст сохраняется в заметку закладки, и его можно поправить или отправить.';

  @override
  String get transcriptionUseEbookText =>
      'Использовать точный текст e-book, если удаётся найти соответствие';

  @override
  String get lyricsMode => 'Живая расшифровка';

  @override
  String get lyricsListeningAhead => 'Прослушивание наперёд...';

  @override
  String get lyricsFindingWords => 'Открытие книги...';

  @override
  String get lyricsAudioUnreadable =>
      'Живая расшифровка остановлена. Не удалось загрузить аудио этой книги.';

  @override
  String get lyricsNoWords => 'Не удалось загрузить текст этой книги';

  @override
  String get cardShowCover => 'Обложка';

  @override
  String get lyricsDisplaySection => 'Живая расшифровка';

  @override
  String get lyricsFontSize => 'Размер строк';

  @override
  String get readAlongSettingsSubtitle =>
      'Что для этого нужно и как выглядит текст';

  @override
  String get readAlongNeedsOne =>
      'Для чтения вместе с аудио нужно одно из этого';

  @override
  String get readAlongNeedsThis => 'Для чтения вместе с аудио нужно это';

  @override
  String get readAlongNeedsEpub => 'EPUB с озвучкой';

  @override
  String get readAlongNeedsEpubHint =>
      'Озвучка и её тайминги уже есть в книге, так что настраивать ничего не нужно.';

  @override
  String get readAlongNeedsWhisper => 'Транскрипция';

  @override
  String get readAlongNeedsWhisperHint =>
      'Для других аудиокниг Whisper слушает вместе с вами и записывает текст на этом устройстве.';

  @override
  String get readAlongWhisperReady => 'Готово';

  @override
  String get readAlongWhisperSetUp => 'Настроить';

  @override
  String get readAlongOpens => 'Где открывать чтение вместе с аудио';

  @override
  String get readAlongOpensHint =>
      'Карточка показывает текст вместо обложки, пока вы слушаете. Читалка открывает весь e-book.';

  @override
  String get readAlongOpensCard => 'На карточке';

  @override
  String get readAlongOpensReader => 'В читалке';

  @override
  String get lyricsBatteryInfo =>
      'Живая расшифровка и чтение вместе с аудио расходуют больше заряда и ресурсов, пока работают. На телефонах с медленными процессорами строки могут появляться дольше.';

  @override
  String get lyricsClearCache => 'Очистить кэш расшифровки';

  @override
  String lyricsClearCacheHint(String size) {
    return 'Сохранённых строк расшифровки: $size. Очищенные книги и выпуски расшифровываются заново, пока вы слушаете.';
  }

  @override
  String get lyricsClearCacheConfirm =>
      'Удалить сохранённые расшифровки всех книг и выпусков? Они восстановятся автоматически, пока вы слушаете.';

  @override
  String get lyricsCacheCleared => 'Кэш расшифровки очищен';

  @override
  String get lyricsIntroBody =>
      'Приложение слушает чуть впереди озвучки и показывает каждую строку по мере произнесения, расшифровывая на вашем телефоне, и ничего не покидает устройство. После включения подождите несколько секунд, чтобы приложение успело уйти вперёд, и только потом нажимайте воспроизведение. Расшифровка появляется, когда запас готов, а запуск на паузе даёт самую плавную работу. Во время работы расходуется больше заряда и ресурсов.';

  @override
  String lyricsBuildingLead(String percent) {
    return 'Опережение озвучки... $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return 'Не удаётся расшифровывать так же быстро, как вы слушаете на $speed';
  }

  @override
  String get lyricsTurnOn => 'Включить';

  @override
  String get readAlong => 'Чтение вместе с аудио';

  @override
  String get readAlongNeedsPlaying => 'Сначала запустите аудиокнигу этой книги';

  @override
  String get narrationListen => 'Слушать';

  @override
  String get narrationPlayFromHere => 'Воспроизвести отсюда';

  @override
  String get narrationPreparing => 'Подготовка озвучки';

  @override
  String get narrationNone => 'В этом e-book нет озвучки для воспроизведения';

  @override
  String get narrationDownloadTitle => 'Скачайте, чтобы слушать';

  @override
  String get narrationDownloadBody =>
      'Эта книга - EPUB3, который читает себя вслух. Audiobookshelf не может передавать её озвучку потоком, поэтому звук нужно скачать, прежде чем он заиграет.';

  @override
  String get narrationDownloadStarted =>
      'Озвучка скачивается. Когда закончится, нажмите «Поглощение».';

  @override
  String get narrationTextBody =>
      'В EPUB этой книги есть собственные слова для каждого момента звука, поэтому текст копируется прямо из книги. Выберите, сколько добавить в заметку закладки.';

  @override
  String get narrationTextLoading => 'Получение слов из книги';

  @override
  String get downloadToAbsorb => 'Скачать в Absorb';

  @override
  String get narrationUpNextTitle => 'Скачайте то, что идёт следующим';

  @override
  String narrationUpNextBody(String title) {
    return 'Следующим в вашей очереди идёт $title. Это EPUB3, который читает себя вслух, поэтому его нужно скачать, прежде чем он заиграет.';
  }

  @override
  String narrationQueueStopped(String title) {
    return 'Остановлено перед $title. Скачайте, чтобы продолжить.';
  }

  @override
  String get transcriptionNeedsDownload =>
      'Для этого нужен звук на вашем телефоне. Скачать сейчас?';

  @override
  String get transcriptionDownloadStarted =>
      'Скачивание. Когда закончится, включите это снова';

  @override
  String get readAlongFollow => 'Чтение вместе с аудио выделяет';

  @override
  String get syncReadingListening => 'Синхронизировать чтение и прослушивание';

  @override
  String get syncReadingListeningHint =>
      'Для книг с аудиокнигой и e-book. Когда вы прекращаете слушать, e-book переходит туда, где вы остановились. Когда вы выходите из читалки, аудиокнига переходит на вашу страницу. Только вперёд.';

  @override
  String get syncEbookMoved => 'E-book перешёл туда, где вы прекратили слушать';

  @override
  String get syncAudioMoved =>
      'Аудиокнига перешла туда, где вы прекратили читать';

  @override
  String get syncAudioOffer =>
      'Нажмите, чтобы перейти туда, где вы прекратили читать';

  @override
  String get syncFindingAudio => 'Поиск вашей страницы в аудиокниге';

  @override
  String get syncFindingEbook => 'Поиск вашего места в e-book';

  @override
  String get syncFailed => 'Не удалось синхронизировать ваше место';

  @override
  String get syncAlreadyTogether => 'Уже синхронизировано';

  @override
  String get syncPosition => 'Синхронизировать позицию';

  @override
  String get readAlongFollowHint =>
      'Время слов вычисляется между временными метками расшифровки, поэтому внутри предложения возможен небольшой сдвиг.';

  @override
  String get readAlongFollowWord => 'Слово';

  @override
  String get readAlongFollowSentence => 'Предложение';

  @override
  String get readAlongStyle => 'Стиль выделения';

  @override
  String get readAlongStyleHint =>
      '«Классический» окрашивает слова по мере чтения. «Исчезающие чернила» вписывают их на страницу по мере чтения и стирают позади';

  @override
  String get readAlongStyleClassic => 'Классический';

  @override
  String get readAlongStyleInk => 'Исчезающие чернила';

  @override
  String get readAlongAsReading =>
      'Считать чтение вместе с аудио временем чтения';

  @override
  String get readAlongAsReadingHint =>
      'Когда выключено, в статистике это считается временем прослушивания.';

  @override
  String get readAlongColor => 'Цвет чтения вместе с аудио';

  @override
  String get readAlongLost => 'Озвучка на странице не найдена';

  @override
  String get readAlongBackToNarration => 'Вернуться к озвучке';

  @override
  String get findInEbook => 'Найти в e-book';

  @override
  String get findInEbookSearching => 'Поиск этого места в e-book...';

  @override
  String get findInEbookNotFound => 'Не удалось найти это место в e-book.';

  @override
  String get findInEbookNeedsEpub =>
      'Для поиска в e-book нужен e-book в формате EPUB.';

  @override
  String get findInEbookNoEbook => 'У этой книги нет e-book.';

  @override
  String get findInAudiobook => 'Найти в аудиокниге';

  @override
  String get findInAudiobookSearching => 'Поиск этого места в аудиокниге...';

  @override
  String get findInAudiobookStillSearching =>
      'Поиск этого места в звуке продолжается...';

  @override
  String get findInAudiobookSearchingLong =>
      'Длинная глава, поиск продолжается. Это может занять минуту-две...';

  @override
  String get findInAudiobookNotFound =>
      'Не удалось найти это место в аудиокниге.';

  @override
  String get transcriptionWhisperInfo =>
      'Транскрипция работает на Whisper, открытой модели распознавания речи, которая слушает озвучку и записывает слова, и всё это на этом устройстве.';

  @override
  String get transcriptionWhisperLearnMore => 'Подробнее о Whisper';

  @override
  String get findInAudiobookIntroBody =>
      'Приложение слушает аудиокнигу рядом с местом, где вы читаете, и сопоставляет её с этим отрывком, всё на вашем устройстве. Это может занять до минуты. Если место не удаётся сопоставить уверенно, ничего не сдвинется.';

  @override
  String get findInAudiobookAfterLabel => 'Когда место найдено';

  @override
  String get findInAudiobookStay => 'Продолжить чтение';

  @override
  String get findInAudiobookGoPlayer => 'Открыть плеер';

  @override
  String get findInAudiobookPlaying =>
      'Этот отрывок воспроизводится в аудиокниге';

  @override
  String get catchUpAudioAhead =>
      'Аудиокнига ушла дальше. Нажмите, чтобы перейти туда.';

  @override
  String get catchUpPageAhead =>
      'Эта страница опережает аудиокнигу. Нажмите, чтобы перенести аудиокнигу сюда.';

  @override
  String get readerShortcutButton => 'Кнопка быстрого доступа';

  @override
  String get keepScreenOn => 'Не гасить экран';

  @override
  String get keepScreenOnActive => 'Экран не гаснет';

  @override
  String get keepScreenOnUntilClosed =>
      'Экран не гаснет, пока вы не закроете приложение';

  @override
  String get keepScreenOnOff => 'Экран снова может гаснуть';

  @override
  String get keepScreenOnOffUntilRestart =>
      'Выключено до перезапуска приложения. Переключатель в настройках остаётся включённым';

  @override
  String get keepScreenOnPlayer => 'Не гасить экран в плеере';

  @override
  String get keepScreenOnPlayerSubtitle => 'Экран не гаснет, пока открыт плеер';

  @override
  String get keepScreenOnCarMode => 'Не гасить экран в режиме машины';

  @override
  String get keepScreenOnCarModeSubtitle =>
      'Экран не гаснет, пока открыт режим машины';

  @override
  String get loginServerType => 'Тип сервера';

  @override
  String get authBookOrbitDefaultPassword =>
      'У этого аккаунта всё ещё пароль по умолчанию. Смените его в BookOrbit и войдите снова.';

  @override
  String get authBookOrbitPasswordOff =>
      'Вход по паролю на этом сервере отключён. Войдите по волшебной ссылке или через единый вход.';

  @override
  String get authBookOrbitMagicLinkBrowserOnly =>
      'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';

  @override
  String get authServerIsBookOrbit =>
      'Это сервер BookOrbit. Выберите BookOrbit над адресом сервера.';

  @override
  String get authServerIsAudiobookshelf =>
      'Это сервер Audiobookshelf. Выберите Audiobookshelf над адресом сервера.';

  @override
  String get castNotAvailableBookOrbit =>
      'Трансляция недоступна на серверах BookOrbit';

  @override
  String get loginMagicLink => 'Волшебная ссылка';

  @override
  String get loginMagicLinkDescription =>
      'Войдите по волшебной ссылке BookOrbit или вставьте ссылку для пароля, чтобы задать пароль.';

  @override
  String get collectionPublicTitle => 'Публичная';

  @override
  String get collectionPublicSubtitle =>
      'Эту коллекцию видят все на этом сервере';

  @override
  String loginSignInWithProvider(String provider) {
    return 'Войти через $provider';
  }

  @override
  String get loginSignInWithSso => 'Войти через SSO';

  @override
  String get loginChooseSsoProvider => 'Выберите способ входа';

  @override
  String get loginRedirectUriBookOrbit =>
      'URI перенаправления: bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => 'Статус чтения';

  @override
  String get readStatusHint =>
      'Прослушивание или чтение книги может снова изменить его.';

  @override
  String get readStatusUnread => 'Не прочитано';

  @override
  String get readStatusWantToRead => 'Хочу прочитать';

  @override
  String get readStatusReading => 'Читается';

  @override
  String get readStatusOnHold => 'Отложено';

  @override
  String get readStatusRereading => 'Перечитывается';

  @override
  String get readStatusRead => 'Прочитано';

  @override
  String get readStatusSkimmed => 'Пролистано';

  @override
  String get readStatusAbandoned => 'Брошено';

  @override
  String get personalNoteTitle => 'Ваша заметка';

  @override
  String get personalNoteAdd => 'Добавить личную заметку';

  @override
  String get personalNoteHint => 'Эту заметку видите только вы.';

  @override
  String get moreLikeThis => 'Похожее';

  @override
  String get coverSlotAudiobook => 'Обложка аудиокниги';

  @override
  String get coverSlotBook => 'Обложка книги';

  @override
  String get cardButtonShape => 'Форма кнопок';

  @override
  String get cardButtonShapeSubtitle =>
      'Широкие плашки в сетке или круглые кнопки с названиями под ними';

  @override
  String get cardButtonShapePills => 'Плашки';

  @override
  String get cardButtonShapeRound => 'Круглые';

  @override
  String get cardButtonShapeBar => 'Полоса';

  @override
  String get cardButtonFill => 'Фон кнопок';

  @override
  String get cardButtonFillSubtitle =>
      'Как заливаются кнопки на карточке плеера';

  @override
  String get cardButtonFillClear => 'Прозрачный';

  @override
  String get cardButtonFillSubtle => 'Лёгкий';

  @override
  String get cardButtonFillSolid => 'Сплошной';

  @override
  String get signedOutTapToSignIn => 'Вы вышли. Нажмите, чтобы войти снова.';

  @override
  String get authSignedOutKeepListening =>
      'Вы вышли из аккаунта. Загрузки по-прежнему воспроизводятся. Нажмите на красное облако, чтобы войти снова.';

  @override
  String signedOutSyncNote(String username, String server) {
    return 'То, что вы слушаете без входа, хранится на этом телефоне и синхронизируется, когда вы снова войдёте как $username на $server. Подойдёт любой способ входа в этот аккаунт.';
  }

  @override
  String get comicReadingDirection => 'Направление чтения';

  @override
  String comicPageNumber(int page) {
    return 'Страница $page';
  }

  @override
  String get comicBookmarkRemoveFailed =>
      'Не удалось удалить закладку на сервере. Попробуйте, когда будете в сети.';

  @override
  String get comicLeftToRight => 'Слева направо';

  @override
  String get comicRightToLeft => 'Справа налево (манга)';

  @override
  String get readerDirection => 'Направление';

  @override
  String get comicNeedsConnection =>
      'Этот комикс открывается постранично с вашего сервера, поэтому нужно подключение.';

  @override
  String get comicNoPages => 'В этом комиксе страницы не найдены.';

  @override
  String get boAdminTitle => 'Админ сервера';

  @override
  String get boAdminSubtitle =>
      'Пользователи и библиотеки на этом сервере BookOrbit';

  @override
  String get boAdminUsers => 'Пользователи';

  @override
  String get boAdminLibraries => 'Библиотеки';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count человека',
      many: '$count человек',
      few: '$count человека',
      one: '$count человек',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count библиотеки',
      many: '$count библиотек',
      few: '$count библиотеки',
      one: '$count библиотека',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => 'Сохранено';

  @override
  String get boAdminFailed => 'Не получилось. Попробуйте ещё раз.';

  @override
  String get boAdminOffline => 'Не удалось подключиться к серверу.';

  @override
  String get boUsersSearch => 'Поиск пользователей';

  @override
  String get boUsersNone => 'Пользователей нет';

  @override
  String get boUsersFilterAll => 'Все';

  @override
  String get boUsersFilterAdmins => 'Админы';

  @override
  String get boUsersFilterActive => 'Активные';

  @override
  String get boUsersFilterInactive => 'Неактивные';

  @override
  String get boUsersFilterAttention => 'Требуют внимания';

  @override
  String get boUserBadgeAdmin => 'Админ';

  @override
  String get boUserBadgeInactive => 'Неактивен';

  @override
  String get boUserBadgeLocked => 'Заблокирован';

  @override
  String get boUserBadgeNoPassword => 'Пароля пока нет';

  @override
  String boUserLastActive(String date) {
    return 'Последняя активность: $date';
  }

  @override
  String get boUserNeverSignedIn => 'Входов ещё не было';

  @override
  String get boUserNew => 'Новый пользователь';

  @override
  String get boUserCreate => 'Создать';

  @override
  String get boUserUsername => 'Имя пользователя';

  @override
  String get boUserUsernameHint =>
      'Не менее 3 символов. Позже изменить нельзя.';

  @override
  String get boUserName => 'Имя';

  @override
  String get boUserEmail => 'Эл. почта';

  @override
  String get boUserEmailInvalid => 'Введите действующий адрес эл. почты';

  @override
  String get boUserActive => 'Активен';

  @override
  String get boUserActiveSubtitle => 'Неактивные пользователи не могут войти';

  @override
  String get boUserAdmin => 'Администратор';

  @override
  String get boUserAdminSubtitle => 'Полный доступ ко всему на сервере';

  @override
  String get boUserAdminHasAll =>
      'У администраторов есть все разрешения, и они видят все библиотеки.';

  @override
  String get boUserPermissions => 'Разрешения';

  @override
  String get boUserPresetNone => 'Нет';

  @override
  String get boUserPresetStandard => 'Стандартные';

  @override
  String get boUserPresetEverything => 'Все';

  @override
  String get boUserLibraries => 'Библиотеки';

  @override
  String get boUserLibrariesHint => 'Библиотеки, которые видит этот человек.';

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
  String get boUserPasswordLink => 'Отправить ссылку для пароля';

  @override
  String get boUserPasswordLinkSubtitle => 'Ссылка для установки нового пароля';

  @override
  String get boUserExternal =>
      'Входит через единый вход, поэтому пароль управляется там.';

  @override
  String get boUserUnlock => 'Разблокировать аккаунт';

  @override
  String get boUserUnlocked => 'Аккаунт разблокирован';

  @override
  String get boUserDelete => 'Удалить пользователя';

  @override
  String boUserDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get boUserDeleteBody =>
      'Аккаунт и всё, что есть у этого пользователя на сервере, будет удалено. Это нельзя отменить.';

  @override
  String get boUserDeleted => 'Пользователь удалён';

  @override
  String get boUserLinkTitle => 'Ссылка для пароля';

  @override
  String boUserLinkBody(String name) {
    return 'Отправьте эту ссылку пользователю $name. С её помощью он сможет задать пароль, она действует 15 минут.';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return 'Отправьте эту ссылку пользователю $name. С её помощью он сможет задать пароль, она действует до $time.';
  }

  @override
  String get boPasswordRules =>
      'Не менее 8 символов, с заглавной буквой, строчной буквой и цифрой.';

  @override
  String get boSetPasswordTitle => 'Задайте пароль';

  @override
  String get boSetPasswordSubmit => 'Задать пароль и войти';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return 'Выберите пароль для $username на $server.';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return 'Выберите пароль для вашего аккаунта на $server.';
  }

  @override
  String get boSetPasswordStartingBody =>
      'У этого аккаунта всё ещё пароль, с которым он был создан. Выберите новый, чтобы завершить вход.';

  @override
  String get boSetPasswordTrust =>
      'Продолжайте, только если доверяете тому, кто прислал эту ссылку.';

  @override
  String get boPasswordLinkExpired =>
      'Срок действия этой ссылки истёк, или она уже использована. Попросите у администратора сервера новую.';

  @override
  String boPasswordSetSignInFailed(String error) {
    return 'Пароль задан, но войти не удалось: $error';
  }

  @override
  String get boChangePasswordSubtitle => 'Обновить пароль BookOrbit';

  @override
  String get boPasswordChangeEffect =>
      'При смене пароля ваши другие сеансы BookOrbit завершатся. Это устройство останется в аккаунте.';

  @override
  String get boPasswordChanged =>
      'Пароль изменён. Другие устройства, где выполнен вход, вышли из аккаунта.';

  @override
  String boPasswordShareDescription(String username) {
    return 'Отправьте эту ссылку или дайте $username отсканировать QR-код, чтобы выбрать пароль и войти в Absorb. Она действует 15 минут.';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return 'Отправьте эту ссылку или дайте $username отсканировать QR-код, чтобы выбрать пароль и войти в Absorb. Она действует до $time.';
  }

  @override
  String boPasswordShareWarning(String username) {
    return 'Любой, у кого есть эта ссылка, может выбрать пароль для $username, пока ссылка не использована или не истекла.';
  }

  @override
  String get setupLinkCopyWebLink => 'Скопировать веб-ссылку';

  @override
  String get boUserLinkCopy => 'Скопировать ссылку';

  @override
  String get boUserLinkCopied => 'Ссылка скопирована';

  @override
  String get boUserLinkShare => 'Поделиться';

  @override
  String get boUserNoLink =>
      'Пользователь добавлен, но сервер не прислал ссылку для пароля. Отправьте её со страницы пользователя.';

  @override
  String get boPermGroupLibrary => 'Библиотека и книги';

  @override
  String get boPermGroupRequests => 'Запросы на книги';

  @override
  String get boPermGroupDevices => 'Устройства';

  @override
  String get boPermGroupIntegrations => 'Интеграции для чтения';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => 'Эл. почта и уведомления';

  @override
  String get boPermGroupAdmin => 'Администрирование';

  @override
  String get boPermLibraryDownload => 'Скачивать книги';

  @override
  String get boPermLibraryUpload => 'Загружать книги';

  @override
  String get boPermLibraryEditMetadata => 'Изменять метаданные';

  @override
  String get boPermLibraryDeleteBooks => 'Удалять книги';

  @override
  String get boPermBookRequestAccess => 'Запрашивать книги';

  @override
  String get boPermBookRequestAutoApprove => 'Запросы одобряются автоматически';

  @override
  String get boPermBookRequestSelfFulfill =>
      'Скачивать запрошенные книги напрямую';

  @override
  String get boPermManageBookRequests => 'Управлять запросами на книги';

  @override
  String get boPermKoboSync => 'Синхронизация с Kobo';

  @override
  String get boPermKoreaderSync => 'Синхронизация с KOReader';

  @override
  String get boPermOpdsAccess => 'Доступ к OPDS';

  @override
  String get boPermHardcoverSync => 'Синхронизация с Hardcover';

  @override
  String get boPermReadwiseSync => 'Синхронизация с Readwise';

  @override
  String get boPermStorygraphSync => 'Синхронизация с StoryGraph';

  @override
  String get boPermBookDockAccess => 'Использовать Book Dock';

  @override
  String get boPermManageBookDock => 'Управлять Book Dock';

  @override
  String get boPermEmailSend => 'Отправлять книги по эл. почте';

  @override
  String get boPermNotificationAccess => 'Уведомления';

  @override
  String get boPermManageEmail => 'Управлять эл. почтой';

  @override
  String get boPermManageLibraries => 'Управлять библиотеками';

  @override
  String get boPermManageMetadataConfig => 'Настройки метаданных';

  @override
  String get boPermManageIcons => 'Управлять значками';

  @override
  String get boPermManageUsers => 'Управлять пользователями';

  @override
  String get boPermViewUserActivity => 'Просматривать активность пользователей';

  @override
  String get boPermViewAuditLog => 'Просматривать журнал аудита';

  @override
  String get boPermManageAppSettings => 'Настройки приложения';

  @override
  String get boLibsNone => 'Библиотек пока нет';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => 'Сканировать сейчас';

  @override
  String get boLibScanStarted => 'Сканирование запущено';

  @override
  String get boLibScanning => 'Сканирование';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return 'Просканировано $date: добавлено $added, обновлено $updated, не найдено $missing';
  }

  @override
  String get boLibScanFailed => 'Последнее сканирование не удалось';

  @override
  String get boLibNeverScanned => 'Ещё не сканировалась';

  @override
  String get boLibNew => 'Новая библиотека';

  @override
  String get boLibName => 'Название';

  @override
  String get boLibNeedName => 'Дайте библиотеке название';

  @override
  String get boLibIcon => 'Значок';

  @override
  String get boLibFolders => 'Папки';

  @override
  String get boLibFoldersHint =>
      'Папки на сервере, где лежат книги этой библиотеки.';

  @override
  String get boLibNeedFolder => 'Добавьте хотя бы одну папку';

  @override
  String get boLibAddFolder => 'Добавить папку';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count файла',
      many: '$count файлов',
      few: '$count файла',
      one: '$count файл',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return 'Уже используется в $library';
  }

  @override
  String get boLibFolderUnreadable => 'Сервер не может прочитать эту папку';

  @override
  String get boLibFolderRescan =>
      'При изменении папок библиотека сканируется заново.';

  @override
  String get boLibOrganization => 'Книги хранятся как';

  @override
  String get boLibPerFolder => 'Одна книга на папку';

  @override
  String get boLibPerFile => 'Одна книга на файл';

  @override
  String get boLibOrganizationFixed =>
      'После создания библиотеки это изменить нельзя.';

  @override
  String get boLibWatch => 'Следить за изменениями';

  @override
  String get boLibWatchSubtitle =>
      'Подхватывать новые и изменённые файлы по мере появления';

  @override
  String get boLibSchedule => 'Сканирование по расписанию';

  @override
  String get boLibScheduleOff => 'Выкл.';

  @override
  String get boLibScheduleDaily => 'Ежедневно';

  @override
  String get boLibScheduleWeekly => 'Еженедельно';

  @override
  String boLibScheduleCustom(String cron) {
    return 'Своё ($cron)';
  }

  @override
  String get boLibScheduleHint => 'Запускается в 3:00 по времени сервера.';

  @override
  String get boLibCovers => 'Форма обложек';

  @override
  String get boLibCoverBook => 'Книжная (2:3)';

  @override
  String get boLibCoverSquare => 'Квадратная (1:1)';

  @override
  String get boLibAccess => 'Кто может видеть';

  @override
  String get boLibAccessHint =>
      'Администраторы видят все библиотеки. Остальным нужен доступ здесь.';

  @override
  String get boLibAccessNone => 'Пока только администраторы';

  @override
  String get boLibAccessAdd => 'Добавить человека';

  @override
  String get boLibAccessEveryoneHas => 'Доступ уже есть у всех';

  @override
  String get boLibLevelViewer => 'Читатель';

  @override
  String get boLibLevelEditor => 'Редактор';

  @override
  String get boLibLevelOwner => 'Владелец';

  @override
  String get boLibAccessRemove => 'Убрать доступ';

  @override
  String get boLibDelete => 'Удалить библиотеку';

  @override
  String boLibDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get boLibDeleteBody =>
      'Библиотека будет удалена из BookOrbit вместе с прогрессом и выделениями её книг. Файлы на сервере останутся на месте.';

  @override
  String get boLibDeleted => 'Библиотека удалена';

  @override
  String get boFolderPickTitle => 'Выберите папку';

  @override
  String get boFolderUseThis => 'Использовать эту папку';

  @override
  String get boFolderEmpty => 'Внутри нет папок';

  @override
  String get statsTotalTime => 'ОБЩЕЕ ВРЕМЯ';

  @override
  String get statsTotalReadingTime => 'ОБЩЕЕ ВРЕМЯ ЧТЕНИЯ';

  @override
  String statsDaysOfTime(String days) {
    return 'Это $days дн.';
  }

  @override
  String statsHoursOfTime(String hours) {
    return 'Это $hours ч';
  }

  @override
  String get statsMediaAll => 'Все';

  @override
  String get statsMediaListening => 'Прослушивание';

  @override
  String get statsMediaReading => 'Чтение';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbit считает ваши дни по часовому поясу $server, а на этом телефоне установлен $phone. Время поздно вечером может попасть не в тот день.';
  }

  @override
  String statsZoneUse(String zone) {
    return 'Использовать $zone';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'Теперь BookOrbit использует $zone. Старым дням может понадобиться несколько минут, чтобы обновиться.';
  }

  @override
  String get statsZoneFailed => 'Не удалось изменить часовой пояс в BookOrbit';

  @override
  String get statsTimeOfDay => 'Время суток';

  @override
  String statsBusiestAround(String time) {
    return 'Пик около $time';
  }

  @override
  String get statsFinishedByMonth => 'Завершённые книги по месяцам';

  @override
  String statsFinishedLast12(int count) {
    return 'За последние 12 месяцев: $count';
  }

  @override
  String get statsWhereTitle => 'Где вы слушаете и читаете';

  @override
  String get statsLast12Months => 'Последние 12 месяцев';

  @override
  String get statsHabits => 'Привычки';

  @override
  String get statsTypicalSession => 'Типичная сессия';

  @override
  String get statsProgressPerSession => 'Прогресс за сессию';

  @override
  String get statsTimeToFinish => 'Время до завершения';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дня',
      many: '$count дней',
      few: '$count дня',
      one: '$count день',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => 'Начато книг';

  @override
  String get statsBooksInProgress => 'В процессе';

  @override
  String get statsAverageProgress => 'Средний прогресс';

  @override
  String get statsTopBooks => 'Лучшие книги';

  @override
  String get statsYearRead => 'Прочитано';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count непрочитанных',
      many: '$count непрочитанных',
      few: '$count непрочитанных',
      one: '$count непрочитанное',
      zero: 'Нового нет',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => 'Отметить все прочитанными';

  @override
  String get boNotificationsClearAll => 'Очистить все';

  @override
  String get boNotificationsClearTitle => 'Очистить все уведомления?';

  @override
  String get boNotificationsClearBody =>
      'Все уведомления будут удалены из вашего аккаунта BookOrbit.';

  @override
  String get boNotificationsEmpty => 'Уведомлений пока нет';

  @override
  String get boNotificationsLoadFailed => 'Не удалось загрузить уведомления';

  @override
  String get boNotificationsUpdateFailed =>
      'Не удалось обновить уведомления в BookOrbit';

  @override
  String boNotificationsOccurrences(int count) {
    return 'Случилось раз: $count';
  }

  @override
  String get boNotificationsSettings => 'Настройки уведомлений';

  @override
  String get boNotificationsSettingsIntro =>
      'Выберите, какие уведомления BookOrbit сохраняет для вас.';

  @override
  String get boNotificationsProblemsHint =>
      '«Проблемы» уведомляет только тогда, когда что-то не удалось или требует внимания.';

  @override
  String get boNotificationLevelOff => 'Выкл.';

  @override
  String get boNotificationLevelProblems => 'Проблемы';

  @override
  String get boNotificationLevelAll => 'Все';

  @override
  String get boNotificationsSaved => 'Настройки уведомлений сохранены';

  @override
  String get boNotificationsSaveFailed =>
      'Не удалось сохранить настройки уведомлений';

  @override
  String get boNotificationGroupLibrary => 'Библиотека';

  @override
  String get boNotificationGroupFiles => 'Файлы';

  @override
  String get boNotificationGroupIntegrations => 'Интеграции';

  @override
  String get boNotificationGroupPersonal => 'Личные';

  @override
  String get boNotifyScanning => 'Сканирование библиотеки';

  @override
  String get boNotifyScanningDesc =>
      'Когда сканирование библиотеки завершается, не удаётся или находит пропавшие книги.';

  @override
  String get boNotifyMetadata => 'Получение метаданных';

  @override
  String get boNotifyMetadataDesc =>
      'Когда поиск метаданных для ваших книг завершается или не удаётся.';

  @override
  String get boNotifyAuthorEnrichment => 'Сведения об авторах';

  @override
  String get boNotifyAuthorEnrichmentDesc =>
      'Когда завершается загрузка биографий и фотографий авторов.';

  @override
  String get boNotifyFileWriteBack => 'Сохранение в файлы';

  @override
  String get boNotifyFileWriteBackDesc =>
      'Когда изменённые сведения записываются в файлы книг на диске.';

  @override
  String get boNotifyFileRename => 'Переименование файлов';

  @override
  String get boNotifyFileRenameDesc =>
      'Когда файл книги переименовывается по вашему шаблону имён.';

  @override
  String get boNotifyBulkRename => 'Массовое переименование';

  @override
  String get boNotifyBulkRenameDesc =>
      'Когда переименование многих книг или перенос книг между библиотеками завершается или не удаётся.';

  @override
  String get boNotifyMigration => 'Импорт';

  @override
  String get boNotifyMigrationDesc =>
      'Когда импорт из другого приложения для библиотеки завершается или не удаётся.';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc =>
      'Когда Book Dock заканчивает добавлять книги или сталкивается с проблемами.';

  @override
  String get boNotifyBookRequests => 'Запросы на книги';

  @override
  String get boNotifyBookRequestsDesc =>
      'Когда запрос на книгу отправлен или по нему принято решение, либо книга стала доступна.';

  @override
  String get boNotifyEmail => 'Доставка по эл. почте';

  @override
  String get boNotifyEmailDesc =>
      'Когда отправка книги по эл. почте удаётся или не удаётся.';

  @override
  String get boNotifyAchievements => 'Достижения';

  @override
  String get boNotifyAchievementsDesc =>
      'Когда вы открываете новое достижение.';

  @override
  String get achievementsTitle => 'Достижения';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return 'Получено: $earned из $total';
  }

  @override
  String get achievementsFilterAll => 'Все';

  @override
  String get achievementsFilterEarned => 'Полученные';

  @override
  String get achievementsFilterInProgress => 'В процессе';

  @override
  String get achievementsFilterLocked => 'Закрытые';

  @override
  String get achievementsCategoryReading => 'Чтение';

  @override
  String get achievementsCategoryLibrary => 'Библиотека';

  @override
  String get achievementsCategoryExploration => 'Исследование';

  @override
  String get achievementsCategoryDedication => 'Упорство';

  @override
  String get achievementsCategoryDevices => 'Устройства';

  @override
  String get achievementsRarityCommon => 'Обычное';

  @override
  String get achievementsRarityRare => 'Редкое';

  @override
  String get achievementsRarityEpic => 'Эпическое';

  @override
  String get achievementsRarityLegendary => 'Легендарное';

  @override
  String get achievementsLoadFailed => 'Не удалось загрузить достижения';

  @override
  String get achievementsNoneMatch =>
      'Нет достижений, подходящих под этот фильтр';

  @override
  String get achievementsSecretName => 'Секретное достижение';

  @override
  String get achievementsSecretHint =>
      'Продолжайте читать, чтобы раскрыть его.';

  @override
  String achievementsEarnedOn(String date) {
    return 'Получено $date';
  }

  @override
  String achievementsWhileReading(String title) {
    return 'За чтением: $title';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return 'Уровень $earned из $total';
  }

  @override
  String get achievementsTiers => 'Уровни';

  @override
  String get achievementsAllTiers => 'Получены все уровни';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return 'Книг: $current / $threshold';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return 'Страниц: $current / $threshold';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return 'Часов: $current / $threshold';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return 'Выделений и заметок: $current / $threshold';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return 'Оценок: $current / $threshold';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return 'Жанров: $current / $threshold';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return 'Языков: $current / $threshold';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return 'Дней: $current / $threshold';
  }

  @override
  String get achievementsHowToGetIt => 'Как получить';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'За последние $days дн. вы читали $count часа.',
      many: 'За последние $days дн. вы читали $count часов.',
      few: 'За последние $days дн. вы читали $count часа.',
      one: 'За последние $days дн. вы читали $count час.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'При таком темпе примерно $count дня.',
      many: 'При таком темпе примерно $count дней.',
      few: 'При таком темпе примерно $count дня.',
      one: 'При таком темпе примерно $count день.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'При таком темпе примерно $count недели.',
      many: 'При таком темпе примерно $count недель.',
      few: 'При таком темпе примерно $count недели.',
      one: 'При таком темпе примерно $count неделя.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'При таком темпе примерно $count месяца.',
      many: 'При таком темпе примерно $count месяцев.',
      few: 'При таком темпе примерно $count месяца.',
      one: 'При таком темпе примерно $count месяц.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги $decade-х годов.',
      many: 'На ваших полках ждут $count книг $decade-х годов.',
      few: 'На ваших полках ждут $count книги $decade-х годов.',
      one: 'На ваших полках ждёт $count книга $decade-х годов.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги $century-х годов.',
      many: 'На ваших полках ждут $count книг $century-х годов.',
      few: 'На ваших полках ждут $count книги $century-х годов.',
      one: 'На ваших полках ждёт $count книга $century-х годов.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return '$title: прочитано $percent, начато $date.';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return '$title: начато $date.';
  }

  @override
  String get achievementsHintUntitledBook => 'Книга в процессе';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги в процессе прошли отметку $percent.',
      many: '$count книг в процессе прошли отметку $percent.',
      few: '$count книги в процессе прошли отметку $percent.',
      one: '$count книга в процессе прошла отметку $percent.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'У $count завершённых книг пока нет оценки.',
      many: 'У $count завершённых книг пока нет оценки.',
      few: 'У $count завершённых книг пока нет оценки.',
      one: 'У $count завершённой книги пока нет оценки.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги короче $pages страниц.',
      many: 'На ваших полках ждут $count книг короче $pages страниц.',
      few: 'На ваших полках ждут $count книги короче $pages страниц.',
      one: 'На ваших полках ждёт $count книга короче $pages страниц.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count уже в процессе.',
      many: '$count уже в процессе.',
      few: '$count уже в процессе.',
      one: '$count уже в процессе.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги от $pages страниц.',
      many: 'На ваших полках ждут $count книг от $pages страниц.',
      few: 'На ваших полках ждут $count книги от $pages страниц.',
      one: 'На ваших полках ждёт $count книга от $pages страниц.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги, изданные до $year года.',
      many: 'На ваших полках ждут $count книг, изданных до $year года.',
      few: 'На ваших полках ждут $count книги, изданные до $year года.',
      one: 'На ваших полках ждёт $count книга, изданная до $year года.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author: завершено $finished, ещё $count на ваших полках.';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'На ваших полках ждут $count книги на языке: $language.',
      many: 'На ваших полках ждут $count книг на языке: $language.',
      few: 'На ваших полках ждут $count книги на языке: $language.',
      one: 'На ваших полках ждёт $count книга на языке: $language.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'В $year году вы читали в $count месяца.',
      many: 'В $year году вы читали в $count месяцах.',
      few: 'В $year году вы читали в $count месяцах.',
      one: 'В $year году вы читали в $count месяце.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Осталось: $months.',
      many: 'Осталось: $months.',
      few: 'Осталось: $months.',
      one: 'Остался: $months.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return 'На ваших полках пока нет книг от $pages страниц.';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return 'На ваших полках нет ничего, изданного до $year года.';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ваши полки пока охватывают только $count десятилетия.',
      many: 'Ваши полки пока охватывают только $count десятилетий.',
      few: 'Ваши полки пока охватывают только $count десятилетия.',
      one: 'Ваши полки пока охватывают только $count десятилетие.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ваши полки пока охватывают только $count века.',
      many: 'Ваши полки пока охватывают только $count веков.',
      few: 'Ваши полки пока охватывают только $count века.',
      one: 'Ваши полки пока охватывают только $count век.',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return 'Вы не читали в этом месяце: $month, поэтому за $year год это уже не получить. Счёт начнётся заново в январе.';
  }

  @override
  String get achievementsSwitch => 'Достижения';

  @override
  String get achievementsSwitchSubtitle =>
      'Отслеживать достижения в BookOrbit. Если выключить, они скроются здесь и в веб-версии.';

  @override
  String get achievementsTurnedOn => 'Достижения включены';

  @override
  String get achievementsTurnedOff => 'Достижения выключены';

  @override
  String get achievementsSwitchFailed =>
      'Не удалось изменить достижения в BookOrbit';

  @override
  String get boLibraryVisibilityTitle => 'Видимость библиотеки';

  @override
  String get boLibraryVisibilityIntro =>
      'Скройте библиотеку в любом из этих мест. Она останется в списке библиотек, в поиске и на своей странице. Это сохраняется в вашем аккаунте, поэтому веб-приложение тоже это учитывает.';

  @override
  String get boLibraryVisibilityShelves => 'Полки';

  @override
  String get boLibraryVisibilityShelvesDesc =>
      '«Продолжить чтение», «Продолжить слушать», «Следующее в серии» и «Откройте что-то новое».';

  @override
  String get boLibraryVisibilitySeries => 'Серии';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      'Страница «Серии». Серия, разбросанная по нескольким библиотекам, сохраняет книги из тех библиотек, что остаются видимыми.';

  @override
  String get boLibraryVisibilityStats => 'Статистика';

  @override
  String get boLibraryVisibilityStatsDesc =>
      'Статистика, история чтения и итоги года. Чтение по-прежнему записывается, поэтому если снова показать библиотеку, её цифры вернутся.';

  @override
  String get boLibraryVisibilitySaveFailed =>
      'Не удалось сохранить видимость библиотеки';

  @override
  String get readAlongPaused => 'Приостановлено';

  @override
  String get readAlongPausedHint =>
      'Оно сохраняет место и начнётся снова после возобновления.';

  @override
  String get readAlongPause => 'Пауза';

  @override
  String get readAlongResume => 'Продолжить';

  @override
  String boQuickMatchStillRunning(int count) {
    return 'На сервере всё ещё идёт сопоставление ($count)';
  }

  @override
  String get boQuickMatchBusy =>
      'На сервере уже слишком много ожидающих сопоставлений. Попробуйте ещё раз, когда часть завершится.';

  @override
  String get boNotifyStoryGuides => 'Путеводители по сюжету';

  @override
  String get boNotifyStoryGuidesDesc =>
      'Когда путеводитель по сюжету, создание которого вы запустили, готов или не удался.';

  @override
  String get boNotifyBulkActions => 'Массовые действия';

  @override
  String get boNotifyBulkActionsDesc =>
      'Когда запущенное вами массовое действие завершилось после вашего ухода, остановилось или было прервано перезапуском.';

  @override
  String get boNotifyReadAlong => 'Чтение вместе с аудио';

  @override
  String get boNotifyReadAlongDesc =>
      'Когда запущенное вами чтение вместе с аудио готово, требует проверки или не удалось.';

  @override
  String get readAlongCreate => 'Создать чтение вместе с аудио';

  @override
  String get readAlongLoadFailed =>
      'Не удалось проверить, можно ли создать чтение вместе с аудио для этой книги.';

  @override
  String get readAlongCheckAgain => 'Проверить снова';

  @override
  String get readAlongWhyWorkerOffline =>
      'Обработчик чтения вместе с аудио в BookOrbit сейчас не в сети.';

  @override
  String get readAlongWhyWorkerOutdated =>
      'Обработчику чтения вместе с аудио в BookOrbit нужно обновление, чтобы работать с этим сервером.';

  @override
  String get readAlongWhyFilesMissing =>
      'Восстановите недостающие файлы этой книги, чтобы создать чтение вместе с аудио.';

  @override
  String get readAlongWhyNoEpub =>
      'Добавьте к этой книге обычный EPUB, чтобы создать чтение вместе с аудио.';

  @override
  String get readAlongWhyNoEpubHasOne =>
      'У этой книги уже есть чтение вместе с аудио и нет обычного EPUB, из которого можно создать ещё одно.';

  @override
  String get readAlongWhyTooManyTracks =>
      'У этой аудиокниги больше файлов, чем можно использовать для чтения вместе с аудио.';

  @override
  String get readAlongWhyEpubNotAllowed =>
      'Эта библиотека не принимает файлы EPUB, поэтому чтение вместе с аудио добавить нельзя.';

  @override
  String get readAlongWhyNotMounted =>
      'Обработчик чтения вместе с аудио в BookOrbit не может получить доступ к папке этой библиотеки.';

  @override
  String get readAlongWhyReadOnly =>
      'Эта библиотека только для чтения, поэтому BookOrbit не может добавить в неё чтение вместе с аудио.';

  @override
  String get readAlongWhyRunning =>
      'Чтение вместе с аудио для этой книги уже создаётся.';

  @override
  String get readAlongWhyUnknown =>
      'Сейчас нельзя создать чтение вместе с аудио для этой книги.';

  @override
  String get readAlongSheetTitle => 'Создание чтения вместе с аудио';

  @override
  String get readAlongSheetIntro =>
      'BookOrbit сопоставляет озвучку с текстом e-book и добавляет EPUB, где текст подсвечивается вместе со звуком.';

  @override
  String get readAlongEbook => 'E-book';

  @override
  String get readAlongEbookHint =>
      'Выберите обычный EPUB, соответствующий озвучке.';

  @override
  String get readAlongAudio => 'Аудиокнига';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count дорожки',
      many: '$count дорожек',
      few: '$count дорожки',
      one: '$count дорожка',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Чтений вместе с аудио у этой книги уже: $count',
      one: 'У этой книги уже есть чтение вместе с аудио',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return 'Заменить: $name';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Оставить все',
      one: 'Оставить оба',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint =>
      'Новое чтение вместе с аудио добавляется как ещё один файл.';

  @override
  String get readAlongReplaceHint =>
      'Старый файл заменяется, только когда новый проходит проверки, а места чтения сохраняются.';

  @override
  String get readAlongReplaceNotAllowed =>
      'Для замены чтения вместе с аудио нужно разрешение удалять книги, поэтому новое добавляется как ещё один файл.';

  @override
  String get readAlongMadeByBookOrbit => 'Создано BookOrbit';

  @override
  String get readAlongImported => 'Импортировано';

  @override
  String get readAlongLanguage => 'Язык озвучки';

  @override
  String get readAlongPickLanguage => 'Выберите язык';

  @override
  String readAlongLanguageUnsupported(String language) {
    return 'Модель речи не знает язык этой книги ($language).';
  }

  @override
  String get readAlongLanguageFromBook => 'Из сведений об этой книге.';

  @override
  String get readAlongLanguageIsDefault => 'Ваш язык по умолчанию.';

  @override
  String get readAlongLanguageSaved => 'Сохранено как ваш язык по умолчанию.';

  @override
  String get readAlongSetDefault => 'Сделать языком по умолчанию';

  @override
  String get readAlongDefaultFailed =>
      'Не удалось сохранить ваш язык по умолчанию.';

  @override
  String get readAlongHighlighting => 'Подсветка';

  @override
  String get readAlongSentence => 'Предложение';

  @override
  String get readAlongSentenceHint =>
      'Подсвечивает по одному предложению. Рекомендуется.';

  @override
  String get readAlongWord => 'Слово';

  @override
  String get readAlongWordHint =>
      'Подсвечивает каждое слово. Занимает больше времени и создаёт файл больше. Пока экспериментально.';

  @override
  String readAlongEstimatedSize(String size) {
    return 'Примерный размер: $size';
  }

  @override
  String get readAlongBackgroundNote =>
      'Выполняется на сервере, поэтому это окно можно закрыть. Длинные аудиокниги могут обрабатываться часами, а при первом запуске для языка скачивается его модель речи.';

  @override
  String readAlongLowDisk(String needed, String free) {
    return 'Мало места на диске: для этого нужно около $needed рабочего места на обработчике, где свободно $free.';
  }

  @override
  String get readAlongStart => 'Запустить';

  @override
  String get readAlongStartFailed =>
      'Не удалось запустить чтение вместе с аудио. Попробуйте ещё раз.';

  @override
  String get readAlongStartInvalid =>
      'Некоторых выбранных файлов больше нет в этой книге. Проверьте их и попробуйте ещё раз.';

  @override
  String get readAlongStartOffline =>
      'Обработчик чтения вместе с аудио в BookOrbit не в сети. Попробуйте позже.';

  @override
  String get readAlongNotAllowed => 'У вас нет разрешения на это действие.';

  @override
  String get readAlongGone => 'Эта задача чтения вместе с аудио исчезла.';

  @override
  String get readAlongMovedOn =>
      'Эта задача уже продвинулась дальше. Теперь показано, где она находится.';

  @override
  String get readAlongActionFailed => 'Не получилось. Попробуйте ещё раз.';

  @override
  String readAlongStartedBy(String name) {
    return 'Запуск: $name';
  }

  @override
  String get readAlongStartedByOther => 'Запущено другим пользователем';

  @override
  String get readAlongWaiting => 'Ожидает запуска';

  @override
  String get readAlongNextInLine => 'Следующая в очереди';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Впереди $count задачи',
      many: 'Впереди $count задач',
      few: 'Впереди $count задачи',
      one: 'Впереди $count задача',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => 'Остановка';

  @override
  String get readAlongStoppingHint =>
      'Завершается текущий шаг, затем остановка. В эту книгу ничего не добавится.';

  @override
  String get readAlongStagePreparingAudio => 'Подготовка звука';

  @override
  String get readAlongStageDownloadingModel => 'Скачивание модели речи';

  @override
  String get readAlongStageListening => 'Прослушивание озвучки';

  @override
  String get readAlongStageMarkingUp => 'Разметка текста e-book';

  @override
  String get readAlongStageAligning => 'Сопоставление текста с озвучкой';

  @override
  String get readAlongStageChecking => 'Проверка результата';

  @override
  String get readAlongStagePublishing =>
      'Добавление чтения вместе с аудио в эту книгу';

  @override
  String get readAlongStageWorking => 'Работа';

  @override
  String readAlongFileOf(int current, int total) {
    return 'Файл $current из $total';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return 'Дорожка $current из $total';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return 'Глава $current из $total';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return 'Шаг $current из $total';
  }

  @override
  String get readAlongFirstRun => 'Первый запуск для этого языка';

  @override
  String get readAlongJustStarted => 'Только началось';

  @override
  String readAlongRunningFor(String duration) {
    return 'Идёт уже $duration';
  }

  @override
  String get readAlongStepAudio => 'Звук';

  @override
  String get readAlongStepSpeech => 'Речь';

  @override
  String get readAlongStepText => 'Текст';

  @override
  String get readAlongStepAlign => 'Сопоставление';

  @override
  String get readAlongStepCheck => 'Проверка';

  @override
  String get readAlongStepAdd => 'Добавление';

  @override
  String get readAlongReviewTitle => 'Готово к проверке';

  @override
  String readAlongReviewMatched(String percent) {
    return 'С озвучкой совпало $percent текста. Проверьте результат, прежде чем добавлять его в книгу.';
  }

  @override
  String get readAlongReviewPlain =>
      'Проверьте результат, прежде чем добавлять его в книгу.';

  @override
  String get readAlongReviewWeb =>
      'Чтобы исключить главы и сопоставить заново, откройте эту книгу в BookOrbit в вебе.';

  @override
  String readAlongReviewExpires(String date) {
    return 'Будет удалено само $date, если вы его не проверите.';
  }

  @override
  String get readAlongAddAnyway => 'Всё равно добавить';

  @override
  String get readAlongDiscard => 'Отбросить';

  @override
  String get readAlongDiscardPrompt => 'Отбросить это чтение вместе с аудио?';

  @override
  String get readAlongKeepIt => 'Оставить';

  @override
  String get readAlongReady => 'Чтение вместе с аудио готово';

  @override
  String get readAlongReadyWarnings =>
      'Чтение вместе с аудио готово, с предупреждениями';

  @override
  String get readAlongAdded => 'Добавлено в эту книгу как новый EPUB.';

  @override
  String get readAlongReplaced =>
      'Прежнее чтение вместе с аудио заменено. Места чтения сохраняются.';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return 'С озвучкой совпало предложений: $matched из $total';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return 'Использовано звука: $percent';
  }

  @override
  String readAlongOutside(String chapters) {
    return 'Нет в озвучке, поэтому остались без звука: $chapters.';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ещё $count главы',
      many: 'Ещё $count глав',
      few: 'Ещё $count главы',
      one: 'Ещё $count глава',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned =>
      'Одну или несколько звуковых дорожек не удалось сопоставить.';

  @override
  String get readAlongWarnUnmatched =>
      'Заметная часть текста e-book не сопоставилась с озвучкой.';

  @override
  String get readAlongWarnInterpolated =>
      'Время части текста оценено между уверенными совпадениями.';

  @override
  String get readAlongWarnDropped =>
      'Часть текста e-book исключена из подсветки.';

  @override
  String get readAlongFailed => 'Чтение вместе с аудио не удалось';

  @override
  String get readAlongCancelled => 'Чтение вместе с аудио отменено';

  @override
  String get readAlongDiscarded => 'Чтение вместе с аудио отброшено';

  @override
  String get readAlongNothingAdded => 'В эту книгу ничего не добавлено.';

  @override
  String get readAlongExpired =>
      'Его не проверили в течение 14 дней, поэтому в эту книгу ничего не добавлено.';

  @override
  String readAlongRetryUntil(String date) {
    return 'Повторная попытка продолжится с последнего завершённого шага до $date.';
  }

  @override
  String get readAlongStartOver => 'Начать заново';

  @override
  String get readAlongCancel => 'Отменить чтение вместе с аудио';

  @override
  String get readAlongCancelPrompt => 'Отменить это чтение вместе с аудио?';

  @override
  String get readAlongKeepRunning => 'Продолжить';

  @override
  String get readAlongErrorWorkerOffline =>
      'BookOrbit не смог связаться со своим обработчиком чтения вместе с аудио.';

  @override
  String get readAlongErrorWorkerCrashed =>
      'Обработчик чтения вместе с аудио неожиданно остановился.';

  @override
  String get readAlongErrorSourceMissing => 'Выбранного файла больше нет.';

  @override
  String get readAlongErrorSourceChanged =>
      'Выбранный файл изменился после запуска задачи.';

  @override
  String get readAlongErrorInvalidSource =>
      'Не удалось прочитать EPUB или аудиокнигу.';

  @override
  String get readAlongErrorLanguage => 'Модель речи не знает выбранный язык.';

  @override
  String get readAlongErrorStorage =>
      'На обработчике недостаточно свободного места на диске, чтобы завершить.';

  @override
  String get readAlongErrorAudio => 'Не удалось подготовить аудиокнигу.';

  @override
  String get readAlongErrorModel => 'Не удалось скачать модель речи.';

  @override
  String get readAlongErrorListening =>
      'Сбой распознавания речи при прослушивании озвучки.';

  @override
  String get readAlongErrorMarkup =>
      'Не удалось подготовить текст e-book к сопоставлению.';

  @override
  String get readAlongErrorAlignment =>
      'Не удалось сопоставить текст с озвучкой.';

  @override
  String get readAlongErrorOutput => 'Новый EPUB не прошёл проверки.';

  @override
  String get readAlongErrorPublish =>
      'Не удалось добавить новый EPUB в эту книгу.';

  @override
  String get readAlongErrorDiscarded => 'Отброшено при проверке.';

  @override
  String get readAlongErrorCancelled => 'Отменено.';

  @override
  String get readAlongErrorUnknown =>
      'Что-то пошло не так при создании чтения вместе с аудио.';

  @override
  String get fileInfoNoAudiobook => 'Аудиокниги пока нет';

  @override
  String get fileInfoNoEbook => 'E-book пока нет';

  @override
  String get fileInfoRequestedBySomeone => 'Запрошено кем-то другим';

  @override
  String get fileInfoOwnedSeparately =>
      'В вашей библиотеке как отдельная книга';

  @override
  String get fileInfoCopyPath => 'Скопировать путь';

  @override
  String get fileInfoSave => 'Сохранить копию';

  @override
  String get fileInfoSaveFailed => 'Не удалось сохранить файл';

  @override
  String get fileInfoDeleteTitle => 'Удалить файл?';

  @override
  String fileInfoDeletePrompt(String name) {
    return '«$name» будет удалён с сервера. Это нельзя отменить.';
  }

  @override
  String get fileInfoDeleteLast =>
      'Это последний аудио- или e-book файл книги, поэтому книга будет показана как отсутствующая.';

  @override
  String get fileInfoDeleteNotAllowed => 'У вас нет разрешения удалять файлы';

  @override
  String get chapterSourceEmbedded => 'Прочитано из аудиофайлов';

  @override
  String get chapterSourceTracks => 'Одна глава на аудиофайл, не сохранено';

  @override
  String get chapterSourceProvider => 'Из полученных метаданных';

  @override
  String get chapterSourceMigration => 'Импортировано из Audiobookshelf';

  @override
  String get chapterSourceManual => 'Изменено в BookOrbit';

  @override
  String chapterSourceManualBy(String name) {
    return 'Изменено: $name';
  }

  @override
  String get chapterSourceNone => 'Глав пока нет';

  @override
  String get chapterProtected => 'Защищено от пересканирования';

  @override
  String get chapterNotProtected => 'Пересканирование может их заменить';

  @override
  String get chapterProtectOnSave => 'Защитить от пересканирования';

  @override
  String get chapterGetFrom => 'Получить главы из';

  @override
  String get chapterFromFiles => 'Аудиофайлов';

  @override
  String get chapterFromEbookToc => 'Оглавления e-book';

  @override
  String get chapterFromReadAlong => 'Чтения вместе с аудио';

  @override
  String get chapterFromHistory => 'Прежних версий';

  @override
  String get chapterHistoryTitle => 'Прежние версии';

  @override
  String get chapterHistoryEmpty => 'Сохранённые версии появятся здесь.';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source, $name';
  }

  @override
  String get chapterReadingFiles => 'Чтение аудиофайлов...';

  @override
  String get chapterRevertToFiles => 'Вернуть из файлов';

  @override
  String get chapterRevertTitle => 'Вернуться к главам из файлов?';

  @override
  String get chapterRevertMessage =>
      'BookOrbit заново прочитает главы из аудиофайлов и перестанет защищать их от пересканирования. Несохранённые изменения будут потеряны. Текущий список останется в прежних версиях.';

  @override
  String get chapterReverted => 'Главы возвращены к аудиофайлам';

  @override
  String get chapterWriteFiles => 'Записать в файлы';

  @override
  String get chapterWriteTitle => 'Записать главы в аудиофайлы?';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count аудиофайла книги будут перезаписаны с этими главами.',
      many: '$count аудиофайлов книги будут перезаписаны с этими главами.',
      few: '$count аудиофайла книги будут перезаписаны с этими главами.',
      one: '$count аудиофайл книги будет перезаписан с этими главами.',
    );
    return '$_temp0 Сам звук копируется без изменений. Телефоны, уже скачавшие книгу, сохраняют свою копию, пока книгу не скачают заново.';
  }

  @override
  String get chapterWriteConfirm => 'Записать';

  @override
  String get chapterWriting => 'Запись глав в аудиофайлы...';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Главы записаны во все $count аудиофайла',
      many: 'Главы записаны во все $count аудиофайлов',
      few: 'Главы записаны во все $count аудиофайла',
      one: 'Главы записаны в $count аудиофайл',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return 'Главы записаны, файлов: $written из $total. Остальные оставлены как были.';
  }

  @override
  String get chapterStaleTitle => 'Эти главы изменились';

  @override
  String get chapterStaleMessage =>
      'Кто-то другой сохранил эти главы после того, как вы их открыли. Перезагрузите, чтобы увидеть его версию. Ваши правки останутся, пока вы этого не сделаете.';

  @override
  String get chapterReload => 'Перезагрузить';

  @override
  String get chapterKeepEditing => 'Продолжить правку';

  @override
  String get matchExplicitYes => 'Помечено как 18+';

  @override
  String get matchExplicitNo => 'Без пометки 18+';

  @override
  String get matchAbridgedYes => 'Сокращённая';

  @override
  String get matchAbridgedNo => 'Полная';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'BookOrbit найдёт эти $count книги и заполнит найденное',
      many: 'BookOrbit найдёт эти $count книг и заполнит найденное',
      few: 'BookOrbit найдёт эти $count книги и заполнит найденное',
      one: 'BookOrbit найдёт $count книгу и заполнит найденное',
    );
    return '$_temp0 в соответствии со своими настройками метаданных.';
  }

  @override
  String get boQuickMatchIgnoreCache => 'Спросить все источники заново';

  @override
  String get boQuickMatchIgnoreCacheHint =>
      'Пропускает сохранённые ответы. Медленнее и расходует больше лимита запросов каждого источника.';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count почтового сервера',
      many: '$count почтовых серверов',
      few: '$count почтовых сервера',
      one: '$count почтовый сервер',
      zero: 'Пока нет',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => 'Отправка по эл. почте';

  @override
  String get boEmailSubtitle =>
      'Устройства, почтовые серверы и шаблоны для отправки книг';

  @override
  String get boEmailTabDevices => 'Устройства';

  @override
  String get boEmailTabServers => 'Почтовые серверы';

  @override
  String get boEmailTabTemplates => 'Шаблоны';

  @override
  String get boEmailTabHistory => 'История';

  @override
  String get boEmailName => 'Название';

  @override
  String boEmailDeleteTitle(String name) {
    return 'Удалить $name?';
  }

  @override
  String get boEmailMakeDefault => 'Сделать основным';

  @override
  String get boEmailBadgeDefault => 'Основной';

  @override
  String get boEmailBadgeShared => 'Общий';

  @override
  String get boEmailBadgeSystem => 'Сброс паролей';

  @override
  String get boEmailBadgeBuiltIn => 'Встроенный';

  @override
  String get boEmailDevicesEmpty =>
      'Устройств пока нет. Добавьте адрес эл. почты вашей читалки, чтобы отправлять ей книги.';

  @override
  String get boEmailAddDevice => 'Добавить устройство';

  @override
  String get boEmailNewDevice => 'Новое устройство';

  @override
  String get boEmailDeviceNameHint => 'Мой Kindle';

  @override
  String get boEmailDeviceAddress => 'Адрес эл. почты';

  @override
  String get boEmailDeviceType => 'Устройство';

  @override
  String get boEmailDeviceNone => 'Человек или почтовый ящик';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => 'Другая читалка';

  @override
  String get boEmailKindleHint =>
      'Kindle получает тему «convert» и принимает по почте только EPUB и PDF.';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindle отбрасывает письма с неизвестных ему адресов. В «Настройках персональных документов» Amazon добавьте $address в список разрешённых.';
  }

  @override
  String get boEmailKindleApproveNoServer =>
      'Сначала добавьте почтовый сервер, чтобы увидеть адрес, который нужно разрешить в Kindle.';

  @override
  String get boEmailFormat => 'Формат';

  @override
  String get boEmailFormatPrimary => 'Основной файл книги';

  @override
  String get boEmailFormatHint =>
      'Если книги в этом формате нет, отправляется её основной файл.';

  @override
  String get boEmailReadAlong => 'Книги для чтения вместе с аудио';

  @override
  String get boEmailReadAlongAuto => 'Автоматически';

  @override
  String get boEmailReadAlongAutoHint =>
      'Только текст, если можно сделать копию, иначе оригинал.';

  @override
  String get boEmailReadAlongText => 'Только текст';

  @override
  String get boEmailReadAlongTextHint =>
      'Озвучка убрана. Достаточно мало для отправки по почте.';

  @override
  String get boEmailReadAlongOriginal => 'С озвучкой';

  @override
  String get boEmailReadAlongOriginalHint =>
      'Озвучка сохраняется. Часто 100 МБ и больше, это выше лимитов большинства почтовых серверов.';

  @override
  String get boEmailTemplate => 'Шаблон';

  @override
  String get boEmailTemplateYourDefault => 'Ваш основной';

  @override
  String get boEmailTemplateKindleHint =>
      'Kindle никогда не показывает сообщение, поэтому шаблон пропускается.';

  @override
  String get boEmailDefaultDevice => 'Основное устройство';

  @override
  String get boEmailDefaultDeviceHint =>
      'Выбирается первым при отправке книги.';

  @override
  String get boEmailSendTest => 'Отправить тестовое письмо';

  @override
  String get boEmailTestSubject => 'Тестовое письмо от Absorb';

  @override
  String boEmailTestBody(String name) {
    return 'Это тест от Absorb. Если вы можете это прочитать, книги, отправленные на $name, тоже дойдут сюда.';
  }

  @override
  String boEmailTestSent(String name) {
    return 'Тестовое письмо отправлено на $name';
  }

  @override
  String boEmailTestFailed(String error) {
    return 'Тестовое письмо не ушло: $error';
  }

  @override
  String get boEmailDeleteDevice => 'Удалить устройство';

  @override
  String get boEmailDeleteDeviceBody => 'История отправок сохранится.';

  @override
  String get boEmailDeviceRequired => 'Введите название и адрес эл. почты';

  @override
  String get boEmailLastSendFailed => 'Последняя отправка не удалась';

  @override
  String get boEmailGroups => 'Группы';

  @override
  String get boEmailGroupsHint => 'Отправка сразу на несколько устройств.';

  @override
  String get boEmailNewGroup => 'Новая группа';

  @override
  String get boEmailGroupNameHint => 'Книжный клуб';

  @override
  String get boEmailGroupMembers => 'Устройства в этой группе';

  @override
  String get boEmailGroupMembersEmpty => 'Сначала добавьте устройство.';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count устройства',
      many: '$count устройств',
      few: '$count устройства',
      one: '$count устройство',
      zero: 'Нет устройств',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => 'Удалить группу';

  @override
  String get boEmailDeleteGroupBody => 'Устройства из неё сохранятся.';

  @override
  String get boEmailGroupRequired => 'Введите название группы';

  @override
  String get boEmailServersEmptyManage =>
      'Почтовых серверов пока нет. Добавьте один, чтобы начать отправлять книги.';

  @override
  String get boEmailServersEmpty =>
      'Почтовых серверов пока нет. Попросите администратора добавить один.';

  @override
  String get boEmailAddServer => 'Добавить почтовый сервер';

  @override
  String get boEmailNewServer => 'Новый почтовый сервер';

  @override
  String get boEmailServerPresetOther => 'Другой';

  @override
  String get boEmailServerPresetHint =>
      'Пресет заполняет хост, порт и защиту. Их всё равно можно изменить.';

  @override
  String get boEmailServerHost => 'Хост';

  @override
  String get boEmailServerPort => 'Порт';

  @override
  String get boEmailServerSecurity => 'Защита';

  @override
  String get boEmailServerSecurityNone => 'Нет';

  @override
  String get boEmailServerSecurityHint =>
      'STARTTLS на порту 587, SSL/TLS на 465.';

  @override
  String get boEmailServerNeedsPassword => 'Вход по паролю';

  @override
  String get boEmailServerUsername => 'Имя пользователя';

  @override
  String get boEmailServerPassword => 'Пароль';

  @override
  String get boEmailServerAppPassword => 'Пароль приложения';

  @override
  String get boEmailServerPasswordKeep => 'Сохранён. Введите, чтобы заменить';

  @override
  String get boEmailServerAppPasswordHint =>
      'Gmail и iCloud требуют пароль приложения, а не пароль от аккаунта.';

  @override
  String get boEmailServerFromName => 'Имя отправителя';

  @override
  String get boEmailServerFromAddress => 'Адрес отправителя';

  @override
  String get boEmailServerFromAddressHint =>
      'Владельцам Kindle нужно разрешить этот адрес.';

  @override
  String get boEmailServerShare => 'Открыть для всех';

  @override
  String get boEmailServerShareHint =>
      'Другие люди могут отправлять книги через этот сервер, не видя пароля.';

  @override
  String get boEmailServerSystem =>
      'Отправлять сброс паролей и ссылки для входа';

  @override
  String get boEmailServerSystemHint =>
      'Сервер, который BookOrbit использует для собственной почты.';

  @override
  String get boEmailServerVerifyTls => 'Проверять сертификат сервера';

  @override
  String get boEmailServerVerifyTlsHint =>
      'Отключайте только для сервера в вашей собственной сети с самоподписанным сертификатом.';

  @override
  String get boEmailServerTest => 'Проверить подключение';

  @override
  String get boEmailServerTestSaveFirst => 'Сначала сохраните, потом проверьте';

  @override
  String get boEmailServerTestOk => 'Подключено';

  @override
  String boEmailServerTestFailed(String error) {
    return 'Не удаётся подключиться: $error';
  }

  @override
  String get boEmailServerDelete => 'Удалить почтовый сервер';

  @override
  String get boEmailServerDeleteBody => 'Все, кому он доступен, потеряют его.';

  @override
  String get boEmailServerSystemFirst =>
      'Прежде чем удалять этот сервер, отключите на нём сброс паролей.';

  @override
  String get boEmailServerRequired => 'Введите название и хост';

  @override
  String get boEmailServerNotYours =>
      'Этот сервер добавил кто-то другой. Только он может его изменить.';

  @override
  String get boEmailTemplatesEmpty => 'Шаблонов пока нет.';

  @override
  String get boEmailNewTemplate => 'Новый шаблон';

  @override
  String get boEmailTemplateSubject => 'Тема';

  @override
  String get boEmailTemplateMessage => 'Сообщение';

  @override
  String get boEmailTemplateInsert => 'Вставить';

  @override
  String get boEmailTemplateInsertHint =>
      'Вставляется там, где курсор. Сведения, которых у книги нет, ничего не выводят.';

  @override
  String get boEmailVarBook => 'Книга';

  @override
  String get boEmailVarFile => 'Файл';

  @override
  String get boEmailVarOther => 'Другое';

  @override
  String get boEmailTemplatePreview => 'Предпросмотр';

  @override
  String get boEmailTemplatePreviewNone =>
      'Отправьте книгу один раз, чтобы увидеть предпросмотр шаблона с ней.';

  @override
  String boEmailTemplateAttached(String name) {
    return 'Вложение: $name';
  }

  @override
  String get boEmailTemplateBuiltIn =>
      'Встроенный. Изменить его может только администратор.';

  @override
  String get boEmailTemplateKindleNote =>
      'Kindle никогда не показывает шаблон. Он всегда получает тему «convert».';

  @override
  String get boEmailTemplateDelete => 'Удалить шаблон';

  @override
  String get boEmailTemplateDeleteBody =>
      'Устройства, которые его используют, вернутся к вашему основному шаблону.';

  @override
  String get boEmailTemplateRequired => 'Введите название и тему';

  @override
  String get boEmailHistoryEmpty => 'Пока ничего не отправлено.';

  @override
  String get boEmailHistoryAll => 'Все';

  @override
  String get boEmailHistoryEveryone => 'Все пользователи';

  @override
  String get boEmailStatusSent => 'Отправлено';

  @override
  String get boEmailStatusSending => 'Отправка';

  @override
  String boEmailStatusRetrying(int attempt) {
    return 'Повторная попытка ($attempt)';
  }

  @override
  String get boEmailStatusFailed => 'Не удалось';

  @override
  String boEmailTo(String name) {
    return 'Кому: $name';
  }

  @override
  String get boEmailResend => 'Отправить снова';

  @override
  String get boEmailResent => 'Отправка повторяется';

  @override
  String get boEmailForget => 'Убрать из истории';

  @override
  String get boEmailLoadMore => 'Загрузить ещё';

  @override
  String get boEmailUnknownBook => 'Удалённая книга';

  @override
  String get boEmailSendNoServer =>
      'На этом сервере пока не настроен почтовый сервер.';

  @override
  String get boEmailSendAskAdmin => 'Попросите администратора добавить его.';

  @override
  String get boEmailSendNoDevices =>
      'Добавьте устройство, на которое отправить эту книгу.';

  @override
  String get boEmailSendOptions => 'Параметры';

  @override
  String get boEmailSendFormatEach => 'Свой у каждого устройства';

  @override
  String get boEmailSendServer => 'Почтовый сервер';

  @override
  String get boEmailSendButton => 'Отправить';

  @override
  String boEmailSendGets(String format, String size) {
    return 'Получит $format · $size';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return 'Нет $format, получит $got';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindle не принимает $format по почте';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size, больше лимита Kindle в 50 МБ';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size, больше лимита Gmail в 25 МБ';
  }

  @override
  String get boEmailSendTextOnly =>
      'Получит EPUB только с текстом, без озвучки';

  @override
  String boEmailSendNarrated(String size) {
    return 'Получит копию с озвучкой · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return 'Отправка через $server';
  }

  @override
  String boEmailSendAccepted(String server) {
    return 'Отправлено через $server';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return 'Не отправлено: $error';
  }

  @override
  String get boEmailSendStillGoing =>
      'Отправка продолжается. Когда она завершится, придёт уведомление.';

  @override
  String get boEmailKindleOriginal =>
      'Kindle не может принять копию с озвучкой. Выберите «Только текст».';

  @override
  String get boEmailNoCopy => 'Не удалось сделать копию без озвучки.';

  @override
  String get boForgotLink => 'Забыли пароль?';

  @override
  String get boForgotTitle => 'Сброс пароля';

  @override
  String get boForgotBody =>
      'Введите адрес эл. почты вашего аккаунта, и сервер пришлёт ссылку для выбора нового пароля.';

  @override
  String get boForgotSend => 'Отправить ссылку';

  @override
  String get boForgotSent =>
      'Если этот адрес есть в аккаунте, ссылка уже в пути. Откройте её, выберите новый пароль, а затем войдите здесь.';

  @override
  String get boForgotNotSetUp =>
      'Этот сервер не настроен на отправку почты. Попросите ссылку для пароля у того, кто им управляет.';

  @override
  String get boForgotTooMany =>
      'Слишком много попыток. Подождите немного и попробуйте снова.';

  @override
  String get boActivityTitle => 'Активность чтения';

  @override
  String get boActivityPrivate => 'Скрывает свою активность чтения';

  @override
  String get boActivitySharesSummary =>
      'Делится сводкой. Видно, когда вы её просматриваете.';

  @override
  String get boActivitySharesDetails =>
      'Делится подробностями, включая книги. Видно, когда вы их просматриваете.';

  @override
  String get boActivityNotice => 'Этот человек видит, что вы это просмотрели.';

  @override
  String get boActivityNowPrivate =>
      'Этот человек больше не делится своей активностью чтения.';

  @override
  String get boActivityLoadFailed => 'Не удалось загрузить активность чтения.';

  @override
  String get boActivityEmpty => 'За этот период чтения нет';

  @override
  String get boActivityReadingTime => 'Время чтения';

  @override
  String get boActivitySessions => 'Сессии';

  @override
  String get boActivityActiveDays => 'Активные дни';

  @override
  String get boActivityStarted => 'Начато книг';

  @override
  String get boActivityFinished => 'Завершено книг';

  @override
  String get boActivityTrend => 'Чтение по дням';

  @override
  String get boActivitySources => 'Где читает';

  @override
  String get boActivityFormats => 'Форматы';

  @override
  String get boActivityGenres => 'Жанры';

  @override
  String get boActivityTopBooks => 'Самые читаемые';

  @override
  String get boActivityRecentBooks => 'Недавно прочитанное';

  @override
  String get boActivityTopAuthors => 'Лучшие авторы';

  @override
  String get boActivityTopGenres => 'Лучшие жанры';

  @override
  String get boActivityTopSeries => 'Лучшие серии';

  @override
  String get boActivityTopNarrators => 'Лучшие чтецы';

  @override
  String get boActivityUntitled => 'Книга без названия';

  @override
  String get boActivitySourceWeb => 'Веб-читалка';

  @override
  String get boActivitySourceIos => 'Приложение iOS';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'Приложение Android';

  @override
  String get boActivitySourceManual => 'Вручную';

  @override
  String get boActivitySourceUnknown => 'Неизвестно';

  @override
  String get boActivityGenreSciFi => 'Научная фантастика';

  @override
  String get boActivityGenreFantasy => 'Фэнтези';

  @override
  String get boActivityGenreMystery => 'Детективы и триллеры';

  @override
  String get boActivityGenreRomance => 'Романтика';

  @override
  String get boActivityGenreHorror => 'Ужасы';

  @override
  String get boActivityGenreHistory => 'История и биографии';

  @override
  String get boActivityGenreScience => 'Наука и технологии';

  @override
  String get boActivityGenreBusiness => 'Бизнес и экономика';

  @override
  String get boActivityGenreSelf => 'Саморазвитие';

  @override
  String get boActivityGenreSociety => 'Общество и культура';

  @override
  String get boActivityGenreChildren => 'Детское и юношеское';

  @override
  String get boActivityGenreComics => 'Комиксы и графические романы';

  @override
  String get boActivityGenrePoetry => 'Поэзия';

  @override
  String get boActivityGenreOther => 'Другое';

  @override
  String boActivityDays(int count) {
    return '$count дн.';
  }

  @override
  String boActivityMinutes(int count) {
    return '$count мин';
  }

  @override
  String boActivityHours(double count) {
    return '$count ч';
  }

  @override
  String get loginBoKeyOrLink => 'Ключ API или волшебная ссылка';

  @override
  String get loginBoKeyOrLinkDescription =>
      'Войдите с ключом API из BookOrbit или по волшебной ссылке, либо вставьте ссылку для пароля, чтобы задать пароль.';

  @override
  String get boPermLibraryMergeBooks => 'Объединять и связывать книги';

  @override
  String get boPermLibraryGenerateReadAloud =>
      'Создавать книги для чтения вместе с аудио';

  @override
  String get boPermLibraryGenerateStoryGuide => 'Build story guides';

  @override
  String get boPermDiscoverExternal => 'Discover books beyond the library';

  @override
  String get boPermApiKeys => 'Создавать ключи API';

  @override
  String get boAdminApiKeysSubtitle =>
      'Разрешить ключи на этом сервере и ограничить срок их действия';

  @override
  String get boAccountApiKeysSubtitle =>
      'Ключи, которые входят без вашего пароля';

  @override
  String get boAccountKeySession => 'Вход с ключом API';

  @override
  String get boAccountKeySessionSubtitle =>
      'Чтобы изменить пароль или ключи, сначала нужно войти по паролю';

  @override
  String get boAccountKeyReadOnly =>
      'Этот ключ только для чтения, поэтому ничего из вашего не сохраняется на сервере';

  @override
  String get boUserApiKeysSubtitle =>
      'Выдайте ключ, с которым этот человек входит в Absorb, или отзовите его ключ';

  @override
  String get boApiKeysTitle => 'Ключи API';

  @override
  String boApiKeysForUser(String name) {
    return 'Ключи API для $name';
  }

  @override
  String get boApiKeysIntro =>
      'Ключ входит без вашего пароля, для скрипта или другого Absorb. Он может не больше, чем вы, и его можно ограничить ещё сильнее.';

  @override
  String boApiKeysIntroAdmin(String name) {
    return 'Ключ входит как $name без пароля. Он может не больше, чем этот человек, и работает от его имени.';
  }

  @override
  String get boApiKeysDisabled => 'Ключи API на этом сервере отключены';

  @override
  String get boApiKeysNoPermission =>
      'Вашему аккаунту не разрешено создавать ключи API. Администратор может выдать это право или создать ключ для вас.';

  @override
  String boApiKeysLimit(int count) {
    return 'У человека может быть не более $count активных ключей. Отзовите один, чтобы освободить место.';
  }

  @override
  String get boApiKeysEmpty => 'Ключей API пока нет';

  @override
  String get boApiKeyCreate => 'Новый ключ';

  @override
  String get boApiKeyIssue => 'Выдать ключ';

  @override
  String boApiKeyIssueFor(String name) {
    return 'Выдать ключ для $name';
  }

  @override
  String get boApiKeyCreateHint =>
      'Ключ показывается один раз, сразу после создания.';

  @override
  String get boApiKeyName => 'Название';

  @override
  String get boApiKeyNameHint => 'Для чего этот ключ?';

  @override
  String get boApiKeyAccess => 'Доступ';

  @override
  String get boApiKeyAccessRead => 'Чтение';

  @override
  String get boApiKeyAccessWrite => 'Чтение и запись';

  @override
  String get boApiKeyAccessReadHint =>
      'Может смотреть, но ничего не менять. Absorb не может сохранять прогресс с ключом для чтения.';

  @override
  String get boApiKeyAccessWriteHint =>
      'То, что нужно Absorb для сохранения прогресса, закладок и настроек.';

  @override
  String get boApiKeyExpires => 'Срок действия';

  @override
  String get boApiKeyExpiryNever => 'Бессрочно';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count дн.';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return 'Этот сервер ограничивает ключи $count днями.';
  }

  @override
  String get boApiKeyAdmin => 'Доступ администратора';

  @override
  String get boApiKeyAdminHint =>
      'Ключ может всё, что может администратор. Его нельзя ограничить библиотеками.';

  @override
  String get boApiKeyPermissions => 'Разрешения';

  @override
  String get boApiKeyPermissionsHint =>
      'Выберите, что может использовать ключ. Без них он всё равно может читать библиотеки и личные данные.';

  @override
  String get boApiKeyAdminHasAll =>
      'У ключа администратора есть все разрешения.';

  @override
  String get boApiKeyNoGrantable =>
      'У аккаунта нет разрешений, которые мог бы нести ключ.';

  @override
  String get boApiKeyLibraries => 'Библиотеки';

  @override
  String get boApiKeyAllLibraries => 'Все библиотеки';

  @override
  String get boApiKeyRename => 'Переименовать';

  @override
  String get boApiKeyRegenerate => 'Создать заново';

  @override
  String get boApiKeyRegenerateTitle => 'Создать этот ключ заново?';

  @override
  String boApiKeyRegenerateBody(String name) {
    return 'У «$name» будет новый секрет, а старый сразу перестанет работать. Всё, что использует старый, придётся обновить.';
  }

  @override
  String get boApiKeyRevoke => 'Отозвать';

  @override
  String get boApiKeyRevokeTitle => 'Отозвать этот ключ?';

  @override
  String boApiKeyRevokeBody(String name) {
    return '«$name» сразу перестанет работать. Всё, что вошло с ним, выйдет из аккаунта.';
  }

  @override
  String get boApiKeyRevoked => 'Ключ отозван';

  @override
  String get boApiKeyRevokeAll => 'Отозвать все';

  @override
  String get boApiKeyRevokeAllTitle => 'Отозвать все ключи?';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return 'Ключей, которые сразу перестанут работать: $count. Всё, что вошло с ними, выйдет из аккаунта.';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return 'Ключей отозвано: $count';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return 'Отозван $date';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return 'Срок истёк $date';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return 'Скоро истекает, $date';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return 'Истекает $date';
  }

  @override
  String get boApiKeyNeverExpires => 'Бессрочный';

  @override
  String get boApiKeyNeverUsed => 'Не использовался';

  @override
  String boApiKeyLastUsed(String date) {
    return 'Последнее использование: $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return 'Последнее использование: $date, с $ip';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return 'Только: $names';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return 'Выдал: $name';
  }

  @override
  String get boApiKeyAdminBadge => 'Админ';

  @override
  String get boApiKeyExpiringBadge => 'Истекает';

  @override
  String get boApiKeyExpiredBadge => 'Истёк';

  @override
  String get boApiKeyRevokedBadge => 'Отозван';

  @override
  String get boApiKeyRevealHint =>
      'Скопируйте его сейчас или отправьте на другое устройство. Повторно он не показывается.';

  @override
  String get boApiKeyCopy => 'Скопировать ключ';

  @override
  String get boApiKeyCopied => 'Ключ скопирован';

  @override
  String get boApiKeySignInElsewhere => 'Войти на другом устройстве';

  @override
  String get boApiKeyRevealWarning =>
      'Ключ показывается только один раз. Если он потерян, создайте его заново.';

  @override
  String boApiKeyShareDescription(String username) {
    return 'Откройте эту ссылку или отсканируйте QR-код на другом устройстве, чтобы войти в Absorb как $username с этим ключом.';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return 'Любой, у кого есть эта ссылка, может использовать ключ «$name», пока он не отозван.';
  }

  @override
  String get boApiKeyErrorExpiryCap => 'Этот срок больше, чем разрешает сервер';

  @override
  String get boApiKeyErrorOwner =>
      'Сейчас этот аккаунт не может иметь ключи: он приостановлен или ему не разрешено их создавать';

  @override
  String get boApiKeyErrorAdminLibraries =>
      'Ключ администратора нельзя ограничить библиотеками';

  @override
  String get boApiKeyErrorScope =>
      'Ключ запросил больше, чем есть у его владельца';

  @override
  String get boApiKeyErrorKeySession =>
      'Ключами нельзя управлять из сессии, в которую вошли с ключом';

  @override
  String get boPasswordSessionTitle => 'Войдите, чтобы продолжить';

  @override
  String get boPasswordSessionBody =>
      'BookOrbit не позволяет делать это с ключом API. Войдите один раз, и Absorb запомнит это на будущее.';

  @override
  String get boPasswordSessionSignIn => 'Войти';

  @override
  String boPasswordSessionWith(String provider) {
    return 'Войти через $provider';
  }

  @override
  String get boPasswordSessionWrongPassword => 'Этот пароль не подошёл';

  @override
  String get boPasswordSessionOtherAccount => 'Это другой аккаунт';

  @override
  String get boPasswordSessionFailed => 'Не удалось войти';

  @override
  String get boPasswordSessionNoMethods =>
      'На этом сервере нет пароля или единого входа для входа';

  @override
  String get boPasswordSessionUsed => 'Используется ваш вход по паролю';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return 'Используется ваш вход через $provider';
  }

  @override
  String get boPasswordSessionNeeded => 'Для этого нужен вход по паролю';

  @override
  String get coverNotSavedYet =>
      'Нажмите «Сохранить», чтобы использовать эту обложку';

  @override
  String get boApiKeySettingsSaved => 'Настройки ключей API сохранены';

  @override
  String get boApiKeySettingsIntro =>
      'Это относится ко всем ключам на сервере.';

  @override
  String get boApiKeySettingsEnabled => 'Разрешить ключи API';

  @override
  String get boApiKeySettingsEnabledHint =>
      'Если выключить, все ключи перестанут приниматься, но не будут отозваны, а новые создавать нельзя';

  @override
  String get boApiKeySettingsMaxLifetime => 'Максимальный срок';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      'Новые и созданные заново ключи не могут действовать дольше этого срока. У существующих срок остаётся прежним.';

  @override
  String get boApiKeySettingsNoLimit => 'Без ограничения';

  @override
  String get boApiKeySettingsCustom => 'Другой';

  @override
  String get boApiKeySettingsCustomDays => 'Дней';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return 'От 1 до $max дней';
  }

  @override
  String get boUserKeyLink => 'Ссылка для входа с ключом API';

  @override
  String get boUserKeyLinkSubtitle =>
      'Создаёт ключ со всем, что есть у этого человека, и показывает QR-код для входа в Absorb';

  @override
  String get boApiKeyLinkName => 'Вход в Absorb';

  @override
  String boApiKeyLinkFor(String name) {
    return 'Ссылка для входа: $name';
  }

  @override
  String get tvSignInTitle => 'Вход с телефона';

  @override
  String get tvSignInStep1 => 'Наведите камеру телефона на этот код';

  @override
  String get tvSignInStep2 => 'Нажмите «Open in Absorb», затем «Войти на ТВ»';

  @override
  String get tvSignInNeedsPhone =>
      'В Absorb на телефоне нужно войти в аккаунт, а телефон должен быть в той же сети Wi-Fi, что и этот телевизор.';

  @override
  String get tvSignInHere => 'Войти на телевизоре';

  @override
  String get tvSignInNoNetwork =>
      'Этот телевизор не подключён к сети. Подключите его к Wi-Fi, чтобы войти с телефона.';

  @override
  String get tvSignInRetry => 'Повторить';

  @override
  String get tvHomeEmpty =>
      'Продолжать пока нечего. Найдите что-нибудь в «Библиотеке» или через поиск, и оно появится здесь.';

  @override
  String get signInTvTitle => 'Вход на телевизоре';

  @override
  String get signInTvKeyNote =>
      'Телевизор получает собственный ключ API с названием Absorb TV. Позже его можно удалить в разделе «Ключи API».';

  @override
  String get signInTvPasswordNote =>
      'Введите пароль, чтобы войти на телевизоре. Он отправляется прямо на телевизор и не сохраняется на этом телефоне.';

  @override
  String get signInTvSameKeyNote =>
      'The TV signs in with the same key as this phone.';

  @override
  String get signInTvButton => 'Войти на ТВ';

  @override
  String get signInTvDone => 'На телевизоре выполнен вход';

  @override
  String get signInTvNotSignedIn =>
      'Сначала войдите на этом телефоне, затем снова отсканируйте код на телевизоре.';

  @override
  String get signInTvRefused =>
      'Телевизор отклонил это. Снова отсканируйте код на телевизоре.';

  @override
  String get signInTvBusy => 'Телевизор уже выполняет вход';

  @override
  String get signInTvNoAnswer => 'Телевизор не ответил';

  @override
  String get signInTvUnreachable =>
      'Не удаётся связаться с телевизором. Проверьте, что телефон в той же сети Wi-Fi.';

  @override
  String get signInTvFailed => 'Телевизору не удалось войти';

  @override
  String get signInTvKeyFailed => 'Не удалось создать ключ для телевизора';

  @override
  String get signInTvKeyName => 'Absorb TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server, $username';
  }

  @override
  String get tvHome => 'Главная';

  @override
  String get tvLibrary => 'Библиотека';

  @override
  String get tvSearch => 'Поиск';

  @override
  String get tvLibraries => 'Библиотеки';

  @override
  String get tvSortAdded => 'Недавно добавленные';

  @override
  String get tvSortTitle => 'Название';

  @override
  String get tvSortAuthor => 'Автор';

  @override
  String get tvSortListened => 'Недавно прослушанные';

  @override
  String get tvNothingHere => 'Здесь ничего нет';

  @override
  String get tvSearchHint => 'Поиск по этой библиотеке';

  @override
  String get tvPlay => 'Воспроизвести';

  @override
  String get tvContinue => 'Продолжить';

  @override
  String get tvNoAudio => 'Нет звука';

  @override
  String get tvSignedInAs => 'Вход выполнен';

  @override
  String get tvSignOut => 'Выйти';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count книги',
      many: '$count книг',
      few: '$count книги',
      one: '$count книга',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => 'Удерживайте OK, чтобы открыть';

  @override
  String get tvStartOver => 'Начать заново';

  @override
  String get tvFinished => 'Завершено';

  @override
  String tvNarratedBy(String name) {
    return 'Читает: $name';
  }

  @override
  String tvTimeLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get tvNightMode => 'Ночной режим';

  @override
  String get tvAccounts => 'Аккаунты';

  @override
  String get tvLayoutHint =>
      'Удерживайте OK, чтобы взять кнопку, перемещайте её вверх и вниз, затем нажмите OK, чтобы положить';

  @override
  String get tvRead => 'Читать';

  @override
  String get tvOpenInReader => 'Open in reader';

  @override
  String get tvRefreshed => 'Синхронизировано с сервером';

  @override
  String get tvStop => 'Стоп';

  @override
  String tvSignOutQuestion(String name) {
    return 'Выйти из аккаунта $name на этом телевизоре?';
  }

  @override
  String get tvBooks => 'Книги';

  @override
  String get tvLists => 'Списки';

  @override
  String get tvMoreInSeries => 'Ещё в серии';

  @override
  String get tvPlayback => 'Воспроизведение';

  @override
  String tvSkipBack(int seconds) {
    return 'Назад $seconds с';
  }

  @override
  String tvSkipForward(int seconds) {
    return 'Вперёд $seconds с';
  }

  @override
  String get tvSleep => 'Сон';

  @override
  String get tvRewindOff => 'Без перемотки при возобновлении';

  @override
  String get tvAutoSleepOn => 'Автоматический таймер сна включён';

  @override
  String get tvAutoSleepOff => 'Автоматический таймер сна выключен';

  @override
  String get tvAutoNightOff => 'Без ночного режима с таймером сна';

  @override
  String get tvAutoNightHint =>
      'Если работает таймер сна, ночной режим включается, когда пульт не двигали столько времени.';

  @override
  String tvDefaultSpeed(String speed) {
    return 'Скорость ${speed}x для новых книг';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return 'Перемотка на $seconds с при возобновлении';
  }

  @override
  String tvSleepDefault(int minutes) {
    return 'Таймер сна: $minutes мин';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return 'С $time';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return 'До $time';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return 'Ночной режим через $minutes мин';
  }

  @override
  String get tvLoginTitle => 'Вход на этом телевизоре';

  @override
  String get tvLoginServerHint => 'Адрес сервера, например 192.168.1.10:13378';

  @override
  String get tvLoginUsername => 'Имя пользователя';

  @override
  String get tvLoginFillIn => 'Введите адрес сервера и имя пользователя';

  @override
  String tvPodcastCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подкаста',
      many: '$count подкастов',
      few: '$count подкаста',
      one: '$count подкаст',
    );
    return '$_temp0';
  }

  @override
  String get tvPodcastDetails => 'Сведения о подкасте';

  @override
  String get settingsGroupSpeed => 'Скорость';

  @override
  String get settingsGroupSkipping => 'Перемотка';

  @override
  String get settingsGroupRewind => 'Перемотка при возобновлении';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x, назад $back с, вперёд $forward с';
  }

  @override
  String get settingsGroupApp => 'Приложение';

  @override
  String get settingsGroupLook => 'Внешний вид';

  @override
  String get settingsGroupColor => 'Цвет';

  @override
  String get settingsGroupCoversAndText => 'Обложки и текст';

  @override
  String get settingsGroupGoals => 'Цели';

  @override
  String get settingsGroupCharts => 'Графики';

  @override
  String get settingsGroupPlayer => 'Плеер';

  @override
  String get settingsGroupQueue => 'Очередь';

  @override
  String get settingsGroupLockScreen => 'Уведомление и экран блокировки';

  @override
  String get settingsGroupSorting => 'Сортировка';

  @override
  String get settingsGroupSleepTriggers => 'Встряхивание и кнопки';

  @override
  String get settingsGroupSleepEnd => 'Когда таймер заканчивается';

  @override
  String get settingsGroupSleepSchedule => 'Расписание';

  @override
  String get settingsGroupDownloading => 'Скачивание';

  @override
  String get settingsGroupAutoDownloads => 'Автоматические загрузки';

  @override
  String get settingsGroupStorage => 'Хранилище';

  @override
  String get settingsGroupBrowsing => 'Просмотр';

  @override
  String get settingsGroupBadges => 'Значки и кнопки';

  @override
  String get settingsGroupLibraries => 'Библиотеки';

  @override
  String get settingsGroupHelp => 'Помощь';

  @override
  String get settingsGroupContact => 'Связь';

  @override
  String get settingsGroupLogs => 'Журналы';

  @override
  String get settingsGroupConnection => 'Подключение';

  @override
  String get settingsGroupTools => 'Инструменты';

  @override
  String get trueCoverColorsLabel => 'Точные цвета обложек';

  @override
  String get trueCoverColorsSubtitle =>
      'Держать цвет каждой книги ближе к её обложке, не смягчая его';

  @override
  String get sectionGeneral => 'Общие';

  @override
  String get settingsGroupGlow => 'Свечение';

  @override
  String get settingsGroupStyle => 'Стиль';

  @override
  String get settingsGroupPlayerCard => 'Карточка плеера';

  @override
  String get settingsClassicWording => 'Классические названия';

  @override
  String get settingsClassicWordingOnSubtitle =>
      'Используются «Play», «Now Playing», «Finished»';

  @override
  String get settingsClassicWordingOffSubtitle =>
      'Используются «Поглощение» и «Полностью Поглощено»';

  @override
  String get settingsLockRotation => 'Блокировка поворота';

  @override
  String get settingsLockRotationOnSubtitle =>
      'Экран остаётся в портретной ориентации';

  @override
  String get settingsLockRotationOffSubtitle =>
      'Экран поворачивается вместе с устройством';

  @override
  String get settingsDuckInterruptions => 'Приглушать короткие прерывания';

  @override
  String get settingsDuckInterruptionsOnSubtitle =>
      'Уведомления и подсказки уменьшают громкость, а не ставят на паузу';

  @override
  String get settingsDuckInterruptionsOffSubtitle =>
      'Уведомления и подсказки ставят воспроизведение на паузу';

  @override
  String get settingsAutoDownloadSeries => 'Автозагрузка серий';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle =>
      'Если начать книгу из серии, следующие книги будут скачаны';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle =>
      'Включайте загрузку серии сами в меню серии';

  @override
  String get settingsAutoDownloadShows => 'Auto-download podcasts';

  @override
  String get settingsAutoDownloadShowsOnSubtitle =>
      'Starting an episode keeps that podcast\'s next episodes downloaded';

  @override
  String get settingsAutoDownloadShowsOffSubtitle =>
      'Turn on downloads yourself from each podcast\'s episode list';

  @override
  String get backgroundLabel => 'Фон';

  @override
  String get expressiveShapesLabel => 'Выразительные формы';

  @override
  String get expressiveShapesOnSubtitle =>
      'Более круглые формы, которые сжимаются при нажатии';

  @override
  String get expressiveShapesOffSubtitle => 'Обычные кнопки и формы';

  @override
  String get backgroundPlain => 'Простой';

  @override
  String get glowStrengthLabel => 'Сила свечения';

  @override
  String get appColorLabel => 'Цвет приложения';

  @override
  String get appColorSoftCover => 'Мягкий цвет обложки';

  @override
  String get appColorTrueCover => 'Точный цвет обложки';

  @override
  String get appColorMine => 'Мой цвет';

  @override
  String get appColorSoftCoverDescription =>
      'Следует обложке играющей книги, приглушённо';

  @override
  String get appColorTrueCoverDescription =>
      'Следует обложке играющей книги, близко к её настоящему цвету';

  @override
  String get appColorMineDescription =>
      'Один выбранный вами цвет, что бы ни играло';

  @override
  String get appColorCover => 'Обложка';

  @override
  String get appColorCoverDescription =>
      'Следует за обложкой играющей книги. Сила тона задаёт, сколько её цвета видно';

  @override
  String get bookDockJoinTitle => 'Новая книга или уже имеющаяся?';

  @override
  String get bookDockJoinHint =>
      'При добавлении к имеющейся книге этот файл помещается в её папку как ещё один формат.';

  @override
  String get bookDockJoinNewBook => 'Добавить как новую книгу';

  @override
  String get bookDockJoinSameIsbn => 'Тот же ISBN';

  @override
  String get bookDockJoinSameTitle => 'То же название и автор';

  @override
  String get bookDockJoinLooksSame => 'Похоже на ту же книгу';

  @override
  String bookDockJoinSearch(String library) {
    return 'Искать в $library';
  }

  @override
  String get bookDockJoinSearchFailed =>
      'Не удалось выполнить поиск в этой библиотеке';

  @override
  String get bookDockJoinNoMatch => 'Подходящих книг нет';

  @override
  String bookDockJoined(String title) {
    return 'Добавлено к «$title» как ещё один формат';
  }

  @override
  String get breqHoldForReview => 'Придержать для проверки';

  @override
  String get breqHoldForReviewHint =>
      'Ждать вашей проверки вместо отправки сразу в библиотеку';

  @override
  String get breqGrabbedHeld =>
      'Загрузка началась. Она дождётся вашей проверки';

  @override
  String get boSettingsSaved => 'Настройки сохранены';

  @override
  String get boDestinationNone => 'Нет';

  @override
  String get boDestinationPick => 'Выберите библиотеку';

  @override
  String get boReqSettingsTitle => 'Настройки запросов';

  @override
  String get boReqSettingsSubtitle =>
      'Скачивание, проверка и куда попадают запросы';

  @override
  String get boReqAutoSection => 'Скачивание без вопросов';

  @override
  String get boReqAutoGrab => 'Скачивать без вопросов';

  @override
  String get boReqAutoGrabHint =>
      'Одобренный запрос получает лучшую раздачу, которую найдёт BookOrbit, без чьего-либо выбора';

  @override
  String boReqAutoGrabScore(int score) {
    return 'Наименьшая оценка для скачивания: $score';
  }

  @override
  String get boReqAutoRetry =>
      'Пробовать следующую раздачу, если одна не удалась';

  @override
  String boReqAttempts(int count) {
    return 'Попыток на каждый запрос: $count';
  }

  @override
  String get boReqSearchSection => 'Повторный поиск';

  @override
  String get boReqAutoSearch => 'Продолжать искать, если ничего не найдено';

  @override
  String get boReqAutoSearchHint =>
      'Работает только при включённом «Скачивать без вопросов»';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours часа',
      many: '$hours часов',
      few: '$hours часа',
      one: '$hours час',
    );
    return 'Искать снова раз в $_temp0';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days дня',
      many: '$days дней',
      few: '$days дня',
      one: '$days день',
    );
    return 'Прекратить поиск через $_temp0';
  }

  @override
  String get boReqVerifySection => 'Проверка загрузки';

  @override
  String get boReqVerify => 'Сверять загрузки с запросом';

  @override
  String get boReqVerifyHint =>
      'Плохое совпадение ждёт в Book Dock вместо попадания в библиотеку';

  @override
  String boReqVerifyThreshold(int percent) {
    return 'Нужное совпадение для добавления: $percent%';
  }

  @override
  String get boReqFormatsSection => 'Загрузка с несколькими форматами';

  @override
  String get boReqFormatsAll => 'Оставить все форматы';

  @override
  String get boReqFormatsPreferred => 'Оставить только предпочитаемый формат';

  @override
  String get boReqDestSection => 'Куда попадают запросы';

  @override
  String get boReqDestHint =>
      'Используется, если для запроса никто не выбрал библиотеку';

  @override
  String get boReqDestEbooks => 'E-book';

  @override
  String get boReqDestAudiobooks => 'Аудиокниги';

  @override
  String get boReqProfilesNote =>
      'Профили раздач настраиваются на веб-странице BookOrbit.';

  @override
  String get boDockSettingsTitle => 'Настройки Book Dock';

  @override
  String get boDockSettingsSubtitle =>
      'Что происходит с файлом, когда он попадает в Book Dock';

  @override
  String get boDockPaused => 'Приостановить Book Dock';

  @override
  String get boDockPausedHint =>
      'Останавливает приём и добавление файлов, пока вы это не выключите';

  @override
  String get boDockFolder => 'Папка на сервере';

  @override
  String get boDockLookUp => 'Искать сведения в интернете';

  @override
  String get boDockLookUpHint => 'Ищет сведения о файле, когда он поступает';

  @override
  String get boDockAutoSection => 'Добавление в библиотеку без вопросов';

  @override
  String get boDockAutoFile => 'Добавлять хорошие совпадения без вопросов';

  @override
  String get boDockAutoFileHint =>
      'Если выключено, каждый файл ждёт в Book Dock, пока вы его не добавите';

  @override
  String boDockAutoThreshold(int percent) {
    return 'Нужное совпадение: $percent%';
  }

  @override
  String get boDockAutoLibrary => 'Библиотека для файлов без назначения';

  @override
  String get boDockAutoLibraryNone => 'Нет, они ждут вас';

  @override
  String get boDockModeSection => 'Какие сведения использовать';

  @override
  String get boDockModeSafe =>
      'Сначала найденные сведения, для остального собственные сведения файла';

  @override
  String get boDockModeFound => 'Только сведения, найденные в интернете';

  @override
  String get boDockModeFile => 'Только собственные сведения файла';

  @override
  String get boDockModeFileHint =>
      'Добавляет каждый готовый файл, каким бы ни было совпадение';

  @override
  String get boDockUnsortedSection => 'Файлы без библиотеки';

  @override
  String get boDockAutoJoin => 'Добавлять к подходящей книге';

  @override
  String get boDockAutoJoinHint =>
      'Только если у них общий ISBN, ASIN или ID поставщика. Одних названия и автора недостаточно.';

  @override
  String get boDockKeepOriginal => 'Оставлять исходный файл';

  @override
  String get boDockKeepOriginalHint =>
      'Оставляет файл в папке Book Dock, для клиента загрузок, который всё ещё его раздаёт';

  @override
  String get upcomingReleasesBulkRescanDates => 'Перепроверить даты';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Проверено $count даты',
      many: 'Проверено $count дат',
      few: 'Проверено $count даты',
      one: 'Проверена $count дата',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return 'Не удалось: $count';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => 'Добавить в скорые';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count добавлено в скорые выходы',
      many: '$count добавлено в скорые выходы',
      few: '$count добавлены в скорые выходы',
      one: '$count добавлена в скорые выходы',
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
  String get deleteFinishedElsewhere => 'Также когда завершено в другом месте';

  @override
  String get deleteFinishedElsewhereSubtitle =>
      'Удалять загрузку, если она была завершена в вебе или на другом устройстве';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Удалено $count загрузки, завершённые в другом месте',
      many: 'Удалено $count загрузок, завершённых в другом месте',
      few: 'Удалено $count загрузки, завершённые в другом месте',
      one: 'Удалена $count загрузка, завершённая в другом месте',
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
