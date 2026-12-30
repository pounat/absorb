// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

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
  String get online => 'オンライン';

  @override
  String get offline => 'オフライン';

  @override
  String get stillOffline => 'オフラインのままです。タップして再試行してください。';

  @override
  String get retry => '再試行';

  @override
  String get listsNone => 'コレクションやプレイリストはありません';

  @override
  String get listsNoneHint =>
      'コレクションやプレイリストはAudiobookshelfサーバー上で作成すると、ここに表示されます。';

  @override
  String get listsLoadFailed => 'リストを読み込めませんでした';

  @override
  String get listsLoadFailedHint => 'Absorbがサーバーに接続してコレクションとプレイリストを取得できませんでした。';

  @override
  String get listsNoneBookOrbit => 'コレクションやSmart Scopeはありません';

  @override
  String get listsNoneHintBookOrbit =>
      'コレクションやSmart ScopeはBookOrbitサーバー上で作成すると、ここに表示されます。';

  @override
  String get listsLoadFailedHintBookOrbit =>
      'Absorbがサーバーに接続してコレクションとSmart Scopeを取得できませんでした。';

  @override
  String get cancel => 'キャンセル';

  @override
  String get delete => '削除';

  @override
  String get remove => '削除';

  @override
  String get save => '保存';

  @override
  String get done => '完了';

  @override
  String get edit => '編集';

  @override
  String get search => '検索';

  @override
  String get apply => '適用';

  @override
  String get enable => '有効にする';

  @override
  String get clear => 'クリア';

  @override
  String get off => 'オフ';

  @override
  String get disabled => '無効';

  @override
  String get later => '後で';

  @override
  String get whatsNewTitle => 'Absorbがアップデートされました';

  @override
  String whatsNewContent(String version) {
    return '現在のバージョンは$versionです。';
  }

  @override
  String get whatsNewButton => '新機能を見る';

  @override
  String get whatsNewKeepShowing => 'アップデートのたびに表示する';

  @override
  String get whatsNewKeepShowingHint => '設定からいつでもオンに戻せます';

  @override
  String get settingsWhatsNew => 'アップデート後に新機能を表示';

  @override
  String get settingsWhatsNewSubtitle =>
      'Absorbのアップデート後に、リリースノートへのリンクをポップアップ表示します';

  @override
  String get gotIt => '了解';

  @override
  String get betaLoggingTitle => 'ログがオンです';

  @override
  String get betaLoggingContent =>
      'これはベータ版であるため、Absorbは問題の追跡に役立つログを保持します。共有しない限り、ログはこのデバイスに保存されます。\n\n設定の「問題とサポート」からログを送信したりオフにしたりできます。オフにした場合、以降のベータ版でもオフのままになります。';

  @override
  String get preview => 'プレビュー';

  @override
  String get or => 'または';

  @override
  String get file => 'ファイル';

  @override
  String get more => 'その他';

  @override
  String get unknown => '不明';

  @override
  String get untitled => 'タイトルなし';

  @override
  String get noThanks => 'いいえ';

  @override
  String get stay => '残る';

  @override
  String get homeTitle => 'ホーム';

  @override
  String get continueListening => '再生を再開';

  @override
  String get continueReading => '読み続ける';

  @override
  String get continueSeries => 'シリーズを続ける';

  @override
  String get recentlyAdded => '最近の追加';

  @override
  String get listenAgain => 'もう一度聴く';

  @override
  String get discover => '見つける';

  @override
  String get newEpisodes => '新しいエピソード';

  @override
  String get downloads => 'ダウンロード';

  @override
  String get noDownloadedBooks => 'ダウンロード済みのブックはありません';

  @override
  String get yourLibraryIsEmpty => 'ライブラリは空です';

  @override
  String get downloadBooksWhileOnline => 'オンライン中にブックをダウンロードするとオフラインで再生できます';

  @override
  String get customizeHome => 'ホームをカスタマイズ';

  @override
  String get dragToReorderTapEye => 'ドラッグして並べ替え、目のアイコンをタップして表示/非表示を切り替え';

  @override
  String get loginTagline => 'Absorbをはじめよう';

  @override
  String get loginConnectToServer => 'サーバーに接続';

  @override
  String get loginServerAddress => 'サーバーアドレス';

  @override
  String get loginServerHint => 'my.server.com';

  @override
  String get loginServerHelper => 'IP:ポート形式も使えます（例: 192.168.1.5:13378）';

  @override
  String get loginCouldNotReachServer => 'サーバーに接続できませんでした';

  @override
  String get loginAdvanced => '詳細設定';

  @override
  String get loginCustomHttpHeaders => 'カスタムHTTPヘッダー';

  @override
  String get loginCustomHeadersDescription =>
      '追加のヘッダーが必要なCloudflareトンネルやリバースプロキシ向けです。サーバーURLを入力する前にヘッダーを追加してください。';

  @override
  String get loginHeaderName => 'ヘッダー名';

  @override
  String get loginHeaderValue => '値';

  @override
  String get loginAddHeader => 'ヘッダーを追加';

  @override
  String get loginSelfSignedCertificates => '自己署名証明書';

  @override
  String get loginTrustAllCertificates => 'すべての証明書を信頼する（自己署名/カスタムCA環境向け）';

  @override
  String get loginApiKey => 'APIキー';

  @override
  String get loginApiKeyDescription =>
      'ユーザー名とパスワードの代わりに、管理者が生成したAPIキーを使用します。アカウントのトークン更新に失敗する場合に便利です。';

  @override
  String get loginWaitingForSso => 'SSOを待機中…';

  @override
  String get loginRedirectUri => 'リダイレクトURI: absorb://oauth';

  @override
  String get loginOrSignInManually => 'または手動でログイン';

  @override
  String get loginUsername => 'ユーザー名';

  @override
  String get loginUsernameRequired => 'ユーザー名を入力してください';

  @override
  String get loginPassword => 'パスワード';

  @override
  String get loginSignIn => 'ログイン';

  @override
  String loginSignInAs(String username) {
    return '$usernameとしてログインしますか？';
  }

  @override
  String get loginSignInToServer => 'このサーバーにログインしますか？';

  @override
  String loginSignedInAs(String username) {
    return '$usernameとしてログイン中';
  }

  @override
  String get adminCreateSetupFile => 'ログインを共有';

  @override
  String adminSetupFileDescription(String username) {
    return 'Absorbアプリでのみ使える$username用のプライベートログインリンクを作成します。';
  }

  @override
  String get adminSetupFileServerUrl => '新しいユーザーが使用するサーバーURL';

  @override
  String get adminSetupFileNoteWithHeaders =>
      'サーバーに接続できるよう、専用のAPIキーとカスタムヘッダーが含まれます。このリンクはパスワードと同様に慎重に扱ってください。';

  @override
  String get adminSetupFileNote => '専用のAPIキーが含まれます。このリンクはパスワードと同様に慎重に扱ってください。';

  @override
  String get adminSetupFileCreate => 'リンクを作成';

  @override
  String get adminSetupFileSaveTitle => 'セットアップファイルを保存';

  @override
  String get adminSetupFileKeyError => 'このユーザーのAPIキーを作成できませんでした';

  @override
  String adminSetupFileSaved(String username) {
    return '$username用のセットアップファイルを保存しました';
  }

  @override
  String adminSetupFileFailed(String error) {
    return 'ログイン情報の作成に失敗しました: $error';
  }

  @override
  String get setupLinkShareTitle => 'ログインを共有';

  @override
  String setupLinkShareDescription(String username) {
    return '$usernameとしてログインできるよう、このプライベートリンクを送信するかQRコードをスキャンしてもらってください。';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return 'このリンクを知っている人は誰でも$usernameとしてログインできます。パスワードと同様に慎重に扱ってください。';
  }

  @override
  String get setupLinkShare => 'リンクを共有';

  @override
  String get setupLinkCopy => 'リンクをコピー';

  @override
  String get setupLinkCopied => 'ログインリンクをコピーしました';

  @override
  String get setupLinkSaveFile => 'セットアップファイルを保存';

  @override
  String get setupLinkQrError =>
      'このセットアップリンクはQRコードにするには大きすぎます。代わりにリンクを共有してください。';

  @override
  String setupLinkShareSubject(String username) {
    return '$username用のAbsorbログイン';
  }

  @override
  String get setupLinkConfirmTitle => 'このリンクでログインしますか？';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return '$usernameとして$serverにログインしますか？このリンクの送信元を信頼できる場合のみ続行してください。';
  }

  @override
  String get setupLinkInvalid => 'このログインリンクは無効か不完全です';

  @override
  String get setupLinkSigningIn => 'ログインリンクを確認中…';

  @override
  String get loginPlayDownloads => 'ダウンロードを再生';

  @override
  String signedOutDownloadsNote(String username) {
    return '現在ログアウトしています。ここで再生した内容は、再度ログインすると$usernameに同期されます。';
  }

  @override
  String get loginPasteLink => 'ログインリンクを貼り付け';

  @override
  String get loginPasteLinkHelp =>
      '受け取った完全なログインリンクを貼り付けてください。パスワードと同様に慎重に扱ってください。';

  @override
  String get loginFailed => 'ログインに失敗しました';

  @override
  String get loginSsoFailed => 'SSOログインに失敗したか、キャンセルされました';

  @override
  String get loginSsoAuthFailed => 'SSO認証に失敗しました。もう一度お試しください。';

  @override
  String get loginRestoreFromBackup => 'インポート';

  @override
  String get loginInvalidBackupFile => '無効なバックアップファイルです';

  @override
  String get loginRestoreBackupTitle => 'バックアップを復元しますか？';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return 'すべての設定と$count件の保存済みアカウントが復元されます。自動的にログインされます。';
  }

  @override
  String get loginRestoreBackupNoAccounts =>
      'すべての設定が復元されます。このバックアップにアカウントは含まれていませんでした。';

  @override
  String get loginRestore => '復元';

  @override
  String loginRestoredAndSignedIn(String username) {
    return '設定を復元し、$usernameとしてログインしました';
  }

  @override
  String get loginSessionExpired =>
      '設定を復元しました。セッションの有効期限が切れています - 続行するにはログインしてください。';

  @override
  String get loginSettingsRestored => '設定を復元しました';

  @override
  String loginRestoreFailed(String error) {
    return '復元に失敗しました: $error';
  }

  @override
  String get loginSavedAccounts => '保存済みアカウント';

  @override
  String get libraryTitle => 'ライブラリ';

  @override
  String get librarySearchBooksHint => 'ブック、シリーズ、著者、ナレーターを検索…';

  @override
  String get librarySearchShowsHint => '番組やエピソードを検索…';

  @override
  String get libraryTabLibrary => 'ライブラリ';

  @override
  String get libraryTabSeries => 'シリーズ';

  @override
  String get libraryTabAuthors => '著者';

  @override
  String get libraryTabNarrators => 'ナレーター';

  @override
  String get libraryNoBooks => 'ブックが見つかりません';

  @override
  String get libraryNoUnfinishedBooks => '未再生のブックはありません';

  @override
  String get libraryNoBooksInProgress => '再生途中のブックはありません';

  @override
  String get libraryNoFinishedBooks => '再生済みのブックはありません';

  @override
  String get libraryAllBooksStarted => 'すべてのブックが開始済みです';

  @override
  String get libraryNoDownloadedBooks => 'ダウンロード済みのブックはありません';

  @override
  String get libraryNoSeriesFound => 'シリーズが見つかりません';

  @override
  String get libraryNoBooksWithEbooks => '電子書籍を含むブックはありません';

  @override
  String get libraryNoBooksMissingMetadata => 'このメタデータが不足しているブックはありません';

  @override
  String get libraryNoItemsMatchingFilter => 'このフィルターに一致する項目はありません';

  @override
  String libraryNoBooksInGenre(String genre) {
    return '「$genre」のブックはありません';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return '「$tag」タグのブックはありません';
  }

  @override
  String get libraryClearFilter => 'フィルターをクリア';

  @override
  String get libraryNoAuthorsFound => '著者が見つかりません';

  @override
  String get libraryNoNarratorsFound => 'ナレーターが見つかりません';

  @override
  String get libraryNoResults => '結果が見つかりません';

  @override
  String get librarySearchBooks => 'ブック';

  @override
  String get librarySearchShows => '番組';

  @override
  String get librarySearchEpisodes => 'エピソード';

  @override
  String get librarySearchSeries => 'シリーズ';

  @override
  String get librarySearchAuthors => '著者';

  @override
  String get librarySearchTags => 'タグ';

  @override
  String get librarySearchGenres => 'ジャンル';

  @override
  String librarySeriesCount(int count) {
    return '$countシリーズ';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count人の著者';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count人のナレーター';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '$loaded/$total冊';
  }

  @override
  String get sort => '並べ替え';

  @override
  String get filter => 'フィルター';

  @override
  String get libraryViewGrid => 'グリッド';

  @override
  String get libraryViewList => 'リスト';

  @override
  String get filterActive => 'フィルター ●';

  @override
  String get name => '名前';

  @override
  String get title => 'タイトル';

  @override
  String get author => '著者';

  @override
  String get dateAdded => '追加日';

  @override
  String get numberOfBooks => 'ブック数';

  @override
  String get sortTotalDuration => '合計時間';

  @override
  String get sortLastBookAdded => '最後にブックが追加された日';

  @override
  String get sortLastBookUpdated => '最後にブックが更新された日';

  @override
  String get publishedYear => '出版年';

  @override
  String get duration => '再生時間';

  @override
  String get random => 'ランダム';

  @override
  String get collapseSeries => 'シリーズを折りたたむ';

  @override
  String get notFinished => '未完了';

  @override
  String get inProgress => '再生途中';

  @override
  String get filterFinished => '再生済み';

  @override
  String get notStarted => '未開始';

  @override
  String get downloaded => 'ダウンロード済み';

  @override
  String get hasEbook => '電子書籍あり';

  @override
  String get noEbook => '電子書籍なし';

  @override
  String get hasSupplementaryEbook => '補足電子書籍あり';

  @override
  String get noSupplementaryEbook => '補足電子書籍なし';

  @override
  String get noSeries => 'シリーズなし';

  @override
  String get publishedDecade => '出版年代';

  @override
  String get tracks => 'トラック';

  @override
  String get noTracks => 'トラックなし';

  @override
  String get singleTrack => '単一トラック';

  @override
  String get multipleTracks => '複数トラック';

  @override
  String get abridged => '短縮版';

  @override
  String get issues => '問題';

  @override
  String get rssFeedOpen => 'RSSフィード公開中';

  @override
  String get explicitContent => '露骨な表現';

  @override
  String get missingMetadata => 'メタデータ不足';

  @override
  String get genre => 'ジャンル';

  @override
  String get tag => 'タグ';

  @override
  String get clearFilter => 'フィルターをクリア';

  @override
  String get noGenresFound => 'ジャンルが見つかりません';

  @override
  String get noTagsFound => 'タグが見つかりません';

  @override
  String get asc => '昇順';

  @override
  String get desc => '降順';

  @override
  String get fileSize => 'ファイルサイズ';

  @override
  String get lastUpdated => '最終更新';

  @override
  String get fileCreated => 'ファイル作成日時';

  @override
  String get lastModified => '最終変更日時';

  @override
  String get authorFirstLast => '著者（名 姓）';

  @override
  String get authorLastFirst => '著者（姓、名）';

  @override
  String get progressSort => '進捗';

  @override
  String get dateStarted => '開始日';

  @override
  String get dateFinished => '完了日';

  @override
  String get episodeCount => 'エピソード数';

  @override
  String get sequence => 'シリーズ順';

  @override
  String get absorbingTitle => 'Absorbing';

  @override
  String get absorbingStop => '停止';

  @override
  String get absorbingManageQueue => '再生キューを管理';

  @override
  String get absorbingPanelPin => 'プレイヤーの横に固定';

  @override
  String get absorbingPanelUnpin => 'プレイヤーの上に重ねて表示';

  @override
  String get miniPlayer => 'ミニプレイヤー';

  @override
  String get fullScreenWindow => '全画面表示';

  @override
  String get fullScreenLeave => '全画面表示を終了';

  @override
  String get miniPlayerBack => 'Absorbに戻る';

  @override
  String get desktopAbsorbingQueueHint =>
      'ブックまたはエピソードで「Absorbingに追加」を使うとここに表示されます。項目はこの順番で再生されます。';

  @override
  String get desktopUnknownAuthor => '不明な著者';

  @override
  String get desktopMute => 'ミュート';

  @override
  String get desktopUnmute => 'ミュート解除';

  @override
  String desktopVolumePercent(int percent) {
    return '音量$percentパーセント';
  }

  @override
  String get desktopReplaceCovers => 'カバーを置き換え';

  @override
  String get desktopReplaceDetails => '詳細を置き換え';

  @override
  String get workspaceAccount => 'アカウント';

  @override
  String get workspaceDeselect => '選択を解除';

  @override
  String get workspaceSmallerCovers => 'カバーを小さく';

  @override
  String get workspaceBiggerCovers => 'カバーを大きく';

  @override
  String get workspaceKeepSidebarOpen => 'サイドバーを常に展開';

  @override
  String get workspaceUnpinSidebar => 'サイドバーの固定を解除';

  @override
  String get workspaceSmartScope => 'Smart Scope';

  @override
  String get absorbingDone => '完了';

  @override
  String get absorbingNoDownloadedEpisodes => 'ダウンロード済みのエピソードはありません';

  @override
  String get absorbingNoDownloadedBooks => 'ダウンロード済みのブックはありません';

  @override
  String get absorbingNothingPlayingYet => '再生中の項目はまだありません';

  @override
  String get absorbingNothingAbsorbingYet => '再生中の項目はまだありません';

  @override
  String get absorbingDownloadEpisodesToListen =>
      'オフラインで聴くにはエピソードをダウンロードしてください';

  @override
  String get absorbingDownloadBooksToListen => 'オフラインで聴くにはブックをダウンロードしてください';

  @override
  String get absorbingStartEpisodeFromShows => '番組タブからエピソードを再生してください';

  @override
  String get absorbingStartBookFromLibrary => 'ライブラリタブからブックを再生してください';

  @override
  String get carModeTitle => 'カーモード';

  @override
  String get carModeNoBookLoaded => 'ブックが読み込まれていません';

  @override
  String get carModeBookLabel => 'ブック';

  @override
  String get carModeChapterLabel => 'チャプター';

  @override
  String get carModeBookmarkDefault => 'ブックマーク';

  @override
  String get carModeBookmarkAdded => 'ブックマークを追加しました';

  @override
  String get downloadsTitle => 'ダウンロード';

  @override
  String get downloadsCancelSelection => '選択を解除';

  @override
  String get downloadsSelect => '選択';

  @override
  String get downloadsNoDownloads => 'ダウンロードはありません';

  @override
  String get downloadsDownloading => 'ダウンロード中';

  @override
  String get downloadsQueued => '待機中';

  @override
  String get downloadsCompleted => '完了';

  @override
  String get downloadsEbooks => '電子書籍';

  @override
  String get downloadsWaiting => '待機中…';

  @override
  String get downloadsCancel => 'キャンセル';

  @override
  String get downloadsDelete => '削除';

  @override
  String downloadsDeleteCount(int count) {
    return '$count件のダウンロードを削除しますか？';
  }

  @override
  String get downloadsFreeUpSpace => '空き容量を増やす';

  @override
  String get downloadsPickFinished => '再生済み';

  @override
  String get downloadsPickUnopened => '1か月以上開いていない';

  @override
  String get downloadsPickLarge => '500 MB超';

  @override
  String get downloadsDeleteContent => 'ダウンロード済みのファイルはこのデバイスから削除されます。';

  @override
  String downloadsDeletedCount(int count) {
    return '$count件のダウンロードを削除しました';
  }

  @override
  String get downloadsRemoveTitle => 'ダウンロードを削除しますか？';

  @override
  String downloadsRemoveContent(String title) {
    return '「$title」をこのデバイスから削除しますか？';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '「$title」を削除しました';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return '「$title」をダウンロードできませんでした - サーバー上にファイルが見つかりません。ライブラリスキャンで修復できる場合があります。';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return '「$title」をダウンロードできませんでした - ストレージの空き容量が不足しています';
  }

  @override
  String downloadFailedPermission(String title) {
    return '「$title」をダウンロードできませんでした - 設定でダウンロード先を確認してください';
  }

  @override
  String downloadFailedGeneric(String title) {
    return '「$title」をダウンロードできませんでした';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get bookmarksTitle => 'すべてのブックマーク';

  @override
  String get bookmarksTabBookmarks => 'ブックマーク';

  @override
  String get bookmarksTabHighlights => 'ハイライト';

  @override
  String get highlightOpenInBook => 'ブックで開く';

  @override
  String get bookmarksTabWords => '単語';

  @override
  String get wordsEmpty => '読書中に調べた単語がここに保存されます。';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count語を復習',
      one: '1語を復習',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => '単語を復習';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$count語',
      one: '残り1語',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => 'すべて完了';

  @override
  String get wordsShowMeaning => '意味を表示';

  @override
  String get wordsForgot => '忘れた';

  @override
  String get wordsGotIt => '覚えた';

  @override
  String get wordsSave => '単語を保存';

  @override
  String get wordsRemoveFromSaved => '保存した単語から削除';

  @override
  String wordsRemoved(String word) {
    return '「$word」を削除しました';
  }

  @override
  String get highlightDeleteAction => 'ハイライトを削除';

  @override
  String get highlightDeleted => 'ハイライトを削除しました';

  @override
  String highlightsDeleteCount(int count) {
    return '$count件のハイライトを削除しますか？';
  }

  @override
  String highlightsDeletedCount(int count) {
    return '$count件のハイライトを削除しました';
  }

  @override
  String get quoteShareTitle => '引用を共有';

  @override
  String get quoteShareAction => '共有';

  @override
  String get quoteShareFailed => '引用画像を作成できませんでした';

  @override
  String get quoteShapePortrait => '縦長';

  @override
  String get quoteShapeSquare => '正方形';

  @override
  String get quoteShapeStory => 'ストーリー';

  @override
  String get quoteStyleBlur => 'ぼかし';

  @override
  String get quoteStyleDim => '暗め';

  @override
  String get quoteStyleNone => 'カバーそのまま';

  @override
  String get quoteTextLight => '明るいテキスト';

  @override
  String get quoteTextDark => '暗いテキスト';

  @override
  String get quoteFieldTitle => 'タイトル';

  @override
  String get quoteFieldDetail => '詳細';

  @override
  String get quoteFieldDetailHint => '著者、チャプター、ページ、発言者';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => '選択を解除';

  @override
  String get bookmarksSortedByNewest => '新しい順';

  @override
  String get bookmarksSortedByPosition => '位置順';

  @override
  String get bookmarksSelect => '選択';

  @override
  String get bookmarksNoBookmarks => 'ブックマークはまだありません';

  @override
  String get bookmarksSearchHint => 'ブックマークを検索';

  @override
  String get bookmarksNoMatches => '検索に一致するブックマークはありません';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊のブックをダウンロード中',
      one: '1冊のブックをダウンロード中',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => 'ダウンロード済みです';

  @override
  String bookmarksDeleteCount(int count) {
    return '$count件のブックマークを削除しますか？';
  }

  @override
  String get bookmarksDeleteContent => 'この操作は取り消せません。';

  @override
  String bookmarksDeletedCount(int count) {
    return '$count件のブックマークを削除しました';
  }

  @override
  String get bookmarksJumpTitle => 'ブックマークへ移動しますか？';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '「$title」（$position）\n$bookTitle';
  }

  @override
  String get bookmarksJump => 'ジャンプ';

  @override
  String get bookmarksNotConnected => 'サーバーに接続されていません';

  @override
  String get bookmarksCouldNotLoad => 'ブックを読み込めませんでした';

  @override
  String bookmarksSelectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get statsTitle => '統計';

  @override
  String get statsCouldNotLoad => '統計を読み込めませんでした';

  @override
  String get statsTotalListeningTime => '合計再生時間';

  @override
  String get statsHoursUnit => '時間';

  @override
  String get statsMinutesUnit => '分';

  @override
  String get statsSecondsUnit => '秒';

  @override
  String statsDaysOfAudio(String days) {
    return '合計$days日分のオーディオです';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return '合計$hours時間分のオーディオです';
  }

  @override
  String get statsToday => '今日';

  @override
  String get statsThisWeek => '今週';

  @override
  String get statsThisMonth => '今月';

  @override
  String get statsActivity => 'アクティビティ';

  @override
  String get statsCurrentStreak => '現在の連続日数';

  @override
  String get statsBestStreak => '最長連続日数';

  @override
  String get statsFinished => '再生済み';

  @override
  String get statsBooksFinished => 'ブック';

  @override
  String get statsEpisodesFinished => 'エピソード';

  @override
  String get statsBooksThisYear => '今年のブック';

  @override
  String get statsEpisodesThisYear => '今年のエピソード';

  @override
  String get statsRemoveFromYearTitle => '今年の一覧から削除';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return 'サーバー上の完了日（$date）は維持されます。Absorbの今年のブック一覧から「$title」のみを削除します。';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return 'サーバー上の完了日は維持されます。Absorbの今年のブック一覧から「$title」のみを削除します。';
  }

  @override
  String get statsRemovedFromYear => '今年の一覧から削除しました';

  @override
  String get statsAddBackToYearTitle => '今年の一覧に戻す';

  @override
  String statsAddBackToYearBody(String title) {
    return '「$title」をAbsorbの今年のブック一覧に戻しますか？';
  }

  @override
  String get statsAddBack => '戻す';

  @override
  String get statsAddedBackToYear => '今年の一覧に戻しました';

  @override
  String get statsHiddenFromYear => '今年の一覧から非表示';

  @override
  String get statsNothingHidden => '非表示の項目はありません';

  @override
  String get settingsCustomizeStats => '統計をカスタマイズ';

  @override
  String get statsGoalTitle => 'リスニング目標';

  @override
  String get statsGoalOff => 'オフ';

  @override
  String get statsGoalDaily => '毎日';

  @override
  String get statsGoalWeekly => '毎週';

  @override
  String get statsGoalMonthly => '毎月';

  @override
  String get statsGoalTarget => '目標';

  @override
  String get statsGoalEnterTitle => '目標を設定';

  @override
  String get statsGoalEnterTimeHint => '分またはh:mm';

  @override
  String statsBooksShort(int count) {
    return '$count冊';
  }

  @override
  String get statsBookChallengeTitle => '読書チャレンジ';

  @override
  String get statsBookChallengeDesc => '今年完了するブック数';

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
  String get statsDailyGoal => '毎日の目標';

  @override
  String get statsWeeklyGoal => '毎週の目標';

  @override
  String get statsMonthlyGoal => '毎月の目標';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done / $target冊';
  }

  @override
  String get statsGoalReached => '目標達成';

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
  String get statsChartTitle => '再生チャート';

  @override
  String get statsChartBar => '棒グラフ';

  @override
  String get statsChartLine => '折れ線';

  @override
  String get statsChartHeatmap => 'ヒートマップ';

  @override
  String get statsChartDays7 => '7日間';

  @override
  String get statsChartDays30 => '30日間';

  @override
  String get statsLast30Days => '過去30日間';

  @override
  String get statsThisYearTitle => '今年';

  @override
  String get statsSectionsTitle => 'セクション';

  @override
  String get statsSectionTimePeriods => '期間';

  @override
  String get statsHeatmapLess => '少ない';

  @override
  String get statsHeatmapMore => '多い';

  @override
  String get statsDayOfWeek => '曜日別の平均';

  @override
  String get statsTimeSavedLabel => '倍速で節約した時間';

  @override
  String statsTimeSavedSince(String date) {
    return '$dateから';
  }

  @override
  String get statsTimeSavedReset => '節約した時間をリセット';

  @override
  String get statsTimeSavedResetConfirm => '節約した時間のカウントを本日からやり直します。';

  @override
  String get statsTimeSavedResetDone => '節約した時間をリセットしました';

  @override
  String statsOnPaceFor(int count) {
    return '$count冊のペース';
  }

  @override
  String get statsDaysActive => 'アクティブ日数';

  @override
  String get statsDailyAverage => '1日あたりの平均';

  @override
  String get statsLast7Days => '過去7日間';

  @override
  String get statsMostListened => '最も聴いた項目';

  @override
  String get statsRecentSessions => '最近のセッション';

  @override
  String get appShellHomeTab => 'ホーム';

  @override
  String get appShellLibraryTab => 'ライブラリ';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Finished on another device';

  @override
  String get appShellAbsorbingTab => 'Absorbing';

  @override
  String get appShellStatsTab => '統計';

  @override
  String get appShellSettingsTab => '設定';

  @override
  String get appShellDiscoverTab => '見つける';

  @override
  String get appShellShowsTab => '番組';

  @override
  String get appShellPodcastsTab => 'ポッドキャスト';

  @override
  String get libraryTabEpisodes => 'エピソード';

  @override
  String get filterAllEpisodes => 'すべて';

  @override
  String get filterUnplayed => '未再生';

  @override
  String get episodeFeedEmpty => 'このフィルターに一致するエピソードはありません';

  @override
  String get podcastFilterUpNext => '次に再生';

  @override
  String get podcastFilterNew => '新着';

  @override
  String get settingsPodcastTab => 'ポッドキャストタブ';

  @override
  String get settingsPodcastTabDesc => '1つのポッドキャストライブラリをボトムバーの専用タブにします';

  @override
  String get settingsPodcastTabLibrary => 'ポッドキャストタブのライブラリ';

  @override
  String get settingsStatsTab => '統計タブ';

  @override
  String get settingsStatsTabDesc => 'ボトムバーに統計を表示します。小さな画面でスペースを広く使う場合はオフにします';

  @override
  String get settingsOpenStats => '統計を開く';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle => 'タブバー、ライブラリピル、トーストにiOSガラス効果を適用します';

  @override
  String get materialExpressiveLabel => 'Material 3 Expressive';

  @override
  String get materialExpressiveSubtitle => 'タブバー、再生ボタン、スイッチに遊び心のあるシェイプを適用します';

  @override
  String get settingsMergeImpliedByPodcastTab => 'ポッドキャストタブが有効な間は常にオンになります';

  @override
  String get settingsEpisodeNotifs => '通知設定';

  @override
  String get settingsEpisodeNotifsDesc =>
      '新しいポッドキャストエピソード、今後のブックリリース、BookOrbitの通知をバックグラウンドで確認します';

  @override
  String get notifIntervalOff => 'オフ';

  @override
  String notifIntervalMinutes(int n) {
    return '$n分ごと';
  }

  @override
  String get notifIntervalHour => '1時間ごと';

  @override
  String notifIntervalHours(int n) {
    return '$n時間ごと';
  }

  @override
  String get settingsBatteryUnrestricted => 'バックグラウンドでのバッテリー使用を制限しない';

  @override
  String get settingsBatteryUnrestrictedDesc =>
      '一部のデバイスでシステムがバックグラウンドチェックを一時停止しないようにします';

  @override
  String get appShellPressBackToExit => 'もう一度戻るを押すと終了します';

  @override
  String get settingsTitle => '設定';

  @override
  String get sectionAppearance => '外観';

  @override
  String get appIconLabel => 'アプリアイコン';

  @override
  String get appIconClassic => 'クラシック';

  @override
  String get appIconAurora => 'オーロラ';

  @override
  String get appIconLight => 'ライト';

  @override
  String get appIconTeal => 'ティール';

  @override
  String get appIconBlue => 'ブルー';

  @override
  String get appIconSky => 'スカイ';

  @override
  String get appIconPurple => 'パープル';

  @override
  String get appIconPink => 'ピンク';

  @override
  String get appIconRed => 'レッド';

  @override
  String get appIconOrange => 'オレンジ';

  @override
  String get appIconYellow => 'イエロー';

  @override
  String get appIconGreen => 'グリーン';

  @override
  String get appIconFailed => 'アプリアイコンを変更できませんでした';

  @override
  String get appIconAndroidNote =>
      'ランチャーに新しいアイコンが表示されるまで少し時間がかかる場合があり、ホーム画面のAbsorbショートカットは再追加が必要になることがあります。';

  @override
  String get languageLabel => '言語';

  @override
  String get languageSystemDefault => 'システムのデフォルト';

  @override
  String get languageHelpTranslateInvite => 'Absorbをあなたの言語に翻訳するお手伝いをしませんか？';

  @override
  String get themeLabel => 'テーマ';

  @override
  String get themeDark => 'ダーク';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => 'ライト';

  @override
  String get themeAuto => '自動';

  @override
  String get colorSourceLabel => 'カラーソース';

  @override
  String get colorSourceCoverDescription => 'アプリの色を再生中のブックのカバーに合わせます';

  @override
  String get colorSourceWallpaperDescription => 'アプリの色をシステムの壁紙に合わせます';

  @override
  String get colorSourceWallpaper => '壁紙';

  @override
  String get colorSourceNowPlaying => '再生中';

  @override
  String get colorSourceDynamic => 'ダイナミック';

  @override
  String get colorSourceManual => '手動';

  @override
  String get colorSourceManualDescription => '以下から選択した固定のアプリカラーを使用します';

  @override
  String get colorSourceCustom => 'カスタム';

  @override
  String get useColorEverywhereLabel => 'この色をすべてに使用';

  @override
  String get useColorEverywhereSubtitle =>
      'ブック詳細ページやプレイヤーカードも各ブックのカバーではなく設定した色にします';

  @override
  String get flatBackgroundLabel => 'フラット背景';

  @override
  String get flatBackgroundSubtitle =>
      'ページ背後の光彩をなくします。OLED画面向けにダークモードでは純黒になります。';

  @override
  String get appStyleLabel => 'スタイル';

  @override
  String get appStyleGlow => 'グロー';

  @override
  String get appStyleTonal => 'トーナル';

  @override
  String get appStyleFlat => 'フラット';

  @override
  String get appStyleGlowDescription => 'グレーのページ上部にやわらかな色の光彩を添えます';

  @override
  String get appStyleTonalDescription => 'ページ、バー、シート全体に色を反映します';

  @override
  String get tonalStrengthLabel => 'トーナルの強さ';

  @override
  String get windowBackground => 'ウィンドウ背景';

  @override
  String get windowBackgroundSubtitle => 'サイドバー、タイトルバー、再生バーの背後に表示される背景';

  @override
  String get windowBackgroundSolid => '単色';

  @override
  String get windowBackgroundMica => 'Mica';

  @override
  String get windowBackgroundFrosted => 'フロスト';

  @override
  String get popupLook => 'ポップアップとパネル';

  @override
  String get popupLookSubtitle => '「フロスト」では、ポップアップ、サイドバー、ライブラリヘッダーの背後がぼかされます';

  @override
  String get einkModeLabel => 'E-inkモード';

  @override
  String get einkModeSubtitle => 'E-ink画面向けのアニメーションなし・高コントラスト白黒表示です';

  @override
  String get einkModeIntroBody =>
      'E-ink画面向けの設定です。アプリが高コントラストでフラットな白黒表示に切り替わり、アニメーションがオフになり、再生中カードの背景がなくなり、バッテリー節約のためライブサーバー接続がオフのままになります。再生と進捗は通常どおり同期されます。外観設定は保持され、この設定をオフにすると元に戻ります。';

  @override
  String get einkModeIntroConfirm => 'オンにする';

  @override
  String get backgroundIntensityLabel => '背景の濃さ';

  @override
  String get startScreenLabel => '開始画面';

  @override
  String get startScreenSubtitle => 'アプリ起動時に開くタブを選択します';

  @override
  String get startScreenHome => 'ホーム';

  @override
  String get startScreenLibrary => 'ライブラリ';

  @override
  String get startScreenAbsorb => 'Absorb';

  @override
  String get startScreenStats => '統計';

  @override
  String get animationsLabel => 'アニメーション';

  @override
  String get animationsDefault => 'デフォルト';

  @override
  String get animationsFaster => '高速';

  @override
  String get animationsOff => 'オフ';

  @override
  String get animationsDefaultSubtitle => 'ページがスライドし、カードが拡大・反転します';

  @override
  String get animationsFasterSubtitle => '同じ動きを約半分の時間で行います';

  @override
  String get animationsOffSubtitle => 'すべてが瞬時に開いて切り替わります';

  @override
  String get hapticFeedback => '触覚フィードバック';

  @override
  String get hapticFeedbackOnSubtitle => '押したりドラッグしたりすると軽く振動します';

  @override
  String get hapticFeedbackOffSubtitle => '押したりドラッグしたりしても振動しません';

  @override
  String get rectangleBookCovers => '長方形のブックカバー';

  @override
  String get progressTextSize => '進捗テキストのサイズ';

  @override
  String get rectangleBookCoversOnSubtitle => 'カバーを2:3のブック比率で表示します';

  @override
  String get rectangleBookCoversOffSubtitle => 'カバーを正方形で表示します';

  @override
  String get coverSize => 'カバーサイズ';

  @override
  String get coverSizeSubtitle => 'ライブラリグリッドの横方向に並べるカバーの数';

  @override
  String get coverSizeSmall => '小';

  @override
  String get coverSizeMedium => '中';

  @override
  String get coverSizeLarge => '大';

  @override
  String get sectionAbsorbingCards => 'Absorbingカード';

  @override
  String get fullScreenPlayer => 'フルスクリーンプレイヤー';

  @override
  String get fullScreenPlayerOnSubtitle => 'オン - 再生時にブックをフルスクリーンで開きます';

  @override
  String get fullScreenPlayerOffSubtitle => 'オフ - カードビュー内で再生します';

  @override
  String get fullBookScrubber => 'ブック全体のスクラバー';

  @override
  String get fullBookScrubberOnSubtitle => 'オン - ブック全体をシークできるスライダーを表示します';

  @override
  String get fullBookScrubberOffSubtitle => 'オフ - 進捗バーのみ表示します';

  @override
  String get cardScrubbers => '進捗バー';

  @override
  String get cardScrubbersBoth => '両方';

  @override
  String get cardScrubbersChapter => 'チャプター';

  @override
  String get cardScrubbersLocked => 'ロック';

  @override
  String get cardScrubbersBothSubtitle => 'ブック全体とチャプターの両方のバーでシークできます';

  @override
  String get cardScrubbersChapterSubtitle => 'チャプターバーのみでシークできます';

  @override
  String get cardScrubbersLockedSubtitle => 'シークなしで進捗のみを表示します';

  @override
  String get bookBarChapterMarks => 'チャプター区切り';

  @override
  String get bookBarChapterMarksSubtitle => 'ブック進捗バー上に各チャプターの終了位置を表示します';

  @override
  String get cardControlShapes => '操作ボタンの背景シェイプ';

  @override
  String get cardControlShapesSubtitle => 'カード上のスキップやチャプターボタンの背後にシェイプを表示します';

  @override
  String get cardTitleUnderCover => 'カバー下にタイトルを表示';

  @override
  String get cardTitleUnderCoverSubtitle => 'カードのカバー下にタイトルと著者を表示します';

  @override
  String get chapterButtonsOnBar => 'チャプターバーにチャプターボタンを配置';

  @override
  String get chapterButtonsOnBarSubtitle => 'チャプターバーの両端に前・次のチャプターボタンを配置します';

  @override
  String get chapterButtonsOnBarHint => 'スキップボタンのスペースを広げる';

  @override
  String get chapterButtonsOnBarHintSubtitle => 'チャプターボタンをチャプターバーの両端に移動できます';

  @override
  String get chapterButtonsOnBarHintAction => '移動する';

  @override
  String get speedAdjustedTime => '再生速度に応じた時間表示';

  @override
  String get speedAdjustedTimeOnSubtitle => 'オン - すべての時間に再生速度が反映されます';

  @override
  String get speedAdjustedTimeOffSubtitle => 'オフ - 元の音声の長さを表示します';

  @override
  String get buttonLayout => 'ボタンレイアウト';

  @override
  String get buttonLayoutSubtitle => 'カード上の操作ボタンの配置を選択します';

  @override
  String get whenAbsorbed => '再生完了時の動作';

  @override
  String get whenAbsorbedInfoTitle => '再生完了時の動作';

  @override
  String get whenAbsorbedInfoContent =>
      'ブックまたはエピソードを聴き終えたときのAbsorbingカードの動作を設定します。\n\n再生済みのカードはAbsorbing画面から自動的に削除されます。';

  @override
  String get whenAbsorbedSubtitle => 'ブックまたはエピソードの再生完了時のAbsorbingカードの動作';

  @override
  String get whenAbsorbedShowOverlay => 'オーバーレイを表示';

  @override
  String get whenAbsorbedAutoRelease => '自動リリース';

  @override
  String get mergeLibraries => '統合Absorbing';

  @override
  String get mergeLibrariesInfoTitle => '統合Absorbing';

  @override
  String get mergeLibrariesInfoContent =>
      '有効にすると、すべてのライブラリのブックとポッドキャストエピソードをまとめてAbsorbingに表示し、再生キューに追加します。無効にすると、ページと手動再生キューは現在のライブラリまたはメディアタイプ内に限定されます。';

  @override
  String get mergeLibrariesOnSubtitle => 'すべてのライブラリの項目をまとめて表示・再生キューに追加します';

  @override
  String get mergeLibrariesOffSubtitle => 'ページと手動再生キューを現在のライブラリ内に限定します';

  @override
  String get queueMode => '再生キューモード';

  @override
  String get queueModeInfoTitle => '再生キューモード';

  @override
  String get queueModeInfoOff => 'オフ';

  @override
  String get queueModeInfoOffDesc => '現在のブックまたはエピソードの再生が終わると停止します。';

  @override
  String get queueModeInfoManual => '手動再生キュー';

  @override
  String get queueModeInfoManualDesc =>
      'Absorbing内の項目が手動再生キューになります。1つ終わると、次の未再生の項目が再生されます。ブックまたはエピソードで「Absorbingに追加」を使い、再生キューパネルで並べ替えられます。';

  @override
  String get queueModeOff => 'オフ';

  @override
  String get queueModeManual => '手動';

  @override
  String get queueModeAuto => '自動';

  @override
  String get queueModePlaylist => 'プレイリスト';

  @override
  String get queueModeCollection => 'コレクション';

  @override
  String get queueModeInfoPlaylist => 'プレイリスト再生キュー';

  @override
  String get queueModeInfoPlaylistDesc =>
      '選択したプレイリストの項目を順番に再生し、再生済みの項目はスキップします。リストの最後で停止します。';

  @override
  String get queuePlaylistPickerTitle => 'プレイリストを選択';

  @override
  String get queuePlaylistNone => 'プレイリストが選択されていません';

  @override
  String queuePlaylistActiveLabel(String name) {
    return 'プレイリスト: $name';
  }

  @override
  String get queueModePlaylistHint => 'ホームページでプレイリストを開いてプレイリスト再生キューを開始します。';

  @override
  String get exit => '終了';

  @override
  String upNext(String label) {
    return '次に再生: $label';
  }

  @override
  String get nothingUpNext => '次に再生する項目はありません';

  @override
  String get showUpNextLabel => 'Absorbingページに「次に再生」を表示';

  @override
  String get openSeries => 'シリーズを開く';

  @override
  String get openPlaylist => 'プレイリストを開く';

  @override
  String get openCollection => 'コレクションを開く';

  @override
  String get playlistPlayAction => 'プレイリストを再生';

  @override
  String get playlistAllFinished => 'すべて再生済み';

  @override
  String get queueModeBooks => 'ブック';

  @override
  String get queueModePodcasts => 'ポッドキャスト';

  @override
  String get autoDownloadQueue => '再生キューを自動ダウンロード';

  @override
  String get autoDownloadThisSeriesLabel => 'このシリーズを自動ダウンロード';

  @override
  String get autoDownloadThisShowLabel => 'このポッドキャストを自動ダウンロード';

  @override
  String get autoDownloadThisPlaylistLabel => 'このプレイリストを自動ダウンロード';

  @override
  String get autoDownloadThisCollectionLabel => 'このコレクションを自動ダウンロード';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return '次の$count件をダウンロード済みに保ちます';
  }

  @override
  String get autoDownloadQueueOffSubtitle => 'オフ - 手動ダウンロードのみ';

  @override
  String get sectionPlayback => '再生';

  @override
  String get sectionMediaControls => 'メディアコントロール';

  @override
  String get defaultSpeed => 'デフォルトの速度';

  @override
  String get defaultSpeedSubtitle => '新しいブックはこの速度で開始します（ブックごとに速度が記憶されます）';

  @override
  String get skipBack => '戻る';

  @override
  String get skipForward => '進む';

  @override
  String get iosLockScreenSkipHint =>
      'ロック画面にはiOSにアイコンがある秒数（5、10、15、30、45、60、75、90）のみが表示されます。それ以外の値ではボタンに+が表示されますが、設定した秒数でスキップします。';

  @override
  String get longSkipButtons => '長スキップボタン';

  @override
  String get longSkipButtonsOnSubtitle => 'オン - プレイヤーに大きめのスキップボタンのペアを追加表示します';

  @override
  String get longSkipButtonsOffSubtitle => 'オフ - 通常のスキップボタンのみ表示します';

  @override
  String get longSkipBack => '長く戻る';

  @override
  String get longSkipForward => '長く進む';

  @override
  String get coverShapeDefault => 'デフォルト';

  @override
  String get coverShapeSquare => '正方形';

  @override
  String get coverShapeRectangle => '長方形';

  @override
  String get coverShapeLabel => 'カバーの形状';

  @override
  String get showSubtitles => 'サブタイトルを表示';

  @override
  String get showSubtitlesOnSubtitle => 'ライブラリとホームのブックタイトルの下にサブタイトルを表示します';

  @override
  String get showSubtitlesOffSubtitle => 'オフ - ブック詳細シートにのみサブタイトルを表示します';

  @override
  String get subtitleVisibilityLabel => 'サブタイトル';

  @override
  String get subtitleVisibilityDefault => 'デフォルト';

  @override
  String get subtitleVisibilityShow => '表示';

  @override
  String get subtitleVisibilityHide => '非表示';

  @override
  String currentLibrarySettingsTitle(String name) {
    return '現在のライブラリ: $name';
  }

  @override
  String get currentLibrarySkipOverride => 'カスタムスキップ時間';

  @override
  String get currentLibrarySkipOverrideOnSubtitle =>
      'オン - このライブラリでは独自のスキップ時間を使用します';

  @override
  String get currentLibrarySkipOverrideOffSubtitle =>
      'オフ - このライブラリではグローバルのスキップ時間を使用します';

  @override
  String get currentLibrarySpeedOverride => 'カスタムデフォルト速度';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      'オン - このライブラリの新しい項目は独自の速度で開始します';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      'オフ - このライブラリの新しい項目はグローバルのデフォルト速度で開始します';

  @override
  String get currentLibrarySpeed => 'デフォルトの速度';

  @override
  String get currentLibrarySkipBack => '戻る';

  @override
  String get currentLibrarySkipForward => '進む';

  @override
  String get chapterProgressInNotification => '通知とAndroid Autoにチャプターの進捗を表示';

  @override
  String get chapterProgressOnSubtitle => 'オン - 通知とAndroid Autoにチャプターの進捗を表示します';

  @override
  String get chapterProgressOffSubtitle => 'オフ - ブック全体の進捗を表示します';

  @override
  String get chapterProgressInNotificationIos => 'ロック画面とCarPlayにチャプターの進捗を表示';

  @override
  String get chapterProgressOnSubtitleIos =>
      'オン - ロック画面とCarPlayにチャプターの進捗を表示します';

  @override
  String get chapterProgressInNowPlayingBar => '再生中バーにチャプターの進捗を表示';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle =>
      'オン - 下部のプレイヤーに現在のチャプターの進捗を表示します';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle =>
      'オフ - 下部のプレイヤーにブック全体の進捗を表示します';

  @override
  String get nowPlayingText => '再生中のテキスト';

  @override
  String get nowPlayingTextSubtitle => 'メディアコントロールの各行に表示する内容を選択します';

  @override
  String get nowPlayingTopLine => '1行目';

  @override
  String get nowPlayingSecondLine => '2行目';

  @override
  String get nowPlayingNotShown => '表示しない';

  @override
  String get nowPlayingTopLineRequired => '1行目には少なくとも1つの項目が必要です';

  @override
  String get nowPlayingPieceChapter => 'チャプター';

  @override
  String get nowPlayingPieceTitle => 'ブックタイトル';

  @override
  String get nowPlayingPieceNarrator => 'ナレーター';

  @override
  String get nowPlayingPieceSeries => 'シリーズ';

  @override
  String get nowPlayingPiecePercent => 'ブックの進捗率';

  @override
  String get nowPlayingPieceChapterNumber => 'チャプター番号';

  @override
  String get nowPlayingPieceTimeLeft => '残り時間';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return '第$number/$total章';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return '残り$time';
  }

  @override
  String get bookDockBadgePending => '待機中';

  @override
  String get bookDockBadgeExtracting => 'ファイル読み込み中';

  @override
  String get bookDockBadgeFetching => '検索中';

  @override
  String get bookDockBadgeError => 'エラー';

  @override
  String get bookDockNeedsReview => '要確認';

  @override
  String get bookDockNoMatch => '一致なし';

  @override
  String get bookDockApplied => '適用済み';

  @override
  String get bookDockNotApplied => '見つかった詳細は未使用';

  @override
  String get bookDockNoDestination => '保存先が未設定';

  @override
  String get bookDockNoAuthor => '著者未設定';

  @override
  String get bookDockLookUpAgain => '再検索';

  @override
  String get bookDockLookingUp => '詳細を再検索中';

  @override
  String get bookDockLookUpFailed => '詳細を検索できませんでした';

  @override
  String get bookDockProposedChanges => '変更案';

  @override
  String get bookDockNoChanges => 'オンラインで詳細はまだ見つかっていません';

  @override
  String get bookDockStillReading => 'サーバーがこのファイルをまだ読み取っています';

  @override
  String get bookDockRoleBook => 'ブック';

  @override
  String get bookDockRoleCover => 'カバー';

  @override
  String get bookDockRoleMetadata => 'メタデータ';

  @override
  String get bookDockRoleExtra => 'その他';

  @override
  String get bookDockFieldTitle => 'タイトル';

  @override
  String get bookDockFieldSubtitle => 'サブタイトル';

  @override
  String get bookDockFieldAuthors => '著者';

  @override
  String get bookDockFieldSeries => 'シリーズ';

  @override
  String get bookDockFieldPublisher => '出版社';

  @override
  String get bookDockFieldYear => '出版年';

  @override
  String get bookDockFieldLanguage => '言語';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '$percent%一致';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return '追加先: $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count項目',
      one: '1項目',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'この項目の$count件のファイル',
      one: 'この項目のファイル',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return '$dateに追加';
  }

  @override
  String get bookDockAddToLibrary => 'ライブラリに追加';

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
  String get bookDockUseFound => '見つかった詳細を使用';

  @override
  String get bookDockRemoveTitle => 'Book Dockから削除しますか？';

  @override
  String get bookDockRemoveFailed => 'このファイルを削除できませんでした';

  @override
  String get bookDockPickLibrary => 'どのライブラリに追加しますか？';

  @override
  String get bookDockNoLibraries => 'お使いのアカウントではライブラリにブックを追加できません';

  @override
  String get bookDockFileFailed => 'このファイルをライブラリに追加できませんでした';

  @override
  String get bookDockDuplicateBody =>
      '同じ名前のファイルがすでにそのライブラリにあります。Book Dockから削除しますか？';

  @override
  String get bookDockDetailsUpdated => '詳細を更新しました';

  @override
  String get bookDockUseFoundFailed => '使用できる詳細が見つかりません';

  @override
  String bookDockRemoveBody(String title) {
    return 'これにより、サーバーから$titleが削除されます。';
  }

  @override
  String bookDockRemoved(String title) {
    return '$titleをBook Dockから削除しました';
  }

  @override
  String bookDockFiled(String title, String library) {
    return '$titleを$libraryに追加しました';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return 'このファイルを追加できませんでした: $reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return '$libraryにすでに存在します';
  }

  @override
  String get bomatchSearchAll => 'すべてのソースを検索';

  @override
  String get bomatchSearching => '検索中…';

  @override
  String get bomatchSearchFailed => '一致する候補を検索できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get bomatchNoResults => '一致する結果が見つかりません';

  @override
  String get bomatchStrong => '一致度の高い候補';

  @override
  String get bomatchPossible => '一致する可能性のある候補';

  @override
  String get bomatchSourceTimeout => 'タイムアウト';

  @override
  String get bomatchSourceBusy => 'ビジー';

  @override
  String get bomatchSourceFailed => '失敗';

  @override
  String get bomatchLinked => 'リンク済み';

  @override
  String get bomatchSameIsbn => '同じISBN';

  @override
  String get bomatchFewDetails => '詳細が少ない';

  @override
  String get bomatchBack => 'すべての結果';

  @override
  String get bomatchFillEmpty => '空欄を埋める';

  @override
  String get bomatchTakeAll => 'すべて採用';

  @override
  String get bomatchOnlyDifferences => '差分のみ';

  @override
  String get bomatchNow => '現在';

  @override
  String get bomatchEmpty => '空';

  @override
  String get bomatchKindNew => '新規';

  @override
  String get bomatchKindChange => '変更';

  @override
  String get bomatchKindSmall => '軽微な変更';

  @override
  String get bomatchKindSame => '同じ';

  @override
  String get bomatchKindNone => '結果になし';

  @override
  String get bomatchKeep => '保持';

  @override
  String get bomatchUse => '使用';

  @override
  String get bomatchMerge => '結合';

  @override
  String get bomatchReplace => '置換';

  @override
  String get bomatchUseThis => 'これを使用';

  @override
  String get bomatchChosen => '選択済み';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count冊',
      one: '他1冊',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の変更',
      one: '1件の変更',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の新規',
      one: '1件の新規',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の変更を適用',
      one: '1件の変更を適用',
      zero: '適用',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$count件のソース',
      one: '他1件のソース',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return '$sourceから';
  }

  @override
  String get breqTitle => 'ブックリクエスト';

  @override
  String get breqTabRequest => 'ブックをリクエスト';

  @override
  String get breqTabMine => '自分のリクエスト';

  @override
  String get breqTabAll => 'すべてのリクエスト';

  @override
  String get breqNoAccess => 'お使いのアカウントではこのサーバーでブックをリクエストできません。';

  @override
  String get breqTitleHint => 'ブックタイトル';

  @override
  String get breqAuthorHint => '著者';

  @override
  String get breqKindAudiobook => 'オーディオブック';

  @override
  String get breqKindEbook => '電子書籍';

  @override
  String get breqKindComic => 'コミック';

  @override
  String get breqSearch => '検索';

  @override
  String get breqSearching => '検索中…';

  @override
  String get breqSearchFailed => '検索できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get breqSearchPrompt => 'ライブラリにまだないブックを検索してリクエストします。';

  @override
  String get breqNoResults => '一致するブックが見つかりません';

  @override
  String get breqInLibrary => 'ライブラリに追加済み';

  @override
  String get breqYouAsked => 'リクエスト済み';

  @override
  String get breqSomeoneAsked => '他のユーザーがリクエスト済み';

  @override
  String get breqView => '表示';

  @override
  String get breqRequest => 'リクエスト';

  @override
  String get breqRequested => 'リクエスト済み';

  @override
  String get breqAddMeToo => '自分も追加';

  @override
  String get breqLibrary => 'ライブラリ';

  @override
  String get breqLibraryApprover => '承認者に任せる';

  @override
  String get breqLibraryChoose => 'ライブラリを選択';

  @override
  String get breqNote => '承認者へのメモ';

  @override
  String get breqNoteHint => 'このリクエストについて伝えておきたいこと';

  @override
  String get breqAutoApproved => 'あなたのリクエストは即座に承認されます。';

  @override
  String get breqSubmitted => 'リクエストを送信しました';

  @override
  String get breqJoined => '既存のリクエストに参加しました';

  @override
  String get breqFailed => 'リクエストを送信できませんでした';

  @override
  String get breqStatusPending => '保留中';

  @override
  String get breqStatusApproved => '承認済み';

  @override
  String get breqStatusRejected => '却下';

  @override
  String get breqStatusCancelled => 'キャンセル済み';

  @override
  String get breqStatusSearching => '検索中';

  @override
  String get breqStatusGrabbed => 'リリースが見つかりました';

  @override
  String get breqStatusDownloading => 'ダウンロード中';

  @override
  String get breqStatusImporting => 'インポート中';

  @override
  String get breqStatusNeedsReview => '要確認';

  @override
  String get breqStatusAvailable => '利用可能';

  @override
  String get breqStatusFailed => '失敗';

  @override
  String get breqWaitingApproval => '承認待ち';

  @override
  String get breqWaitingRelease => 'リリースの選択待ち';

  @override
  String get breqLookingForRelease => 'リリースを検索中';

  @override
  String get breqStartingDownload => 'ダウンロードを開始しています';

  @override
  String get breqAddingToLibrary => 'ライブラリに追加しています';

  @override
  String get breqWaitingCheck => '手動確認待ち';

  @override
  String get breqReady => 'ライブラリで利用可能';

  @override
  String get breqSomethingWrong => 'エラーが発生しました';

  @override
  String get breqShowHidden => '非表示の項目を表示';

  @override
  String get yirShareWeek => '週間の振り返りを共有';

  @override
  String get yirShareMonth => '月間の振り返りを共有';

  @override
  String get yirShareYear => '年間の振り返りを共有';

  @override
  String get yirTotalTime => '合計時間';

  @override
  String get yirDailyAverage => '1日あたりの平均';

  @override
  String get yirSessions => 'セッション';

  @override
  String get yirParts => '表示する項目';

  @override
  String get yirPartsHint => 'ドラッグして順番を変更';

  @override
  String get yirNumbers => '数値';

  @override
  String get yirChart => 'グラフ';

  @override
  String get yirHowManyBooks => 'ブックの数';

  @override
  String get yirBackground => '背景';

  @override
  String get yirBackgroundColor => 'カラー';

  @override
  String get yirBackgroundCover => 'ブックのカバー';

  @override
  String get yirBackgroundPlain => '無地';

  @override
  String get yirOwnTitle => 'カスタムタイトル';

  @override
  String get yirBookOrder => 'ブックの並び順';

  @override
  String get yirOrderTime => '時間が長い順';

  @override
  String get yirOrderRating => '自分の評価順';

  @override
  String get yirOrderMine => '自分で並べ替え';

  @override
  String get yirArrangeBooks => 'ブックを並べ替え';

  @override
  String get yirArrangeHint => 'お気に入りを上へドラッグ';

  @override
  String get yirMoveToTop => '先頭へ移動';

  @override
  String get yirShareStats => '統計を共有';

  @override
  String get yirWeek => '週';

  @override
  String get yirMonth => '月';

  @override
  String get yirYear => '年';

  @override
  String get yirPastWeek => '過去7日間';

  @override
  String get yirPastMonth => '過去30日間';

  @override
  String get yirPastYear => '過去12か月';

  @override
  String get yirWeekInReview => '週間の振り返り';

  @override
  String get yirMonthInReview => '月間の振り返り';

  @override
  String get yirLayoutDays => '日別';

  @override
  String get yirTopDay => '最多の日';

  @override
  String get yirBooks => 'ブック';

  @override
  String get yirLoadFailedHere => '統計を読み込めませんでした';

  @override
  String get yirNothingHere => 'この期間のデータはまだありません';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分リスニング',
      one: '分リスニング',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分読書',
      one: '分読書',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分（リスニング・読書）',
      one: '分（リスニング・読書）',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => 'レイアウト';

  @override
  String get yirLayoutHighlights => 'ハイライト';

  @override
  String get yirLayoutCovers => 'カバー';

  @override
  String get yirLayoutTopBooks => 'トップブック';

  @override
  String get yirLayoutMonths => '月別';

  @override
  String get yirShape => '形状';

  @override
  String get yirShapeSquare => '正方形';

  @override
  String get yirShapeTall => '縦長';

  @override
  String get yirColor => 'カラー';

  @override
  String get yirColorApp => 'アプリのカラー';

  @override
  String get yirLightBackground => '明るい背景';

  @override
  String get yirShow => '表示';

  @override
  String get yirShowSplit => 'リスニングと読書の内訳';

  @override
  String get yirShowMark => 'Absorb表記';

  @override
  String get yirCount => '集計対象';

  @override
  String get yirCountAll => 'すべて';

  @override
  String get yirCountListening => 'リスニング';

  @override
  String get yirCountReading => '読書';

  @override
  String get yirCountPodcasts => 'ポッドキャストを含める';

  @override
  String get yirShortBooks => '短いブックを除外';

  @override
  String get yirShortBooksHelp => '1年間の合計時間がこの基準未満のブックは除外されます。';

  @override
  String get yirShortOff => 'すべて含める';

  @override
  String get yirHoursListened => '時間リスニング';

  @override
  String get yirHoursRead => '時間読書';

  @override
  String get yirHoursBoth => '時間（リスニング・読書）';

  @override
  String get yirBooksFinished => '完了したブック';

  @override
  String get yirDaysActive => 'アクティブ日数';

  @override
  String get yirLongestStreak => '最長連続日数';

  @override
  String get yirTopMonth => '最多の月';

  @override
  String get yirListened => 'リスニング';

  @override
  String get yirTopAuthors => 'トップ著者';

  @override
  String get yirTopBook => 'トップブック';

  @override
  String get yirBooksListened => '聴いたブック';

  @override
  String get yirTopNarrator => 'トップナレーター';

  @override
  String get yirLongestFinished => '完了した最長のブック';

  @override
  String get yirShare => '共有';

  @override
  String get yirSavePicture => '画像を保存';

  @override
  String get yirSaved => 'ダウンロードフォルダに保存しました';

  @override
  String get yirPictureFailed => '画像を作成できませんでした';

  @override
  String get yirMissingWeeks => '一部の週を読み込めなかったため、合計時間が少なく表示される場合があります。';

  @override
  String yirUnderMinutes(int n) {
    return '$n分未満';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n時間未満',
      one: '1時間未満',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n冊完了',
      one: '1冊完了',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '$h時間';
  }

  @override
  String yirDurHM(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String yirDurM(int m) {
    return '$m分';
  }

  @override
  String get breqSort => '並べ替え';

  @override
  String get breqSortStatus => 'ステータス順';

  @override
  String get breqSortDate => '日付順';

  @override
  String get breqHidden => '非表示';

  @override
  String get breqMineEmpty => 'まだブックをリクエストしていません。';

  @override
  String get breqAllEmpty => 'リクエストはまだありません。';

  @override
  String get breqLoadFailed => 'リクエストを読み込めませんでした。';

  @override
  String get breqLoadMore => 'さらに読み込む';

  @override
  String get breqApprove => '承認';

  @override
  String get breqReject => '却下';

  @override
  String get breqCancel => 'リクエストをキャンセル';

  @override
  String get breqHide => 'リストから非表示にする';

  @override
  String get breqUnhide => 'リストに表示する';

  @override
  String get breqLeave => 'リクエストから抜ける';

  @override
  String get breqDelete => 'リクエストを削除';

  @override
  String get breqOpenBook => 'ブックを開く';

  @override
  String get breqInLibraryAction => 'すでにライブラリにある';

  @override
  String get breqInLibraryTitle => 'すでにライブラリにある';

  @override
  String get breqInLibraryBody =>
      'このリクエストを満たすブックを選択してください。リクエストは閉じられ、進行中のダウンロードも停止します。';

  @override
  String get breqInLibraryNothing => 'ブックが見つかりません';

  @override
  String get breqInLibraryConfirm => 'リクエストを閉じる';

  @override
  String get breqInLibraryToast => 'リクエストを閉じました';

  @override
  String get breqCancelConfirm => 'このリクエストをキャンセルしますか？進行中のダウンロードも停止します。';

  @override
  String get breqDeleteConfirm => 'このリクエストを削除しますか？この操作は取り消せません。';

  @override
  String get breqRejectTitle => 'リクエストを却下';

  @override
  String get breqRejectReason => '理由（任意）';

  @override
  String get breqApproveTitle => 'リクエストを承認';

  @override
  String get breqApproveLibraryNeeded => 'このブックを追加するライブラリを選択してください。';

  @override
  String get breqApprovedToast => 'リクエストを承認しました';

  @override
  String get breqRejectedToast => 'リクエストを却下しました';

  @override
  String get breqCancelledToast => 'リクエストをキャンセルしました';

  @override
  String get breqHiddenToast => 'リストから非表示にしました';

  @override
  String get breqRestoredToast => 'リストに再表示しました';

  @override
  String get breqDeletedToast => 'リクエストを削除しました';

  @override
  String get breqLeftToast => 'このリクエストから抜けました';

  @override
  String get breqActionFailed => 'リクエストを更新できませんでした';

  @override
  String get breqFactRequestedBy => 'リクエスト者';

  @override
  String get breqFactRequestedOn => 'リクエスト日時';

  @override
  String get breqFactLibrary => 'ライブラリ';

  @override
  String get breqFactDecidedBy => '決定者';

  @override
  String get breqFactNote => 'リクエスト者からのメモ';

  @override
  String get breqFactDecisionNote => '決定メモ';

  @override
  String get breqFactAlsoWanted => '他の希望者';

  @override
  String get breqLibraryCta => 'ブックをリクエスト';

  @override
  String get breqSettingsSubtitle => 'ライブラリにまだないブックをリクエストします';

  @override
  String get navHoldBookRequests => 'ブックリクエスト';

  @override
  String breqLibraryDefault(String library) {
    return 'デフォルト（$library）';
  }

  @override
  String breqFailedReason(String reason) {
    return 'リクエストを送信できませんでした: $reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return 'ダウンロード中、$percent%';
  }

  @override
  String breqAddedTo(String library) {
    return '$libraryに追加済み';
  }

  @override
  String breqRejectedWithNote(String note) {
    return '却下: $note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return '失敗: $reason';
  }

  @override
  String breqRequestedBy(String name) {
    return '$nameがリクエスト';
  }

  @override
  String breqActionFailedReason(String reason) {
    return 'リクエストを更新できませんでした: $reason';
  }

  @override
  String breqFooterCta(String query) {
    return '「$query」をリクエスト';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリクエスト',
      one: '1件のリクエスト',
      zero: 'リクエストなし',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => 'リリースを探す';

  @override
  String get breqTryAnotherRelease => '別のリリースを試す';

  @override
  String get breqApproveAndFind => '承認してリリースを探す';

  @override
  String get breqReviewButton => 'ダウンロードを確認';

  @override
  String get breqStopDownload => 'ダウンロードを停止';

  @override
  String get breqStopDownloadConfirm =>
      'このダウンロードを停止しますか？リクエストは承認済みに戻り、別のリリースを選択できるようになります。';

  @override
  String get breqDiscardImport => 'ダウンロードを破棄';

  @override
  String get breqDiscardConfirm =>
      'このダウンロードを破棄しますか？リクエストは失敗としてマークされ、別のリリースで再試行できます。';

  @override
  String get breqFileAnyway => 'ライブラリに追加';

  @override
  String get breqFiledToast => 'ライブラリに追加しました';

  @override
  String get breqDiscardedToast => 'ダウンロードを破棄しました';

  @override
  String get breqStoppedToast => 'ダウンロードを停止しました';

  @override
  String get breqGrabTitle => 'このリリースをダウンロードしますか？';

  @override
  String get breqGrab => 'ダウンロード';

  @override
  String get breqGrabbed => 'ダウンロードを開始しました';

  @override
  String get breqGrabFailed => 'そのダウンロードを開始できませんでした';

  @override
  String get breqReleaseVipWarning => 'このトラッカーはVIPアカウントのみダウンロードを許可しています。';

  @override
  String get breqReleaseNoBookFile =>
      'このリリースにはBookOrbitがライブラリに追加できるブックファイルが含まれていません。';

  @override
  String get breqReleaseCheckFailed =>
      'このリリースの内容を確認できませんでした。もう一度お試しいただくか、別のリリースを選択してください。';

  @override
  String get breqCheckingRelease => 'ファイルを確認中…';

  @override
  String get breqSearchAgain => '再検索';

  @override
  String get breqSearchTerms => '検索語句';

  @override
  String get breqIsbnHint => 'タイトルと著者で検索する場合は空欄にしてください';

  @override
  String get breqSearchingIndexers => 'インデクサーを検索しています。最大1分ほどかかる場合があります。';

  @override
  String get breqReleasesFailed => 'リリースを検索できませんでした。';

  @override
  String get breqNoSourcesSetUp => 'BookOrbitに検索ソースが設定されていません。';

  @override
  String get breqNoSourcesOn => 'BookOrbitですべての検索ソースがオフになっています。';

  @override
  String get breqNoSourceCarries => 'この種類のブックを扱う検索ソースがありません。';

  @override
  String get breqNoReleases => 'リリースが見つかりませんでした。別の検索語句をお試しください。';

  @override
  String get breqFromCache => '最近の検索から';

  @override
  String get breqIndexerUnauthorized => 'ログイン失敗';

  @override
  String get breqIndexerThrottled => 'ビジー';

  @override
  String get breqIndexerTimeout => 'タイムアウト';

  @override
  String get breqIndexerUnreachable => '接続不可';

  @override
  String get breqIndexerNoMedium => '取り扱いなし';

  @override
  String get breqIndexerError => '失敗';

  @override
  String get breqSortBest => '一致度順';

  @override
  String get breqSortSeeders => 'シーダー数';

  @override
  String get breqSortSize => 'サイズ';

  @override
  String get breqSortNewest => '新しい順';

  @override
  String get breqFreeleech => 'フリーリーチ';

  @override
  String get breqVipOnly => 'VIP限定';

  @override
  String get breqAlreadyGrabbed => 'ダウンロード済み';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => 'タイトル';

  @override
  String get breqReasonAuthor => '著者';

  @override
  String get breqReasonUnknownFormat => '不明な形式';

  @override
  String get breqReasonExpectedSize => 'サイズ';

  @override
  String get breqReasonSuspiciousSize => '通常と異なるサイズ';

  @override
  String get breqReasonFreeleech => 'フリーリーチ';

  @override
  String get breqReasonSeveralBooks => '複数冊';

  @override
  String get breqReviewTitle => '確認待ちのダウンロード';

  @override
  String get breqReviewFailed => 'ダウンロードの詳細を読み込めませんでした。';

  @override
  String get breqReviewDockGone => 'ダウンロードしたファイルはBook Dockにありません。';

  @override
  String get breqReviewNoLibrary => 'このリクエストにはブックを追加するライブラリがありません。';

  @override
  String breqGrabFailedReason(String reason) {
    return 'ダウンロードを開始できませんでした: $reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return 'リリースの内容を確認できませんでした: $reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return 'リリースを検索できませんでした: $reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return 'ダウンロードの詳細を読み込めませんでした: $reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリリース',
      one: '1件のリリース',
      zero: 'リリースなし',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String breqSeeders(int seeders, int leechers) {
    return 'シーダー$seeders、リーチャー$leechers';
  }

  @override
  String breqScore(int score) {
    return 'スコア$score';
  }

  @override
  String breqReasonPreferredFormat(String format) {
    return '優先$format';
  }

  @override
  String breqReasonFormat(String format) {
    return '$format';
  }

  @override
  String breqReasonSeeders(String count) {
    return '$countシーダー';
  }

  @override
  String breqReviewScore(int score, int threshold) {
    return '一致スコア$score。スコアが$threshold以上のダウンロードは自動的に追加されます。';
  }

  @override
  String breqReviewRequested(String value) {
    return 'リクエスト済み: $value';
  }

  @override
  String breqReviewImported(String value) {
    return 'ダウンロード済み: $value';
  }

  @override
  String get breqKindBoth => '両方';

  @override
  String get breqEbookLibrary => '電子書籍ライブラリ';

  @override
  String get breqAudiobookLibrary => 'オーディオブックライブラリ';

  @override
  String get breqRequestBoth => '両方をリクエスト';

  @override
  String get breqAddMeToBoth => '両方に自分を追加';

  @override
  String get breqRequestEbook => '電子書籍をリクエスト';

  @override
  String get breqRequestAudiobook => 'オーディオブックをリクエスト';

  @override
  String get breqAddMeEbook => '電子書籍リクエストに自分を追加';

  @override
  String get breqAddMeAudiobook => 'オーディオブックリクエストに自分を追加';

  @override
  String get breqPairSubmitted => '電子書籍とオーディオブックをリクエストしました';

  @override
  String get breqPairOneJoined => '両方をリクエストしました。一方はすでに進行中のため、そのリクエストに追加されました';

  @override
  String get breqJoinedBoth => '両方のリクエストに追加されました';

  @override
  String get breqJoinsOwned => 'リクエストしました。ライブラリにある既存の項目と統合されます';

  @override
  String get speedBookmarkInControls => 'メディアコントロールに速度とブックマークを表示';

  @override
  String get speedBookmarkOnSubtitle =>
      'オン - 通知に再生速度とブックマークを表示し、チャプタースキップはAndroid Autoに表示します';

  @override
  String get speedBookmarkOffSubtitle =>
      'オフ - 通知にチャプタースキップを表示し、再生速度とブックマークはAndroid Autoに表示します';

  @override
  String get lockSeekBar => 'シークバーをロック';

  @override
  String get lockSeekBarOnSubtitle =>
      'オン - 通知、ロック画面、車載画面のシークバーに進捗を表示しますが、ドラッグはできません';

  @override
  String get lockSeekBarOffSubtitle => 'オフ - 通知、ロック画面、車載画面のシークバーをドラッグして移動できます';

  @override
  String get autoRewindOnResume => '再開時の自動巻き戻し';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return 'オン - 一時停止時間に応じて$min秒〜$max秒巻き戻します';
  }

  @override
  String get autoRewindOffSubtitle => 'オフ';

  @override
  String get rewindRange => '巻き戻し範囲';

  @override
  String get rewindAfterPausedFor => '巻き戻しまでの停止時間';

  @override
  String get rewindAnyPause => 'すべての一時停止';

  @override
  String get rewindAlwaysLabel => '常時';

  @override
  String get rewindAlwaysDescription => '短い中断の後でも、再開するたびに巻き戻します';

  @override
  String rewindAfterDescription(String seconds) {
    return '$seconds秒以上一時停止した場合のみ巻き戻します';
  }

  @override
  String get chapterBarrier => 'チャプター境界';

  @override
  String get chapterBarrierSubtitle => '現在のチャプターの先頭より前には自動巻き戻ししません';

  @override
  String get rewindInstant => '即時';

  @override
  String rewindPause(String duration) {
    return '$durationの一時停止';
  }

  @override
  String get rewindNoRewind => '巻き戻しなし';

  @override
  String rewindSeconds(String seconds) {
    return '$seconds秒巻き戻し';
  }

  @override
  String get sectionSleepTimer => 'スリープタイマー';

  @override
  String get sleep => 'スリープ';

  @override
  String get sleepTimer => 'スリープタイマー';

  @override
  String get shakeDuringSleepTimer => 'スリープタイマー中のシェイク動作';

  @override
  String get shakeOff => 'オフ';

  @override
  String get shakeAddTime => '時間を追加';

  @override
  String get shakeReset => 'リセット';

  @override
  String get shakeAdds => 'シェイクでの追加時間';

  @override
  String get sleepAddAmount => '追加時間';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes分';
  }

  @override
  String get shakeSensitivity => 'シェイク感度';

  @override
  String get shakeSensitivityVeryLow => 'とても低い';

  @override
  String get shakeSensitivityLow => '低い';

  @override
  String get shakeSensitivityMedium => '普通';

  @override
  String get shakeSensitivityHigh => '高い';

  @override
  String get shakeSensitivityVeryHigh => 'とても高い';

  @override
  String get buttonDuringSleepTimer => '終了間際のヘッドホンボタン';

  @override
  String get buttonDuringSleepTimerHint =>
      '終了間際のフェードアウト中に1回押すと、一時停止ではなくタイマーをリセットします。2回押しは引き続きスキップします。';

  @override
  String get resetTimerOnPause => '一時停止時にタイマーをリセット';

  @override
  String get resetTimerOnPauseOnSubtitle => '再開時にタイマーを最初からやり直します';

  @override
  String get resetTimerOnPauseOffSubtitle => 'タイマーは停止した位置から再開します';

  @override
  String get fadeVolumeBeforeSleep => 'スリープ前に音量をフェードアウト';

  @override
  String get fadeVolumeOnSubtitle => '最後の30秒間で音量を徐々に下げます';

  @override
  String get fadeVolumeOffSubtitle => 'タイマー終了時に再生を即座に停止します';

  @override
  String get autoSleepTimer => '自動スリープタイマー';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start - $end - $duration分';
  }

  @override
  String get autoSleepTimerOffSubtitle => '指定した時間帯にスリープタイマーを自動で開始します';

  @override
  String get windowStart => '開始時刻';

  @override
  String get windowEnd => '終了時刻';

  @override
  String get timerDuration => 'タイマー時間';

  @override
  String get timer => 'タイマー';

  @override
  String get endOfChapter => 'チャプターの終わり';

  @override
  String startMinTimer(int minutes) {
    return '$minutes分のタイマーを開始';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return '$count$label後にスリープ';
  }

  @override
  String get addMoreTime => '時間を延長';

  @override
  String get cancelTimer => 'タイマーを解除';

  @override
  String chaptersLeftCount(int count) {
    return '残り$countチャプター';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count章';
  }

  @override
  String get sectionDownloadsAndStorage => 'ダウンロードとストレージ';

  @override
  String get downloadOverWifiOnly => 'ダウンロードネットワーク';

  @override
  String get downloadOverWifiOnSubtitle => 'Wi-Fiのみ';

  @override
  String get downloadOverWifiOffSubtitle => 'すべての接続';

  @override
  String get autoDownloadOnWifi => '再生開始したブックを自動ダウンロード';

  @override
  String get autoDownloadOnWifiInfoTitle => '再生開始したブックを自動ダウンロード';

  @override
  String get autoDownloadOnWifiInfoContent =>
      'ブックのストリーミング再生を開始すると、手動でダウンロードしなくてもオフラインで聴けるように、ブック全体がバックグラウンドでダウンロードされます。このダウンロードは上記の「ダウンロードネットワーク」設定に従うため、モバイルデータ通信でも実行したい場合は「すべての接続」に設定してください。';

  @override
  String get autoDownloadOnWifiOnSubtitle =>
      'ストリーミングしたブックをバックグラウンドで自動ダウンロードします';

  @override
  String get autoDownloadOnWifiOffSubtitle => 'オフ';

  @override
  String get concurrentDownloads => '同時ダウンロード数';

  @override
  String get autoDownload => '自動ダウンロード';

  @override
  String get autoDownloadSubtitle =>
      'シリーズ、ポッドキャスト、プレイリスト、コレクションの各詳細ページから有効にします';

  @override
  String get autoDownloadEnabledFor => '有効な項目';

  @override
  String get autoDownloadEnabledForNone => 'まだありません';

  @override
  String get autoDownloadSourceUnnamed => '未読み込み';

  @override
  String get keepNext => '次の項目を保持';

  @override
  String get keepNextInfoTitle => '次の項目を保持';

  @override
  String get keepNextInfoContent =>
      '現在再生中の項目を含め、ダウンロード済みとして保持する数です。例えば「次の3件を保持」では、現在のブックに加えて同じシリーズ、ポッドキャスト、プレイリスト、またはコレクション内の次の2件がダウンロードされた状態で保持されます。これは有効にしたすべての自動ダウンロードに適用されます。';

  @override
  String get deleteAbsorbedDownloads => '再生済みのダウンロードを削除';

  @override
  String get deleteAbsorbedDownloadsInfoTitle => '再生済みのダウンロードを削除';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      '有効にすると、Absorbで再生済みになったダウンロード済みのブックやエピソードがこのデバイスから自動的に削除されます。Webや別のデバイスで再生済みにしても、このデバイスのダウンロードは削除されません。';

  @override
  String get deleteAbsorbedOnSubtitle => '空き容量を増やすため、再生済みの項目を削除します';

  @override
  String get deleteAbsorbedOffSubtitle => 'オフ - 再生済みのダウンロードを保持します';

  @override
  String get downloadLocation => 'ダウンロード先';

  @override
  String get storageUsed => '使用中のストレージ';

  @override
  String storageUsedByDownloads(String size) {
    return 'ダウンロードで$size使用中';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '$total中$free空き';
  }

  @override
  String get manageDownloads => 'ダウンロードを管理';

  @override
  String get streamingCache => 'ストリーミングキャッシュ';

  @override
  String get streamingCacheInfoTitle => 'ストリーミングキャッシュ';

  @override
  String get streamingCacheInfoContent =>
      'ストリーミング再生した音声をディスクにキャッシュし、巻き戻しや聴き直し時に再ダウンロードしないようにします。キャッシュは自動管理され、上限に達すると古いファイルから削除されます。これは完全にダウンロードされたブックとは別管理です。';

  @override
  String get streamingCacheOff => 'オフ';

  @override
  String get streamingCacheOffSubtitle => 'オフ - キャッシュせずにストリーミング再生します';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size MB - 最近ストリーミングした音声をディスクにキャッシュします';
  }

  @override
  String get clearCache => 'キャッシュをクリア';

  @override
  String get streamingCacheCleared => 'ストリーミングキャッシュをクリアしました';

  @override
  String get sectionLibrary => 'ライブラリ';

  @override
  String get hideEbookOnlyTitles => '電子書籍のみのタイトルを非表示';

  @override
  String get hideEbookOnlyOnSubtitle => '音声ファイルのないブックを非表示にします';

  @override
  String get hideEbookOnlyOffSubtitle => 'オフ - すべてのライブラリ項目を表示します';

  @override
  String get audibleRatings => 'Audibleの評価';

  @override
  String get audibleRatingsOnSubtitle => 'オン - ブックの詳細にAudibleの評価を表示します';

  @override
  String get audibleRatingsOffSubtitle => 'オフ - Audibleの検索や星評価を表示しません';

  @override
  String get homeCardsOpenDetails => 'ホームから詳細を開く';

  @override
  String get homeCardsOpenDetailsOnSubtitle =>
      '「再生を続ける」または「読書を続ける」カードをタップすると詳細を開きます';

  @override
  String get homeCardsOpenDetailsOffSubtitle =>
      '「再生を続ける」または「読書を続ける」カードをタップすると前回の続きから再開します';

  @override
  String get showGoodreadsButton => 'Goodreadsボタンを表示';

  @override
  String get showGoodreadsOnSubtitle => 'ブック詳細シートにGoodreadsへのリンクを表示します';

  @override
  String get showGoodreadsOffSubtitle => 'オフ - Goodreadsボタンを非表示にします';

  @override
  String get sectionPermissions => '権限';

  @override
  String get notifications => '通知';

  @override
  String get notificationsSubtitle => 'ダウンロードの進行状況と再生コントロール用です';

  @override
  String get notificationsAlreadyEnabled => '通知はすでに有効です';

  @override
  String get unrestrictedBattery => 'バッテリー制限なし';

  @override
  String get unrestrictedBatterySubtitle => 'Androidによるバックグラウンド再生の強制終了を防ぎます';

  @override
  String get batteryAlreadyUnrestricted => 'バッテリーはすでに制限なしです';

  @override
  String get sectionIssuesAndSupport => '不具合とサポート';

  @override
  String get bugsAndFeatureRequests => 'バグ報告と機能リクエスト';

  @override
  String get bugsAndFeatureRequestsSubtitle => 'GitHubでIssueを作成します';

  @override
  String get joinDiscord => 'Discordに参加';

  @override
  String get joinDiscordSubtitle => 'コミュニティ、サポート、最新情報';

  @override
  String get contact => 'お問い合わせ';

  @override
  String get contactSubtitle => 'メールでデバイス情報を送信します';

  @override
  String get enableLogging => 'ログ記録を有効化';

  @override
  String get enableLoggingOnSubtitle => 'オン - ログを記録しています（再起動で適用）';

  @override
  String get enableLoggingOffSubtitle => 'オフ - ログを記録しません';

  @override
  String get loggingEnabledSnackbar => 'ログ記録を有効にしました - 記録を開始するにはアプリを再起動してください';

  @override
  String get loggingDisabledSnackbar => 'ログ記録を無効にしました - 記録を停止するにはアプリを再起動してください';

  @override
  String get sendLogs => 'ログをエクスポート';

  @override
  String get sendLogsSubtitle => '.txtログファイルをダウンロードまたは共有します';

  @override
  String failedToShare(String error) {
    return 'エクスポートに失敗しました: $error';
  }

  @override
  String get clearLogs => 'ログをクリア';

  @override
  String get logsCleared => 'ログをクリアしました';

  @override
  String get clearLogsQuestion => 'ログをクリアしますか？';

  @override
  String get clearLogsContent => 'この操作は取り消せません。必要な場合は先に送信してください。';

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
  String get sectionAdvanced => '詳細設定';

  @override
  String get localServer => 'ローカルサーバー';

  @override
  String get localServerInfoTitle => 'ローカルサーバー';

  @override
  String get localServerInfoContent =>
      '自宅でAudiobookshelfサーバーを運用している場合、ここにローカル/LAN URLを設定できます。自宅ネットワークにいることを検出すると、Absorbは自動的に高速なローカル接続に切り替え、外出時はリモートURLにフォールバックします。';

  @override
  String get localServerOnConnectedSubtitle => 'ローカルサーバー経由で接続中';

  @override
  String get localServerOnRemoteSubtitle => '有効 - リモートサーバーを使用中';

  @override
  String get localServerOffSubtitle => '自宅Wi-Fi接続時にLANサーバーへ自動切り替えします';

  @override
  String get localServerUrlLabel => 'ローカルサーバーURL';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar =>
      'ローカルサーバーURLを設定しました - 自宅ネットワーク接続時に自動で接続します';

  @override
  String get disableAudioFocus => 'オーディオフォーカスを無効化';

  @override
  String get disableAudioFocusInfoTitle => 'オーディオフォーカス';

  @override
  String get disableAudioFocusInfoContent =>
      'デフォルトでは、Androidは一度に1つのアプリにのみオーディオ「フォーカス」を与えます。Absorbが再生されると、他のオーディオ（音楽や動画）は一時停止します。オーディオフォーカスを無効にすると、Absorbを他のアプリと同時に再生できます。通話時はこの設定に関わらず再生が一時停止します。';

  @override
  String get disableAudioFocusOnSubtitle =>
      'オン - 他のオーディオと同時に再生します（通話時は一時停止します）';

  @override
  String get disableAudioFocusOffSubtitle => 'オフ - Absorbの再生時に他のオーディオを一時停止します';

  @override
  String get restartRequired => '再起動が必要です';

  @override
  String get restartRequiredContent =>
      'オーディオフォーカスの変更を反映するには、アプリを完全に再起動する必要があります。今すぐアプリを閉じますか？';

  @override
  String get closeApp => 'アプリを閉じる';

  @override
  String get trustAllCertificates => 'すべての証明書を信頼する';

  @override
  String get trustAllCertificatesInfoTitle => '自己署名証明書';

  @override
  String get mp3IndexSeeking => 'MP3インデックスシーク';

  @override
  String get mp3IndexSeekingInfoTitle => 'MP3インデックスシーク';

  @override
  String get mp3IndexSeekingInfoContent =>
      'MP3ファイルで正しい位置にシークできない場合にのみ有効にしてください。シークのずれは通常、可変ビットレート（VBR）のMP3が原因です。インデックスシークはファイルの読み込み時に正確な時間マップを構築するため、大きなMP3の終盤へ移動する際に時間がかかる場合があります。特にストリーミング時はその位置までファイルを読み込む必要があるため時間がかかります。次にブックまたはポッドキャストのエピソードを開始したときから有効になります。';

  @override
  String get mp3IndexSeekingOnSubtitle => 'オン - VBR MP3ファイルで正確にシークします';

  @override
  String get mp3IndexSeekingOffSubtitle => 'オフ - 通常のシークを使用します';

  @override
  String get trustAllCertificatesInfoContent =>
      'Audiobookshelfサーバーが自己署名証明書またはカスタムルートCAを使用している場合に有効にしてください。有効にすると、Absorbはすべての接続でTLS証明書の検証をスキップします。信頼できるネットワークでのみ有効にしてください。';

  @override
  String get trustAllCertificatesOnSubtitle => 'オン - すべての証明書を受け入れます';

  @override
  String get trustAllCertificatesOffSubtitle => 'オフ - 信頼された証明書のみ受け入れます';

  @override
  String get supportTheDev => '開発者を支援';

  @override
  String get buyMeACoffee => 'コーヒーをおごる';

  @override
  String appVersionFormat(String version) {
    return 'Absorb v$version';
  }

  @override
  String betaLabel(int number) {
    return 'ベータ$number';
  }

  @override
  String appVersionWithServerFormat(String version, String serverVersion) {
    return 'Absorb v$version  -  サーバー $serverVersion';
  }

  @override
  String get backupAndRestore => 'バックアップと復元';

  @override
  String get backupAndRestoreSubtitle => 'すべての設定をファイルに保存または復元します';

  @override
  String get backUp => 'バックアップ';

  @override
  String get restore => '復元';

  @override
  String get allBookmarks => 'すべてのブックマーク';

  @override
  String get allBookmarksSubtitle => 'すべてのブックのブックマークを表示します';

  @override
  String get switchAccount => 'アカウントを切り替え';

  @override
  String get addAccount => 'アカウントを追加';

  @override
  String get logOut => 'ログアウト';

  @override
  String get includeLoginInfoTitle => 'ログイン情報を含めますか？';

  @override
  String get includeLoginInfoContent =>
      '保存されているすべてのアカウントのログイン認証情報をバックアップに含めますか？\n\n新しいデバイスでの復元が簡単になりますが、ファイルに認証トークンが含まれます。';

  @override
  String get noSettingsOnly => 'いいえ、設定のみ';

  @override
  String get yesIncludeAccounts => 'はい、アカウントも含める';

  @override
  String get backupSavedWithAccounts => 'バックアップを保存しました（アカウントを含む）';

  @override
  String get backupSavedSettingsOnly => 'バックアップを保存しました（設定のみ）';

  @override
  String backupFailed(String error) {
    return 'バックアップに失敗しました: $error';
  }

  @override
  String get restoreBackupTitle => 'バックアップを復元しますか？';

  @override
  String get restoreBackupContent => '現在のすべての設定がバックアップの内容に置き換わります。';

  @override
  String fromAbsorbVersion(String version) {
    return 'Absorb v$versionから';
  }

  @override
  String restoreAccountsChip(int count) {
    return '$count件のアカウント';
  }

  @override
  String restoreBookmarksChip(int count) {
    return '$count冊のブックマーク';
  }

  @override
  String get restoreCustomHeadersChip => 'カスタムヘッダー';

  @override
  String get invalidBackupFile => '無効なバックアップファイルです';

  @override
  String get settingsRestoredSuccessfully => '設定を復元しました';

  @override
  String restoreFailed(String error) {
    return '復元に失敗しました: $error';
  }

  @override
  String get logOutTitle => 'ログアウトしますか？';

  @override
  String get logOutContent => 'ログアウトします。ダウンロード済みの項目はこのデバイスに残ります。';

  @override
  String get signOut => 'ログアウト';

  @override
  String get changePasswordTitle => 'パスワードを変更';

  @override
  String get changePasswordSubtitle => 'Audiobookshelfのパスワードを安全に更新します';

  @override
  String get currentPassword => '現在のパスワード';

  @override
  String get newPassword => '新しいパスワード';

  @override
  String get confirmNewPassword => '新しいパスワード（確認）';

  @override
  String get passwordChangeEffect =>
      'パスワードを変更すると、他のAudiobookshelfセッションからログアウトされます。このデバイスはログインしたままになります。';

  @override
  String get passwordFieldsRequired => 'すべてのパスワード欄を入力してください';

  @override
  String get passwordsDoNotMatch => '新しいパスワードが一致しません';

  @override
  String get passwordChanged => 'パスワードを変更しました。他のログイン済みデバイスは切断されました。';

  @override
  String get passwordInvalid => '現在のパスワードが正しくありません';

  @override
  String get passwordChangeUnsupported =>
      'このサーバーバージョンはAbsorbでの安全なパスワード変更に対応していません';

  @override
  String get passwordChangeFailed => 'パスワードを変更できませんでした';

  @override
  String get otherUserPasswordResetWarning =>
      'このパスワードを変更すると、ユーザーはすべてのデバイスからログアウトされます。';

  @override
  String get manageSessionsTitle => 'ログイン中のデバイス';

  @override
  String get manageSessionsSubtitle => 'Audiobookshelfのセッションを確認・削除します';

  @override
  String get sessionsCurrent => 'このデバイス';

  @override
  String get sessionsUnknownDevice => '不明なデバイス';

  @override
  String sessionsLastActive(String date) {
    return '最終アクティブ: $date';
  }

  @override
  String get sessionsNone => 'アクティブなセッションはありません';

  @override
  String get sessionsLoadMore => 'さらに読み込む';

  @override
  String get sessionsUnsupported => 'セッション管理にはAudiobookshelf 2.36以降が必要です。';

  @override
  String get sessionsLoadFailed => 'ログイン中のデバイスを読み込めませんでした';

  @override
  String get sessionsLegacyNotice =>
      'このログインにはリフレッシュセッションがないため、Absorbはリスト内でこのデバイスを識別できません。';

  @override
  String get sessionsRemove => 'デバイスをログアウト';

  @override
  String get sessionsRemoveTitle => 'このデバイスをログアウトしますか？';

  @override
  String get sessionsRemoveContent =>
      'リフレッシュセッションを削除します。現在のアクセスは、短期トークンの有効期限が切れるまで引き続き機能する場合があります。';

  @override
  String get sessionsRemoved => 'デバイスをログアウトしました';

  @override
  String get sessionsRemoveFailed => 'そのデバイスをログアウトできませんでした';

  @override
  String get sessionsSignOutAll => 'すべてのデバイスをログアウト';

  @override
  String get sessionsSignOutAllTitle => 'すべてのデバイスからログアウトしますか？';

  @override
  String get sessionsSignOutAllContent =>
      'このデバイスを含むすべてのリフレッシュセッションを削除します。既存のアクセストークンは有効期限が切れるまで機能する場合があります。';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return 'スケジュールはサーバー時刻（$timeZone）を使用します';
  }

  @override
  String get podcastScheduleServerTimeUnknown => 'スケジュールはサーバー時刻を使用します';

  @override
  String get editServerAddressTitle => 'サーバーアドレスを編集';

  @override
  String editServerAddressSubtitle(String username) {
    return '$usernameのアドレスを更新します。サーバーのURLが変わったものの同じサーバーを使い続ける場合に使用してください。統計やダウンロードは保持されます。';
  }

  @override
  String get editServerAddressField => 'サーバーアドレス';

  @override
  String get editServerAddressUpdated => 'サーバーアドレスを更新しました';

  @override
  String get editServerAddressFailed => 'サーバーアドレスを更新できませんでした';

  @override
  String get editServerAddressAction => 'サーバーアドレスを編集';

  @override
  String get editServerConnectionTitle => 'サーバー接続を編集';

  @override
  String editServerConnectionSubtitle(String username) {
    return '$usernameのサーバーアドレスとカスタムヘッダーを更新します。統計やダウンロードは保持されます。';
  }

  @override
  String get editServerConnectionAction => 'サーバー接続を編集';

  @override
  String get editServerConnectionUpdated => 'サーバー接続を更新しました';

  @override
  String get editServerConnectionFailed => 'サーバー接続を更新できませんでした';

  @override
  String get editCustomHeadersDescription =>
      'Cloudflareトンネルやリバースプロキシに使用します。これらのヘッダーはこの保存済みアカウントにのみ適用されます。';

  @override
  String get removeAccountAction => 'アカウントを削除';

  @override
  String get removeAccountTitle => 'アカウントを削除しますか？';

  @override
  String removeAccountContent(String username, String server) {
    return '$serverの$usernameを保存済みアカウントから削除しますか？\n\n後から再度ログインすることでいつでも追加できます。';
  }

  @override
  String get switchAccountTitle => 'アカウントを切り替えますか？';

  @override
  String switchAccountContent(String username, String server) {
    return '$serverの$usernameに切り替えますか？\n\n現在の再生は停止され、別のアカウントのデータでアプリが再読み込みされます。';
  }

  @override
  String get switchButton => '切り替え';

  @override
  String get downloadLocationSheetTitle => 'ダウンロード先';

  @override
  String get downloadLocationSheetSubtitle => 'オーディオブックの保存先を選択します';

  @override
  String get currentLocation => '現在の保存先';

  @override
  String get existingDownloadsWarning =>
      '既存のダウンロードは現在の場所に残ります。新しいパスは今後のダウンロードにのみ適用されます。';

  @override
  String get chooseFolder => 'フォルダを選択';

  @override
  String get openFolder => 'フォルダを開く';

  @override
  String get chooseDownloadFolder => 'ダウンロードフォルダを選択';

  @override
  String get storagePermissionDenied =>
      'ストレージ権限が恒久的に拒否されています - アプリ設定で有効にしてください';

  @override
  String get openSettings => '設定を開く';

  @override
  String get storagePermissionRequired => 'カスタムダウンロード先を使用するにはストレージ権限が必要です';

  @override
  String get cannotWriteToFolder =>
      'そのフォルダに書き込めません - 別の場所を選択するか、システム設定でファイルアクセスを許可してください';

  @override
  String downloadLocationSetTo(String label) {
    return 'ダウンロード先を$labelに設定しました';
  }

  @override
  String get resetToDefault => 'デフォルトにリセット';

  @override
  String get resetToDefaultStorage => 'デフォルトのストレージにリセット';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のダウンロードが、開けなくなった古いカスタムフォルダ内にあります。再ダウンロードするか、この通知を閉じてください。',
      one: '1件のダウンロードが、開けなくなった古いカスタムフォルダ内にあります。再ダウンロードするか、この通知を閉じてください。',
    );
    return '$_temp0';
  }

  @override
  String get redownload => '再ダウンロード';

  @override
  String get redownloadStarted => '再ダウンロード中';

  @override
  String get dismiss => '閉じる';

  @override
  String get tipsAndHiddenFeatures => 'ヒントと隠し機能';

  @override
  String get tipsSubtitle => 'Absorbを最大限に活用しましょう';

  @override
  String get adminTitle => 'サーバー管理';

  @override
  String get adminTasksTitle => 'サーバーアクティビティ';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のタスクを実行中',
      one: '1件のタスクを実行中',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => '最近のサーバーアクティビティ';

  @override
  String get adminTasksEmpty => '実行中のサーバータスクはありません';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '$added件追加 - $updated件更新 - $missing件不明';
  }

  @override
  String get adminServer => 'サーバー';

  @override
  String get adminVersion => 'バージョン';

  @override
  String get adminUsers => 'ユーザー';

  @override
  String get adminOnline => 'オンライン';

  @override
  String get adminBackup => 'バックアップ';

  @override
  String get adminPurgeCache => 'キャッシュをクリア';

  @override
  String get adminManage => '管理';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount件のアカウント - $onlineCount人オンライン';
  }

  @override
  String get adminPodcasts => 'ポッドキャスト';

  @override
  String get adminPodcastsSubtitle => '番組を検索・追加・管理します';

  @override
  String get adminScan => 'スキャン';

  @override
  String get adminScanning => 'スキャン中…';

  @override
  String get adminMatchAll => 'すべてマッチ';

  @override
  String get adminMatching => 'マッチング中…';

  @override
  String get adminMatchAllTitle => 'すべての項目をマッチしますか？';

  @override
  String adminMatchAllContent(String name) {
    return '$name内のすべての項目のメタデータをマッチしますか？これには時間がかかる場合があります。';
  }

  @override
  String adminScanStarted(String name) {
    return '$nameのスキャンを開始しました';
  }

  @override
  String get adminBackupCreated => 'バックアップを作成しました';

  @override
  String get adminBackupFailed => 'バックアップに失敗しました';

  @override
  String get adminCachePurged => 'キャッシュをクリアしました';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => 'アプリで開く';

  @override
  String get adminRmabAdd => 'ReadMeABook連携を追加';

  @override
  String get adminRmabUrlTitle => 'ReadMeABook URL';

  @override
  String get adminRmabUrlHelp =>
      'ログイントークン付きのURLを貼り付けてください。RMABの「Admin」＞「Users」で生成できます。';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=…';

  @override
  String get adminRmabInvalidUrl => '有効なhttp(s) URLを入力してください';

  @override
  String get adminRmabSaved => 'ReadMeABookを保存しました';

  @override
  String get adminRmabRemoved => 'ReadMeABookを削除しました';

  @override
  String get adminRmabReload => '再読み込み';

  @override
  String get adminRmabLoadFailed => 'ReadMeABookを読み込めませんでした。URLを確認してください。';

  @override
  String get adminRmabConnected => '接続済み';

  @override
  String get adminRmabAskAdmin => 'サーバー管理者からログインURLを取得してください';

  @override
  String get adminRmabUrlHelpUser =>
      'サーバー管理者からログインURLを取得してください。RMAB > Admin > Usersで生成できます。';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABookは、オーディオブックのリクエストとダウンロードを行うセルフホスト型サービスです。サーバー管理者によるインストールと設定が必要です。';

  @override
  String get rmabConfigTitle => 'ReadMeABookを接続';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABookは、オーディオブックをリクエストするためのセルフホスト型サービスです。RMABの「Admin Dashboard > Settings > API」でAPIトークンを生成し、以下にサーバーURLとトークンを貼り付けてください。Absorb自体はコンテンツをホストしたりダウンロードしたりせず、サーバーにリクエストを送信するだけです。';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABookは、オーディオブックをリクエストするためのセルフホスト型サービスです。サーバー管理者にRMABのURLとAPIトークンを確認してください。Absorb自体はコンテンツをホストしたりダウンロードしたりせず、サーバーにリクエストを送信するだけです。';

  @override
  String get rmabConfigLearnMore => 'ReadMeABookについて詳しく見る';

  @override
  String get rmabConfigBaseUrlLabel => 'RMABサーバーURL';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.example.com';

  @override
  String get rmabConfigTokenLabel => 'APIトークン';

  @override
  String get rmabConfigTokenHint => 'rmab_…';

  @override
  String get rmabConfigLegacyUrlLabel => 'Web UIログインURL（任意）';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.example.com/?token=…';

  @override
  String get rmabConfigLegacyUrlHelp =>
      '自動ログインURLを貼り付けると、「ブラウザ表示で開く」でログイン済みの状態で開けます。通常のログインを使用する場合は空欄のままにしてください。';

  @override
  String get rmabConfigHeadersHelp =>
      'Cloudflare Accessなどのリバースプロキシ向けに、すべてのReadMeABookリクエストで送信される追加ヘッダーです。';

  @override
  String get rmabConfigConnect => '接続';

  @override
  String get rmabConfigDisconnect => '切断';

  @override
  String get rmabConfigOpenWebView => 'ブラウザ表示で開く';

  @override
  String rmabConfigConnectedAs(String name) {
    return '$nameとして接続中';
  }

  @override
  String get rmabConfigErrorInvalidUrl => '有効なhttp(s) URLを入力してください';

  @override
  String get rmabConfigErrorMissingToken => 'APIトークンを入力してください';

  @override
  String get rmabConfigErrorUnauthorized => 'トークンがサーバーに拒否されました';

  @override
  String get rmabConfigErrorForbidden => 'このトークンではその操作が許可されていません';

  @override
  String get rmabConfigErrorNetwork => 'RMABに接続できませんでした。URLを確認してください。';

  @override
  String get rmabConfigErrorGeneric => '接続できませんでした';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABookを接続しました';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABookを切断しました';

  @override
  String get rmabRequestCta => 'ReadMeABookでリクエスト';

  @override
  String get rmabSearchHeader => 'ReadMeABookでリクエスト';

  @override
  String get rmabSearchHint => 'タイトルまたは著者で検索';

  @override
  String get rmabSearchEmpty => 'ReadMeABookサーバーに一致する項目がありません';

  @override
  String get rmabSearchError => 'ReadMeABookを検索できませんでした';

  @override
  String get rmabSearchPrompt => '検索するタイトルまたは著者を入力してください';

  @override
  String get rmabSearchFooterPrompt => '他の作品をお探しですか？';

  @override
  String rmabSearchFooterCta(String query) {
    return 'ReadMeABookで「$query」を検索';
  }

  @override
  String get rmabBookDetailExplainer =>
      'このリクエストはReadMeABookサーバー経由で送信されます。管理者が確認して処理します。状況はReadMeABookタイルの「マイリクエスト」から確認できます。';

  @override
  String get rmabBookAlreadyAvailable => 'すでにライブラリにあります';

  @override
  String get rmabBookAlreadyRequested => 'すでにリクエスト済みです';

  @override
  String get rmabRequestSubmitting => '送信中…';

  @override
  String get rmabRequestSent => 'リクエストを送信しました';

  @override
  String get rmabRequestErrorAlreadyAvailable => 'すでにライブラリにあります';

  @override
  String get rmabRequestErrorBeingProcessed => 'すでに処理中です';

  @override
  String get rmabRequestErrorDuplicate => 'すでにリクエスト済みです';

  @override
  String get rmabRequestErrorValidation => 'リクエストを送信できませんでした';

  @override
  String get rmabRequestErrorUserNotFound =>
      'トークンのユーザーが存在しません。ReadMeABookを再接続してください。';

  @override
  String get rmabRequestErrorIgnored => 'このブックは無視リストに含まれています';

  @override
  String get rmabRequestErrorGeneric => 'リクエストを送信できませんでした';

  @override
  String get rmabRequestErrorTokenRejected =>
      'トークンがサーバーに拒否されました。ReadMeABookを再接続してください。';

  @override
  String get rmabMyRequestsTab => 'マイリクエスト';

  @override
  String get rmabSetupTab => 'セットアップ';

  @override
  String get rmabMyRequestsEmpty => 'まだリクエストしたブックはありません';

  @override
  String get rmabMyRequestsError => 'リクエストを読み込めませんでした';

  @override
  String get rmabMyRequestsRefresh => '更新';

  @override
  String get rmabRequestDetailTitle => 'リクエストの詳細';

  @override
  String get rmabRequestDetailStatus => 'ステータス';

  @override
  String get rmabRequestDetailRequestedOn => 'リクエスト日時';

  @override
  String get rmabRequestDetailCompletedOn => '完了日時';

  @override
  String get rmabRequestDetailProgress => '進捗';

  @override
  String get rmabStatusActive => '処理中';

  @override
  String get rmabStatusWaiting => '待機中';

  @override
  String get rmabStatusAvailable => '利用可能';

  @override
  String get rmabStatusDownloaded => 'ダウンロード済み';

  @override
  String get rmabStatusFailed => '失敗';

  @override
  String get rmabStatusCancelled => 'キャンセル済み';

  @override
  String get rmabStatusDenied => '拒否';

  @override
  String get rmabStatusUnknown => '不明';

  @override
  String narratedBy(String narrator) {
    return 'ナレーター: $narrator';
  }

  @override
  String get onAudible => 'Audibleで';

  @override
  String percentComplete(String percent) {
    return '$percent%完了';
  }

  @override
  String get absorbing => 'Absorb中…';

  @override
  String get absorbAgain => 'もう一度Absorb';

  @override
  String get absorb => 'Absorb';

  @override
  String get ebookOnlyNoAudio => '電子書籍のみ - 音声なし';

  @override
  String get absorbAudioNotDownloaded => '音声がダウンロードされていません';

  @override
  String get absorbAudioNotDownloadedEbookOnly => '音声がダウンロードされていません（電子書籍のみ）';

  @override
  String get fullyAbsorbed => 'Absorb完了';

  @override
  String get fullyAbsorbAction => 'Absorb完了にする';

  @override
  String get fullyAbsorbAllAction => 'すべてAbsorb完了にする';

  @override
  String get removeFromAbsorbing => 'Absorbingから削除';

  @override
  String get addToAbsorbing => 'Absorbingに追加';

  @override
  String get absorbNext => '次にAbsorb';

  @override
  String get absorbNextAdded => 'Absorbingの次に追加しました';

  @override
  String get absorbLast => '最後にAbsorb';

  @override
  String get absorbNextHint => '現在再生中のすぐ後';

  @override
  String get absorbLastHint => 'リストの最後';

  @override
  String get removedFromAbsorbing => 'Absorbingから削除しました';

  @override
  String get addedToAbsorbing => 'Absorbingに追加しました';

  @override
  String get removeFromContinueListening => '「聴き続ける」から削除';

  @override
  String get removedFromContinueListening => '「聴き続ける」から削除しました';

  @override
  String get removeFromContinueReading => '「読み続ける」から削除';

  @override
  String get removedFromContinueReading => '「読み続ける」から削除しました';

  @override
  String get sessionAdd => 'セッションを追加';

  @override
  String sessionListenedFor(String duration) {
    return '$duration聴取';
  }

  @override
  String sessionReadFor(String duration) {
    return '$duration読書';
  }

  @override
  String get sessionStartLabel => '開始日時';

  @override
  String get sessionAdded => 'セッションを追加しました';

  @override
  String get sessionAddFailed => 'セッションを追加できませんでした';

  @override
  String get removeSeriesFromContinueSeries => '「シリーズを続ける」から削除';

  @override
  String get removedSeriesFromContinueSeries => '「シリーズを続ける」から削除しました';

  @override
  String get couldNotUpdate => '更新できませんでした。もう一度お試しください';

  @override
  String get addToPlaylist => 'プレイリストに追加';

  @override
  String get addToCollection => 'コレクションに追加';

  @override
  String get downloadEbook => '電子書籍をダウンロード';

  @override
  String get downloadEbookAgain => '電子書籍を再ダウンロード';

  @override
  String get resetProgress => '進捗をリセット';

  @override
  String get lookupLocalMetadata => 'ローカルメタデータを検索';

  @override
  String get reLookupLocalMetadata => 'ローカルメタデータを再検索';

  @override
  String get clearLocalMetadata => 'ローカルメタデータをクリア';

  @override
  String get searchOnGoodreads => 'Goodreadsで検索';

  @override
  String get editServerDetails => 'サーバー詳細を編集';

  @override
  String get encodeTab => 'エンコード';

  @override
  String get codec => 'コーデック';

  @override
  String get bitrate => 'ビットレート';

  @override
  String get channels => 'チャンネル';

  @override
  String get mono => 'モノラル';

  @override
  String get stereo => 'ステレオ';

  @override
  String get startM4bEncode => 'M4Bエンコードを開始';

  @override
  String get encodeStarted => 'M4Bエンコードを開始しました';

  @override
  String get encodeFailed => 'エンコードを開始できませんでした';

  @override
  String get encodeFinished => 'M4Bエンコードが完了しました';

  @override
  String get currentlyLabel => '現在:';

  @override
  String encodeOutputPathNote(String path) {
    return '完成したM4Bは次のオーディオブックフォルダに保存されます: $path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return '元の音声ファイルのバックアップは /metadata/cache/items/$itemId/ に保存されます。アイテムのキャッシュを定期的に削除してください。';
  }

  @override
  String get encodeTimeNote => 'エンコードには最大30分かかる場合があります。';

  @override
  String get encodeRescanNote =>
      'ウォッチャーを無効にしている場合は、後でこのオーディオブックを再スキャンする必要があります。';

  @override
  String get aboutSection => '概要';

  @override
  String chaptersCount(int count) {
    return 'チャプター ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return '音声トラック ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return 'ライブラリファイル ($count)';
  }

  @override
  String get chapters => 'チャプター';

  @override
  String get noChaptersBook => 'このブックにはチャプターがありません';

  @override
  String get noChaptersPodcast => 'このポッドキャストにはチャプターがありません';

  @override
  String get failedToLoad => '読み込みに失敗しました';

  @override
  String startedDate(String date) {
    return '$dateに開始';
  }

  @override
  String finishedDate(String date) {
    return '$dateに完了';
  }

  @override
  String andCountMore(int count) {
    return '他$count件';
  }

  @override
  String get markAsFullyAbsorbedQuestion => 'Absorb完了にしますか？';

  @override
  String get markAsFullyAbsorbedContent =>
      '進捗が100%に設定され、このブックが再生中の場合は再生が停止します。';

  @override
  String get markedAsFinishedNiceWork => '再生済みにしました - お疲れ様でした！';

  @override
  String get failedToUpdateCheckConnection => '更新に失敗しました - 接続を確認してください';

  @override
  String get markedFinishedWillSync => '再生済みにしました - オンラインに戻ると同期されます';

  @override
  String get markAsNotFinishedQuestion => '未再生にしますか？';

  @override
  String get markAsNotFinishedContent => '再生済みステータスがクリアされ、再生位置が最初に戻ります。';

  @override
  String get unmark => '解除';

  @override
  String get markedAsNotFinishedBackAtIt => '未再生にしました - 引き続きお楽しみください！';

  @override
  String get resetProgressQuestion => '進捗をリセットしますか？';

  @override
  String get resetProgressListeningAndReading => '再生と読書の進捗がどちらも0%に戻ります。';

  @override
  String get resetProgressListening => '再生の進捗が0%に戻ります。';

  @override
  String get resetProgressReading => '読書の進捗が0%に戻ります。';

  @override
  String get resetProgressMarksUnread => 'ブックも未読としてマークされます。';

  @override
  String get resetProgressCantUndo => 'この操作は取り消せません。';

  @override
  String get progressResetFreshStart => '進捗をリセットしました - 新たなスタートです！';

  @override
  String get clearLocalMetadataQuestion => 'ローカルメタデータをクリアしますか？';

  @override
  String get clearLocalMetadataContent =>
      'ローカルに保存されたメタデータが削除され、サーバー上のメタデータに戻ります。';

  @override
  String get localMetadataCleared => 'ローカルメタデータをクリアしました';

  @override
  String get saveEbook => '電子書籍を保存';

  @override
  String get noEbookFileFound => '電子書籍ファイルが見つかりません';

  @override
  String get bookmark => 'ブックマーク';

  @override
  String get bookmarks => 'ブックマーク';

  @override
  String bookmarksWithCount(int count) {
    return 'ブックマーク ($count)';
  }

  @override
  String get playbackSpeed => '再生速度';

  @override
  String get noBookmarksYet => 'ブックマークはまだありません';

  @override
  String get longPressBookmarkHint => 'ブックマークボタンを長押しするとクイック保存できます';

  @override
  String get addBookmark => 'ブックマークを追加';

  @override
  String get editBookmark => 'ブックマークを編集';

  @override
  String get titleLabel => 'タイトル';

  @override
  String get noteOptionalLabel => 'メモ（任意）';

  @override
  String get editLayout => 'レイアウトを編集';

  @override
  String get inMenu => 'メニュー内';

  @override
  String get bookmarkAdded => 'ブックマークを追加しました';

  @override
  String get startPlayingSomethingFirst => '先に何かを再生してください';

  @override
  String get playbackHistory => '再生履歴';

  @override
  String get historyLocalTab => '履歴';

  @override
  String get historyServerTab => 'セッション';

  @override
  String get historyNoServerSessions => 'このアイテムのサーバーセッションはまだありません';

  @override
  String get historyServerLoadFailed => 'サーバーセッションを読み込めませんでした';

  @override
  String get clearHistoryTooltip => '履歴をクリア';

  @override
  String get tapEventToJump => 'イベントをタップしてその位置にジャンプします';

  @override
  String get noHistoryYet => '履歴はまだありません';

  @override
  String jumpedToPosition(String position) {
    return '$positionにジャンプしました';
  }

  @override
  String get jumpUndoMessage => '再生位置を移動しました';

  @override
  String get jumpUndoAction => '元に戻す';

  @override
  String booksInSeriesCount(int count) {
    return 'このシリーズには$count冊のブックがあります';
  }

  @override
  String bookNumber(String number) {
    return '第$number巻';
  }

  @override
  String downloadRemainingCount(int count) {
    return '残りをダウンロード ($count)';
  }

  @override
  String get downloadAll => 'すべてダウンロード';

  @override
  String get markAllNotFinished => 'すべて未再生にする';

  @override
  String get markAllFinished => 'すべて再生済みにする';

  @override
  String get markAllNotFinishedQuestion => 'すべて未再生にしますか？';

  @override
  String get fullyAbsorbSeries => 'シリーズをすべてAbsorb完了にしますか？';

  @override
  String get turnAutoDownloadOff => '自動ダウンロードをオフにする';

  @override
  String get turnAutoDownloadOn => '自動ダウンロードをオンにする';

  @override
  String get autoDownloadThisSeries => 'このシリーズを自動ダウンロードしますか？';

  @override
  String get autoDownloadSeriesContent => '再生に合わせて次のブックを自動的にダウンロードします。';

  @override
  String get standalone => '単体';

  @override
  String get episodes => 'エピソード';

  @override
  String get noEpisodesFound => 'エピソードが見つかりません';

  @override
  String get markFinished => '再生済みにする';

  @override
  String get markUnfinished => '未再生にする';

  @override
  String get allEpisodes => 'すべてのエピソード';

  @override
  String get aboutThisEpisode => 'このエピソードについて';

  @override
  String get reversePlayOrder => '再生順を逆にする';

  @override
  String selectedCount(int count) {
    return '$count件選択中';
  }

  @override
  String get selectAll => 'すべて選択';

  @override
  String get deselectAll => 'すべて選択解除';

  @override
  String get autoDownloadThisPodcast => 'このポッドキャストを自動ダウンロードしますか？';

  @override
  String get autoDownloadPodcastContent => '再生に合わせて次のエピソードを自動的にダウンロードします。';

  @override
  String get download => 'ダウンロード';

  @override
  String get deleteDownload => 'ダウンロードを削除';

  @override
  String get casting => 'キャスト中';

  @override
  String get castingTo => 'キャスト先';

  @override
  String get editDetails => '詳細を編集';

  @override
  String get quickMatch => 'クイックマッチ';

  @override
  String get quickMatchNoUpdates => '更新は不要です';

  @override
  String get custom => 'カスタム';

  @override
  String get authorOptionalLabel => '著者（任意）';

  @override
  String get noResultsFound => '結果が見つかりませんでした。\n検索条件やプロバイダーを変更してみてください。';

  @override
  String get searchForMetadataAbove => '上でメタデータを検索';

  @override
  String get applyThisMatch => 'この一致を適用しますか？';

  @override
  String get metadataUpdated => 'メタデータを更新しました';

  @override
  String get failedToUpdateMetadata => 'メタデータの更新に失敗しました';

  @override
  String get subtitleLabel => 'サブタイトル';

  @override
  String get authorLabel => '著者';

  @override
  String get narratorLabel => 'ナレーター';

  @override
  String get seriesLabel => 'シリーズ';

  @override
  String get addSeries => 'シリーズを追加';

  @override
  String get removeSeries => 'シリーズを削除';

  @override
  String get descriptionLabel => '説明';

  @override
  String get publisherLabel => '出版社';

  @override
  String get yearLabel => '年';

  @override
  String get genresLabel => 'ジャンル';

  @override
  String get tagsLabel => 'タグ';

  @override
  String get commaSeparated => 'カンマ区切り';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => 'カバー画像';

  @override
  String get coverRemove => 'カバーを削除';

  @override
  String get coverRemoveConfirm =>
      'このブックのカバーを削除しますか？代わりに自動生成されたタイトルカードが表示されます。';

  @override
  String get coverRemoved => 'カバーを削除しました';

  @override
  String get coverRemoveFailed => 'カバーを削除できませんでした';

  @override
  String get coverUrlLabel => 'カバーURL';

  @override
  String get coverUrlHint => 'https://…';

  @override
  String get localMetadata => 'ローカルメタデータ';

  @override
  String get overrideLocalDisplay => 'ローカル表示を上書き';

  @override
  String get metadataSavedLocally => 'メタデータをローカルに保存しました';

  @override
  String get notes => 'メモ';

  @override
  String get newNote => '新規メモ';

  @override
  String get editNote => 'メモを編集';

  @override
  String get noNotesYet => 'メモはまだありません';

  @override
  String get markdownIsSupported => 'Markdownに対応しています';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => '書式をそのまま保持します';

  @override
  String get plainTextTxt => 'プレーンテキスト (.txt)';

  @override
  String get simpleTextNoFormatting => 'シンプルなテキスト（書式なし）';

  @override
  String get untitledNote => '無題のメモ';

  @override
  String get titleHint => 'タイトル';

  @override
  String get noteBodyHint => 'メモを入力…（Markdown対応）';

  @override
  String get nothingToPreview => 'プレビューする内容がありません';

  @override
  String get audioEnhancements => 'オーディオ拡張';

  @override
  String get presets => 'プリセット';

  @override
  String get equalizer => 'イコライザー';

  @override
  String get effects => 'エフェクト';

  @override
  String get bassBoost => '低音ブースト';

  @override
  String get surround => 'サラウンド';

  @override
  String get loudness => 'ラウドネス';

  @override
  String get pitch => 'ピッチ';

  @override
  String get monoAudio => 'モノラルオーディオ';

  @override
  String get skipSilence => '無音部分をスキップ';

  @override
  String get resetAll => 'すべてリセット';

  @override
  String get collectionNotFound => 'コレクションが見つかりません';

  @override
  String get deleteCollection => 'コレクションを削除';

  @override
  String get deleteCollectionContent => 'このコレクションを削除しますか？';

  @override
  String get deleteCollectionFailed => 'コレクションを削除できませんでした';

  @override
  String get deletePermissionRequired => '削除権限が必要です。ルート管理者に削除権限の付与を依頼してください。';

  @override
  String get deleteFilesCheckbox => 'サーバー上のファイルも削除する';

  @override
  String get deleteFilesCheckedHint => 'ファイルはサーバーから完全に削除されます。';

  @override
  String get deleteFilesUncheckedHint =>
      'ファイルはサーバーに残るため、次回のライブラリスキャンで再び追加される可能性があります。';

  @override
  String get deleteFromServerAction => 'サーバーから削除';

  @override
  String get deleteFromServerTitle => 'サーバーから削除';

  @override
  String deleteFromServerContent(String title) {
    return 'Audiobookshelfから「$title」を削除しますか？';
  }

  @override
  String deletedFromServer(String title) {
    return '「$title」を削除しました';
  }

  @override
  String get deleteFromServerFailed => '削除できませんでした。サーバーログを確認してください。';

  @override
  String get playlistNotFound => 'プレイリストが見つかりません';

  @override
  String get deletePlaylist => 'プレイリストを削除';

  @override
  String get deletePlaylistContent => 'このプレイリストを削除しますか？';

  @override
  String get newPlaylist => '新規プレイリスト';

  @override
  String get playlistNameHint => 'プレイリスト名';

  @override
  String addedToName(String name) {
    return '「$name」に追加しました';
  }

  @override
  String get failedToAdd => '追加に失敗しました';

  @override
  String get newCollection => '新規コレクション';

  @override
  String get collectionNameHint => 'コレクション名';

  @override
  String get listsNewCollectionSubtitle => 'ブックをリストにまとめて保存します';

  @override
  String get listsNewCollectionNeedsBookSubtitle => '1冊以上のブックを追加して開始します';

  @override
  String get listsNewPlaylistSubtitle => '順番に聴くブックを並べます';

  @override
  String get listsAddBooksNow => '今すぐブックを追加';

  @override
  String get listsPickBooksNext => '次にブックを選択します。このサーバーのコレクションには1冊以上のブックが必要です。';

  @override
  String get listsCreate => '作成';

  @override
  String get listsCollectionNeedsBook => 'コレクションには1冊以上のブックが必要なため、作成されませんでした。';

  @override
  String get listsCreateFailed => '作成できませんでした';

  @override
  String get castToDevice => 'デバイスにキャスト';

  @override
  String get settingsGroupCasting => 'キャスト';

  @override
  String get castThroughPhoneLabel => 'このスマートフォン経由でキャスト';

  @override
  String get castThroughPhoneSubtitle =>
      'キャストデバイスが直接接続できないサーバー向けです。キャスト中はスマートフォンを同じWi-Fiに接続したままにする必要があります';

  @override
  String get castNarratedUnavailable => '電子書籍から読み上げているブックはキャストできません';

  @override
  String get searchingForCastDevices => 'キャストデバイスを検索中…';

  @override
  String get castDevice => 'キャストデバイス';

  @override
  String get stopCasting => 'キャストを停止';

  @override
  String get disconnect => '切断';

  @override
  String get audioOutput => 'オーディオ出力';

  @override
  String get noOutputDevicesFound => '出力デバイスが見つかりません';

  @override
  String get welcomeToAbsorb => 'Absorbへようこそ';

  @override
  String get welcomeTagline => 'Audiobookshelfクライアント。';

  @override
  String get welcomeAbsorbingTitle => 'Absorbing';

  @override
  String get welcomeAbsorbingIntro =>
      '「再生」や「聴く」の代わりに「absorb」という表現を使っています。従来の表現がお好みの場合は、設定から切り替えられます。';

  @override
  String get welcomeAbsorbingTabBullet => 'Absorbingタブ - 現在再生中の項目';

  @override
  String get welcomeAbsorbButtonBullet => 'Absorbボタン - 再生を開始';

  @override
  String get welcomeFullyAbsorbBullet => 'Fully Absorb - 再生済みにする';

  @override
  String get welcomeGettingAroundTitle => '基本操作';

  @override
  String get welcomeGettingAroundBody =>
      'カバーをタップすると詳細が開きます。「視聴を続ける」カードは異なり、タップですぐに再生し、長押しで詳細を開きます。';

  @override
  String get welcomeMakeItYoursTitle => '自分好みにカスタマイズ';

  @override
  String get welcomeMakeItYoursBody =>
      '設定でAbsorbを自分好みに調整できます。「ヒントと隠し機能」セクションもぜひご覧ください。';

  @override
  String get getStarted => 'はじめる';

  @override
  String get showMore => 'もっと見る';

  @override
  String get showLess => '表示を減らす';

  @override
  String get readMore => '続きを読む';

  @override
  String get removeDownloadQuestion => 'ダウンロードを削除しますか？';

  @override
  String get removeDownloadContent => 'この項目はデバイスから削除されます。';

  @override
  String get removeWhichDownload =>
      'オーディオブックと電子書籍の両方がこのデバイスに保存されています。削除するものを選択してください。';

  @override
  String get downloadRemoved => 'ダウンロードを削除しました';

  @override
  String get finished => '再生済み';

  @override
  String get saved => 'ダウンロード済み';

  @override
  String get selectLibrary => 'ライブラリを選択';

  @override
  String get switchLibraryTooltip => 'ライブラリを切り替え';

  @override
  String get refreshTooltip => '更新';

  @override
  String get openNowPlayingTooltip => '再生中の画面を開く';

  @override
  String get previousChapterTooltip => '前のチャプター';

  @override
  String get nextChapterTooltip => '次のチャプター';

  @override
  String get noBooksFound => 'ブックが見つかりません';

  @override
  String get userFallback => 'ユーザー';

  @override
  String get rootAdmin => 'ルート管理者';

  @override
  String get admin => '管理者';

  @override
  String get serverAdmin => 'サーバー管理';

  @override
  String get serverAdminSubtitle => 'ユーザー、ライブラリ、サーバー設定を管理します';

  @override
  String serverUpdateAvailable(String version) {
    return 'サーバーアップデート$versionが利用可能です';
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
  String get justNow => 'たった今';

  @override
  String minutesAgo(int count) {
    return '$count分前';
  }

  @override
  String hoursAgo(int count) {
    return '$count時間前';
  }

  @override
  String daysAgo(int count) {
    return '$count日前';
  }

  @override
  String get audible => 'Audible';

  @override
  String get iTunes => 'iTunes';

  @override
  String get openLibrary => 'Open Library';

  @override
  String get root => 'ルート';

  @override
  String get coverPlayPause => 'カバーで再生/一時停止';

  @override
  String get coverPlayPauseOnSubtitle => 'オン - カバーをタップして再生/一時停止します';

  @override
  String get coverPlayPauseOffSubtitle => 'オフ - コントロールの専用ボタンで再生/一時停止します';

  @override
  String get cardBackground => 'カード背景';

  @override
  String get bookCardsBackground => 'ブックカード';

  @override
  String get bookCardsBackgroundSubtitle => 'プレイヤーカードとブック詳細の背景';

  @override
  String get cardBackgroundBlurred => 'ぼかし';

  @override
  String get cardBackgroundGradient => 'グラデーション';

  @override
  String get cardBackgroundSolid => '単色';

  @override
  String get cardMotionTitle => 'While playing';

  @override
  String get cardMotionSubtitle => 'On the card of the book that is playing';

  @override
  String get cardMotionGlow => 'Glow';

  @override
  String get cardMotionFireflies => 'Fireflies';

  @override
  String get cardBackgroundTonal => 'トーナル';

  @override
  String get watchVersionMismatchTitle => 'ウォッチとスマートフォンのバージョンが一致しません';

  @override
  String get keyboardShortcuts => 'キーボードショートカット';

  @override
  String get startWithWindowsLabel => 'Start with Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Open the app when you sign in to this computer';

  @override
  String get startWithWindowsFailed => 'Could not change this in Windows';

  @override
  String get shortcutPlayPause => '再生 / 一時停止';

  @override
  String get shortcutSkip => '前後にスキップ';

  @override
  String get shortcutChapter => '前後のチャプター';

  @override
  String get shortcutTabs => 'タブを切り替え';

  @override
  String get shortcutSearch => '検索';

  @override
  String get shortcutBack => '戻る';

  @override
  String get shortcutKeysPlayPause => 'Space';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + ← / →';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Shift + ← / →';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + 1〜5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + カンマ';
  }

  @override
  String get shortcutKeysBack => 'Alt + ←、またはマウスの戻るボタン';

  @override
  String get watchVersionOlderBody =>
      'ウォッチ版のAbsorbがこのスマートフォンのバージョンより古くなっています。ウォッチアプリの設定で「自動更新」をオンにするか、新しいウォッチアプリをインストールしてください。';

  @override
  String get watchVersionNewerBody =>
      'ウォッチ版のAbsorbがこのスマートフォンのバージョンより新しくなっています。バージョンを合わせるため、このスマートフォンのAbsorbを更新してください。';

  @override
  String get cardBackgroundHydroDip => 'ハイドロディップ';

  @override
  String get cardBackgroundSoak => 'ソーク';

  @override
  String get cardBackgroundSoakIn => 'ソークイン';

  @override
  String get cardSwipeStyle => 'カードスワイプスタイル';

  @override
  String get cardSwipeStyleClassic => 'クラシック';

  @override
  String get cardSwipeStyleCarousel => 'カルーセル';

  @override
  String get cardSwipeStyleStack => 'スタック';

  @override
  String get queueModeMergedSubtitle => '再生停止、手動再生キュー、または次の項目を自動再生します';

  @override
  String get queueModeSeriesLabel => 'シリーズ';

  @override
  String get queueModeShowLabel => '番組';

  @override
  String get queueModeInfoSeries => 'シリーズ';

  @override
  String get queueModeInfoSeriesDesc =>
      'シリーズの次のブック、またはポッドキャスト番組の次のエピソードを自動再生します。';

  @override
  String get resetButtonGridQuestion => 'ボタングリッドをリセットしますか？';

  @override
  String get resetButtonGridContent => 'デフォルトのボタン配置、順序、切り替え設定に戻ります。';

  @override
  String get reset => 'リセット';

  @override
  String get buttonGridReset => 'ボタングリッドをリセットしました';

  @override
  String get resetButtonGrid => 'ボタングリッドをリセット';

  @override
  String get chapterBarrierOnRewind => '巻き戻し時のチャプター境界制限';

  @override
  String get chapterBarrierInfoTitle => 'チャプター境界';

  @override
  String get chapterBarrierInfoContent =>
      '巻き戻し時に前のチャプターへ戻らず、現在のチャプターの先頭で停止します。\n\n2秒以内に巻き戻しボタンを2回タップすると、境界を越えて戻ることができます。';

  @override
  String get chapterBarrierOnRewindOnSubtitle => 'オン - 巻き戻しはチャプターの先頭で止まります';

  @override
  String get chapterBarrierOnRewindOffSubtitle => 'オフ - 巻き戻しでチャプター境界を越えます';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return 'オン - 一時停止時間に応じて$min秒〜$max秒巻き戻します';
  }

  @override
  String get rewindOnSessionStart => 'セッション開始時に巻き戻す';

  @override
  String get rewindOnSessionStartInfoContent =>
      '通常の自動巻き戻しは、アクティブなセッション内で一時停止から再開するときに動作します。この設定を有効にすると、アプリを閉じた後や再生を停止した後、またはアプリを新しく開いたときなど、まったく新しいセッションを開始する際にも巻き戻しが行われます。\n\n有効にすると、新しいセッションの開始時に毎回最大巻き戻し時間分だけ巻き戻されるため、前回の続きを聴き直しやすくなります。';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return 'オン - 新しいセッションの開始時に$seconds秒巻き戻します';
  }

  @override
  String rewindActivationDelayValue(String seconds) {
    return '$seconds秒以上';
  }

  @override
  String rewindRangeValue(String min, String max) {
    return '$min秒〜$max秒';
  }

  @override
  String rewindSecondsPause(String seconds) {
    return '$seconds秒の一時停止';
  }

  @override
  String rewindMinPause(String minutes) {
    return '$minutes分の一時停止';
  }

  @override
  String rewindHrPause(String hours) {
    return '$hours時間の一時停止';
  }

  @override
  String get rewindOneHrPause => '1時間の一時停止';

  @override
  String speedValue(String speed) {
    return '${speed}x';
  }

  @override
  String secondsValue(String seconds) {
    return '$seconds秒';
  }

  @override
  String minutesValue(int minutes) {
    return '$minutes分';
  }

  @override
  String get chimeBeforeSleep => 'スリープ前のチャイム';

  @override
  String get chimeBeforeSleepOnSubtitle => 'タイマー終了の直前にやさしいベル音を鳴らします';

  @override
  String get chimeBeforeSleepOffSubtitle => 'スリープ前に通知音を鳴らしません';

  @override
  String get windDownDuration => 'フェードアウト時間';

  @override
  String windDownDurationSubtitle(int seconds) {
    return 'スリープの$seconds秒前からフェードとチャイムを開始します';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return '最後の$seconds秒間で音量を徐々に下げます';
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
  String get endOfChapterShort => 'チャプター終了時';

  @override
  String get endOfChapterOnSubtitle => '現在のチャプターの終了時に停止します';

  @override
  String get endOfChapterOffSubtitle => '時間指定のスリープタイマーを使用します';

  @override
  String get showExplicitBadge => '露骨な表現バッジを表示';

  @override
  String get showExplicitBadgeOnSubtitle => '露骨な表現を含む項目に「E」バッジを表示します';

  @override
  String get showExplicitBadgeOffSubtitle => 'オフ - 露骨な表現バッジは非表示です';

  @override
  String get showEbookBadge => '電子書籍バッジを表示';

  @override
  String get showEbookBadgeOnSubtitle => '電子書籍があるブックのカバーに本のアイコンを表示します';

  @override
  String get showEbookBadgeOffSubtitle => 'オフ - 電子書籍バッジは非表示です';

  @override
  String get libraryFallback => 'ライブラリ';

  @override
  String get preReleaseUpdatesInfoTitle => 'プレリリース版アップデート';

  @override
  String get preReleaseUpdatesInfoContent =>
      '有効にすると、GitHubのアルファ版やプレリリース版ビルドについてもアップデート通知が届きます。安定性は低い場合がありますが、最新の機能や修正が含まれています。';

  @override
  String get includePreReleases => 'プレリリース版を含める';

  @override
  String get includePreReleasesOnSubtitle => 'オン - アルファ版・プレリリース版を確認します';

  @override
  String get includePreReleasesOffSubtitle => 'オフ - 安定版のみ確認します';

  @override
  String get setTooltip => '設定';

  @override
  String get saveAbsorbBackup => 'Absorbバックアップを保存';

  @override
  String get checkForUpdate => 'アップデートを確認';

  @override
  String get onLatestVersion => '最新バージョンをご利用中です';

  @override
  String get updateAvailable => 'アップデートがあります';

  @override
  String get preReleaseAvailable => 'プレリリース版があります';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'Absorbの新しい$kindが利用可能です: $latest\n\n現在のバージョンは$currentです。';
  }

  @override
  String get updateKindPreRelease => 'プレリリース版';

  @override
  String get updateKindVersion => 'バージョン';

  @override
  String get downloadButton => 'ダウンロード';

  @override
  String get updateDownloading => 'アップデートをダウンロード中…';

  @override
  String get updateInstallPermissionDenied =>
      'インストールの権限が拒否されました。システム設定でAbsorbの「不明なアプリのインストール」を有効にしてください。';

  @override
  String get updateOpeningInBrowser => 'アプリ内アップデートに失敗したため、ブラウザで開きます';

  @override
  String get sendToEreader => '電子書籍リーダーに送信';

  @override
  String sendingToEreader(String device) {
    return '$deviceに送信中…';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return '$deviceに送信しました';
  }

  @override
  String get sendToEreaderFailed => '電子書籍を送信できませんでした';

  @override
  String get pickEreaderDevice => 'デバイスを選択';

  @override
  String get adminEmail => 'メール';

  @override
  String get adminEmailSubtitle => 'SMTPと電子書籍リーダー';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => 'セットアップガイド';

  @override
  String get smtpHost => 'ホスト';

  @override
  String get smtpPort => 'ポート';

  @override
  String get smtpSecure => 'セキュア接続';

  @override
  String get smtpRejectUnauthorized => '未認証のTLSを拒否';

  @override
  String get smtpUser => 'ユーザー名';

  @override
  String get smtpPass => 'パスワード';

  @override
  String get smtpFromAddress => '送信元アドレス';

  @override
  String get smtpTestAddress => 'テストアドレス';

  @override
  String get smtpSendTest => 'テストを送信';

  @override
  String get smtpSaveSettings => '保存';

  @override
  String get smtpSaved => 'メール設定を保存しました';

  @override
  String get smtpSaveFailed => 'メール設定を保存できませんでした';

  @override
  String get smtpTestSent => 'テストメールを送信しました';

  @override
  String get smtpTestFailed => 'テストメールの送信に失敗しました';

  @override
  String get ereaderDevicesTitle => '電子書籍リーダー端末';

  @override
  String get ereaderDevicesEmpty => 'デバイスがまだありません。下から追加してください。';

  @override
  String get addEreaderDevice => 'デバイスを追加';

  @override
  String get editEreaderDevice => 'デバイスを編集';

  @override
  String get deleteEreaderDevice => '削除';

  @override
  String get ereaderDeviceName => '名前';

  @override
  String get ereaderDeviceEmail => 'メールアドレス';

  @override
  String get ereaderAvailability => 'このデバイスを使用できるユーザー';

  @override
  String get ereaderAvailAdminOrUp => '管理者のみ';

  @override
  String get ereaderAvailUserOrUp => 'すべてのユーザー';

  @override
  String get ereaderAvailGuestOrUp => '全員';

  @override
  String get ereaderAvailSpecificUsers => '特定のユーザー';

  @override
  String ereaderSpecificUsersN(int count) {
    return '特定のユーザー ($count)';
  }

  @override
  String get ereaderDevicesSaved => 'デバイスを保存しました';

  @override
  String get ereaderDevicesSaveFailed => 'デバイスを保存できませんでした';

  @override
  String libraryCountOne(int count) {
    return '$count個のライブラリ';
  }

  @override
  String libraryCountOther(int count) {
    return '$count個のライブラリ';
  }

  @override
  String serverVersionLabel(String version) {
    return 'サーバー$version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  サーバー$version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$year/$month/$day';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed => '位置順 (逆順)';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '「$title」($position)';
  }

  @override
  String get deleteBookmarkQuestion => 'ブックマークを削除しますか？';

  @override
  String get cardIconsOnlyChip => 'アイコンのみ';

  @override
  String get cardMoreInGridChip => 'グリッドに「その他」';

  @override
  String get cardLayoutHidden => '非表示';

  @override
  String get roundNameWake => '画面オン';

  @override
  String get roundNameFind => '探す';

  @override
  String get roundNameTranscript => '文字起こし';

  @override
  String cardLayoutLimit(int count) {
    return 'カードのボタンは最大$count個です';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return 'バーのボタンは「その他」を含めて最大$count個です';
  }

  @override
  String get speed => '速度';

  @override
  String get details => '詳細';

  @override
  String get episodeDetailsLabel => 'エピソード詳細';

  @override
  String get bookDetailsLabel => 'ブック詳細';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => 'イコライザー';

  @override
  String get cast => 'キャスト';

  @override
  String castingToDevice(String device) {
    return '$deviceにキャスト中';
  }

  @override
  String castToDeviceNamed(String device) {
    return '$deviceにキャスト';
  }

  @override
  String get historyShort => '履歴';

  @override
  String atPosition(String position) {
    return '$positionの位置';
  }

  @override
  String chaptersChip(int count) {
    return '$countチャプター';
  }

  @override
  String chapterNumber(int number) {
    return 'チャプター$number';
  }

  @override
  String kbpsValue(int value) {
    return '$value kbps';
  }

  @override
  String get fileInfoTitle => 'ファイル情報';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => 'このブックにはファイル詳細がありません。';

  @override
  String get fileInfoAudio => 'オーディオ';

  @override
  String get fileInfoEbook => '電子書籍';

  @override
  String get fileInfoOther => 'その他のファイル';

  @override
  String get fileInfoBookOrbitNote => 'BookOrbitはコーデックやビットレートを報告しません。';

  @override
  String fileInfoChannels(int count) {
    return '$countチャンネル';
  }

  @override
  String get fileInfoCover => 'カバー';

  @override
  String get fileInfoMetadata => 'メタデータ';

  @override
  String get fileInfoSupplement => '追加ファイル';

  @override
  String get fileInfoPathCopied => 'パスをコピーしました';

  @override
  String get resetMayNotHaveSynced => 'リセットが同期されていない可能性があります - サーバーを確認してください';

  @override
  String failedToDownloadEbook(int code) {
    return '電子書籍のダウンロードに失敗しました ($code)';
  }

  @override
  String get serverReturnedErrorPage => 'サーバーが電子書籍ファイルではなくエラーページを返しました';

  @override
  String ebookSaved(String filename) {
    return '保存しました: $filename';
  }

  @override
  String errorSavingEbook(String error) {
    return '電子書籍の保存中にエラーが発生しました: $error';
  }

  @override
  String failedToSaveError(String error) {
    return '保存に失敗しました: $error';
  }

  @override
  String get adminBackupsLabel => 'バックアップ';

  @override
  String get adminListeningNow => '現在再生中';

  @override
  String get adminLibraries => 'ライブラリ';

  @override
  String get adminLibraryShows => '番組';

  @override
  String get adminLibraryBooks => '冊';

  @override
  String get adminLibraryFolders => 'フォルダ';

  @override
  String get adminLibrarySize => 'サイズ';

  @override
  String get adminLibraryDuration => '再生時間';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の欠落または無効な項目',
      one: '1件の欠落または無効な項目',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => '確認';

  @override
  String get adminMissingTitle => '欠落している項目';

  @override
  String adminMissingSubtitle(String library) {
    return '$library内でファイルが欠落しているか読み取れない項目';
  }

  @override
  String get adminMissingNone => '欠落または無効な項目はありません';

  @override
  String get adminMissingBadge => '欠落';

  @override
  String get adminInvalidBadge => '無効';

  @override
  String get adminMissingDeleteTitle => '項目を削除';

  @override
  String adminMissingDeleteOneContent(String title) {
    return 'Audiobookshelfから「$title」を削除しますか？';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return 'Audiobookshelfから$count件の項目を削除しますか？';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return '$count件を削除';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return '$titleを削除しました';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の項目を削除しました',
      one: '1件の項目を削除しました',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => '項目の削除に失敗しました';

  @override
  String get adminMatchAction => '一致';

  @override
  String adminMatchingStarted(String name) {
    return '$nameの一致検索を開始しました';
  }

  @override
  String get adminMatchFailed => '失敗しました';

  @override
  String adminScanFailed(String name) {
    return '$nameのスキャンに失敗しました';
  }

  @override
  String get adminPurgeCacheFailed => '失敗しました';

  @override
  String get adminUsersRootBadge => 'root';

  @override
  String get adminUsersAdminBadge => 'admin';

  @override
  String get adminUsersDisabledBadge => '無効';

  @override
  String get adminUsersEditUserTooltip => 'ユーザーを編集';

  @override
  String get adminUsersOnlineNow => 'オンライン';

  @override
  String adminUsersLastSeen(String time) {
    return '最終アクセス: $time';
  }

  @override
  String get adminUsersNever => 'なし';

  @override
  String get adminUsersTotal => '合計';

  @override
  String get adminUsersNoReadingActivity => '読書アクティビティはありません';

  @override
  String get adminUsersLoadingDots => '読み込み中…';

  @override
  String get adminUsersLoadMoreSessions => 'さらにセッションを読み込む';

  @override
  String get adminUsersNoRecentSessions => '最近のセッションはありません';

  @override
  String get adminUsersLibraryProgress => 'ライブラリの進捗';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return 'さらに読み込む (残り$count件)';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return '$countか月前';
  }

  @override
  String get adminUsersNewUser => '新規ユーザー';

  @override
  String get adminUsersEditUser => 'ユーザーを編集';

  @override
  String get adminUsersUsername => 'ユーザー名';

  @override
  String get adminUsersEnterUsername => 'ユーザー名を入力';

  @override
  String get adminUsersPassword => 'パスワード';

  @override
  String get adminUsersNewPassword => '新しいパスワード';

  @override
  String get adminUsersEnterPassword => 'パスワードを入力';

  @override
  String get adminUsersLeaveBlankToKeep => '変更しない場合は空欄のままにします';

  @override
  String get adminUsersAccountType => 'アカウント種別';

  @override
  String get adminUsersTypeGuest => 'ゲスト';

  @override
  String get adminUsersTypeUser => 'ユーザー';

  @override
  String get adminUsersTypeAdmin => '管理者';

  @override
  String get adminUsersStatus => 'ステータス';

  @override
  String get adminUsersAccountActive => 'アカウント有効';

  @override
  String get adminUsersAccountActiveSub => '無効なアカウントはログインできません';

  @override
  String get adminUsersLocked => 'ロック済み';

  @override
  String get adminUsersLockedSub => 'パスワードの変更を禁止します';

  @override
  String get adminUsersPermissions => '権限';

  @override
  String get adminUsersPermDownload => 'ダウンロード';

  @override
  String get adminUsersPermUpdate => '更新';

  @override
  String get adminUsersPermUpdateSub => 'メタデータとライブラリ項目を編集します';

  @override
  String get adminUsersPermDelete => '削除';

  @override
  String get adminUsersPermUpload => 'アップロード';

  @override
  String get adminUsersPermExplicit => '露骨な表現を含むコンテンツ';

  @override
  String get adminUsersLibraryAccess => 'ライブラリアクセス';

  @override
  String get adminUsersAccessAllLibraries => 'すべてのライブラリにアクセス';

  @override
  String get adminUsersCreateUser => 'ユーザーを作成';

  @override
  String get adminUsersSaveChanges => '変更を保存';

  @override
  String get adminUsersUsernameRequired => 'ユーザー名は必須です';

  @override
  String get adminUsersPickLibrary =>
      '少なくとも1つのライブラリを選択するか、すべてのライブラリへのアクセスを有効にしてください';

  @override
  String get adminUsersPasswordRequired => 'パスワードは必須です';

  @override
  String get adminUsersUserCreated => 'ユーザーを作成しました';

  @override
  String get adminUsersUserUpdated => 'ユーザーを更新しました';

  @override
  String get adminUsersFailedCreate => 'ユーザーの作成に失敗しました';

  @override
  String get adminUsersFailedUpdate => 'ユーザーの更新に失敗しました';

  @override
  String get adminUsersThisUser => 'このユーザー';

  @override
  String get adminUsersDeleteUserTitle => 'ユーザーを削除しますか？';

  @override
  String adminUsersDeleteUserContent(String name) {
    return '$nameを完全に削除しますか？';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$nameを削除しました';
  }

  @override
  String get adminUsersFailedDelete => 'ユーザーの削除に失敗しました';

  @override
  String get adminUsersUnlinkOpenId => 'OpenIDの連携を解除';

  @override
  String get adminUsersUnlinkOpenIdTitle => 'OpenIDの連携を解除しますか？';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return '$nameのOpenID接続を削除しますか？再連携するにはOpenIDで再度ログインする必要があります。';
  }

  @override
  String get adminUsersOpenIdUnlinked => 'OpenIDの連携を解除しました';

  @override
  String get adminUsersFailedUnlinkOpenId => 'OpenIDの連携解除に失敗しました';

  @override
  String adminUsersByAuthor(String author) {
    return '著者: $author';
  }

  @override
  String get adminUsersListened => '再生時間';

  @override
  String get adminUsersStartedAtPosition => '開始位置';

  @override
  String get adminUsersEndedAtPosition => '終了位置';

  @override
  String get adminUsersTotalDuration => '合計時間';

  @override
  String get adminUsersStarted => '開始日時';

  @override
  String get adminUsersUpdated => '更新日時';

  @override
  String get adminUsersClient => 'クライアント';

  @override
  String get adminUsersDevice => 'デバイス';

  @override
  String get adminUsersOs => 'OS';

  @override
  String get adminUsersPlayMethod => '再生方式';

  @override
  String get adminUsersPlayDirect => 'ダイレクト再生';

  @override
  String get adminUsersPlayDirectStream => 'ダイレクトストリーム';

  @override
  String get adminUsersPlayTranscode => 'トランスコード';

  @override
  String get adminUsersPlayLocal => 'ローカル';

  @override
  String get adminPodcastsCheckNewEpisodesTitle => '新しいエピソードを確認';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      'すべてのポッドキャストのRSSフィードを確認し、見つかった新しいエピソードをダウンロードします (自動ダウンロードが有効な場合)。';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle =>
      'RSSフィードをスキャンして新しいエピソードをダウンロードします';

  @override
  String get adminPodcastsCheck => '確認';

  @override
  String get adminPodcastsCheckingForNew => '新しいエピソードを確認中…';

  @override
  String get adminPodcastsCheckingForNewDots => '新しいエピソードを確認中…';

  @override
  String get adminPodcastsFailedCheckEpisodes => 'エピソードの確認に失敗しました';

  @override
  String get adminPodcastsCheckFeedsTooltip => 'フィードで新しいエピソードを確認';

  @override
  String get adminPodcastsNoPodcastsYet => 'ポッドキャストがまだありません';

  @override
  String get adminPodcastsTapPlusHint => '+をタップして番組を検索・追加します';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return '$count件のエピソード';
  }

  @override
  String get adminPodcastsAddPodcast => 'ポッドキャストを追加';

  @override
  String get adminPodcastsCouldNotFindFeed => 'ポッドキャストのフィードが見つかりませんでした';

  @override
  String get adminPodcastsSearchHint => 'ポッドキャストを検索…';

  @override
  String get adminPodcastsSearchItunesHint => 'iTunesを検索…';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return 'iTunesで「$query」を検索';
  }

  @override
  String get adminPodcastsNoPodcastsFound => 'ポッドキャストが見つかりませんでした';

  @override
  String get adminPodcastsRelToday => '今日';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return '$count週間前';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return '$countか月前';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return '$count年前';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return '$whenに更新';
  }

  @override
  String get adminPodcastsGenreAll => 'すべて';

  @override
  String get adminPodcastsGenreTrending => 'トレンド';

  @override
  String get adminPodcastsGenreArts => 'アート';

  @override
  String get adminPodcastsGenreComedy => 'コメディ';

  @override
  String get adminPodcastsGenreEducation => '教育';

  @override
  String get adminPodcastsGenreTvFilm => 'テレビ／映画';

  @override
  String get adminPodcastsGenreMusic => '音楽';

  @override
  String get adminPodcastsGenreNews => 'ニュース';

  @override
  String get adminPodcastsGenreReligion => '宗教';

  @override
  String get adminPodcastsGenreScience => '科学';

  @override
  String get adminPodcastsGenreSports => 'スポーツ';

  @override
  String get adminPodcastsGenreTechnology => 'テクノロジー';

  @override
  String get adminPodcastsGenreBusiness => 'ビジネス';

  @override
  String get adminPodcastsGenreFiction => 'フィクション';

  @override
  String get adminPodcastsGenreSocietyCulture => '社会・文化';

  @override
  String get adminPodcastsGenreHealthFitness => '健康・フィットネス';

  @override
  String get adminPodcastsGenreTrueCrime => '実録犯罪';

  @override
  String get adminPodcastsGenreHistory => '歴史';

  @override
  String get adminPodcastsGenreKidsFamily => 'キッズ・ファミリー';

  @override
  String get adminPodcastsPodcastFallback => 'ポッドキャスト';

  @override
  String get adminPodcastsEpisodeFallback => 'エピソード';

  @override
  String get adminPodcastsNoFeedFound => 'フィードURLが見つかりませんでした';

  @override
  String get adminPodcastsNoFeedAvailable => '利用可能なフィードURLがありません';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return '$titleをライブラリに追加しました';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return '$titleを追加できませんでした';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return 'フィード内に$count件のエピソード';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '+ 他$count件のエピソード';
  }

  @override
  String get adminPodcastsAdding => '追加中…';

  @override
  String get adminPodcastsAddToLibrary => 'ライブラリに追加';

  @override
  String get adminPodcastsRemoveShowTitle => '番組を削除しますか？';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return '「$title」とすべてのエピソードをサーバーから削除しますか？この操作は取り消せません。';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return '「$title」を削除しました';
  }

  @override
  String get adminPodcastsFailedRemoveShow => '番組を削除できませんでした';

  @override
  String get adminPodcastsRemoveShowTooltip => '番組を削除';

  @override
  String get adminPodcastsSelectMultipleTooltip => '複数選択';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return '$count件ダウンロード済み';
  }

  @override
  String get adminPodcastsTabDownloaded => 'ダウンロード済み';

  @override
  String get adminPodcastsTabFeed => 'フィード';

  @override
  String get adminPodcastsTabSettings => '設定';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return '「$title」をダウンロード中';
  }

  @override
  String get adminPodcastsFailedDownload => 'ダウンロードに失敗しました';

  @override
  String get adminPodcastsDeleteEpisodeTitle => 'エピソードを削除しますか？';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return '「$title」を削除しますか？';
  }

  @override
  String get adminPodcastsDeleted => '削除しました';

  @override
  String get adminPodcastsFailed => '失敗しました';

  @override
  String get adminPodcastsDeleteEpisodesTitle => 'エピソードを削除しますか？';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return '$count件のエピソードをサーバーから削除しますか？';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return '$count件のエピソードを削除しました';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload => 'フィードを参照してダウンロード';

  @override
  String get adminPodcastsDownloadingDots => 'ダウンロード中…';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return '$count件のエピソードを削除';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return '$count件のエピソードをダウンロード中';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return '$count件のエピソードをダウンロード';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter => '次の日付以降のエピソードを検索';

  @override
  String get adminPodcastsSelectDate => '日付を選択';

  @override
  String get adminPodcastsMaxEpisodes => 'ダウンロードする最大エピソード数';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return '$date以降の新しいエピソードは見つかりませんでした';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return '$count件の新しいエピソードが見つかりました - ダウンロード中';
  }

  @override
  String get adminPodcastsFailedToCheckNew => '新しいエピソードの確認に失敗しました';

  @override
  String get adminPodcastsCheckAndDownload => '確認してダウンロード';

  @override
  String get adminPodcastsMatchPodcast => 'ポッドキャストを照合';

  @override
  String get adminPodcastsMatchPodcastSubtitle => 'iTunesを検索してカバーとメタデータを更新します';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes => '新しいエピソードを自動ダウンロード';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle =>
      'サーバーが新しいエピソードを自動でダウンロードします';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle => '新しいエピソードは自動ダウンロードされません';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate => '自動ダウンロード設定を更新できませんでした';

  @override
  String get adminPodcastsMaxEpisodesToKeep => '保持する最大エピソード数';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      '0にするとすべてのエピソードを保持します。新しいエピソードが自動ダウンロードされた際、この上限を超えるとAudiobookshelfが最も古いエピソードを削除します。';

  @override
  String get adminPodcastsNoEpisodeLimit => '制限なし';

  @override
  String get adminPodcastsEpisodeLimitInvalid => '0または整数を入力してください';

  @override
  String get adminPodcastsCheckSchedule => '確認スケジュール';

  @override
  String get adminPodcastsFrequency => '頻度';

  @override
  String get adminPodcastsFreqHourly => '毎時';

  @override
  String get adminPodcastsFreqDaily => '毎日';

  @override
  String get adminPodcastsFreqWeekly => '毎週';

  @override
  String get adminPodcastsDay => '曜日';

  @override
  String get adminPodcastsTime => '時刻';

  @override
  String get adminPodcastsDaySun => '日';

  @override
  String get adminPodcastsDayMon => '月';

  @override
  String get adminPodcastsDayTue => '火';

  @override
  String get adminPodcastsDayWed => '水';

  @override
  String get adminPodcastsDayThu => '木';

  @override
  String get adminPodcastsDayFri => '金';

  @override
  String get adminPodcastsDaySat => '土';

  @override
  String get adminPodcastsFeedUrl => 'フィードURL';

  @override
  String get adminPodcastsBack => '戻る';

  @override
  String get adminPodcastsRootOnly => 'ルートのみ';

  @override
  String get adminPodcastsDeleting => '削除中…';

  @override
  String get adminPodcastsDeleteEpisode => 'エピソードを削除';

  @override
  String adminPodcastsSeasonChip(String season) {
    return 'シーズン$season';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return 'Ep.$number';
  }

  @override
  String get adminPodcastsApplyingMatch => '照合結果を適用中…';

  @override
  String get adminPodcastsNoResults => '結果がありません';

  @override
  String get adminPodcastsPodcastMatched => 'ポッドキャストを照合して更新しました';

  @override
  String get adminPodcastsFailedMatch => 'ポッドキャストを照合できませんでした';

  @override
  String get adminPodcastsSelectAll => 'すべて選択';

  @override
  String get adminPodcastsSelectAllNew => '新規のみ';

  @override
  String get adminPodcastsSortNewestFirst => '新しい順';

  @override
  String get adminPodcastsSortOldestFirst => '古い順';

  @override
  String get adminPodcastsEditInfo => '情報を編集';

  @override
  String get adminPodcastsEditInfoSubtitle => 'タイトル、説明、カバーなどを変更します';

  @override
  String get adminPodcastsEditTitle => 'ポッドキャストを編集';

  @override
  String get adminPodcastsReleaseDate => '公開日';

  @override
  String get adminPodcastsExplicit => '露骨な表現';

  @override
  String get adminPodcastsExplicitSubtitle => 'このポッドキャストを露骨な表現ありとしてマークします';

  @override
  String get episodeListEpisodeFallback => 'エピソード';

  @override
  String get episodeListUnknownPodcast => '不明なポッドキャスト';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のエピソードを再生済みにしました',
      one: '1件のエピソードを再生済みにしました',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のエピソードを未再生にしました',
      one: '1件のエピソードを未再生にしました',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes => '新着エピソードの購読を解除';

  @override
  String get episodeListSubscribeToNewEpisodes => '新着エピソードを購読';

  @override
  String get episodeListSubscribeTitle => 'このポッドキャストを購読しますか？';

  @override
  String get episodeListSubscribeContent =>
      'サーバーに新しいエピソードが追加されると、自動的にダウンロードされて再生キューに追加されます。';

  @override
  String get episodeListSubscribe => '購読';

  @override
  String get episodeListShowFinishedEpisodes => '再生済みのエピソードを表示';

  @override
  String get episodeListHideFinishedEpisodes => '再生済みのエピソードを非表示';

  @override
  String get episodeListHideFinished => '再生済みを非表示';

  @override
  String get episodeListShowSettings => '番組の設定';

  @override
  String get episodeListPlaysNewerToOlder => '新しいエピソードから古いエピソードの順に再生します';

  @override
  String get episodeListPlaysOlderToNewer => '古いエピソードから新しいエピソードの順に再生します';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のエピソード',
      one: '1件のエピソード',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件未再生',
      one: '1件未再生',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => '自動ダウンロード';

  @override
  String get episodeListSubscribedChip => '購読中';

  @override
  String get episodeListExplicitChip => '露骨な表現';

  @override
  String get episodeListSortNewest => '新しい順';

  @override
  String get episodeListSortOldest => '古い順';

  @override
  String get episodeListSortBy => 'エピソードを並べ替え';

  @override
  String get episodeListSortPubDate => '公開日';

  @override
  String get episodeListSortTitle => 'タイトル';

  @override
  String get episodeListSortSeason => 'シーズン';

  @override
  String get episodeListSortEpisode => 'エピソード番号';

  @override
  String get episodeListSortFileName => 'ファイル名';

  @override
  String get episodeListSortReverseHint => 'もう一度タップすると順序を反転します';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return '「$title」をAbsorbingに追加しました';
  }

  @override
  String get episodeDetailEpisodeFallback => 'エピソード';

  @override
  String get episodeDetailMarkedNotFinished => '未再生にしました';

  @override
  String get episodeDetailMarkedFinishedNice => '再生済みにしました - いい調子です！';

  @override
  String get episodeDetailMarkAbsorbedContent => 'このエピソードの進捗を100%に設定します。';

  @override
  String get episodeDetailResetProgressContent =>
      'このエピソードのすべての進捗を削除し、最初に戻します。この操作は取り消せません。';

  @override
  String get episodeDetailToday => '今日';

  @override
  String get episodeDetailYesterday => '昨日';

  @override
  String episodeDetailDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return '$count週間前';
  }

  @override
  String episodeDetailDurationHm(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String episodeDetailDurationM(int minutes) {
    return '$minutes分';
  }

  @override
  String get episodeDetailResume => '再開';

  @override
  String get episodeDetailPlayEpisode => 'エピソードを再生';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return 'エピソード$number';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return 'シーズン$number';
  }

  @override
  String get editMetadataUpdatedFromMatch => '照合結果からメタデータを更新しました';

  @override
  String editMetadataConfirmMatch(String title) {
    return 'このブックのサーバーメタデータを以下を使用して更新します:\n\n「$title」\n\nサーバー上のすべての項目とカバーが上書きされます。';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return 'このブックのサーバーメタデータを以下を使用して更新します:\n\n「$title」（著者: $author）\n\nサーバー上のすべての項目とカバーが上書きされます。';
  }

  @override
  String get seriesBooksFindMissingTitle => '未所蔵のブックを検索';

  @override
  String get seriesBooksFindMissingContent =>
      'Audibleを検索して、このシリーズ内でライブラリにない可能性があるブックを探します。\n\nブックは最初にASINで照合され（サーバーにブックのASINがあるかどうかによります）、見つからない場合はタイトルで照合されます。検索結果は完全に正確ではない場合があります。';

  @override
  String get seriesBooksCouldNotFindOnAudible => 'このシリーズはAudibleで見つかりませんでした';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このシリーズの全$count冊のブックの再生済みステータスをクリアします。',
      one: 'このシリーズの1冊のブックの再生済みステータスをクリアします。',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このシリーズの全$count冊のブックを再生済みにします。',
      one: 'このシリーズの1冊のブックを再生済みにします。',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => 'すべて解除';

  @override
  String get seriesBooksShowAllBooks => 'すべてのブックを表示';

  @override
  String get seriesBooksGroupBySubSeries => 'サブシリーズでグループ化';

  @override
  String get seriesBooksLoadingSubSeries => 'サブシリーズを読み込み中…';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => '完了';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => 'ストリーミング';

  @override
  String get expandedCardDeviceFallback => 'デバイス';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '$bookTitleの$position';
  }

  @override
  String get bookmarksScreenClose => '閉じる';

  @override
  String get bookmarksScreenSortNewest => '新しい順';

  @override
  String get bookmarksScreenSortPosition => '再生位置';

  @override
  String statsScreenStreakDays(int count) {
    return '$count日';
  }

  @override
  String statsScreenSessionCountOne(int count) {
    return '$countセッション';
  }

  @override
  String statsScreenSessionCountOther(int count) {
    return '$countセッション';
  }

  @override
  String get statsScreenDayMon => '月';

  @override
  String get statsScreenDayTue => '火';

  @override
  String get statsScreenDayWed => '水';

  @override
  String get statsScreenDayThu => '木';

  @override
  String get statsScreenDayFri => '金';

  @override
  String get statsScreenDaySat => '土';

  @override
  String get statsScreenDaySun => '日';

  @override
  String statsScreenDurationHm(int h, int m) {
    return '$h時間$m分';
  }

  @override
  String statsScreenDurationM(int m) {
    return '$m分';
  }

  @override
  String get statsScreenDurationLessThanMin => '1分未満';

  @override
  String get statsScreenDurationZero => '0分';

  @override
  String statsScreenDurationShortH(int h) {
    return '$h時間';
  }

  @override
  String statsScreenDurationShortM(int m) {
    return '$m分';
  }

  @override
  String get statsScreenCouldNotLoadItem => '項目を読み込めませんでした';

  @override
  String get statsScreenCouldNotFindEpisode => 'エピソードが見つかりませんでした';

  @override
  String statsScreenByAuthor(String author) {
    return '著者: $author';
  }

  @override
  String get statsScreenListened => '再生時間';

  @override
  String get sessionEditTitle => 'セッションを編集';

  @override
  String get sessionDayLabel => '日付';

  @override
  String get sessionEndPosition => '終了位置';

  @override
  String get sessionEndPositionHint => 'これを変更すると、現在の進捗も更新される場合があります。';

  @override
  String get statsViewSessions => 'セッションを表示';

  @override
  String statsSessionsForDate(String date) {
    return '$dateのセッション';
  }

  @override
  String get statsNoSessionsForDate => 'この日の再生セッションは見つかりませんでした';

  @override
  String get statsSearchSessions => 'セッションを検索';

  @override
  String get statsNoSessionSearchResults => '検索に一致するセッションがありません';

  @override
  String get statsSessionsLoadFailed => 'この日のセッションを読み込めませんでした';

  @override
  String get sessionDeleteConfirmTitle => 'セッションを削除しますか？';

  @override
  String get sessionDeleteConfirmBody =>
      'このセッションを削除し、その時間分だけ合計再生時間から差し引きます。この操作は取り消せません。';

  @override
  String get sessionSaved => 'セッションを更新しました';

  @override
  String get sessionDeleted => 'セッションを削除しました';

  @override
  String get sessionSaveFailed => '変更を保存できませんでした';

  @override
  String get sessionDeleteFailed => 'このセッションを削除できませんでした';

  @override
  String get statsScreenStartedAtPosition => '開始位置';

  @override
  String get statsScreenEndedAtPosition => '終了位置';

  @override
  String get statsScreenTotalDuration => '合計再生時間';

  @override
  String get statsScreenStarted => '開始日時';

  @override
  String get statsScreenUpdated => '更新日時';

  @override
  String get statsScreenClient => 'クライアント';

  @override
  String get statsScreenDevice => 'デバイス';

  @override
  String get statsScreenOs => 'OS';

  @override
  String get statsScreenPlayMethod => '再生方式';

  @override
  String get statsScreenLoading => '読み込み中…';

  @override
  String get statsScreenJumpToStart => '先頭へ移動';

  @override
  String get statsScreenJumpToEnd => '末尾へ移動';

  @override
  String get statsScreenPlayMethodDirect => 'ダイレクト再生';

  @override
  String get statsScreenPlayMethodDirectStream => 'ダイレクトストリーム';

  @override
  String get statsScreenPlayMethodTranscode => 'トランスコード';

  @override
  String get statsScreenPlayMethodLocal => 'ローカル';

  @override
  String get statsScreenAmLabel => '午前';

  @override
  String get statsScreenPmLabel => '午後';

  @override
  String statsScreenDateAtTime(
    String month,
    int day,
    int year,
    int hour,
    String minute,
    String ampm,
  ) {
    return '$year年$month$day日 $hour:$minute $ampm';
  }

  @override
  String get statsScreenMonthJan => '1月';

  @override
  String get statsScreenMonthFeb => '2月';

  @override
  String get statsScreenMonthMar => '3月';

  @override
  String get statsScreenMonthApr => '4月';

  @override
  String get statsScreenMonthMay => '5月';

  @override
  String get statsScreenMonthJun => '6月';

  @override
  String get statsScreenMonthJul => '7月';

  @override
  String get statsScreenMonthAug => '8月';

  @override
  String get statsScreenMonthSep => '9月';

  @override
  String get statsScreenMonthOct => '10月';

  @override
  String get statsScreenMonthNov => '11月';

  @override
  String get statsScreenMonthDec => '12月';

  @override
  String get upcomingReleasesTitle => '発売予定';

  @override
  String get upcomingReleasesRescanTitle => '再スキャンしますか？';

  @override
  String upcomingReleasesRescanContent(int days) {
    return 'この結果は$days日前のものです。発売日が変更されている可能性があります。再スキャンしますか？';
  }

  @override
  String get upcomingReleasesNotNow => '今はしない';

  @override
  String get upcomingReleasesRescan => '再スキャン';

  @override
  String get upcomingReleasesRescanReleaseDate => '発売日を再スキャン';

  @override
  String get upcomingReleasesRescanning => '再スキャン中…';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return '更新: $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound => '発売日が見つかりませんでした';

  @override
  String get upcomingReleasesRescanFailed => '再スキャンに失敗しました';

  @override
  String get upcomingReleasesRemoveFromList => 'リストから削除';

  @override
  String get upcomingReleasesRemovedFromList => 'リストから削除しました';

  @override
  String get upcomingReleasesDateChip => '日付';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return '$nameを確認中… ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => 'シリーズを読み込み中…';

  @override
  String get upcomingReleasesScannedToday => '(本日スキャン済み)';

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
  String get upcomingReleasesScannedYesterday => '(昨日スキャン済み)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '($days日前にスキャン済み)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return '発売予定$count件';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return '最近発売$count件';
  }

  @override
  String get upcomingReleasesNoneFound => '発売予定や最近発売されたブックが見つかりませんでした';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$countシリーズ中: $summary';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return 'Audibleで$countシリーズを確認しました';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$year年$month$day日';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return '#$sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => '発売予定';

  @override
  String get upcomingReleasesBadgeAdded => '追加済み';

  @override
  String get upcomingReleasesBadgeMissing => '未所持';

  @override
  String get upcomingReleasesScanSettingsTitle => 'スキャン設定';

  @override
  String get upcomingReleasesFinishedAfterTitle => 'シリーズ完結とみなす期間';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      '最終巻がこの期間より古いシリーズはスキャン時にスキップされ、1〜2か月ごとにのみ再確認されます。';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count年',
      one: '1年',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => 'しない';

  @override
  String get upcomingReleasesSkippedTitle => 'スキップされたシリーズ';

  @override
  String get upcomingReleasesSkippedNone => 'スキップされたシリーズはまだありません';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件スキップ',
      one: '1件スキップ',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最終巻は$count年前',
      one: '最終巻は1年前',
      zero: '最終巻は1年未満前',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched => 'Audibleでこのシリーズが見つかりませんでした';

  @override
  String get upcomingReleasesSkippedScanNow => '今すぐスキャン';

  @override
  String get upcomingReleasesSkippedAlwaysScan => '常にスキャン';

  @override
  String get upcomingReleasesSkippedNeverScan => 'スキャンしない';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return '$nameで新刊が見つかりました';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return '$nameに新刊はありませんでした';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary =>
      'このリストは別のライブラリから取得されたものです。更新するには再スキャンを実行してください。';

  @override
  String get upcomingReleasesChipUpcoming => '発売予定';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊未所持',
      one: '1冊未所持',
      zero: '未所持',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => '未所持のブックは見つかりませんでした';

  @override
  String get upcomingReleasesScanSeries => 'シリーズをスキャン';

  @override
  String get upcomingReleasesScanUpcomingOption => '発売予定';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc => '新刊や発売予定のブックを高速スキャンします';

  @override
  String get upcomingReleasesScanDeepOption => '詳細スキャン';

  @override
  String get upcomingReleasesScanDeepOptionDesc =>
      'すべてのシリーズから未所持のブックも検出します（時間がかかります）';

  @override
  String get upcomingReleasesFirstScanNote =>
      '初回スキャンではAudible上のすべてのシリーズを確認するため、数分かかる場合があります。シリーズが整理されると、次回以降ははるかに高速になります。';

  @override
  String get upcomingReleasesLastScanReport => '前回のスキャンレポート';

  @override
  String upcomingReleasesReportChecked(int count) {
    return 'Audibleで確認済み: $count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return 'スキップ: $count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return 'Audibleで一致なし: $count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return '確認失敗: $count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return '発売予定$upcoming件、最近発売$recent件が見つかりました';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return '発売予定$upcoming件、最近発売$recent件、未所持$missing件が見つかりました';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '他$count件';
  }

  @override
  String get upcomingReleasesBadgeNew => '新着';

  @override
  String get upcomingReleasesOpenSeries => 'Audibleでシリーズを開く';

  @override
  String get upcomingReleasesOpenLibrarySeries => 'ライブラリでシリーズを開く';

  @override
  String get upcomingReleasesAsinCopied => 'シリーズASINをコピーしました';

  @override
  String get upcomingReleasesSetSeriesAsin => 'シリーズASINを設定';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      'audible.comでシリーズを見つけてページリンクをコピーしてください。ASINはB0で始まる10桁のコード（B08S2YN3YSなど）です。リンク全体を貼り付けることもできます。';

  @override
  String get upcomingReleasesSetAsinHint => 'B0…またはaudible.comのリンク';

  @override
  String get upcomingReleasesSetAsinSave => '保存';

  @override
  String get upcomingReleasesSetAsinInvalid => 'このテキスト内にASINが見つかりませんでした';

  @override
  String get upcomingReleasesSetAsinSaved => 'シリーズをリンクしました。スキャンを実行中です';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊のブックを削除',
      one: 'ブックを削除',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => '今回のスキャンから削除';

  @override
  String get upcomingReleasesRemoveThisScanDesc => '今後のスキャンで再び表示される場合があります';

  @override
  String get upcomingReleasesRemoveForever => '今回および今後のスキャンから削除';

  @override
  String get upcomingReleasesRemoveForeverDesc => '削除済みリストに移動し、いつでも復元できます';

  @override
  String get upcomingReleasesRemovedForeverToast => '削除しました。今後のスキャンでは表示されません';

  @override
  String get upcomingReleasesRemovedBooksTitle => '削除済みのブック';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => '削除済みのブックはありません';

  @override
  String get upcomingReleasesRestore => '復元';

  @override
  String get upcomingReleasesRestoredToast => '復元しました';

  @override
  String get upcomingReleasesRestoredNextScan => '復元しました。次回のスキャン後に表示されます';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件選択中',
      one: '1件選択中',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => 'リクエスト';

  @override
  String get upcomingReleasesBulkRemove => '削除';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件削除しました',
      one: '1件削除しました',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のリクエストを送信しました',
      one: '1件のリクエストを送信しました',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return '$count件スキップ';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countシリーズを再スキャンしました',
      one: '1シリーズを再スキャンしました',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return '$count件で新刊が見つかりました';
  }

  @override
  String get seriesExcludeFromScan => 'シリーズスキャンから除外';

  @override
  String get seriesIncludeInScan => 'シリーズスキャンに含める';

  @override
  String get homeScreenEpisodeFallback => 'エピソード';

  @override
  String get libraryScreenUnknownTitle => 'タイトル不明';

  @override
  String get playlistDetailDefaultName => 'プレイリスト';

  @override
  String playlistDetailItemCount(int count) {
    return '$count件';
  }

  @override
  String get playlistDetailUnfinished => '未再生';

  @override
  String get playlistDetailRemoveFromPlaylist => 'プレイリストから削除';

  @override
  String get playlistDetailDone => '完了';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return '$count件を再生済みにしました';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return '$count件を未再生にしました';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return '$count件を削除しました';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return '「$title」をAbsorbingに追加しました';
  }

  @override
  String get collectionDetailDefaultName => 'コレクション';

  @override
  String smartScopeBookCount(int count) {
    return 'Smart Scope · $count冊';
  }

  @override
  String get smartScopeNew => '新規Smart Scope';

  @override
  String get smartScopeNewSubtitle => 'フィルターの組み合わせを自動更新されるリストとして保存します';

  @override
  String get smartScopeEditTitle => 'Smart Scopeを編集';

  @override
  String get smartScopeIcon => 'アイコン';

  @override
  String get smartScopePublic => 'すべてのユーザーに公開';

  @override
  String get smartScopeKobo => 'Koboと同期';

  @override
  String get smartScopeRules => 'ルール';

  @override
  String get smartScopeMatchAll => 'すべてに一致';

  @override
  String get smartScopeMatchAny => 'いずれかに一致';

  @override
  String get smartScopeAddRule => 'ルールを追加';

  @override
  String get smartScopeAddGroup => 'グループを追加';

  @override
  String get smartScopeGroup => 'グループ';

  @override
  String get smartScopeStartFrom => 'テンプレートから開始';

  @override
  String get smartScopeFromScratch => '最初から作成';

  @override
  String get smartScopeTplHasSeries => 'シリーズあり';

  @override
  String get smartScopeTplRecent => '最近追加';

  @override
  String get smartScopeTplPdf => 'PDFのみ';

  @override
  String get smartScopeTplNoGenres => 'ジャンルなし';

  @override
  String get smartScopeTplEpub => 'EPUBのみ';

  @override
  String get smartScopeCounting => '集計中…';

  @override
  String get smartScopeSort => 'デフォルトの並べ替え';

  @override
  String get smartScopeAddSort => '並べ替え条件を追加';

  @override
  String get smartScopeSortNone => '並べ替えが設定されていないため、ブックはタイトル順に並べ替えられます。';

  @override
  String get smartScopeAscending => '昇順';

  @override
  String get smartScopeDescending => '降順';

  @override
  String get smartScopeDelete => 'Smart Scopeを削除';

  @override
  String get smartScopeSaveFailed => 'Smart Scopeを保存できませんでした';

  @override
  String get smartScopeDeleteFailed => 'Smart Scopeを削除できませんでした';

  @override
  String get smartScopeLoadFailed => 'Smart Scopeを読み込めませんでした';

  @override
  String get smartScopeUnsupportedRule =>
      'このルールはBookOrbit Webでのみ変更できます。現在の設定がそのまま維持されます。';

  @override
  String get smartScopeAnd => 'かつ';

  @override
  String get smartScopeDays => '日';

  @override
  String get smartScopeWeeks => '週間';

  @override
  String get smartScopeMonths => 'か月';

  @override
  String get smartScopePickDate => '日付を選択';

  @override
  String get smartScopeAddValue => '値を追加';

  @override
  String get smartScopeValue => '値';

  @override
  String get smartScopeCustomFields => 'カスタムフィールド';

  @override
  String get smartScopeAnyProvider => 'すべてのプロバイダー';

  @override
  String get smartScopeScoreOutstanding => '最高';

  @override
  String get smartScopeScoreGood => '良い';

  @override
  String get smartScopeScoreFair => '普通';

  @override
  String get smartScopeScorePoor => '低い';

  @override
  String get smartScopeMb => 'MB';

  @override
  String get smartScopeMaxValues => '最大20件まで';

  @override
  String get scopeFieldTitle => 'タイトル';

  @override
  String get scopeFieldAuthor => '著者';

  @override
  String get scopeFieldSeries => 'シリーズ';

  @override
  String get scopeFieldSeriesIndex => 'シリーズ番号';

  @override
  String get scopeFieldGenre => 'ジャンル';

  @override
  String get scopeFieldTag => 'タグ';

  @override
  String get scopeFieldReadStatus => '読書ステータス';

  @override
  String get scopeFieldReadProgress => '読書進捗';

  @override
  String get scopeFieldRating => '自分の評価';

  @override
  String get scopeFieldFormat => 'フォーマット';

  @override
  String get scopeFieldLibrary => 'ライブラリ';

  @override
  String get scopeFieldCollection => 'コレクション';

  @override
  String get scopeFieldPublisher => '出版社';

  @override
  String get scopeFieldLanguage => '言語';

  @override
  String get scopeFieldPublishedDate => '出版日';

  @override
  String get scopeFieldPublishedYear => '出版年';

  @override
  String get scopeFieldAddedAt => '追加日';

  @override
  String get scopeFieldStartedAt => '開始日';

  @override
  String get scopeFieldFinishedAt => '完了日';

  @override
  String get scopeFieldPageCount => 'ページ数';

  @override
  String get scopeFieldFileSize => 'ファイルサイズ';

  @override
  String get scopeFieldCommunityRating => 'コミュニティ評価';

  @override
  String get scopeFieldCommunityRatingCount => 'コミュニティレビュー数';

  @override
  String get scopeFieldMetadataScore => 'メタデータスコア';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => '説明';

  @override
  String get scopeFieldCover => 'カバー';

  @override
  String get scopeFieldAudioCover => 'オーディオブックのカバー';

  @override
  String get scopeFieldFileAvailability => 'ファイルの利用可否';

  @override
  String get scopeFieldLockStatus => 'ロック状態';

  @override
  String get scopeFieldSeriesStatus => 'シリーズ状態';

  @override
  String get scopeSortUpdatedAt => '更新日';

  @override
  String get scopeSortLastReadAt => '最終読書';

  @override
  String get scopeSortRandom => 'ランダム';

  @override
  String get scopeOpContains => '次を含む';

  @override
  String get scopeOpNotContains => '次を含まない';

  @override
  String get scopeOpStartsWith => '次で始まる';

  @override
  String get scopeOpEndsWith => '次で終わる';

  @override
  String get scopeOpEq => '次と一致';

  @override
  String get scopeOpNotEq => '次と一致しない';

  @override
  String get scopeOpIsEmpty => '空である';

  @override
  String get scopeOpIsNotEmpty => '空ではない';

  @override
  String get scopeOpGt => '次より大きい';

  @override
  String get scopeOpGte => '次以上';

  @override
  String get scopeOpLt => '次より小さい';

  @override
  String get scopeOpLte => '次以下';

  @override
  String get scopeOpBetween => '次の範囲内';

  @override
  String get scopeOpIncludesAny => '次のいずれかを含む';

  @override
  String get scopeOpIncludesAll => '次のすべてを含む';

  @override
  String get scopeOpExcludesAll => '次のすべてを含まない';

  @override
  String get scopeOpBefore => '次より前';

  @override
  String get scopeOpAfter => '次より後';

  @override
  String get scopeOpWithinLast => '直近';

  @override
  String get scopeOpIsMissing => '不足している';

  @override
  String get scopeOpIsPresent => '存在する';

  @override
  String get scopeOpIsUnread => '未読である';

  @override
  String get scopeOpIsInProgress => '再生途中である';

  @override
  String get scopeOpIsFinished => '再生済みである';

  @override
  String get scopeOpIsLocked => 'ロックされている';

  @override
  String get scopeOpIsUnlocked => 'ロックされていない';

  @override
  String get scopeOpIsUpNext => '次に再生予定である';

  @override
  String get scopeOpIsTrue => 'はい';

  @override
  String get scopeOpIsFalse => 'いいえ';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊が一致',
      one: '1冊が一致',
      zero: '一致するブックはありません',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return '「$name」を削除しますか？この操作は元に戻せません。';
  }

  @override
  String collectionDetailBookCount(int count) {
    return '$count冊';
  }

  @override
  String get collectionDetailDone => '完了';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return '「$title」をAbsorbingに追加しました';
  }

  @override
  String get audibleSeriesNoBooksFound => 'Audibleでブックが見つかりませんでした';

  @override
  String get audibleSeriesFailedToLoad => 'Audibleからシリーズを読み込めませんでした';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return 'Audibleに$total冊 · $missing冊未所持';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return 'Audibleに$total冊 · $missing冊未所持 · $upcoming冊発売予定';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return '未所持 ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return '発売予定 ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return 'すべて ($count)';
  }

  @override
  String get audibleSeriesSearching => 'Audibleを検索中…';

  @override
  String get audibleSeriesCompleteSeries => 'シリーズをすべて所持しています！';

  @override
  String get audibleSeriesNoUpcoming => '発売予定のリリースは見つかりませんでした';

  @override
  String get audibleSeriesUpcomingBadge => '発売予定';

  @override
  String get audibleSeriesAbridged => '短縮版';

  @override
  String get audibleSeriesRegionTitle => 'Audibleの地域';

  @override
  String get audibleSeriesOpenOnAudible => 'Audibleで開く';

  @override
  String get audibleSeriesAddToCalendar => 'カレンダーに追加';

  @override
  String get audibleSeriesAddToUpcoming => '発売予定に追加';

  @override
  String get audibleSeriesAddedToUpcoming => '発売予定に追加しました';

  @override
  String get audibleSeriesAlreadyInUpcoming => 'すでに発売予定ページに追加されています';

  @override
  String get audibleSeriesCouldNotOpenAudible => 'Audibleを開けませんでした';

  @override
  String get audibleSeriesCouldNotOpenCalendar => 'カレンダーを開けませんでした';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return '$seriesNameシリーズの新しいオーディオブックの発売';
  }

  @override
  String get authorBooksGroupBySeries => 'シリーズでグループ化';

  @override
  String get authorBooksList => 'リスト';

  @override
  String get authorBooksGrid => 'グリッド';

  @override
  String authorBooksBookCount(int count) {
    return '$count冊';
  }

  @override
  String get metadataLookupCover => 'カバー';

  @override
  String get metadataLookupChooseFields => '適用する項目を選択';

  @override
  String metadataLookupApplyFields(int count) {
    return '$count個の項目を適用';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return '$count個の項目をローカルに保存しました';
  }

  @override
  String get metadataLookupOverrideLocalDisplay => 'ローカル表示を上書き';

  @override
  String get equalizerPresetFlat => 'フラット';

  @override
  String get equalizerPresetVoiceBoost => 'ボイスブースト';

  @override
  String get equalizerPresetBassBoost => '低音ブースト';

  @override
  String get equalizerPresetTrebleBoost => '高音ブースト';

  @override
  String get equalizerPresetPodcast => 'ポッドキャスト';

  @override
  String get equalizerPresetAudiobook => 'オーディオブック';

  @override
  String get equalizerPresetReduceNoise => 'ノイズ低減';

  @override
  String get equalizerPresetLoudness => 'ラウドネス';

  @override
  String equalizerEditingSavedNamed(String title) {
    return '「$title」の保存済みEQを編集中';
  }

  @override
  String get equalizerEditingSavedGeneric => '保存済みEQを編集中';

  @override
  String get equalizerPerBookEq => 'ブック別EQ';

  @override
  String get notesDeleteNoteQuestion => 'メモを削除しますか？';

  @override
  String notesDeleteNoteContent(String title) {
    return '「$title」を削除しますか？';
  }

  @override
  String get notesExport => 'エクスポート';

  @override
  String get notesNewNote => '新規メモ';

  @override
  String get librarySortFilterUpcomingReleases => 'シリーズをスキャン';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle =>
      'メタデータプロバイダーからすべての著者の写真と経歴を取得します';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle =>
      'シリーズ内の発売予定や未所持のブックをAudibleで確認します';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残り$countチャプター',
      one: '残り1チャプター',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetAddMinutesChip(int minutes) {
    return '+$minutes分';
  }

  @override
  String sleepTimerSheetAddChaptersChip(int count) {
    return '+$count章';
  }

  @override
  String sleepTimerSheetMinShort(int minutes) {
    return '$minutes分';
  }

  @override
  String sleepTimerSheetSecondsShort(int seconds) {
    return '$seconds秒';
  }

  @override
  String sleepTimerSheetMinSecShort(int minutes, int seconds) {
    return '$minutes分$seconds秒';
  }

  @override
  String sleepTimerSheetChaptersValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countチャプター',
      one: '1チャプター',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetChaptersChip(int count) {
    return '$count章';
  }

  @override
  String sleepTimerSheetStartChapterSleep(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countチャプター後にスリープ',
      one: '1チャプター後にスリープ',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => 'スリープ時に巻き戻し';

  @override
  String get sleepTimerSheetShake => 'シェイク';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return '$minutes分追加します';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => '1チャプター追加します';

  @override
  String get sleepTimerSheetResetsToFull => '設定時間にリセットします';

  @override
  String get sleepTimerSheetTabSpecificChapter => 'チャプター';

  @override
  String get sleepTimerSheetSpecificNoChapters => '利用可能なチャプターがありません';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return 'チャプター$number';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => '経過済み';

  @override
  String get sleepTimerSheetSpecificStart => 'チャプター開始';

  @override
  String get sleepTimerSheetSpecificEnd => 'チャプター終了';

  @override
  String get sleepTimerSheetSpecificEndsAt => 'スリープタイマーの終了時刻';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return 'あと$countdown';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed => 'この時点はすでに経過しています';

  @override
  String get sleepTimerSheetSpecificStartButton => 'タイマーを開始';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => '経過済み';

  @override
  String get timeAm => '午前';

  @override
  String get timePm => '午後';

  @override
  String get collectionPickerCollectionFallback => 'コレクション';

  @override
  String collectionPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get playlistPickerPlaylistFallback => 'プレイリスト';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle => 'チャプターから再生しますか？';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return '「$title」から再生を開始しますか？';
  }

  @override
  String get cardChaptersPlay => '再生';

  @override
  String get absorbingSharedToday => '今日';

  @override
  String get absorbingSharedYesterday => '昨日';

  @override
  String get absorbingSharedMonday => '月曜日';

  @override
  String get absorbingSharedTuesday => '火曜日';

  @override
  String get absorbingSharedWednesday => '水曜日';

  @override
  String get absorbingSharedThursday => '木曜日';

  @override
  String get absorbingSharedFriday => '金曜日';

  @override
  String get absorbingSharedSaturday => '土曜日';

  @override
  String get absorbingSharedSunday => '日曜日';

  @override
  String get absorbingSharedAm => '午前';

  @override
  String get absorbingSharedPm => '午後';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return '「$title」をAbsorbingに追加しました';
  }

  @override
  String get sectionDetailDoneBadge => '完了';

  @override
  String get homeCustomizeAddGenreTitle => 'ジャンルセクションを追加';

  @override
  String get homeCustomizeAddGenreSubtitle => 'ホーム画面に表示するジャンルを選択します';

  @override
  String get homeSectionDoneBadge => '完了';

  @override
  String get tipsSheetQuickBookmarksTitle => 'クイックブックマーク';

  @override
  String get tipsSheetQuickBookmarksDesc =>
      '任意のカードのブックマークボタンを長押しすると、ブックマークシートを開かずに現在の再生位置へ即座にブックマークを作成します。';

  @override
  String get tipsSheetCoverPlayPauseTitle => 'カバーで再生／一時停止';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      '任意のカードのカバーをタップして再生または一時停止します。この設定は「設定」の「Absorbingカード」から切り替えられます。再生中はタップ可能であることを示す薄い一時停止アイコンが表示されます。';

  @override
  String get tipsSheetFullScreenPlayerTitle => 'フルスクリーンプレイヤー';

  @override
  String get tipsSheetFullScreenPlayerDesc =>
      'Absorbingカードを上にスワイプするとフルスクリーンプレイヤーが開きます。下にスワイプすると閉じます。';

  @override
  String get tipsSheetQuickAddAbsorbingTitle => 'Absorbingへクイック追加';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      'リストシート（シリーズ、著者、検索結果）内のブックを右にスワイプすると、Absorbingの再生キューに即座に追加されます。';

  @override
  String get tipsSheetShakeExtendSleepTitle => 'シェイクでスリープ延長';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      'スリープタイマーの作動中にスマートフォンを振ると、残り時間が延長されます。延長時間は「設定」の「スリープタイマー」から変更できます。';

  @override
  String get tipsSheetSeriesNavigationTitle => 'シリーズナビゲーション';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      'ブックの詳細ポップアップでシリーズ名をタップすると、そのシリーズの全ブックが順番通りに並び、各カバーに連番バッジ付きで表示されます。';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => 'スワイプでブックを切り替え';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      'Absorbing画面で左右にスワイプすると、再生途中のブックを切り替えられます。手動再生キューモードがオンの場合、カードがそのまま再生キューとして機能し、現在のブックが終わると次のブックが自動再生されます。';

  @override
  String get tipsSheetTapToSeekTitle => 'タップでシーク';

  @override
  String get tipsSheetTapToSeekDesc =>
      'チャプターまたはブックの進捗バー上の任意の場所をタップすると、その位置へ直接移動します。バーをドラッグして細かく調整することもできます。';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => '再生速度に応じた時間表示';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      '再生位置、残り時間、チャプター、ブックマークなど、表示されるすべての時間は再生速度に合わせて調整されます。1.5倍速で聴いている場合、実際に必要な所要時間が表示されます。';

  @override
  String get tipsSheetPlaybackHistoryTitle => '再生履歴';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      '任意のカードの履歴ボタンをタップすると、再生、一時停止、シーク、再生速度の変更などのタイムラインが表示されます。任意のイベントをタップすると、その位置に戻ることができます。';

  @override
  String get tipsSheetAutoRewindTitle => '自動巻き戻し';

  @override
  String get tipsSheetAutoRewindDesc =>
      '一時停止後に再生を再開すると、文脈を見失わないようにAbsorbが自動で数秒巻き戻します。巻き戻し時間は離れていた時間に応じて調整されます。設定から変更できます。';

  @override
  String get tipsSheetSeriesQueueModeTitle => 'シリーズ再生キューモード';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      'シリーズに含まれるブックを聴き終えると、Absorbが次のブックを自動再生できます。「設定」で再生キューモードを「シリーズ」に設定してください。';

  @override
  String get tipsSheetOfflineModeTitle => 'オフラインモード';

  @override
  String get tipsSheetOfflineModeDesc =>
      'Absorbing画面上部の緑色の雲をタップするとオフラインになります。同期が停止し、データ通信は行われず、ダウンロード済みの項目のみが表示されます。オフライン中は雲がオレンジ色になり、もう一度タップすると再接続します。赤い雲はログアウトされたことを意味します。ダウンロード済みの項目は引き続き再生でき、再ログインすると再生内容が同期されます。「設定」の「タブ長押しショートカット」から、タブの長押しでオフラインモードを切り替えることもできます。';

  @override
  String get tipsSheetUpcomingReleasesTitle => '発売予定';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      '「シリーズ」タブをもう一度タップして並べ替え・フィルターシートを開き、「発売予定」を選択すると、シリーズ内の新刊や発売予定のブックを発売日順に表示できます。';

  @override
  String get tipsSheetPerBookEqTitle => 'ブック別イコライザー';

  @override
  String get tipsSheetPerBookEqDesc =>
      '各ブックは個別のイコライザー設定を記憶します。SF大作に合わせて一度EQを調整すれば、次回再生時も同じ音質で楽しめます。';

  @override
  String get tipsSheetPerBookSpeedTitle => 'ブック別再生速度';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      '再生速度はブックごとに保存されます。ノンフィクションは1.5倍速、ドラマチックな小説は1.0倍速など、毎回設定し直す必要がありません。';

  @override
  String get tipsSheetAutoSleepWindowTitle => '自動スリープ時間帯';

  @override
  String get tipsSheetAutoSleepWindowDesc =>
      '普段眠りにつく時間帯を指定しておくと、その時間帯に再生を始めた際にスリープタイマーが自動で開始します。';

  @override
  String get tipsSheetSleepFadeChimeTitle => 'スリープ時のフェードとチャイム';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      'スリープタイマーが終了すると、文章の途中で途切れないよう音声が徐々にフェードアウトし、必要に応じてチャイムが鳴ります。';

  @override
  String get tipsSheetCarModeTitle => 'カーモード';

  @override
  String get tipsSheetCarModeDesc =>
      '車のアイコンをタップすると、運転中でも安全に操作できるよう設計された大型ボタンモードに切り替わります。';

  @override
  String get tipsSheetAudibleSeriesTitle => 'Audibleシリーズ検索';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      'シリーズを開き、オーバーフローメニュー（3点リーダー）からAudibleの完全なシリーズ一覧を取得できます。未所持のブックや未開始のブックも確認できます。';

  @override
  String get tipsSheetTranscribeBookmarkTitle => 'ブックマークの文字起こし';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      '任意のブックマーク位置の音声をデバイス上で完全にオフラインでテキスト化します。「設定」＞「詳細設定」＞「文字起こし」から有効にしてモデルをダウンロードし、ブックマーク上の「文字起こし」をタップすると、メモにテキストが保存され、編集や共有が可能になります。';

  @override
  String get tipsSheetFindBetweenFormatsTitle => 'オーディオブックと電子書籍を切り替え';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      '文字起こしがオンでブックがダウンロード済みの場合、一時停止してプレイヤーの「電子書籍内の位置を探す」をタップすると、今聴いていた箇所から電子書籍を開きます。リーダーでテキストを選択してヘッドフォンアイコンをタップすると、その箇所からオーディオブックを再生できます。';

  @override
  String get tipsSheetShareQuoteTitle => '引用を共有';

  @override
  String get tipsSheetShareQuoteDesc =>
      '電子書籍のハイライトやブックマークのメモを、ブックカバーの上に引用を重ねた画像として共有します。ハイライトやブックマークシートの共有オプションをお使いください。';

  @override
  String get tipsSheetClipExportTitle => 'オーディオクリップをエクスポート';

  @override
  String get tipsSheetClipExportDesc =>
      'ブックマークを開いて「クリップをエクスポート」をタップすると、カバー付きでブックの短い音声スニペットを切り出して保存できます。お気に入りのシーンの共有に最適です。';

  @override
  String get tipsSheetAllHighlightsTitle => 'ハイライトをひとまとめに';

  @override
  String get tipsSheetAllHighlightsDesc =>
      '「すべてのブックマーク」ページには、すべての電子書籍のハイライトをまとめた「ハイライト」タブがあります。タップすると、共有したりブックの該当箇所に戻ったりできます。';

  @override
  String get tipsSheetVolumeKeyPagesTitle => '音量ボタンでページめくり';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      '音量ボタンで電子書籍のページをめくれます。リーダーの設定で有効にでき、通常方向と逆方向のどちらにも対応し、音声の再生中でも有効のままにできます。';

  @override
  String get tipsSheetSettingsSyncTitle => '設定の同期';

  @override
  String get tipsSheetSettingsSyncDesc =>
      'ご自身のWebDAVサーバー経由で、設定やブックごとの再生速度、Absorbingの並び順をデバイス間で同期できます。設定の「バックアップと同期」からセットアップできます。';

  @override
  String get tipsSheetNavLongPressTitle => '下部タブの長押し';

  @override
  String get tipsSheetNavLongPressDesc =>
      'ホームタブを長押しすると、どのページからでもライブラリを切り替えられます。ライブラリタブを長押しすると、直接検索画面へ移動します。';

  @override
  String get tipsSheetReadAlongTitle => 'カードで同時朗読';

  @override
  String get tipsSheetReadAlongDesc =>
      'カードの「同時朗読」をタップすると、カバーの代わりに読み上げ中のテキストが表示されます。音声読み上げ機能付きのEPUBならすぐに使え、その他のオーディオブックでは文字起こしをオンにする必要があります。サイズ、色、開く場所は「設定」の「詳細設定」で変更できます。';

  @override
  String get tipsSheetJumpUndoTitle => '移動を元に戻す';

  @override
  String get tipsSheetJumpUndoDesc =>
      'うっかり進捗バーに触れてしまったら、すぐにカードの「元に戻す」をタップすると元の位置に戻ります。';

  @override
  String get tipsSheetReaderSwipeTitle => 'リーダーのプレイヤーをスワイプ';

  @override
  String get tipsSheetReaderSwipeDesc =>
      'リーダーでブックを再生中に、小さなプレイヤーを左右にスワイプするとスキップします。上にスワイプすると残りのコントロールが表示されます。';

  @override
  String get tipsSheetSentenceModeTitle => '文モード';

  @override
  String get tipsSheetSentenceModeDesc =>
      'ページに他のものを表示せず、1文ずつ読めます。リーダーの設定でオンにできます。';

  @override
  String get tipsSheetTapZonesTitle => 'タップ領域をカスタマイズ';

  @override
  String get tipsSheetTapZonesDesc =>
      'ページの各部分をタップしたときの動作を選び、線をドラッグして枠のサイズを変更できます。リーダーの設定の「タップ領域」から設定できます。';

  @override
  String get tipsSheetAutoScrollTitle => '自動スクロール';

  @override
  String get tipsSheetAutoScrollDesc =>
      'リーダーで「自動スクロール」をタップすると、ページが自動で進みます。画面中央をドラッグすると速度を変更でき、タップすると停止します。ボタンを長押しするとスリープタイマーを設定できます。';

  @override
  String get tipsSheetQuickMenuTitle => 'ブックを長押し';

  @override
  String get tipsSheetQuickMenuDesc =>
      'ホームまたはライブラリでブックを長押しすると、詳細を開かずにクイック操作を利用できます。';

  @override
  String get tipsSheetShareStatsTitle => '統計を共有';

  @override
  String get tipsSheetShareStatsDesc =>
      '統計ページの共有ボタンをタップすると、1週間、1か月、1年間のリスニングと読書を画像にできます。画像に含める内容は自分で選べます。';

  @override
  String get tipsSheetLibrarySpeedTitle => 'ライブラリごとの再生速度';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      'ライブラリごとにデフォルトの再生速度とスキップ時間を設定できるので、ポッドキャストをオーディオブックより速く再生することもできます。「設定」の「ライブラリ」にあります。';

  @override
  String get tipsSheetEditLayoutTitle => 'カードのボタンを並べ替え';

  @override
  String get tipsSheetEditLayoutDesc =>
      'カードの「その他」を開いて鉛筆アイコンをタップすると、カードに表示するボタンとその順番を選べます。';

  @override
  String get tipsSheetAppLookTitle => 'カバーから色を取得';

  @override
  String get tipsSheetAppLookDesc =>
      '「設定」の「外観」で、再生中のブックからアプリの色を取得できます。トーナル背景では、その色がすべてのページに反映されます。';

  @override
  String get tipsSectionListening => 'リスニング';

  @override
  String get tipsSectionReading => '読書';

  @override
  String get tipsSectionFinding => 'ブックを探す';

  @override
  String get tipsSectionSaving => 'ブックマークと共有';

  @override
  String get tipsSectionYours => 'カスタマイズ';

  @override
  String get bookCardUnknownTitle => 'タイトル不明';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => '完了';

  @override
  String get bookCardSaved => '保存済み';

  @override
  String get episodeRowEpisode => 'エピソード';

  @override
  String get episodeRowToday => '今日';

  @override
  String get episodeRowYesterday => '昨日';

  @override
  String episodeRowDaysAgo(int count) {
    return '$count日前';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return '$count週間前';
  }

  @override
  String episodeRowDurationHm(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String episodeRowDurationM(int minutes) {
    return '$minutes分';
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
  String get librarySearchResultsDone => '完了';

  @override
  String get librarySearchResultsSaved => '保存済み';

  @override
  String librarySearchResultsSequence(String number) {
    return '#$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => 'シリーズ不明';

  @override
  String get librarySearchResultsUnknownEpisode => 'エピソード不明';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => '完了';

  @override
  String get libraryGridTilesSaved => '保存済み';

  @override
  String libraryGridTilesSequence(String number) {
    return '#$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => 'シリーズ不明';

  @override
  String get seriesCardUnknownSeries => 'シリーズ不明';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => '微調整シーク';

  @override
  String get cardProgressQuarterSpeed => '1/4速';

  @override
  String get cardProgressHalfSpeed => '1/2速';

  @override
  String cardProgressChapterPrefix(String number) {
    return 'チャプター$number';
  }

  @override
  String get cardEdgeProgressFineScrubbing => '微調整シーク';

  @override
  String get cardEdgeProgressQuarterSpeed => '1/4速';

  @override
  String get cardEdgeProgressHalfSpeed => '1/2速';

  @override
  String get authSessionExpired => 'セッションの有効期限が切れました。もう一度ログインしてください。';

  @override
  String authCannotReachServer(String url) {
    return '$urlのサーバーに接続できません';
  }

  @override
  String get authInvalidUsernameOrPassword => 'ユーザー名またはパスワードが無効です';

  @override
  String get authTooManyTries => 'ログインの試行回数が多すぎます。数分待ってからもう一度お試しください。';

  @override
  String get authInvalidApiKey => 'APIキーが無効です';

  @override
  String get authLoginFailedDetail => 'ログインに失敗しました - サーバーアドレスと認証情報を確認してください';

  @override
  String get authUnexpectedServerResponse => 'サーバーから予期しない応答がありました';

  @override
  String get authSsoUnexpectedResponse => 'SSOから予期しない応答が返されました';

  @override
  String get authSwitchedToLocalServer => 'ローカルサーバーに切り替えました';

  @override
  String get authSwitchedToRemoteServer => 'リモートサーバーに切り替えました';

  @override
  String get lpDeletedFinishedDownload => '再生済みのダウンロードを削除しました';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の新しいエピソードをダウンロード中',
      one: '1件の新しいエピソードをダウンロード中',
    );
    return '$showTitle: $_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return '$showTitleを再生キューの先頭に追加しました';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return '$showTitleを再生キューの2番目に追加しました';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return '$showTitleを再生キューの末尾に追加しました';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return '$showTitleの新しいエピソードをダウンロードしました';
  }

  @override
  String get statsWeekStartsOn => '週の開始曜日';

  @override
  String get episodeListNewEpisodePosition => '新しいエピソードの追加位置';

  @override
  String get episodeListPositionTop => '再生キューの先頭';

  @override
  String get episodeListPositionSecond => '再生キューの2番目';

  @override
  String get episodeListPositionEnd => '再生キューの末尾';

  @override
  String get episodeListPositionNone => '再生キューに追加しない';

  @override
  String get episodeListPositionNoneDesc => '通知とダウンロードは引き続き行われます';

  @override
  String sleepRewindUndoNote(int minutes) {
    return '$minutes分以内に再生を押すと、巻き戻しが取り消されます';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '再生キュー: $count件をダウンロード中',
      one: '再生キュー: 1件をダウンロード中',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊のブックをダウンロード中',
      one: '1冊のブックをダウンロード中',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のエピソードをダウンロード中',
      one: '1件のエピソードをダウンロード中',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName => 'ダウンロードの進捗';

  @override
  String get downloadNotifProgressChannelDesc => 'オーディオブックのダウンロード中に進捗を表示します';

  @override
  String get downloadNotifAlertChannelName => 'ダウンロード通知';

  @override
  String get downloadNotifAlertChannelDesc => 'ダウンロードの完了または失敗時に通知します';

  @override
  String get downloadNotifDownloadingTitle => 'ダウンロード中…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のダウンロードを実行中',
      one: '1件のダウンロードを実行中',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return 'ダウンロード中: $title';
  }

  @override
  String get downloadNotifStartingLabel => '開始中…';

  @override
  String get downloadNotifCompleteTitle => 'ダウンロード完了';

  @override
  String downloadNotifCompleteBody(String title) {
    return '$titleをオフラインで再生できるようになりました';
  }

  @override
  String get downloadNotifFailedTitle => 'ダウンロード失敗';

  @override
  String get upcomingNotifChannelName => '今後のリリーススキャン';

  @override
  String get upcomingNotifChannelDesc => '今後のリリースのスキャン中に進捗を表示します';

  @override
  String get upcomingNotifScanTitle => '今後のリリースをスキャン中';

  @override
  String get upcomingNotifStartingScan => 'スキャンを開始中…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return '$seriesNameを確認中… ($current/$total)';
  }

  @override
  String get upcomingNotifFoundTitle => '今後のリリースが見つかりました！';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$seriesシリーズ',
      one: '1シリーズ',
    );
    return '$books件の今後のリリース: $_temp0';
  }

  @override
  String get androidAutoTabContinue => '続き';

  @override
  String get androidAutoTabLibrary => 'ライブラリ';

  @override
  String get androidAutoTabDownloads => 'ダウンロード';

  @override
  String get settingsSearchHint => '設定を検索…';

  @override
  String get settingsSearchNoResults => '一致する設定はありません';

  @override
  String get carConnectAutoplay => 'Android Auto接続時に再生を開始';

  @override
  String get carConnectAutoplayIos => 'CarPlay接続時に再生を開始';

  @override
  String get carConnectAutoplayOnSubtitle => '車に接続すると、最後に聴いていたブックが自動で再生されます';

  @override
  String get carConnectAutoplayOffSubtitle => '再生ボタンを押すまで待機します';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => 'Siriで使用';

  @override
  String get siriStatusOn => 'オンです。Siriが名前でブックやポッドキャストを見つけて再生できます。';

  @override
  String get siriStatusAsk => 'Siriが名前でブックやポッドキャストを見つけて再生できるようにします。';

  @override
  String get siriStatusOff => 'AbsorbでSiriがオフになっています。iOSの「設定」でオンにしてください。';

  @override
  String get siriAllow => '許可';

  @override
  String get siriOpenSettings => '設定を開く';

  @override
  String get siriThingsToSay => '話しかけ方の例';

  @override
  String get siriExamples =>
      '「Absorbで[ブックタイトル]を再生」\n「Absorbで[シリーズ名]を再生」\n「Absorbで[著者]の作品を再生」\n「Absorbで[ポッドキャスト]の最新エピソードを再生」\n「Absorbを再開」\n「Absorbで巻き戻し」\n「Absorbで次のチャプター」\n「Absorbでスリープタイマーを設定」\n「Absorbでブックマークを追加」\n「Absorbで何を聴いている？」';

  @override
  String get siriShortcutsNote =>
      '再開、一時停止、スキップ、チャプター移動、スリープタイマー、ブックマーク、再生中の確認は、この許可がなくても動作します。オートメーションやアクションボタン用に「ショートカット」アプリでも利用できます。';

  @override
  String get carBookOrder => '車内でのブックの並び順';

  @override
  String get carBookOrderReverse => 'ブックの並び順を逆にする';

  @override
  String get carBookOrderReverseSubtitle => 'ZからA、または追加が古い順';

  @override
  String get carPodcastOrder => '車内でのポッドキャストの並び順';

  @override
  String get carEpisodesOldestFirst => '古いエピソードから順に';

  @override
  String get carEpisodesOldestFirstSubtitle => '最初から順番に聴く番組向けです';

  @override
  String get carGroupContinue => '「続き」をライブラリごとにまとめる';

  @override
  String get carGroupContinueSubtitle => 'ライブラリごとのフォルダの後に、最近の10件を表示します';

  @override
  String get androidAutoCatBooks => 'ブック';

  @override
  String get androidAutoCatSeries => 'シリーズ';

  @override
  String get androidAutoCatAuthors => '著者';

  @override
  String get androidAutoCatCollections => 'コレクション';

  @override
  String get androidAutoCatPlaylists => 'プレイリスト';

  @override
  String get showTipsAgain => 'ヒントをもう一度表示';

  @override
  String get showTipsAgainSubtitle => '閉じた機能のヒントを再表示します';

  @override
  String get tipsRestored => 'ヒントを復元しました';

  @override
  String get resetSpeedPresets => '再生速度のプリセットをリセット';

  @override
  String get resetSpeedPresetsSubtitle => 'デフォルトの再生速度チップを復元します';

  @override
  String get speedPresetsReset => '再生速度のプリセットをリセットしました';

  @override
  String get editAuthor => '著者を編集';

  @override
  String get authorName => '名前';

  @override
  String get authorImage => '著者の画像';

  @override
  String get authorRemoveImage => '画像を削除';

  @override
  String get authorRemoveImageTitle => '著者の画像を削除しますか？';

  @override
  String get authorRemoveImageConfirm => 'サーバー上の画像が削除されます。';

  @override
  String get authorImageRemoved => '画像を削除しました';

  @override
  String get authorImageFailed => '著者の画像を更新できませんでした';

  @override
  String get authorUpdated => '著者を更新しました';

  @override
  String get authorUpdateFailed => '著者を更新できませんでした';

  @override
  String get authorMatched => '一致情報から著者を更新しました';

  @override
  String get authorNoMatchFound => '一致するものが見つかりませんでした';

  @override
  String authorMergedInto(String name) {
    return '$nameに統合しました';
  }

  @override
  String get authorQuickMatchHint => '選択した地域のAudibleから名前、ASIN、説明、画像を取得します。';

  @override
  String get region => '地域';

  @override
  String get editTabDetails => '詳細';

  @override
  String get editTabCover => 'カバー';

  @override
  String get editTabMatch => '一致';

  @override
  String get editTabEmbed => '埋め込み';

  @override
  String get chapterEditorTitle => 'チャプターを編集';

  @override
  String get chapterNotConnected => 'サーバーに接続されていません';

  @override
  String get chapterErrorFirstNotZero => '最初のチャプターは0:00から開始する必要があります';

  @override
  String get chapterErrorStartAfterPrevious => '開始時刻は前のチャプターより後である必要があります';

  @override
  String get chapterErrorStartBeforeEnd => '開始時刻はブックの終了より前である必要があります';

  @override
  String get chapterErrorTitleRequired => 'タイトルは必須です';

  @override
  String get chapterEditStartTitle => '開始時刻を編集';

  @override
  String get chapterTimeHintSeconds => '秒';

  @override
  String get chapterTimeHintFull => 'HH:MM:SSまたは秒';

  @override
  String get chapterInvalidTime => '無効な時刻です';

  @override
  String get chapterLocked => 'チャプターがロックされています';

  @override
  String get chapterAllLocked => 'すべてのチャプターがロックされています';

  @override
  String chapterTrackTitle(int number) {
    return 'トラック$number';
  }

  @override
  String get chapterNoAudioForPosition => 'この位置には音声がありません';

  @override
  String get chapterCouldNotPlayPreview => 'プレビューを再生できませんでした';

  @override
  String chapterStartSetTo(String time) {
    return '開始時刻を$timeに設定しました';
  }

  @override
  String get chapterAddNumberedTitle => '連番のチャプターを追加';

  @override
  String chapterNextPreview(String first, String second) {
    return '次: 「$first」、「$second」、…';
  }

  @override
  String get chapterHowMany => 'チャプター数';

  @override
  String get add => '追加';

  @override
  String get chapterCountRange => '1から150までの数値を入力してください';

  @override
  String get chapterTitlesUpdated => 'チャプタータイトルを更新しました';

  @override
  String get chaptersApplied => 'チャプターを適用しました';

  @override
  String get chapterDiscardTitle => '変更を破棄しますか？';

  @override
  String get chapterDiscardMessage => '保存済みのチャプターに戻します。';

  @override
  String get chapterRemoveAllTitle => 'すべてのチャプターを削除しますか？';

  @override
  String get chapterRemoveAllMessage => 'このブックからすべてのチャプターが削除されます。';

  @override
  String get chapterAllRemoved => 'すべてのチャプターを削除しました';

  @override
  String get chapterFixHighlighted => '強調表示されたチャプターを先に修正してください';

  @override
  String get chaptersUpdated => 'チャプターを更新しました';

  @override
  String get chapterReadAlongOnly => 'このブックのチャプターは同時朗読用の電子書籍から取得されているため編集できません';

  @override
  String get ok => 'OK';

  @override
  String get chapterSaveButton => 'チャプターを保存';

  @override
  String get chapterAddHint => 'チャプターを追加（例: 「チャプター 01」）';

  @override
  String get chapterAddTooltip => 'チャプターを追加';

  @override
  String get chapterRemoveAll => 'すべて削除';

  @override
  String get chapterShiftTimes => '時刻をずらす';

  @override
  String get chapterFromTracks => 'トラックから作成';

  @override
  String get chapterLookup => '検索';

  @override
  String get chapterShowSeconds => '秒を表示';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get chapterLoopCut => 'カット箇所をループ再生';

  @override
  String get chapterFindStart => '開始位置を探す';

  @override
  String get chapterFindStartListening => 'マーカー周辺を聴取中';

  @override
  String get chapterFindStartNone => 'チャプターの開始らしい箇所が見つかりません';

  @override
  String get chapterFindStartWider => '範囲を広げて検索';

  @override
  String get chapterFindStartCeiling =>
      'マーカーの前後30分を検索しました。開始位置がそれより離れているか、チャプターのアナウンスがありません。';

  @override
  String get chapterFindStartStrong => 'このチャプターの可能性があります';

  @override
  String get chapterFindStartMaybe => 'チャプターらしい語句';

  @override
  String chapterFindStartGap(String seconds) {
    return '$seconds秒の間隔';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return '$fromから$toまでを検索しました';
  }

  @override
  String get chapterFindStartNeedsModel => '先に設定で文字起こしをオンにしてモデルをダウンロードしてください';

  @override
  String get chapterFindStartUseThis => 'これを使用';

  @override
  String chapterFindStartTitle(String title) {
    return 'タイトル: $title';
  }

  @override
  String get chapterShiftBySeconds => 'ずらす時間（秒）';

  @override
  String get chapterShiftHint => 'ロック解除されたすべてのチャプターをずらします。負の値を入力すると開始時刻が早まります。';

  @override
  String get chapterTitleHint => 'チャプタータイトル';

  @override
  String get chapterStopPreview => 'プレビューを停止';

  @override
  String get chapterPreviewFromHere => 'ここからプレビュー';

  @override
  String get chapterScrubHint => 'ドラッグまたは微調整で開始位置を移動';

  @override
  String chapterStartAt(String time) {
    return '$timeから開始';
  }

  @override
  String get chapterUnlock => 'ロック解除';

  @override
  String get chapterLock => 'ロック';

  @override
  String get chapterInsertBelow => '下に挿入';

  @override
  String get chapterFindTitle => 'チャプターを検索';

  @override
  String get chapterFindSubtitle => 'ASINを使ってAudible/Audnexusからチャプターを検索します。';

  @override
  String get chapterEnterAsin => 'ASINを入力';

  @override
  String get chapterLookupFailed => '検索に失敗しました - ASINを確認してください';

  @override
  String get chapterNoChaptersFound => 'そのASINのチャプターが見つかりませんでした';

  @override
  String get chapterRemoveBranding => 'Audibleのブランディング（イントロ/アウトロ）を削除';

  @override
  String chapterFoundCount(int count) {
    return '$count件のチャプターが見つかりました';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible: $audible - ブック: $book';
  }

  @override
  String get chapterAudibleLonger =>
      'Audible版の方がファイルより長いため、後半のチャプターがずれる可能性があります。';

  @override
  String get chapterAudibleShorter =>
      'Audible版の方がファイルより短いため、チャプターがずれる可能性があります。';

  @override
  String get chapterTitlesOnly => 'タイトルのみ';

  @override
  String get chapterApplyChapters => 'チャプターを適用';

  @override
  String get coverSearchTitle => 'カバーを検索';

  @override
  String get coverSearchRefineHint => 'タイトルや著者を調整して結果を絞り込みます（ブック自体は変更されません）。';

  @override
  String get coverNoneFound => 'カバーが見つかりませんでした';

  @override
  String get coverEnterTitleFirst => '最初にタイトルを入力してください';

  @override
  String get coverUpdated => 'カバーを更新しました';

  @override
  String get coverCouldNotUpdate => 'カバーを更新できませんでした';

  @override
  String get coverApply => 'カバーを適用';

  @override
  String get coverUnknownResolution => '解像度不明';

  @override
  String get embedIntro => 'カバー画像やチャプターなどのメタデータをオーディオファイルに埋め込みます。';

  @override
  String get embedBackupOption => 'オーディオファイルを先にバックアップ';

  @override
  String get embedNoteInFolder => 'メタデータはオーディオブックフォルダ内のオーディオトラックに埋め込まれます。';

  @override
  String get embedNoteMultiTrack => 'マルチトラックのオーディオブックにはチャプターは埋め込まれません。';

  @override
  String get embedNoteNavigateAway => 'タスクが開始されたら、このページから移動しても問題ありません。';

  @override
  String get embedStartButton => 'メタデータの埋め込みを開始';

  @override
  String embedProgress(String percent) {
    return '埋め込み中: $percent%';
  }

  @override
  String get embedProgressIndeterminate => '埋め込み中…';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent% - このページを離れても処理は継続します';
  }

  @override
  String get taskStarting => '開始中…';

  @override
  String get embedBackupNoteIntro => '元のオーディオファイルのバックアップはサーバーの';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro => 'に保存されます。アイテムキャッシュを定期的に削除してください。';

  @override
  String get embedDialogTitle => 'メタデータを埋め込む';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '#個のオーディオファイル',
      one: '#個のオーディオファイル',
    );
    return '$_temp0にメタデータを埋め込みますか？オーディオファイルが書き換えられます$backup。';
  }

  @override
  String get embedConfirmBackupClause => '（元のファイルは事前にバックアップされます）';

  @override
  String get embedConfirmAction => '埋め込む';

  @override
  String get embedCouldNotStart => '埋め込みを開始できませんでした';

  @override
  String get embedStarted => '埋め込みを開始しました';

  @override
  String get embedComplete => '埋め込みが完了しました';

  @override
  String get embedFailed => '埋め込みに失敗しました';

  @override
  String get encodeComplete => 'エンコードが完了しました';

  @override
  String get encodeFailedTask => 'エンコードに失敗しました';

  @override
  String encodeProgress(String percent) {
    return 'エンコード中: $percent%';
  }

  @override
  String get encodeProgressIndeterminate => 'エンコード中…';

  @override
  String get adminApiKeys => 'APIキー';

  @override
  String get adminApiKeysSubtitle => 'プログラム用のアクセストークン';

  @override
  String get adminApiKeysNewTitle => '新しいAPIキー';

  @override
  String get adminApiKeysName => '名前';

  @override
  String get adminApiKeysNameHint => '例: Home Assistant';

  @override
  String get adminApiKeysOwner => 'ユーザー';

  @override
  String get adminApiKeysExpiration => '有効期限';

  @override
  String get adminApiKeysActive => '有効';

  @override
  String get adminApiKeysActiveSub => '作成後すぐにキーが有効になります';

  @override
  String get adminApiKeysInactive => '無効';

  @override
  String get adminApiKeysExpired => '期限切れ';

  @override
  String get adminApiKeysCreate => 'キーを作成';

  @override
  String get adminApiKeysCreated => 'APIキーを作成しました';

  @override
  String get adminApiKeysTokenLabel => '新しいAPIキー';

  @override
  String get adminApiKeysCopyWarning => 'このキーを今すぐコピーしてください。セキュリティ上、再表示されません。';

  @override
  String get adminApiKeysCopy => 'コピー';

  @override
  String get adminApiKeysCopied => 'クリップボードにコピーしました';

  @override
  String get adminApiKeysDone => '完了';

  @override
  String get adminApiKeysDeleteTitle => 'APIキーを取り消しますか？';

  @override
  String get adminApiKeysDeleted => 'APIキーを取り消しました';

  @override
  String get adminApiKeysRevoke => '失効させる';

  @override
  String get adminApiKeysSetActive => '有効にする';

  @override
  String get adminApiKeysSetInactive => '無効にする';

  @override
  String get adminApiKeysFailedCreate => 'APIキーを作成できませんでした';

  @override
  String get adminApiKeysFailedDelete => 'APIキーを取り消せませんでした';

  @override
  String get adminApiKeysFailedUpdate => 'APIキーを更新できませんでした';

  @override
  String get adminApiKeysEmpty => 'APIキーはまだありません';

  @override
  String get adminApiKeysEmptySub => 'アプリやスクリプトからサーバーにアクセスするにはキーを作成してください';

  @override
  String get adminApiKeysNeverUsed => '未使用';

  @override
  String get adminApiKeysNeverExpires => '無期限';

  @override
  String get adminApiKeysNameRequired => '名前を入力してください';

  @override
  String get adminApiKeysUserRequired => 'ユーザーを選択してください';

  @override
  String get adminApiKeysExpNever => '無期限';

  @override
  String get adminApiKeysExp7d => '7日間';

  @override
  String get adminApiKeysExp30d => '30日間';

  @override
  String get adminApiKeysExp90d => '90日間';

  @override
  String get adminApiKeysExp1y => '1年間';

  @override
  String adminApiKeysLastUsed(String time) {
    return '最終使用: $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return '有効期限: $date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return '「$name」を取り消しますか？このキーを使用しているアプリは即座にアクセスできなくなります。';
  }

  @override
  String get endOfEpisode => 'エピソードの終わり';

  @override
  String get sleepTimerSheetEpisodeSleepStart => 'エピソードの終わりでスリープ';

  @override
  String get bookmarkListen => '聴く';

  @override
  String get bookmarkPause => '一時停止';

  @override
  String get bookmarkPreviewFailed => 'この位置を再生できませんでした。';

  @override
  String get clipExport => 'クリップを書き出し';

  @override
  String get clipJumpToStart => '開始位置へジャンプ';

  @override
  String get clipJumpToEnd => '終了位置へジャンプ';

  @override
  String get clipSetStart => '開始位置を設定';

  @override
  String get clipSetEnd => '終了位置を設定';

  @override
  String get clipInLabel => '開始';

  @override
  String get clipOutLabel => '終了';

  @override
  String get clipSave => 'クリップを保存';

  @override
  String clipExportSaved(String filename) {
    return '$filenameを保存しました';
  }

  @override
  String get clipExportClamped => 'クリップを保存しました（このトラックの末尾までに短縮されました）';

  @override
  String get clipExportFailed => 'クリップを書き出せませんでした。';

  @override
  String get clipDownloadToExport => 'iPhoneでクリップを書き出すには、まずこのブックをダウンロードしてください。';

  @override
  String get fsPickerTitle => 'フォルダを選択';

  @override
  String get fsServerRoot => 'サーバールート';

  @override
  String get fsEmptyFolder => 'サブフォルダはありません';

  @override
  String get fsUseThisFolder => 'このフォルダを使用';

  @override
  String get adminLibrariesManage => 'ライブラリ';

  @override
  String get adminLibrariesManageSubtitle => '作成、編集、並べ替え';

  @override
  String get adminUploadTitle => 'メディアをアップロード';

  @override
  String get adminUploadSubtitle => 'ファイルからブックやポッドキャストを追加します';

  @override
  String get adminUploadNoLibraries => 'メディアをアップロードする前にライブラリを作成してください。';

  @override
  String get adminUploadDestination => 'アップロード先';

  @override
  String get adminUploadFolder => 'ライブラリフォルダ';

  @override
  String get adminUploadDetails => 'アイテムの詳細';

  @override
  String get adminUploadOptional => '任意';

  @override
  String get adminUploadAutoMetadata => 'メタデータを自動取得';

  @override
  String get adminUploadAutoMetadataSubtitle =>
      '最も一致する候補からタイトル、著者、シリーズを自動入力します';

  @override
  String get adminUploadMetadataProvider => 'メタデータプロバイダー';

  @override
  String get adminUploadMetadataSearching => 'メタデータを検索中…';

  @override
  String get adminUploadMetadataNoResults =>
      '一致するメタデータが見つかりませんでした。このままアップロードできます。';

  @override
  String get adminUploadMetadataFailed => 'メタデータを検索できませんでした。このままアップロードできます。';

  @override
  String get adminUploadDestinationPreview => 'サーバー上の保存先';

  @override
  String get adminUploadFiles => 'ファイル';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => 'ファイルを選択';

  @override
  String get adminUploadAddFiles => 'ファイルを追加';

  @override
  String get adminUploadBookFilesHint =>
      'オーディオファイルまたは電子書籍ファイルを選択してください。カバーやメタデータファイルも含めることができます。';

  @override
  String get adminUploadPodcastFilesHint =>
      '1つ以上のオーディオファイルを選択してください。カバーやメタデータファイルも含めることができます。';

  @override
  String get adminUploadUnsupportedFiles =>
      '選択されたファイルの一部はAudiobookshelfでサポートされていません。';

  @override
  String get adminUploadFilePickerFailed => '選択したファイルを開けませんでした。';

  @override
  String get adminUploadTitleRequired => 'タイトルを入力してください';

  @override
  String get adminUploadLibraryRequired => 'ライブラリを選択してください';

  @override
  String get adminUploadFolderRequired => 'ライブラリフォルダを選択してください';

  @override
  String get adminUploadFilesRequired => 'ファイルを1つ以上選択してください';

  @override
  String get adminUploadPodcastFileRequired =>
      'このポッドキャスト用のオーディオファイルを1つ以上選択してください。';

  @override
  String get adminUploadBookFileRequired =>
      'このブック用のオーディオまたは電子書籍ファイルを1つ以上選択してください。';

  @override
  String get adminUploadPathCheckFailed =>
      '保存先フォルダを確認できませんでした。アップロードは行われませんでした。';

  @override
  String get adminUploadDestinationExists => 'その保存先フォルダはサーバー上にすでに存在します。';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return 'その保存先はすでに「$title」で使用されています。';
  }

  @override
  String get adminUploadAddToExistingTitle => 'フォルダはすでに存在します';

  @override
  String adminUploadAddToExisting(String title) {
    return 'そのフォルダは「$title」に属しています。ファイルを追加しますか？次回のスキャン時にサーバーへ取り込まれます。';
  }

  @override
  String get adminUploadAddToExistingNoItem =>
      'そのフォルダはサーバー上にすでに存在します。ファイルを追加しますか？';

  @override
  String get adminUploadAddToBook => '既存のブックに追加';

  @override
  String get adminUploadAddToBookHint => 'このライブラリを検索';

  @override
  String get adminUploadNoBooksFound => 'ブックが見つかりません';

  @override
  String adminUploadAddingTo(String title) {
    return '「$title」にファイルを追加中';
  }

  @override
  String adminUploadAddedTo(String title) {
    return '「$title」にファイルを追加しました';
  }

  @override
  String get adminUploadTargetNoFolder => 'サーバー上でそのブックのフォルダが見つかりませんでした。';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return 'サーバーはこれらのファイルをブックのフォルダ「$folder」ではなく「$preview」に配置しようとしています。アップロードは行われませんでした。';
  }

  @override
  String get adminUploadUploading => 'アップロード中…';

  @override
  String adminUploadProgress(int percent) {
    return 'アップロード中: $percent%';
  }

  @override
  String get adminUploadButton => 'アップロード';

  @override
  String adminUploadComplete(String title) {
    return '「$title」をアップロードしました';
  }

  @override
  String get adminUploadFailed => 'アップロードに失敗しました';

  @override
  String adminUploadFailedReason(String error) {
    return 'アップロードに失敗しました: $error';
  }

  @override
  String get adminUploadReselectFiles => '再試行する前にファイルをもう一度選択してください。';

  @override
  String get adminServerSettings => 'サーバー設定';

  @override
  String get adminServerSettingsSubtitle => 'スキャナー、ストレージ、並べ替え';

  @override
  String get adminAuthentication => '認証';

  @override
  String get adminAuthenticationSubtitle => 'パスワードおよびOpenID Connectログイン';

  @override
  String get adminStats => '統計';

  @override
  String get adminStatsSubtitle => 'ライブラリと再生の合計';

  @override
  String get adminAllSessions => 'すべてのセッション';

  @override
  String get adminAllSessionsSubtitle => 'すべての再生セッションを表示・管理します';

  @override
  String get adminSessionsAllUsers => 'すべてのユーザー';

  @override
  String get adminSessionsEmpty => 'セッションはありません';

  @override
  String get statsLibraryTotals => 'ライブラリ合計';

  @override
  String get statsTotalItems => 'アイテム数';

  @override
  String get statsAudioFiles => 'オーディオファイル';

  @override
  String get statsTotalSize => '合計サイズ';

  @override
  String get statsBooks => 'ブック';

  @override
  String get statsPodcasts => 'ポッドキャスト';

  @override
  String get statsBooksSize => 'ブックのサイズ';

  @override
  String get statsYearReview => '年間の振り返り';

  @override
  String get statsNoYearData => 'この年のデータはありません';

  @override
  String get statsListeningTime => '再生時間';

  @override
  String get statsSessions => 'セッション数';

  @override
  String get statsBooksAdded => '追加されたブック';

  @override
  String get statsAuthorsAdded => '追加された著者';

  @override
  String get statsTopAuthors => 'トップ著者';

  @override
  String get statsTopNarrators => 'トップナレーター';

  @override
  String get statsTopGenres => 'トップジャンル';

  @override
  String get srvScannerSection => 'スキャナー';

  @override
  String get srvFindCovers => 'カバーを検索';

  @override
  String get srvCoverProvider => 'カバープロバイダー';

  @override
  String get srvParseSubtitles => 'ファイル名からサブタイトルを解析';

  @override
  String get srvPreferMatched => '一致したメタデータを優先';

  @override
  String get srvDisableWatcher => 'フォルダ監視を無効化';

  @override
  String get srvStorageSection => 'ストレージ';

  @override
  String get srvStoreCover => 'カバーをアイテムと一緒に保存';

  @override
  String get srvStoreMetadata => 'メタデータをアイテムと一緒に保存';

  @override
  String get srvMetadataFormat => 'メタデータファイル形式';

  @override
  String get srvFormatSection => '表示と形式';

  @override
  String get srvDateFormat => '日付形式';

  @override
  String get srvTimeFormat => '時刻形式';

  @override
  String get srvLanguage => 'サーバー言語';

  @override
  String get srvChromecast => 'Chromecastサポート';

  @override
  String get srvAllowIframe => 'iframeの埋め込みを許可';

  @override
  String get srvSortingSection => '並べ替え';

  @override
  String get srvIgnorePrefixes => '並べ替え時に接頭辞を無視';

  @override
  String get srvSortingPrefixes => '並べ替え用接頭辞';

  @override
  String get srvAddPrefix => '接頭辞を追加';

  @override
  String get srvSave => '設定を保存';

  @override
  String get srvSavePrefixes => '接頭辞を保存';

  @override
  String get srvSaved => '設定を保存しました';

  @override
  String get srvSaveFailed => '設定を保存できませんでした';

  @override
  String get srvPrefixesSaved => '並べ替え用接頭辞を更新しました';

  @override
  String get authSetLoadFailed => '認証設定を読み込めませんでした';

  @override
  String get authSetCustomMessage => 'ログイン時のカスタムメッセージ';

  @override
  String get authSetMessage => 'メッセージ';

  @override
  String get authSetPasswordAuth => 'パスワード認証';

  @override
  String get authSetOpenId => 'OpenID Connect認証';

  @override
  String get authSetGuide => 'セットアップガイド';

  @override
  String get authSetIssuerUrl => '発行者URL';

  @override
  String get authSetAutoPopulate => '自動入力';

  @override
  String get authSetAuthorizeUrl => '認可URL';

  @override
  String get authSetTokenUrl => 'トークンURL';

  @override
  String get authSetUserinfoUrl => 'ユーザー情報URL';

  @override
  String get authSetJwksUrl => 'JWKS URL';

  @override
  String get authSetLogoutUrl => 'ログアウトURL';

  @override
  String get authSetClientId => 'クライアントID';

  @override
  String get authSetClientSecret => 'クライアントシークレット';

  @override
  String get authSetSigningAlgorithm => '署名アルゴリズム';

  @override
  String get authSetRedirectUris => '許可されたモバイルリダイレクトURI';

  @override
  String get authSetRedirectUrisInfo =>
      'ログイン後、アプリはこれらのアドレスにのみ戻ることができます。Absorbはabsorb://oauthを使用します。アスタリスク(*)のみを指定すると、すべてのアドレスが許可されます。';

  @override
  String get authSetAddRedirectUri => 'URIを追加';

  @override
  String get authSetAddAbsorbRedirect => 'absorb://oauthを追加';

  @override
  String get authSetSubfolder => 'リダイレクトURLのサブフォルダ';

  @override
  String get authSetSubfolderNone => 'なし';

  @override
  String get authSetWebRedirectInfo =>
      'ログイン後にWebアプリへ戻れるよう、OAuthプロバイダーで次のURLを許可してください:';

  @override
  String get authSetButtonText => 'ボタンのテキスト';

  @override
  String get authSetMatchExisting => '既存ユーザーの照合方法';

  @override
  String get authSetMatchNone => '照合しない';

  @override
  String get authSetMatchEmail => 'メールアドレス';

  @override
  String get authSetMatchUsername => 'ユーザー名';

  @override
  String get authSetMatchExistingInfo =>
      '既存ユーザーをリンクするために使用します。リンク後は、プロバイダーから提供される一意のIDで照合されます。';

  @override
  String get authSetAutoLaunch => '自動起動';

  @override
  String get authSetAutoLaunchInfo =>
      'Webログインページからプロバイダーを自動的に開きます。/login?autoLaunch=0でスキップできます。';

  @override
  String get authSetAutoRegister => '自動登録';

  @override
  String get authSetAutoRegisterInfo => 'ログイン後に新しいユーザーを自動的に作成します';

  @override
  String get authSetClaimsInfo =>
      'グループと権限の割り当てをオフにするには、これらを空のままにしてください。その場合、新しいユーザーにはUserロールが付与されます。';

  @override
  String get authSetGroupClaim => 'グループクレーム';

  @override
  String get authSetGroupClaimInfo =>
      'ユーザーのグループを一覧表示するクレームです(通常はgroups)。admin、user、guestという名前のグループによってロールが設定され、最も高い権限のものが優先されます。一致するグループがない場合、ログインは拒否されます。';

  @override
  String get authSetPermsClaim => '高度な権限クレーム';

  @override
  String get authSetPermsClaimInfo =>
      '管理者以外のユーザーの権限を含むクレームです。クレームがない場合、ログインは拒否され、欠落しているオプションはオフとして扱われます。想定される形式:';

  @override
  String get authSetRestartNote =>
      'OpenID Connectの変更を適用するには、保存後にサーバーを再起動してください。';

  @override
  String get authSetNoChanges => '保存する変更はありません';

  @override
  String get authSetNeedOneMethod => '少なくとも1つのログイン方法を有効にしてください';

  @override
  String authSetFieldRequired(String field) {
    return '$fieldは必須です';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return '無効なリダイレクトURI: $uri';
  }

  @override
  String get authSetAsteriskAlone => 'アスタリスク(*)は唯一のリダイレクトURIである必要があります';

  @override
  String authSetInvalidClaim(String field) {
    return '$fieldは有効なクレーム名ではありません';
  }

  @override
  String authSetIssuerFailed(String error) {
    return '発行者を読み込めませんでした: $error';
  }

  @override
  String get libNoneYet => 'ライブラリはまだありません';

  @override
  String get libReorderFailed => '新しい順序を保存できませんでした';

  @override
  String get libDeleteTitle => 'ライブラリを削除しますか？';

  @override
  String get libDeleteBody => 'これにより、ライブラリとすべてのアイテムがサーバーから完全に削除されます。';

  @override
  String get libDeleted => 'ライブラリを削除しました';

  @override
  String get libDeleteFailed => 'ライブラリを削除できませんでした';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countフォルダ',
      one: '1フォルダ',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => '新規ライブラリ';

  @override
  String get libEditTitle => 'ライブラリを編集';

  @override
  String get libName => 'ライブラリ名';

  @override
  String get libMediaType => 'メディアの種類';

  @override
  String get libMediaBook => 'ブック';

  @override
  String get libMediaPodcast => 'ポッドキャスト';

  @override
  String get libProvider => 'メタデータプロバイダー';

  @override
  String get libIcon => 'アイコン';

  @override
  String get libFolders => 'フォルダ';

  @override
  String get libAddFolder => 'フォルダを追加';

  @override
  String get libNoFolders => 'フォルダを1つ以上追加してください';

  @override
  String get libAdvanced => '詳細設定';

  @override
  String get libCoverShape => 'カバーの形状';

  @override
  String get libCoverSquare => '正方形';

  @override
  String get libCoverStandard => '標準';

  @override
  String get libDisableWatcher => 'フォルダ監視を無効化';

  @override
  String get libSkipAsin => 'ASINを持つブックの照合をスキップ';

  @override
  String get libSkipIsbn => 'ISBNを持つブックの照合をスキップ';

  @override
  String get libHideSingleSeries => '1冊のみのシリーズを非表示';

  @override
  String get libAudiobooksOnly => 'オーディオブックのみ';

  @override
  String get libEpubScripted => 'スクリプト付きePubコンテンツを許可';

  @override
  String get libLaterBooksOnly => '「シリーズを続ける」で続刊のみを表示';

  @override
  String get libPodcastRegion => 'ポッドキャスト検索地域';

  @override
  String get libMarkPercent => '再生済みとする完了率(%)';

  @override
  String get libMarkTime => '再生済みとする残り秒数';

  @override
  String get libAutoScan => '自動スキャンのスケジュール(cron)';

  @override
  String get libCreate => 'ライブラリを作成';

  @override
  String get libUpdate => '変更を保存';

  @override
  String get libNameRequired => 'ライブラリ名を入力してください';

  @override
  String get libCreated => 'ライブラリを作成しました';

  @override
  String get libCreateFailed => 'ライブラリを作成できませんでした';

  @override
  String get libUpdated => 'ライブラリを更新しました';

  @override
  String get libUpdateFailed => 'ライブラリを更新できませんでした';

  @override
  String get libRemoveFoldersTitle => 'フォルダを削除しますか？';

  @override
  String get libRemoveFoldersBody =>
      'フォルダを削除すると、その中のアイテムもライブラリから削除されます。この操作は取り消せません。';

  @override
  String get readEbook => '読む';

  @override
  String get ebookDownload => 'ダウンロード';

  @override
  String get ebookDownloaded => 'ダウンロード済み';

  @override
  String get ebookSavedOffline => 'オフライン読書用に保存しました';

  @override
  String get ebookRemovedOffline => 'オフラインから削除しました';

  @override
  String get ebookOfflineFailed => '電子書籍をダウンロードできませんでした';

  @override
  String get ebookSaveToDevice => 'デバイスに保存';

  @override
  String get ebookSaveToDeviceTitle => 'デバイスに保存しますか？';

  @override
  String get ebookSaveToDeviceBody =>
      '電子書籍ファイルのコピーをデバイスの任意の場所に保存します（保存先は選択できます）。リーダーでオフライン利用できるようになるわけではありません。オフライン利用にはダウンロードを使用してください。';

  @override
  String get ebookSaveNarratedBody =>
      'このEPUBにはナレーションが内蔵されているため、完全なファイルはサイズが大きくなります。テキストのみを選択すると、テキストと画像のみが保存され、サイズが大幅に小さくなります。';

  @override
  String get ebookSaveTextOnly => 'テキストのみ';

  @override
  String get ebookSaveWithNarration => 'ナレーション付き';

  @override
  String get readerFormatUnsupported => 'この電子書籍形式はまだリーダーで開けません';

  @override
  String get readerCouldNotOpen => 'この電子書籍を開けませんでした。ファイルが破損している可能性があります。';

  @override
  String get moreActions => 'その他';

  @override
  String get readerChapters => 'チャプター';

  @override
  String get readerAudioChapters => 'オーディオのチャプター';

  @override
  String get readerSettings => 'リーダー設定';

  @override
  String get readerFontSize => '文字サイズ';

  @override
  String get readerLineSpacing => '行間';

  @override
  String get readerTextAlignment => '配置';

  @override
  String get readerAlignJustified => '両端揃え';

  @override
  String get readerAlignLeft => '左揃え';

  @override
  String get readerSideMargins => '左右の余白';

  @override
  String get readerTopBottom => '上下の余白';

  @override
  String get readerPageLayout => 'ページレイアウト';

  @override
  String get readerPinTopBar => 'タイトルと進捗バーを画面に表示したままにする';

  @override
  String get readerPinTopBarHint =>
      'タップ時に表示する代わりに、ページ上部に固定します。テキストが隠れないようにページが少し短くなります。';

  @override
  String get readerTopBarProgress => '上部バーの進捗';

  @override
  String get readerTopBarProgressBook => 'ブック';

  @override
  String get readerTopBarProgressChapter => 'チャプター';

  @override
  String get readerTopBarProgressBoth => '両方';

  @override
  String get readerSectionText => 'テキスト';

  @override
  String get readerSectionPage => 'ページ';

  @override
  String get readerSectionTopBar => '上部バーと画面';

  @override
  String get readerSectionControls => 'コントロール';

  @override
  String get readerSectionStats => '統計';

  @override
  String get readerSectionReading => '読書';

  @override
  String get readerSectionScreen => '画面';

  @override
  String get readerParagraphSpacing => '段落の間隔';

  @override
  String get readerParagraphSpacingBook => 'ブックの設定';

  @override
  String get readerTapZones => 'タップ領域';

  @override
  String get readerTapZonesHint =>
      '線をドラッグして枠のサイズを変更します。枠をタップして動作を変更するか、レイアウトから選択してください。';

  @override
  String get readerTapZonesCardTop => '上部に移動';

  @override
  String get readerTapZonesCardBottom => '下部に移動';

  @override
  String get readerTapZonesCardHide => 'カードを縮小';

  @override
  String get readerTapZonesCardShow => 'カードを表示';

  @override
  String get readerTapPrev => '前のページ';

  @override
  String get readerTapNext => '次のページ';

  @override
  String get readerTapMenu => 'コントロールを表示';

  @override
  String get readerTapNothing => 'なし';

  @override
  String get readerTapKeepMenu => '少なくとも1つの枠にコントロール表示を割り当てる必要があります';

  @override
  String get readerHideControls => 'コントロールを非表示にするまでの時間';

  @override
  String get readerHideControlsNever => 'しない';

  @override
  String get readerBarNotes => 'メモとハイライト';

  @override
  String readerHideControlsAfter(int seconds) {
    return '$seconds秒';
  }

  @override
  String get playerDownloadStreamingInstead =>
      'このダウンロードを再生できなかったため、サーバーからストリーミングしています。再ダウンロードすると解決する場合があります。';

  @override
  String get readerPageTurn => 'ページめくり';

  @override
  String get readerTurnInput => 'ページめくり操作';

  @override
  String get readerTurnInputBoth => 'タップとスワイプ';

  @override
  String get readerTurnInputTap => 'タップ';

  @override
  String get readerTurnInputSwipe => 'スワイプ';

  @override
  String get readerPageTurnNone => 'なし';

  @override
  String get readerPageTurnSlide => 'スライド';

  @override
  String get readerPageTurnCurl => 'カール';

  @override
  String get readerPageTurnRipple => 'リップル';

  @override
  String get readerScrollMode => 'スクロールモード';

  @override
  String get readerSentenceMode => '文モード';

  @override
  String get readerSentenceModeHint =>
      '1文ずつ表示し、タップまたはスワイプで進みます。すべてのブックに適用されます。';

  @override
  String get readerSentencesAtATime => '一度に表示する文数';

  @override
  String get readerSentenceTransition => 'トランジション';

  @override
  String get readerSentenceTransitionFade => 'フェード';

  @override
  String get readerSentenceTransitionBurst => 'バースト';

  @override
  String get readerSentenceSpeed => '速度';

  @override
  String get readerSentenceAutoAdvance => '自動進行';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '$wpm語/分';
  }

  @override
  String get readerSentencePreparing => '文を準備中';

  @override
  String get readerSentenceEnd => 'ブックの最後まで到達しました';

  @override
  String get readerScrollModeHint => 'ページをめくる代わりに下にスクロールして読みます。すべてのブックに適用されます。';

  @override
  String get readerKeepAwake => '画面をオンのままにする';

  @override
  String get readerKeepAwakeHint =>
      '自分のペースで読んでいる間、画面の自動消灯を防ぎます。自動スクロールと同時朗読では常にオンになります。';

  @override
  String get readerLayoutAuto => '自動';

  @override
  String get readerLayoutSingle => '1ページ';

  @override
  String get readerLayoutTwoPage => '2ページ';

  @override
  String get readerTheme => 'テーマ';

  @override
  String get readerFont => 'フォント';

  @override
  String get readerVolumeNav => '音量キーでページをめくる';

  @override
  String get readerVolumeNavOff => 'オフ';

  @override
  String get readerVolumeNavNormal => '通常';

  @override
  String get readerVolumeNavMirrored => '反転';

  @override
  String get readerAutoScroll => '自動スクロール';

  @override
  String get readerAutoScrollSubtitle =>
      '次のページが上から下に現在のページを上書きします。画面中央をドラッグして速度を変更し、タップで停止します';

  @override
  String get readerAutoScrollStarted => '自動スクロールを開始しました';

  @override
  String get readerAutoScrollLook => '自動スクロールの表示スタイル';

  @override
  String get readerAutoScrollLookHint =>
      'ローリングブラインドは次のページを上から下に重ねて表示します。消えるインクは読書速度に合わせて文字を浮かび上がらせ、後ろからフェードアウトさせます。';

  @override
  String get readerAutoScrollLookBlind => 'ローリングブラインド';

  @override
  String get readerAutoScrollPaused => '一時停止中 - 長押しで停止';

  @override
  String get readerAutoScrollResumed => '自動スクロールを再開しました';

  @override
  String get readerAutoScrollStopped => '自動スクロールオフ';

  @override
  String get readerAutoScrollEndOfBook => 'ブックの最後 - 自動スクロールオフ';

  @override
  String get readerMoreControls => 'その他の操作';

  @override
  String get readerTuckPlayer => 'プレイヤーを隠す';

  @override
  String get readerShowPlayer => 'プレイヤーを表示';

  @override
  String get readerSwipeToSkip =>
      'プレイヤーを左右にスワイプするとスキップします。上にスワイプすると残りのコントロールが表示されます。';

  @override
  String get readerAutoScrollSleep => '自動スクロールスリープタイマー';

  @override
  String get readerAutoScrollSleepHint => 'しばらくするとスクロールを停止し、画面を暗くします。';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return '残り$minutes分';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return '$minutes分後に自動スクロールを停止';
  }

  @override
  String get readerAutoScrollSleepOff => '自動スクロールスリープタイマーオフ';

  @override
  String get readerAutoScrollSleepEnded => 'スリープタイマー - 自動スクロールオフ';

  @override
  String get readerDownloadStarted => 'ダウンロードを開始しました';

  @override
  String get detailChaptersJumpTitle => 'このチャプターにジャンプしますか？';

  @override
  String detailChaptersJumpContent(String title) {
    return '再生位置が「$title」に移動します。';
  }

  @override
  String get detailChaptersJump => 'ジャンプ';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countチャプター再生済み',
      one: '1チャプター再生済み',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他のリスナー$count人',
      one: '他のリスナー1人',
      zero: '他のリスナーはいません',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => '次の項目';

  @override
  String get seriesJumpToUpNext => '次の項目へジャンプ';

  @override
  String get seriesStatsFinished => '再生済み';

  @override
  String get seriesStatsListened => '再生時間';

  @override
  String get seriesStatsLeft => '残り';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done/$total';
  }

  @override
  String get detailSessionsNone => '再生セッションはまだありません';

  @override
  String detailSessionsAll(int count) {
    return '全$count件のセッション';
  }

  @override
  String get readerVolumeNavWhilePlaying => '音声の再生中でも有効にする';

  @override
  String get readerTranslateWith => '翻訳方法';

  @override
  String get readerTranslateApp => 'このデバイスのアプリ';

  @override
  String get readerTranslateApple => 'iOSに内蔵';

  @override
  String get readerTranslateWeb => 'ブラウザで開く';

  @override
  String get readerTranslateHint => '選択したテキストが指定した翻訳ツールに送信されます。';

  @override
  String get readerMoreFonts => '他のフォントをダウンロード';

  @override
  String get readerFontRemove => 'ダウンロードを削除';

  @override
  String get readerServerFonts => 'サーバーから取得';

  @override
  String readerFontNewerVersion(String name) {
    return 'A newer version is out: $name';
  }

  @override
  String get readerFontGetNewer => 'Get the newer version';

  @override
  String get readerFontTooLarge => 'サイズが大きすぎてリーダーで使用できません';

  @override
  String readerFontDownloadFailed(String font) {
    return '$fontをダウンロードできませんでした';
  }

  @override
  String get readerAnnotations => '注釈';

  @override
  String readerHighlights(int count) {
    return 'ハイライト（$count）';
  }

  @override
  String readerBookmarks(int count) {
    return 'ブックマーク ($count)';
  }

  @override
  String get readerNoHighlights => 'ハイライトはまだありません';

  @override
  String readerWords(int count) {
    return '単語 ($count)';
  }

  @override
  String get readerHistory => '履歴';

  @override
  String get sessionReading => '読書';

  @override
  String get readerHistoryEmpty => '離れたページがここに一覧表示され、いつでも戻ることができます。';

  @override
  String get readerHistoryClosed => 'ブックを閉じた時点';

  @override
  String get readerHistoryBeforeJump => 'ジャンプ前';

  @override
  String get readerHistoryBeforeSync => '音声との同期前';

  @override
  String get readerLogReading => '読書時間を統計に記録';

  @override
  String get readerLogReadingHint =>
      'リーダーでの滞在時間をセッションとして記録し、統計に表示します。Audiobookshelfでは再生時間としてカウントされます。';

  @override
  String get readerNoBookmarks => 'ブックマークはまだありません';

  @override
  String get readerBookmarkDefault => 'ブックマーク';

  @override
  String get readerNoteTitle => 'メモ';

  @override
  String get readerNoteHint => 'メモを追加…';

  @override
  String get backupAndSync => 'バックアップと同期';

  @override
  String get backupAndSyncSubtitle => 'バックアップファイルを保存するか、デバイス間で設定を同期します';

  @override
  String get syncSettingsNeedServer => 'サーバーが必要ですか？';

  @override
  String get syncSettingsNeedServerSub =>
      '任意のWebDAVサーバーが利用できます。Nextcloudは無料のセルフホスト型サーバーです。';

  @override
  String get syncSettingsConnection => '接続';

  @override
  String get syncSettingsConnectionNotSet => '未設定';

  @override
  String get syncSettingsBackupFile => 'バックアップファイル';

  @override
  String get syncSettingsBackupFilePlain => 'すべてのデータをファイルに保存して保管します。';

  @override
  String get syncSettingsBackupFileWithSync =>
      'すべてのデータをファイルに保存して保管します。ログイン情報を含めると、別のスマートフォンで復元した際にも同期がオンになります。';

  @override
  String get syncSettingsStatusOff => '同期オフ';

  @override
  String get syncSettingsStatusProblem => 'サーバーに接続できませんでした';

  @override
  String get syncSettings => 'デバイス間で設定を同期';

  @override
  String get syncSettingsExtras => '追加で同期';

  @override
  String get syncSettingsIncludeLook => 'テーマと外観';

  @override
  String get syncSettingsIncludeLookSub => 'オフにすると、このデバイスのテーマ、色、カード背景を維持します';

  @override
  String get syncSettingsIncludeRmab => 'ReadMeABook設定';

  @override
  String get syncSettingsIncludeRmabSub => '同期ファイルにReadMeABookのAPIトークンを含めます';

  @override
  String get syncSettingsSubtitle => '独自のWebDAVサーバーを通じて設定を同期します';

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
  String get syncSettingsEnable => '設定を同期';

  @override
  String get syncSettingsServerUrl => 'WebDAVフォルダURL';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => 'ユーザー名';

  @override
  String get syncSettingsPassword => 'パスワード';

  @override
  String get syncSettingsHeaders => 'カスタムヘッダー（任意）';

  @override
  String get syncSettingsHeadersHint =>
      '1行に1つずつ入力（例: CF-Access-Client-Id: abc123）';

  @override
  String get syncSettingsTest => '接続をテスト';

  @override
  String get syncSettingsHoldToUpload => '長押しして今すぐアップロード';

  @override
  String get syncSettingsUploadNow => '今すぐアップロード';

  @override
  String get syncSettingsDownloadNow => '今すぐダウンロード';

  @override
  String get syncSettingsOk => '接続済み';

  @override
  String get syncSettingsNoRemote => '接続済み - まだ同期されていません';

  @override
  String get syncSettingsAuthFailed => 'ユーザー名またはパスワードが間違っています';

  @override
  String get syncSettingsNetworkError => 'そのアドレスに接続できませんでした';

  @override
  String get syncSettingsNotConfigured => '先にアドレス、ユーザー名、パスワードを入力してください';

  @override
  String get syncSettingsTooLarge => '設定データが大きすぎて同期できません';

  @override
  String get syncSettingsUploaded => '設定をアップロードしました';

  @override
  String get syncSettingsApplied => '別のデバイスから設定を更新しました';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '別のデバイスから$count件の設定を更新しました',
      one: '別のデバイスから1件の設定を更新しました',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => 'すでに最新です';

  @override
  String syncSettingsLastSynced(String when) {
    return '最終同期: $when';
  }

  @override
  String get syncSettingsNever => '未同期';

  @override
  String navHoldPickTitle(String tab) {
    return '$tabを長押しすると…';
  }

  @override
  String get navHoldPickBody => 'このタブを長押ししたときの動作を選択します。後から設定で変更できます。';

  @override
  String get navHoldSettingTitle => 'タブ長押しショートカット';

  @override
  String get navHoldSettingSubtitle => '各タブを長押ししたときの動作を設定します';

  @override
  String get navHoldAskNextTime => '次回確認する';

  @override
  String get navHoldNothing => '何もしない';

  @override
  String get navHoldPlayPause => '再生 / 一時停止';

  @override
  String get navHoldOfflineMode => 'オフラインモード';

  @override
  String get navHoldOfflineOn => 'オフラインモードオン';

  @override
  String get navHoldOfflineOff => 'オフラインモードオフ';

  @override
  String get navHoldMenu => '常にメニューを表示';

  @override
  String get navHoldStop => '再生を停止';

  @override
  String get navHoldRmabSearch => 'ReadMeABook検索';

  @override
  String get navHoldRmabRequests => 'マイブックリクエスト';

  @override
  String get navHoldRmabWeb => 'ReadMeABookサイト';

  @override
  String get navHoldAdd => '追加';

  @override
  String get navHoldMoveLeft => '左へ移動';

  @override
  String get navHoldMoveRight => '右へ移動';

  @override
  String get navHoldRemoveFromMenu => 'メニューから削除';

  @override
  String get navHoldEditHint => '項目を長押しして移動または削除します';

  @override
  String get navHoldResetMenu => '長押しメニューの項目をリセット';

  @override
  String get navHoldMenuReset => 'メニュー項目をリセットしました';

  @override
  String get bookStatsAction => '再生統計';

  @override
  String get bookStatsYou => 'あなた';

  @override
  String get bookStatsEveryone => '全員';

  @override
  String get bookStatsListened => '再生時間';

  @override
  String get bookStatsSessions => 'セッション';

  @override
  String get bookStatsFirst => '初回再生';

  @override
  String get bookStatsLast => '最終再生';

  @override
  String get bookStatsListeners => '開始したユーザー';

  @override
  String get bookStatsFinishedCount => '完了したユーザー';

  @override
  String get bookStatsTotalTime => '全員の合計再生時間';

  @override
  String get bookStatsNobody => 'まだ誰も開始していません';

  @override
  String get bookStatsScanning => 'セッションをスキャンしています。しばらくかかる場合があります…';

  @override
  String bookStatsScanningCount(int done, int total) {
    return 'セッションをスキャン中（$done/$total人）…';
  }

  @override
  String bookStatsLastChecked(String when) {
    return '確認日時: $when';
  }

  @override
  String get activityYourReading => 'あなたの読書';

  @override
  String get activityYourListening => 'あなたのリスニング';

  @override
  String activityLastRead(String when) {
    return '最終読書: $when';
  }

  @override
  String activityLastListened(String when) {
    return '最終再生: $when';
  }

  @override
  String get activityNotStarted => '未開始';

  @override
  String get activityNoReading => '読書セッションはまだありません';

  @override
  String get activityTime => '時間';

  @override
  String get activityAverage => '平均';

  @override
  String get activityProgress => '進捗';

  @override
  String activityReached(String percent) {
    return '$percent到達';
  }

  @override
  String get readingLogTitle => '読書ログ';

  @override
  String get readingLogTotalTime => '合計時間';

  @override
  String get readingLogAverageSession => '平均セッション';

  @override
  String get readingLogActiveDays => 'アクティブ日数';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active/$total';
  }

  @override
  String get readingLogPace => 'ペース';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent%/時間';
  }

  @override
  String get readingLogLastRead => '最終読書';

  @override
  String get readingLogStarted => '開始';

  @override
  String get readingLogFinished => '完了';

  @override
  String get readingLogNotSet => '未設定';

  @override
  String readingLogLeftMinutes(int m) {
    return '完了まで約$m分';
  }

  @override
  String readingLogLeftHours(int h) {
    return '完了まで約$h時間';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return '完了まで約$h時間$m分';
  }

  @override
  String get readingLogLeftMax => '完了まで99時間以上';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return '先週より$percent%増加';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return '先週より$percent%減少';
  }

  @override
  String get readingLogNewThisWeek => '今週から開始';

  @override
  String get readingLogSameAsLastWeek => '先週と同じ';

  @override
  String get readingLogQuietTwoWeeks => '直近2週間の記録なし';

  @override
  String get readingLogWhereYouRead => '読書した環境';

  @override
  String get readingLogSourceIos => 'iOSアプリ';

  @override
  String get readingLogSourceAndroid => 'Androidアプリ';

  @override
  String get readingLogChartTitle => '進捗の推移';

  @override
  String get readingLogChartPosition => '到達位置';

  @override
  String get readingLogChartMinutes => '分';

  @override
  String get readingLogRecords => '記録';

  @override
  String get readingLogLongestSession => '最長セッション';

  @override
  String get readingLogBestDay => '最高記録の日';

  @override
  String get readingLogLongestStreak => '最長連続記録';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => '戻った回数';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count回',
      one: '1回',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => '最初に開いた日時';

  @override
  String get readingLogAttempts => '挑戦回数';

  @override
  String readingLogAttempt(int index) {
    return '$index回目';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return '$index回目開始';
  }

  @override
  String get readingLogOutcomeCompleted => '完了';

  @override
  String get readingLogOutcomeSkimmed => '流し読み';

  @override
  String get readingLogOutcomeAbandoned => '中断';

  @override
  String get readingLogOutcomeInProgress => '進行中';

  @override
  String readingLogSpanRange(String from, String to) {
    return '$from〜$to';
  }

  @override
  String readingLogSpanSince(String from) {
    return '$fromから';
  }

  @override
  String readingLogSpanEnded(String to) {
    return '$toに終了';
  }

  @override
  String get readingLogSpanUnknown => '日付の記録なし';

  @override
  String readingLogSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countセッション',
      one: '1セッション',
    );
    return '$_temp0';
  }

  @override
  String readingLogShowing(int shown, int total) {
    return '$shown/$total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日読書なし',
      one: '1日読書なし',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => '記録されたセッションはまだありません';

  @override
  String get readingLogEmptyHint =>
      'BookOrbitと同期しているアプリやデバイスで読書や再生を行うと、セッションがここに表示されます。';

  @override
  String get readingLogNoMatches => 'この範囲にセッションはありません';

  @override
  String get readingLogAllTime => '全期間';

  @override
  String get readingLogLast30 => '過去30日間';

  @override
  String get readingLogLast90 => '過去90日間';

  @override
  String get readingLogThisYear => '今年';

  @override
  String get readingLogAllFormats => 'すべての形式';

  @override
  String get readingLogSortBy => '並べ替え';

  @override
  String get readingLogSortDay => '日付';

  @override
  String get readingLogSortLength => '長さ';

  @override
  String get readingLogSortChange => '変化量';

  @override
  String get readingLogSortReached => '到達位置';

  @override
  String get readingLogNewestFirst => '新しい順';

  @override
  String get readingLogOldestFirst => '古い順';

  @override
  String get readingLogMostFirst => '多い順';

  @override
  String get readingLogLeastFirst => '少ない順';

  @override
  String get readingLogDeleteTitle => 'このセッションを削除しますか？';

  @override
  String get readingLogDeleteBody => 'このブックの読書ログとBookOrbitの統計から削除されます。';

  @override
  String get readingLogDeleteFailed => 'セッションを削除できませんでした';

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
  String get readingLogLoadFailed => '読書ログを読み込めませんでした';

  @override
  String get navHoldServerScan => 'サーバースキャン';

  @override
  String get navHoldScanAll => 'すべてのライブラリをスキャン';

  @override
  String navHoldScanLibrary(String name) {
    return '$nameをスキャン';
  }

  @override
  String get navHoldScanStarted => 'スキャンを開始しました';

  @override
  String get navHoldScanFailed => 'スキャンを開始できませんでした';

  @override
  String get navHoldAdminLogs => 'サーバーログ';

  @override
  String navHoldAdminPage(String page) {
    return '管理: $page';
  }

  @override
  String get navHoldNothingPlaying => '再生できる項目がまだありません';

  @override
  String get navHoldReadBook => '現在のブックを読む';

  @override
  String get navHoldBookDetails => '現在のブックの詳細';

  @override
  String get syncSourceTitle => '同期でどちらのコピーを残しますか？';

  @override
  String get syncSourceBody =>
      'このバックアップにより設定の同期がオンになりました。サーバーの最新の同期データを使用しますか、それともこのバックアップを優先しますか？バックアップを選択すると、同期済みのすべてのデバイスに対してサーバー上のコピーが置き換えられます。';

  @override
  String get syncSourceUseServer => 'サーバーの最新同期データ';

  @override
  String get syncSourceUseBackup => 'このバックアップ';

  @override
  String get syncSettingsWhatTravels =>
      '設定、ブックごとの再生速度、ホームレイアウト、Absorbingの並び順、メモ、電子書籍のハイライトが同期されます。ログイン情報、ダウンロード先フォルダ、自動ダウンロードの切り替え、リーダーの外観、およびサーバーに未送信のデータはこのデバイスに残ります。';

  @override
  String get syncSettingsDownloadWarnTitle => 'このデバイスの設定を置き換えますか？';

  @override
  String get syncSettingsDownloadWarnBody => '同期されたコピーによって、このデバイスの設定が上書きされます。';

  @override
  String get syncSettingsDownloadWarnConfirm => '置き換える';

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
  String get readerCopied => 'クリップボードにコピーしました';

  @override
  String get dictionaryNotFound => 'この単語の定義が見つかりませんでした。';

  @override
  String get dictionaryError => '辞書にアクセスできませんでした。接続を確認してください。';

  @override
  String get dictionaryRetry => '再試行';

  @override
  String get dictionarySearchWeb => 'Webで検索';

  @override
  String get readerTooltipCopy => 'コピー';

  @override
  String get readerTooltipSearch => '検索';

  @override
  String get readerTooltipDefine => '辞書で調べる';

  @override
  String get readerTooltipTranslate => '翻訳';

  @override
  String get readerSearchHint => 'このブックを検索…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '「$query」に$count件一致',
      one: '「$query」に$count件一致',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty => '単語やフレーズを入力して検索をタップしてください。';

  @override
  String readerSearchNoResults(String query) {
    return '「$query」に一致する結果はありません。';
  }

  @override
  String get transcriptionTitle => '文字起こし';

  @override
  String get transcriptionAdvancedSubtitle =>
      'ブックマークの文字起こしや、オーディオブックと電子書籍間での再生・閲覧位置の検索に使用します';

  @override
  String get transcriptionEnable => '文字起こしを有効にする';

  @override
  String get transcriptionEnableSubtitle =>
      'ブックマークに「文字起こし」、プレイヤーに「電子書籍で位置を探す」、リーダーに「オーディオブックで探す」を追加します';

  @override
  String get transcriptionDisclaimer =>
      '処理はすべてデバイス上で完結し、外部にデータが送信されることはありません。実行中はバッテリーと処理能力を多く消費し、ダウンロード済みのブックのみ文字起こしできます。';

  @override
  String get transcriptionNeedModelHint => '文字起こしを開始するには、以下からモデルをダウンロードしてください。';

  @override
  String get transcriptionModelSection => 'モデル';

  @override
  String get transcriptionModelTiny => 'Tiny';

  @override
  String get transcriptionModelTinyDesc => '最速ですが精度は低めです。約31 MB。';

  @override
  String get transcriptionModelBase => 'Base';

  @override
  String get transcriptionModelBaseDesc => '速度と精度のバランスが取れています。約57 MB。';

  @override
  String get transcriptionModelSmall => 'Small';

  @override
  String get transcriptionModelSmallDesc =>
      '低速ですが最も高精度です。高性能なスマートフォン向けです。約182 MB。';

  @override
  String get transcriptionAutoHint =>
      '複数のモデルをダウンロードしている場合、処理ごとに適切なものが選択されます。電子書籍があるブックでは、正確なテキストを電子書籍から取得できるため最速のモデルが使われます。電子書籍がないブックでは最も高精度なモデルが使われますが、同時朗読ではナレーションに追従できるようSmall未満のモデルが使用されます。';

  @override
  String get transcriptionDownload => 'ダウンロード';

  @override
  String get transcriptionDownloadFailed => 'ダウンロードに失敗しました。接続を確認してもう一度お試しください。';

  @override
  String get transcribe => '文字起こし';

  @override
  String get transcribing => '文字起こし中…';

  @override
  String get transcriptionResultTitle => '文字起こし結果';

  @override
  String get transcriptionSaveToNote => 'メモに保存';

  @override
  String get transcriptionSavedToNote => 'ブックマークのメモに保存しました';

  @override
  String get transcriptionDisabledHint => '設定の「詳細設定」からブックマークの文字起こしをオンにしてください。';

  @override
  String get transcriptionNoModelDownloaded => '先に設定で文字起こしモデルをダウンロードしてください。';

  @override
  String get transcriptionNotDownloadedBook =>
      '文字起こしするには、このブックをダウンロードするかサーバーに接続してください。';

  @override
  String get transcriptionNoMetadataMsg =>
      'ダウンロードファイル内でこの位置を特定できません。ブックを再ダウンロードしてみてください。';

  @override
  String get transcriptionBusyMsg => '別の文字起こしを実行中です。しばらくお待ちください。';

  @override
  String get transcriptionEmptyMsg => 'この位置に音声は見つかりませんでした。';

  @override
  String get transcriptionFailedMsg => 'この位置を文字起こしできませんでした。もう一度お試しください。';

  @override
  String get transcriptionPlaySnippet => '聴く';

  @override
  String get transcriptionPauseSnippet => '一時停止';

  @override
  String get transcriptionIntroBody =>
      'ブックマークの少し前から指定した長さの音声を聴き取り、デバイス上でテキストに変換します。クリップが長いほど時間がかかり、文字起こしの精度は100%ではありません。完了するとテキストはブックマークのメモに保存され、修正や共有ができます。';

  @override
  String get transcriptionUseEbookText => '一致する場合は電子書籍の正確なテキストを使用する';

  @override
  String get lyricsMode => 'ライブ文字起こし';

  @override
  String get lyricsListeningAhead => '先読み中…';

  @override
  String get lyricsFindingWords => 'ブックを開いています…';

  @override
  String get lyricsAudioUnreadable => 'ライブ文字起こしを停止しました。このブックの音声を読み込めませんでした。';

  @override
  String get lyricsNoWords => 'このブックのテキストを読み込めませんでした';

  @override
  String get cardShowCover => 'カバー';

  @override
  String get lyricsDisplaySection => 'ライブ文字起こし';

  @override
  String get lyricsFontSize => '文字サイズ';

  @override
  String get readAlongSettingsSubtitle => '必要なものと文字の表示';

  @override
  String get readAlongNeedsOne => '同時朗読には次のいずれかが必要です';

  @override
  String get readAlongNeedsThis => '同時朗読には次のものが必要です';

  @override
  String get readAlongNeedsEpub => '音声読み上げ機能付きのEPUB';

  @override
  String get readAlongNeedsEpubHint =>
      'ナレーションとそのタイミングがすでにブックに含まれているため、設定は不要です。';

  @override
  String get readAlongNeedsWhisper => '文字起こし';

  @override
  String get readAlongNeedsWhisperHint =>
      'その他のオーディオブックでは、Whisperが音声を聴き取り、このデバイス上でテキストに書き起こします。';

  @override
  String get readAlongWhisperReady => '準備完了';

  @override
  String get readAlongWhisperSetUp => '設定する';

  @override
  String get readAlongOpens => '同時朗読を開く場所';

  @override
  String get readAlongOpensHint =>
      'カードでは、再生中にカバーの代わりにテキストが表示されます。リーダーでは電子書籍全体が開きます。';

  @override
  String get readAlongOpensCard => 'カード';

  @override
  String get readAlongOpensReader => 'リーダー';

  @override
  String get lyricsBatteryInfo =>
      'ライブ文字起こしと同時朗読は、実行中にバッテリーと処理能力を多く消費します。プロセッサの性能が低いスマートフォンでは、行が表示されるまでに時間がかかる場合があります。';

  @override
  String get lyricsClearCache => '文字起こしキャッシュをクリア';

  @override
  String lyricsClearCacheHint(String size) {
    return '保存された文字起こし行は$sizeです。クリアしたブックやエピソードは、再生時に再度文字起こしされます。';
  }

  @override
  String get lyricsClearCacheConfirm =>
      'すべてのブックとエピソードの保存済み文字起こしを削除しますか？再生時に自動的に再作成されます。';

  @override
  String get lyricsCacheCleared => '文字起こしキャッシュをクリアしました';

  @override
  String get lyricsIntroBody =>
      'ナレーションを少し先読みし、デバイス上で文字起こしした各行を音声に合わせて表示します。データは外部に送信されません。オンにした後、先読みが完了するまで数秒待ってから再生を押してください。先読みの準備ができると文字起こしが表示され、一時停止状態から始めると最もスムーズに動作します。実行中はバッテリーと処理能力を多く消費します。';

  @override
  String lyricsBuildingLead(String percent) {
    return 'ナレーションを先読み中… $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return '$speedの再生速度に文字起こしが追いつけません';
  }

  @override
  String get lyricsTurnOn => 'オンにする';

  @override
  String get readAlong => '同時朗読';

  @override
  String get readAlongNeedsPlaying => '先にこのブックのオーディオブックを再生してください';

  @override
  String get narrationListen => '聴く';

  @override
  String get narrationPlayFromHere => 'ここから再生';

  @override
  String get narrationPreparing => 'ナレーションを準備中';

  @override
  String get narrationNone => 'この電子書籍には再生できるナレーションがありません';

  @override
  String get narrationDownloadTitle => 'ダウンロードして聴く';

  @override
  String get narrationDownloadBody =>
      'このブックは音声読み上げ機能付きのEPUB3です。Audiobookshelfではナレーションをストリーミングできないため、再生前に音声をダウンロードする必要があります。';

  @override
  String get narrationDownloadStarted =>
      'ナレーションをダウンロード中です。完了したらAbsorbをタップしてください。';

  @override
  String get narrationTextBody =>
      'このブックのEPUBには音声の各箇所に対応するテキストが含まれているため、ブックから直接テキストをコピーします。ブックマークのメモに追加する長さを選択してください。';

  @override
  String get narrationTextLoading => 'ブックからテキストを取得中';

  @override
  String get downloadToAbsorb => 'ダウンロードしてAbsorbで再生';

  @override
  String get narrationUpNextTitle => '次に再生する項目をダウンロード';

  @override
  String narrationUpNextBody(String title) {
    return '再生キューの次は「$title」です。音声読み上げ機能付きのEPUB3のため、再生前にダウンロードする必要があります。';
  }

  @override
  String narrationQueueStopped(String title) {
    return '「$title」の手前で停止しました。続けるにはダウンロードしてください。';
  }

  @override
  String get transcriptionNeedsDownload =>
      'この機能にはデバイス上の音声データが必要です。今すぐダウンロードしますか？';

  @override
  String get transcriptionDownloadStarted => 'ダウンロード中です。完了したらもう一度オンにしてください';

  @override
  String get readAlongFollow => '同時朗読の追従単位';

  @override
  String get syncReadingListening => '読書と再生の位置を同期する';

  @override
  String get syncReadingListeningHint =>
      'オーディオブックと電子書籍の両方があるブック向けです。再生を停止すると電子書籍が停止位置に移動し、リーダーを閉じるとオーディオブックが現在のページに移動します。進む方向にのみ移動します。';

  @override
  String get syncEbookMoved => '電子書籍を再生停止位置に移動しました';

  @override
  String get syncAudioMoved => 'オーディオブックを読書停止位置に移動しました';

  @override
  String get syncAudioOffer => 'タップして読書停止位置へ移動';

  @override
  String get syncFindingAudio => 'オーディオブックで現在のページを検索中';

  @override
  String get syncFindingEbook => '電子書籍で現在の位置を検索中';

  @override
  String get syncFailed => '位置を同期できませんでした';

  @override
  String get syncAlreadyTogether => 'すでに同期されています';

  @override
  String get syncPosition => '位置を同期';

  @override
  String get readAlongFollowHint =>
      '単語のタイミングは文字起こしのタイムスタンプ間から算出されるため、文の中でわずかにずれることがあります。';

  @override
  String get readAlongFollowWord => '単語';

  @override
  String get readAlongFollowSentence => '文';

  @override
  String get readAlongStyle => 'ハイライトスタイル';

  @override
  String get readAlongStyleHint =>
      'クラシックは読み上げ中の単語に色を付けます。消えるインクは読み上げに合わせて文字を浮かび上がらせ、後ろからフェードアウトさせます';

  @override
  String get readAlongStyleClassic => 'クラシック';

  @override
  String get readAlongStyleInk => '消えるインク';

  @override
  String get readAlongAsReading => '同時朗読を読書時間として記録';

  @override
  String get readAlongAsReadingHint => 'オフの場合は、統計でリスニング時間として記録されます。';

  @override
  String get readAlongColor => '同時朗読の色';

  @override
  String get readAlongLost => 'ページ上でナレーションの位置が見つかりません';

  @override
  String get readAlongBackToNarration => 'ナレーションに戻る';

  @override
  String get findInEbook => '電子書籍で探す';

  @override
  String get findInEbookSearching => '電子書籍でこの位置を検索中…';

  @override
  String get findInEbookNotFound => '電子書籍でこの位置が見つかりませんでした。';

  @override
  String get findInEbookNeedsEpub => '電子書籍で探すにはEPUB形式の電子書籍が必要です。';

  @override
  String get findInEbookNoEbook => 'このブックには電子書籍がありません。';

  @override
  String get findInAudiobook => 'オーディオブックで探す';

  @override
  String get findInAudiobookSearching => 'オーディオブックでこの位置を検索中…';

  @override
  String get findInAudiobookStillSearching => '音声内でこの位置をまだ検索しています…';

  @override
  String get findInAudiobookSearchingLong =>
      '長いチャプターのため検索を続けています。1〜2分かかる場合があります…';

  @override
  String get findInAudiobookNotFound => 'オーディオブックでこの位置が見つかりませんでした。';

  @override
  String get transcriptionWhisperInfo =>
      '文字起こしにはオープンな音声認識モデルであるWhisperを使用しており、ナレーションの聴き取りとテキスト化をすべてこのデバイス上で実行します。';

  @override
  String get transcriptionWhisperLearnMore => 'Whisperについて詳しく見る';

  @override
  String get findInAudiobookIntroBody =>
      '現在読んでいる箇所の近くのオーディオブックを聴き取り、この文章と照合します（すべてデバイス上で処理されます）。最大1分ほどかかる場合があります。確実に一致する箇所が見つからない場合、再生位置は移動しません。';

  @override
  String get findInAudiobookAfterLabel => '位置が見つかったときの動作';

  @override
  String get findInAudiobookStay => 'そのまま読み続ける';

  @override
  String get findInAudiobookGoPlayer => 'プレイヤーを開く';

  @override
  String get findInAudiobookPlaying => 'オーディオブックでこの箇所を再生中';

  @override
  String get catchUpAudioAhead => 'オーディオブックが先に進んでいます。タップして移動します。';

  @override
  String get catchUpPageAhead =>
      'このページはオーディオブックより先に進んでいます。タップしてオーディオブックをここに移動します。';

  @override
  String get readerShortcutButton => 'ショートカットボタン';

  @override
  String get keepScreenOn => '画面をオンのままにする';

  @override
  String get keepScreenOnActive => '画面はオンのままです';

  @override
  String get keepScreenOnUntilClosed => 'アプリを閉じるまで画面をオンのままにします';

  @override
  String get keepScreenOnOff => '画面の自動消灯が再び有効です';

  @override
  String get keepScreenOnOffUntilRestart =>
      'アプリを再起動するまでオフになります。設定のスイッチはオンのままです';

  @override
  String get keepScreenOnPlayer => 'プレイヤーで画面をオンのままにする';

  @override
  String get keepScreenOnPlayerSubtitle => 'プレイヤーを開いている間は画面をオンのままにします';

  @override
  String get keepScreenOnCarMode => 'カーモードで画面をオンのままにする';

  @override
  String get keepScreenOnCarModeSubtitle => 'カーモードを開いている間は画面をオンのままにします';

  @override
  String get loginServerType => 'サーバーの種類';

  @override
  String get authBookOrbitDefaultPassword =>
      'このアカウントはまだ初期パスワードのままです。BookOrbitでパスワードを変更してから、再度ログインしてください。';

  @override
  String get authBookOrbitPasswordOff =>
      'このサーバーではパスワードログインが無効になっています。マジックリンクまたはシングルサインオンでログインしてください。';

  @override
  String get authBookOrbitMagicLinkBrowserOnly =>
      'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';

  @override
  String get authServerIsBookOrbit =>
      'これはBookOrbitサーバーです。サーバーアドレスの上にあるBookOrbitを選択してください。';

  @override
  String get authServerIsAudiobookshelf =>
      'これはAudiobookshelfサーバーです。サーバーアドレスの上にあるAudiobookshelfを選択してください。';

  @override
  String get castNotAvailableBookOrbit => 'BookOrbitサーバーではキャストを利用できません';

  @override
  String get loginMagicLink => 'マジックリンク';

  @override
  String get loginMagicLinkDescription =>
      'BookOrbitのマジックリンクでログインするか、パスワード設定用リンクを貼り付けてパスワードを設定します。';

  @override
  String get collectionPublicTitle => '公開';

  @override
  String get collectionPublicSubtitle => 'このサーバー上の全員がこのコレクションを閲覧できます';

  @override
  String loginSignInWithProvider(String provider) {
    return '$providerでログイン';
  }

  @override
  String get loginSignInWithSso => 'SSOでログイン';

  @override
  String get loginChooseSsoProvider => 'ログイン方法を選択';

  @override
  String get loginRedirectUriBookOrbit =>
      'リダイレクトURI: bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => '読書ステータス';

  @override
  String get readStatusHint => 'ブックを再生したり読んだりすると、このステータスが再び変更される場合があります。';

  @override
  String get readStatusUnread => '未読';

  @override
  String get readStatusWantToRead => '読みたい';

  @override
  String get readStatusReading => '読書中';

  @override
  String get readStatusOnHold => '保留';

  @override
  String get readStatusRereading => '再読中';

  @override
  String get readStatusRead => '既読';

  @override
  String get readStatusSkimmed => '流し読み';

  @override
  String get readStatusAbandoned => '中断';

  @override
  String get personalNoteTitle => '自分のメモ';

  @override
  String get personalNoteAdd => '非公開メモを追加';

  @override
  String get personalNoteHint => 'このメモは自分だけが見ることができます。';

  @override
  String get moreLikeThis => '似ているブック';

  @override
  String get coverSlotAudiobook => 'オーディオブックのカバー';

  @override
  String get coverSlotBook => 'ブックのカバー';

  @override
  String get cardButtonShape => 'ボタンの形状';

  @override
  String get cardButtonShapeSubtitle => 'グリッド状の横長ピル型ボタン、または下にラベル付きの丸型ボタン';

  @override
  String get cardButtonShapePills => 'ピル型';

  @override
  String get cardButtonShapeRound => '丸型';

  @override
  String get cardButtonShapeBar => 'バー';

  @override
  String get cardButtonFill => 'ボタンの背景';

  @override
  String get cardButtonFillSubtitle => 'プレイヤーカード上のボタンの塗りつぶしスタイルです';

  @override
  String get cardButtonFillClear => '透明';

  @override
  String get cardButtonFillSubtle => '控えめ';

  @override
  String get cardButtonFillSolid => '塗りつぶし';

  @override
  String get signedOutTapToSignIn => 'ログアウトしました。タップして再ログインしてください。';

  @override
  String get authSignedOutKeepListening =>
      'ログアウトされました。ダウンロード済みの項目は引き続き再生できます。再ログインするには赤い雲のアイコンをタップしてください。';

  @override
  String signedOutSyncNote(String username, String server) {
    return 'ログアウト中に再生した履歴はこのデバイスに保存され、$serverの$usernameとして再ログインしたときに同期されます。そのアカウントへのログイン方法はいずれも使用できます。';
  }

  @override
  String get comicReadingDirection => '読む方向';

  @override
  String comicPageNumber(int page) {
    return '$pageページ';
  }

  @override
  String get comicBookmarkRemoveFailed =>
      'サーバーからブックマークを削除できませんでした。オンラインになってからもう一度お試しください。';

  @override
  String get comicLeftToRight => '左から右';

  @override
  String get comicRightToLeft => '右から左（マンガ）';

  @override
  String get readerDirection => '方向';

  @override
  String get comicNeedsConnection => 'このコミックはサーバーから1ページずつ読み込むため、ネットワーク接続が必要です。';

  @override
  String get comicNoPages => 'このコミックにページが見つかりませんでした。';

  @override
  String get boAdminTitle => 'サーバー管理';

  @override
  String get boAdminSubtitle => 'このBookOrbitサーバーのユーザーとライブラリ';

  @override
  String get boAdminUsers => 'ユーザー';

  @override
  String get boAdminLibraries => 'ライブラリ';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count人',
      one: '1人',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countライブラリ',
      one: '1ライブラリ',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => '保存しました';

  @override
  String get boAdminFailed => '処理に失敗しました。もう一度お試しください。';

  @override
  String get boAdminOffline => 'サーバーに接続できませんでした。';

  @override
  String get boUsersSearch => 'ユーザーを検索';

  @override
  String get boUsersNone => 'ユーザーがいません';

  @override
  String get boUsersFilterAll => 'すべて';

  @override
  String get boUsersFilterAdmins => '管理者';

  @override
  String get boUsersFilterActive => '有効';

  @override
  String get boUsersFilterInactive => '無効';

  @override
  String get boUsersFilterAttention => '要確認';

  @override
  String get boUserBadgeAdmin => '管理者';

  @override
  String get boUserBadgeInactive => '無効';

  @override
  String get boUserBadgeLocked => 'ロック済み';

  @override
  String get boUserBadgeNoPassword => 'パスワード未設定';

  @override
  String boUserLastActive(String date) {
    return '最終アクティブ: $date';
  }

  @override
  String get boUserNeverSignedIn => '未ログイン';

  @override
  String get boUserNew => '新規ユーザー';

  @override
  String get boUserCreate => '作成';

  @override
  String get boUserUsername => 'ユーザー名';

  @override
  String get boUserUsernameHint => '3文字以上で入力してください。後から変更できません。';

  @override
  String get boUserName => '名前';

  @override
  String get boUserEmail => 'メールアドレス';

  @override
  String get boUserEmailInvalid => '有効なメールアドレスを入力してください';

  @override
  String get boUserActive => '有効';

  @override
  String get boUserActiveSubtitle => '無効なユーザーはログインできません';

  @override
  String get boUserAdmin => '管理者';

  @override
  String get boUserAdminSubtitle => 'サーバー上のすべての機能にアクセスできます';

  @override
  String get boUserAdminHasAll => '管理者はすべての権限を持ち、すべてのライブラリを閲覧できます。';

  @override
  String get boUserPermissions => '権限';

  @override
  String get boUserPresetNone => 'なし';

  @override
  String get boUserPresetStandard => '標準';

  @override
  String get boUserPresetEverything => 'すべて';

  @override
  String get boUserLibraries => 'ライブラリ';

  @override
  String get boUserLibrariesHint => 'このユーザーが閲覧できるライブラリです。';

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
  String get boUserPasswordLink => 'パスワードリンクを送信';

  @override
  String get boUserPasswordLinkSubtitle => '新しいパスワードを設定するリンク';

  @override
  String get boUserExternal => 'シングルサインオンでログインするため、パスワードはそちらで管理されます。';

  @override
  String get boUserUnlock => 'アカウントのロックを解除';

  @override
  String get boUserUnlocked => 'アカウントのロックを解除しました';

  @override
  String get boUserDelete => 'ユーザーを削除';

  @override
  String boUserDeleteTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get boUserDeleteBody => 'このアカウントとサーバー上のすべてのデータが削除されます。この操作は取り消せません。';

  @override
  String get boUserDeleted => 'ユーザーを削除しました';

  @override
  String get boUserLinkTitle => 'パスワードリンク';

  @override
  String boUserLinkBody(String name) {
    return 'このリンクを$nameと共有してください。パスワードの設定に使用でき、15分間有効です。';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return 'このリンクを$nameと共有してください。パスワードの設定に使用でき、$timeまで有効です。';
  }

  @override
  String get boPasswordRules => '大文字、小文字、数字をそれぞれ含む8文字以上で設定してください。';

  @override
  String get boSetPasswordTitle => 'パスワードを設定';

  @override
  String get boSetPasswordSubmit => 'パスワードを設定してログイン';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return '$serverの$username用のパスワードを設定してください。';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return '$serverのアカウント用のパスワードを設定してください。';
  }

  @override
  String get boSetPasswordStartingBody =>
      'このアカウントは作成時の初期パスワードのままです。ログインを完了するには新しいパスワードを設定してください。';

  @override
  String get boSetPasswordTrust => 'このリンクの送信元を信頼できる場合のみ続行してください。';

  @override
  String get boPasswordLinkExpired =>
      'このリンクは有効期限が切れているか、すでに使用されています。サーバー管理者に新しいリンクを依頼してください。';

  @override
  String boPasswordSetSignInFailed(String error) {
    return 'パスワードは設定されましたが、ログインに失敗しました: $error';
  }

  @override
  String get boChangePasswordSubtitle => 'BookOrbitのパスワードを更新します';

  @override
  String get boPasswordChangeEffect =>
      'パスワードを変更すると、他のBookOrbitセッションからログアウトされます。このデバイスはログインしたままになります。';

  @override
  String get boPasswordChanged => 'パスワードを変更しました。ログイン中の他のデバイスはログアウトされました。';

  @override
  String boPasswordShareDescription(String username) {
    return 'このリンクを送信するか、$usernameにQRコードをスキャンしてもらってパスワードを設定し、Absorbにログインします。15分間有効です。';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return 'このリンクを送信するか、$usernameにQRコードをスキャンしてもらってパスワードを設定し、Absorbにログインします。$timeまで有効です。';
  }

  @override
  String boPasswordShareWarning(String username) {
    return '使用されるか有効期限が切れるまで、このリンクを知っている人は誰でも$usernameのパスワードを設定できます。';
  }

  @override
  String get setupLinkCopyWebLink => 'Webリンクをコピー';

  @override
  String get boUserLinkCopy => 'リンクをコピー';

  @override
  String get boUserLinkCopied => 'リンクをコピーしました';

  @override
  String get boUserLinkShare => '共有';

  @override
  String get boUserNoLink =>
      'ユーザーは追加されましたが、サーバーからパスワードリンクが送信されませんでした。ユーザーページから送信してください。';

  @override
  String get boPermGroupLibrary => 'ライブラリとブック';

  @override
  String get boPermGroupRequests => 'ブックリクエスト';

  @override
  String get boPermGroupDevices => 'デバイス';

  @override
  String get boPermGroupIntegrations => '読書連携';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => 'メールと通知';

  @override
  String get boPermGroupAdmin => '管理';

  @override
  String get boPermLibraryDownload => 'ブックをダウンロード';

  @override
  String get boPermLibraryUpload => 'ブックをアップロード';

  @override
  String get boPermLibraryEditMetadata => 'メタデータを編集';

  @override
  String get boPermLibraryDeleteBooks => 'ブックを削除';

  @override
  String get boPermBookRequestAccess => 'ブックをリクエスト';

  @override
  String get boPermBookRequestAutoApprove => 'リクエストを自動承認';

  @override
  String get boPermBookRequestSelfFulfill => 'リクエストしたブックを直接ダウンロード';

  @override
  String get boPermManageBookRequests => 'ブックリクエストを管理';

  @override
  String get boPermKoboSync => 'Kobo同期';

  @override
  String get boPermKoreaderSync => 'KOReader同期';

  @override
  String get boPermOpdsAccess => 'OPDSアクセス';

  @override
  String get boPermHardcoverSync => 'Hardcover同期';

  @override
  String get boPermReadwiseSync => 'Readwise同期';

  @override
  String get boPermStorygraphSync => 'StoryGraph同期';

  @override
  String get boPermBookDockAccess => 'Book Dockを使用';

  @override
  String get boPermManageBookDock => 'Book Dockを管理';

  @override
  String get boPermEmailSend => 'メールでブックを送信';

  @override
  String get boPermNotificationAccess => '通知';

  @override
  String get boPermManageEmail => 'メールを管理';

  @override
  String get boPermManageLibraries => 'ライブラリを管理';

  @override
  String get boPermManageMetadataConfig => 'メタデータ設定';

  @override
  String get boPermManageIcons => 'アイコンを管理';

  @override
  String get boPermManageUsers => 'ユーザーを管理';

  @override
  String get boPermViewUserActivity => 'ユーザーアクティビティを表示';

  @override
  String get boPermViewAuditLog => '監査ログを表示';

  @override
  String get boPermManageAppSettings => 'アプリ設定';

  @override
  String get boLibsNone => 'ライブラリはまだありません';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => '今すぐスキャン';

  @override
  String get boLibScanStarted => 'スキャンを開始しました';

  @override
  String get boLibScanning => 'スキャン中';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return '$dateにスキャン: $added件追加、$updated件更新、$missing件不足';
  }

  @override
  String get boLibScanFailed => '前回のスキャンに失敗しました';

  @override
  String get boLibNeverScanned => '未スキャン';

  @override
  String get boLibNew => '新規ライブラリ';

  @override
  String get boLibName => '名前';

  @override
  String get boLibNeedName => 'ライブラリ名を入力してください';

  @override
  String get boLibIcon => 'アイコン';

  @override
  String get boLibFolders => 'フォルダ';

  @override
  String get boLibFoldersHint => 'このライブラリのブックが保存されているサーバー上のフォルダです。';

  @override
  String get boLibNeedFolder => 'フォルダを1つ以上追加してください';

  @override
  String get boLibAddFolder => 'フォルダを追加';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のファイル',
      one: '1件のファイル',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return '$libraryで使用中';
  }

  @override
  String get boLibFolderUnreadable => 'サーバーがこのフォルダを読み取れません';

  @override
  String get boLibFolderRescan => 'フォルダを変更するとライブラリが再スキャンされます。';

  @override
  String get boLibOrganization => 'ブックの保存形式';

  @override
  String get boLibPerFolder => '1フォルダにつき1ブック';

  @override
  String get boLibPerFile => '1ファイルにつき1ブック';

  @override
  String get boLibOrganizationFixed => 'ライブラリの作成後は変更できません。';

  @override
  String get boLibWatch => '変更を監視';

  @override
  String get boLibWatchSubtitle => '新規または変更されたファイルを自動的に検出します';

  @override
  String get boLibSchedule => '定期スキャン';

  @override
  String get boLibScheduleOff => 'オフ';

  @override
  String get boLibScheduleDaily => '毎日';

  @override
  String get boLibScheduleWeekly => '毎週';

  @override
  String boLibScheduleCustom(String cron) {
    return 'カスタム（$cron）';
  }

  @override
  String get boLibScheduleHint => 'サーバー時刻の午前3時に実行されます。';

  @override
  String get boLibCovers => 'カバーの形状';

  @override
  String get boLibCoverBook => 'ブック (2:3)';

  @override
  String get boLibCoverSquare => '正方形 (1:1)';

  @override
  String get boLibAccess => '閲覧権限';

  @override
  String get boLibAccessHint =>
      '管理者はすべてのライブラリを閲覧できます。その他のユーザーにはここでアクセス権を付与する必要があります。';

  @override
  String get boLibAccessNone => '現在は管理者のみ';

  @override
  String get boLibAccessAdd => 'ユーザーを追加';

  @override
  String get boLibAccessEveryoneHas => '全員がすでにアクセス権を持っています';

  @override
  String get boLibLevelViewer => '閲覧者';

  @override
  String get boLibLevelEditor => '編集者';

  @override
  String get boLibLevelOwner => '所有者';

  @override
  String get boLibAccessRemove => 'アクセス権を削除';

  @override
  String get boLibDelete => 'ライブラリを削除';

  @override
  String boLibDeleteTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get boLibDeleteBody =>
      'ライブラリとブックの進捗・ハイライトがBookOrbitから削除されます。サーバー上のファイルはそのまま残ります。';

  @override
  String get boLibDeleted => 'ライブラリを削除しました';

  @override
  String get boFolderPickTitle => 'フォルダを選択';

  @override
  String get boFolderUseThis => 'このフォルダを使用';

  @override
  String get boFolderEmpty => '中にフォルダがありません';

  @override
  String get statsTotalTime => '合計時間';

  @override
  String get statsTotalReadingTime => '合計読書時間';

  @override
  String statsDaysOfTime(String days) {
    return '合計$days日分';
  }

  @override
  String statsHoursOfTime(String hours) {
    return '合計$hours時間分';
  }

  @override
  String get statsMediaAll => 'すべて';

  @override
  String get statsMediaListening => 'リスニング';

  @override
  String get statsMediaReading => '読書';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbitは$serverで日数を集計していますが、このデバイスは$phoneに設定されています。深夜の時間帯は別の日として集計されることがあります。';
  }

  @override
  String statsZoneUse(String zone) {
    return '$zoneを使用';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'BookOrbitが$zoneを使用するようになりました。過去の日付の反映には数分かかることがあります。';
  }

  @override
  String get statsZoneFailed => 'BookOrbitのタイムゾーンを変更できませんでした';

  @override
  String get statsTimeOfDay => '時間帯';

  @override
  String statsBusiestAround(String time) {
    return '$time頃が最も活発';
  }

  @override
  String get statsFinishedByMonth => '月別の完了ブック';

  @override
  String statsFinishedLast12(int count) {
    return '過去12か月で$count冊';
  }

  @override
  String get statsWhereTitle => '再生・読書の場所';

  @override
  String get statsLast12Months => '過去12か月';

  @override
  String get statsHabits => '習慣';

  @override
  String get statsTypicalSession => '通常のセッション';

  @override
  String get statsProgressPerSession => 'セッションあたりの進捗';

  @override
  String get statsTimeToFinish => '完了までの時間';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count日',
      one: '1日',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => '開始したブック';

  @override
  String get statsBooksInProgress => '進行中';

  @override
  String get statsAverageProgress => '平均進捗';

  @override
  String get statsTopBooks => 'よく読んだブック';

  @override
  String get statsYearRead => '読書';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の未読',
      one: '1件の未読',
      zero: '新着なし',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => 'すべて既読にする';

  @override
  String get boNotificationsClearAll => 'すべてクリア';

  @override
  String get boNotificationsClearTitle => 'すべての通知をクリアしますか？';

  @override
  String get boNotificationsClearBody => 'BookOrbitアカウントからすべての通知が削除されます。';

  @override
  String get boNotificationsEmpty => '通知はまだありません';

  @override
  String get boNotificationsLoadFailed => '通知を読み込めませんでした';

  @override
  String get boNotificationsUpdateFailed => 'BookOrbitの通知を更新できませんでした';

  @override
  String boNotificationsOccurrences(int count) {
    return '$count回発生';
  }

  @override
  String get boNotificationsSettings => '通知設定';

  @override
  String get boNotificationsSettingsIntro => 'BookOrbitに保存する通知を選択します。';

  @override
  String get boNotificationsProblemsHint => '「問題」は、エラーが発生したときや注意が必要なときのみ通知します。';

  @override
  String get boNotificationLevelOff => 'オフ';

  @override
  String get boNotificationLevelProblems => '問題';

  @override
  String get boNotificationLevelAll => 'すべて';

  @override
  String get boNotificationsSaved => '通知設定を保存しました';

  @override
  String get boNotificationsSaveFailed => '通知設定を保存できませんでした';

  @override
  String get boNotificationGroupLibrary => 'ライブラリ';

  @override
  String get boNotificationGroupFiles => 'ファイル';

  @override
  String get boNotificationGroupIntegrations => '連携';

  @override
  String get boNotificationGroupPersonal => '個人';

  @override
  String get boNotifyScanning => 'ライブラリスキャン';

  @override
  String get boNotifyScanningDesc =>
      'ライブラリスキャンが完了、失敗、または見つからないブックを検出したときに通知します。';

  @override
  String get boNotifyMetadata => 'メタデータの取得';

  @override
  String get boNotifyMetadataDesc => 'ブックのメタデータ検索が完了または失敗したときに通知します。';

  @override
  String get boNotifyAuthorEnrichment => '著者の詳細';

  @override
  String get boNotifyAuthorEnrichmentDesc => '著者の略歴と写真のダウンロードが完了したときに通知します。';

  @override
  String get boNotifyFileWriteBack => 'ファイルへの保存';

  @override
  String get boNotifyFileWriteBackDesc => '編集した詳細がディスク上のブックファイルに保存されたときに通知します。';

  @override
  String get boNotifyFileRename => 'ファイル名の変更';

  @override
  String get boNotifyFileRenameDesc => 'ブックファイルが命名パターンに合わせてリネームされたときに通知します。';

  @override
  String get boNotifyBulkRename => '一括リネーム';

  @override
  String get boNotifyBulkRenameDesc =>
      '複数のブックのリネームやライブラリ間の移動が完了または失敗したときに通知します。';

  @override
  String get boNotifyMigration => 'インポート';

  @override
  String get boNotifyMigrationDesc => '他のライブラリアプリからのインポートが完了または失敗したときに通知します。';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc =>
      'Book Dockがブックの追加を完了したとき、または問題が発生したときに通知します。';

  @override
  String get boNotifyBookRequests => 'ブックリクエスト';

  @override
  String get boNotifyBookRequestsDesc =>
      'ブックのリクエストが送信・決定されたとき、またはブックが利用可能になったときに通知します。';

  @override
  String get boNotifyEmail => 'メール配信';

  @override
  String get boNotifyEmailDesc => 'メールでのブック送信が成功または失敗したときに通知します。';

  @override
  String get boNotifyAchievements => '実績';

  @override
  String get boNotifyAchievementsDesc => '新しい実績を解除したときに通知します。';

  @override
  String get achievementsTitle => '実績';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return '$total件中$earned件獲得';
  }

  @override
  String get achievementsFilterAll => 'すべて';

  @override
  String get achievementsFilterEarned => '獲得済み';

  @override
  String get achievementsFilterInProgress => '進行中';

  @override
  String get achievementsFilterLocked => '未獲得';

  @override
  String get achievementsCategoryReading => '読書';

  @override
  String get achievementsCategoryLibrary => 'ライブラリ';

  @override
  String get achievementsCategoryExploration => '探索';

  @override
  String get achievementsCategoryDedication => '継続';

  @override
  String get achievementsCategoryDevices => 'デバイス';

  @override
  String get achievementsRarityCommon => 'コモン';

  @override
  String get achievementsRarityRare => 'レア';

  @override
  String get achievementsRarityEpic => 'エピック';

  @override
  String get achievementsRarityLegendary => 'レジェンダリー';

  @override
  String get achievementsLoadFailed => '実績を読み込めませんでした';

  @override
  String get achievementsNoneMatch => 'このフィルターに一致する実績はありません';

  @override
  String get achievementsSecretName => 'シークレット実績';

  @override
  String get achievementsSecretHint => '読み続けてこの実績を明らかにしましょう。';

  @override
  String achievementsEarnedOn(String date) {
    return '$dateに獲得';
  }

  @override
  String achievementsWhileReading(String title) {
    return '「$title」の読書中';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return 'ティア$earned / $total';
  }

  @override
  String get achievementsTiers => 'ティア';

  @override
  String get achievementsAllTiers => 'すべてのティアを獲得済み';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return '$current / $threshold冊';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return '$current / $thresholdページ';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return '$current / $threshold時間';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return '$current / $threshold件のハイライトとメモ';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return '$current / $threshold件の評価';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return '$current / $thresholdジャンル';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return '$current / $threshold言語';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return '$current / $threshold日';
  }

  @override
  String get achievementsHowToGetIt => '獲得方法';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '過去$days日間で$count時間読書しました。',
      one: '過去$days日間で1時間読書しました。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このペースであと約$count日です。',
      one: 'このペースであと約1日です。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このペースであと約$count週間です。',
      one: 'このペースであと約1週間です。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このペースであと約$countか月です。',
      one: 'このペースであと約1か月です。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$decade年代のブックが$count冊本棚で待っています。',
      one: '$decade年代のブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$century年代のブックが$count冊本棚で待っています。',
      one: '$century年代のブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return '「$title」は$percentまで読み進んでおり、$dateに開始しました。';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return '「$title」は$dateに開始しました。';
  }

  @override
  String get achievementsHintUntitledBook => '読書中のブック';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '読書中の$count冊が$percentを超えています。',
      one: '読書中の1冊が$percentを超えています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '読了した$count冊にまだ評価がありません。',
      one: '読了した1冊にまだ評価がありません。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$pagesページ未満のブックが$count冊本棚で待っています。',
      one: '$pagesページ未満のブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊はすでに読書中です。',
      one: '1冊はすでに読書中です。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$pagesページ以上のブックが$count冊本棚で待っています。',
      one: '$pagesページ以上のブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$year年より前に出版されたブックが$count冊本棚で待っています。',
      one: '$year年より前に出版されたブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author: $finished冊読了、本棚にあと$count冊。';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$languageのブックが$count冊本棚で待っています。',
      one: '$languageのブックが1冊本棚で待っています。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$year年はこれまでに$countか月読書しました。',
      one: '$year年はこれまでに1か月読書しました。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '残りは$monthsです。',
      one: '残りは$monthsです。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return '本棚に$pagesページ以上のブックはまだありません。';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return '本棚に$year年より前に出版されたブックはありません。';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本棚の蔵書はまだ$countつの年代のみです。',
      one: '本棚の蔵書はまだ1つの年代のみです。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '本棚の蔵書はまだ$count世紀分のみです。',
      one: '本棚の蔵書はまだ1世紀分のみです。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return '$monthに読書しなかったため、$year年の達成はできなくなりました。カウントは1月に再開されます。';
  }

  @override
  String get achievementsSwitch => '実績';

  @override
  String get achievementsSwitchSubtitle =>
      'BookOrbitで実績を記録します。オフにすると、このアプリとWebの両方で非表示になります。';

  @override
  String get achievementsTurnedOn => '実績をオンにしました';

  @override
  String get achievementsTurnedOff => '実績をオフにしました';

  @override
  String get achievementsSwitchFailed => 'BookOrbitで実績の設定を変更できませんでした';

  @override
  String get boLibraryVisibilityTitle => 'ライブラリの表示設定';

  @override
  String get boLibraryVisibilityIntro =>
      'これらの場所からライブラリを非表示にします。ライブラリ一覧、検索、専用ページには残ります。この設定はアカウントに保存されるため、Webアプリにも反映されます。';

  @override
  String get boLibraryVisibilityShelves => '本棚';

  @override
  String get boLibraryVisibilityShelvesDesc =>
      '「続きを読む」「聴き続ける」「シリーズの次巻」「新しい発見」に表示されます。';

  @override
  String get boLibraryVisibilitySeries => 'シリーズ';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      'シリーズページに表示されます。複数のライブラリにまたがるシリーズでは、表示中のライブラリのブックのみが残ります。';

  @override
  String get boLibraryVisibilityStats => '統計';

  @override
  String get boLibraryVisibilityStatsDesc =>
      '統計、読書履歴、年間の振り返りに表示されます。読書記録自体は保持されるため、ライブラリを再表示すると数値も戻ります。';

  @override
  String get boLibraryVisibilitySaveFailed => 'ライブラリの表示設定を保存できませんでした';

  @override
  String get readAlongPaused => '一時停止中';

  @override
  String get readAlongPausedHint => '現在の位置を保持し、再開すると続きから開始します。';

  @override
  String get readAlongPause => '一時停止';

  @override
  String get readAlongResume => '再開';

  @override
  String boQuickMatchStillRunning(int count) {
    return 'サーバーでマッチング中（$count）';
  }

  @override
  String get boQuickMatchBusy => 'サーバーで待機中のマッチングが多すぎます。いくつか完了してからやり直してください。';

  @override
  String get boNotifyStoryGuides => 'ストーリーガイド';

  @override
  String get boNotifyStoryGuidesDesc => '作成を開始したストーリーガイドの準備が完了または失敗したときに通知します。';

  @override
  String get boNotifyBulkActions => '一括操作';

  @override
  String get boNotifyBulkActionsDesc =>
      '開始した一括操作が、画面を離れた後に完了したとき、停止したとき、または再起動により中断されたときに通知します。';

  @override
  String get boNotifyReadAlong => '同時朗読';

  @override
  String get boNotifyReadAlongDesc =>
      '開始した同時朗読の準備が完了したとき、確認が必要なとき、または失敗したときに通知します。';

  @override
  String get readAlongCreate => '同時朗読を作成';

  @override
  String get readAlongLoadFailed => 'このブックで同時朗読を作成できるか確認できませんでした。';

  @override
  String get readAlongCheckAgain => '再確認';

  @override
  String get readAlongWhyWorkerOffline => 'BookOrbitの同時朗読ワーカーは現在オフラインです。';

  @override
  String get readAlongWhyWorkerOutdated =>
      'BookOrbitの同時朗読ワーカーをこのサーバーで使うにはアップデートが必要です。';

  @override
  String get readAlongWhyFilesMissing =>
      '同時朗読を作成するには、このブックの不足しているファイルを復元してください。';

  @override
  String get readAlongWhyNoEpub => '同時朗読を作成するには、このブックに通常のEPUBを追加してください。';

  @override
  String get readAlongWhyNoEpubHasOne =>
      'このブックにはすでに同時朗読があり、新しく作成するための通常のEPUBがありません。';

  @override
  String get readAlongWhyTooManyTracks =>
      'このオーディオブックのファイル数が、同時朗読を作成できる上限を超えています。';

  @override
  String get readAlongWhyEpubNotAllowed =>
      'このライブラリではEPUBファイルが許可されていないため、同時朗読を追加できません。';

  @override
  String get readAlongWhyNotMounted =>
      'BookOrbitの同時朗読ワーカーがこのライブラリのフォルダにアクセスできません。';

  @override
  String get readAlongWhyReadOnly =>
      'このライブラリは読み取り専用のため、BookOrbitは同時朗読を追加できません。';

  @override
  String get readAlongWhyRunning => 'このブックの同時朗読はすでに作成中です。';

  @override
  String get readAlongWhyUnknown => '現在、このブックの同時朗読を作成できません。';

  @override
  String get readAlongSheetTitle => '同時朗読を作成';

  @override
  String get readAlongSheetIntro =>
      'BookOrbitがナレーションと電子書籍のテキストを照合し、音声に合わせてハイライトされるEPUBを追加します。';

  @override
  String get readAlongEbook => '電子書籍';

  @override
  String get readAlongEbookHint => 'ナレーションに一致する通常のEPUBを選択してください。';

  @override
  String get readAlongAudio => 'オーディオブック';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$countトラック',
      one: '1トラック',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このブックにはすでに$count件の同時朗読があります',
      one: 'このブックにはすでに同時朗読があります',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return '$nameを置き換える';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'すべて残す',
      one: '両方残す',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint => '新しい同時朗読は別のファイルとして追加されます。';

  @override
  String get readAlongReplaceHint =>
      '古いファイルは新しいファイルがチェックに合格した後にのみ置き換えられ、読書位置も引き継がれます。';

  @override
  String get readAlongReplaceNotAllowed =>
      '同時朗読を置き換えるにはブックを削除する権限が必要なため、新しいファイルとして追加されます。';

  @override
  String get readAlongMadeByBookOrbit => 'BookOrbitで作成';

  @override
  String get readAlongImported => 'インポート済み';

  @override
  String get readAlongLanguage => 'ナレーションの言語';

  @override
  String get readAlongPickLanguage => '言語を選択';

  @override
  String readAlongLanguageUnsupported(String language) {
    return '音声モデルはこのブックの言語（$language）に対応していません。';
  }

  @override
  String get readAlongLanguageFromBook => 'このブックの詳細から取得しました。';

  @override
  String get readAlongLanguageIsDefault => 'デフォルトの言語です。';

  @override
  String get readAlongLanguageSaved => 'デフォルトの言語として保存しました。';

  @override
  String get readAlongSetDefault => 'デフォルトに設定';

  @override
  String get readAlongDefaultFailed => 'デフォルトの言語を保存できませんでした。';

  @override
  String get readAlongHighlighting => 'ハイライト';

  @override
  String get readAlongSentence => '文';

  @override
  String get readAlongSentenceHint => '1文ずつハイライトします。推奨設定です。';

  @override
  String get readAlongWord => '単語';

  @override
  String get readAlongWordHint =>
      '単語ごとにハイライトします。処理時間が長くなり、ファイルサイズも大きくなります。実験的な機能です。';

  @override
  String readAlongEstimatedSize(String size) {
    return '推定サイズ: $size';
  }

  @override
  String get readAlongBackgroundNote =>
      'サーバー上で実行されるため、この画面を閉じても問題ありません。長いオーディオブックでは数時間かかる場合があり、その言語での初回実行時には音声モデルがダウンロードされます。';

  @override
  String readAlongLowDisk(String needed, String free) {
    return 'ディスク容量不足: ワーカーに約$neededの作業領域が必要ですが、空き容量は$freeです。';
  }

  @override
  String get readAlongStart => '開始';

  @override
  String get readAlongStartFailed => '同時朗読を開始できませんでした。やり直してください。';

  @override
  String get readAlongStartInvalid => '選択したファイルの一部がこのブックに存在しません。確認してやり直してください。';

  @override
  String get readAlongStartOffline =>
      'BookOrbitの同時朗読ワーカーはオフラインです。後でもう一度お試しください。';

  @override
  String get readAlongNotAllowed => 'その操作を行う権限がありません。';

  @override
  String get readAlongGone => 'この同時朗読ジョブは存在しません。';

  @override
  String get readAlongMovedOn => 'このジョブはすでに次の段階に進んでいます。現在の状態を表示しています。';

  @override
  String get readAlongActionFailed => '処理が完了しませんでした。やり直してください。';

  @override
  String readAlongStartedBy(String name) {
    return '$nameが開始';
  }

  @override
  String get readAlongStartedByOther => '別のユーザーが開始';

  @override
  String get readAlongWaiting => '開始待機中';

  @override
  String get readAlongNextInLine => '次の順番';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前に$count件のジョブ',
      one: '前に1件のジョブ',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => '停止中';

  @override
  String get readAlongStoppingHint => '現在のステップを完了してから停止します。このブックには何も追加されません。';

  @override
  String get readAlongStagePreparingAudio => '音声を準備中';

  @override
  String get readAlongStageDownloadingModel => '音声モデルをダウンロード中';

  @override
  String get readAlongStageListening => 'ナレーションを解析中';

  @override
  String get readAlongStageMarkingUp => '電子書籍のテキストをマークアップ中';

  @override
  String get readAlongStageAligning => 'テキストとナレーションを照合中';

  @override
  String get readAlongStageChecking => '結果を確認中';

  @override
  String get readAlongStagePublishing => '同時朗読をこのブックに追加中';

  @override
  String get readAlongStageWorking => '処理中';

  @override
  String readAlongFileOf(int current, int total) {
    return 'ファイル$current / $total';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return 'トラック$current / $total';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return 'チャプター $current / $total';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return 'ステップ$current / $total';
  }

  @override
  String get readAlongFirstRun => 'この言語での初回実行';

  @override
  String get readAlongJustStarted => '開始したばかり';

  @override
  String readAlongRunningFor(String duration) {
    return '実行時間: $duration';
  }

  @override
  String get readAlongStepAudio => '音声';

  @override
  String get readAlongStepSpeech => '音声認識';

  @override
  String get readAlongStepText => 'テキスト';

  @override
  String get readAlongStepAlign => '照合';

  @override
  String get readAlongStepCheck => '確認';

  @override
  String get readAlongStepAdd => '追加';

  @override
  String get readAlongReviewTitle => '確認の準備ができました';

  @override
  String readAlongReviewMatched(String percent) {
    return 'テキストの$percentがナレーションと一致しました。ブックに追加する前に確認してください。';
  }

  @override
  String get readAlongReviewPlain => 'ブックに追加する前に確認してください。';

  @override
  String get readAlongReviewWeb =>
      'チャプターを除外して再照合するには、Web版のBookOrbitでこのブックを開いてください。';

  @override
  String readAlongReviewExpires(String date) {
    return '確認しない場合、$dateに自動的に破棄されます。';
  }

  @override
  String get readAlongAddAnyway => 'このまま追加';

  @override
  String get readAlongDiscard => '破棄';

  @override
  String get readAlongDiscardPrompt => 'この同時朗読を破棄しますか？';

  @override
  String get readAlongKeepIt => '残す';

  @override
  String get readAlongReady => '同時朗読の準備完了';

  @override
  String get readAlongReadyWarnings => '同時朗読の準備完了（警告あり）';

  @override
  String get readAlongAdded => '新しいEPUBとしてこのブックに追加しました。';

  @override
  String get readAlongReplaced => '古い同時朗読を置き換えました。読書位置は引き継がれます。';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return '$total文中$matched文がナレーションと一致';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return '音声の$percentを使用';
  }

  @override
  String readAlongOutside(String chapters) {
    return 'ナレーションに含まれないため音声なしのままにしたチャプター: $chapters。';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他$countチャプター',
      one: '他1チャプター',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned => '1つ以上の音声トラックを一致させることができませんでした。';

  @override
  String get readAlongWarnUnmatched => '電子書籍のテキストのかなりの部分がナレーションと一致しませんでした。';

  @override
  String get readAlongWarnInterpolated => '一部のテキストのタイミングは、確実な一致箇所の間から推定されました。';

  @override
  String get readAlongWarnDropped => '一部の電子書籍テキストはハイライトから除外されました。';

  @override
  String get readAlongFailed => '同時朗読の作成に失敗しました';

  @override
  String get readAlongCancelled => '同時朗読をキャンセルしました';

  @override
  String get readAlongDiscarded => '同時朗読を破棄しました';

  @override
  String get readAlongNothingAdded => 'このブックには何も追加されませんでした。';

  @override
  String get readAlongExpired => '14日以内に確認されなかったため、このブックには何も追加されませんでした。';

  @override
  String readAlongRetryUntil(String date) {
    return '$dateまでは、最後に完了した手順から再試行できます。';
  }

  @override
  String get readAlongStartOver => 'やり直す';

  @override
  String get readAlongCancel => '同時朗読をキャンセル';

  @override
  String get readAlongCancelPrompt => 'この同時朗読をキャンセルしますか？';

  @override
  String get readAlongKeepRunning => '実行を続ける';

  @override
  String get readAlongErrorWorkerOffline => 'BookOrbitが同時朗読ワーカーに接続できませんでした。';

  @override
  String get readAlongErrorWorkerCrashed => '同時朗読ワーカーが予期せず停止しました。';

  @override
  String get readAlongErrorSourceMissing => '選択したファイルが見つかりません。';

  @override
  String get readAlongErrorSourceChanged => 'ジョブの開始後に選択したファイルが変更されました。';

  @override
  String get readAlongErrorInvalidSource => 'EPUBまたはオーディオブックを読み取れませんでした。';

  @override
  String get readAlongErrorLanguage => '音声モデルが選択された言語に対応していません。';

  @override
  String get readAlongErrorStorage => 'ワーカーに完了するための十分な空きディスク容量がありません。';

  @override
  String get readAlongErrorAudio => 'オーディオブックを準備できませんでした。';

  @override
  String get readAlongErrorModel => '音声モデルをダウンロードできませんでした。';

  @override
  String get readAlongErrorListening => 'ナレーションの音声認識中にエラーが発生しました。';

  @override
  String get readAlongErrorMarkup => '一致処理のために電子書籍のテキストを準備できませんでした。';

  @override
  String get readAlongErrorAlignment => 'テキストをナレーションと一致させることができませんでした。';

  @override
  String get readAlongErrorOutput => '新しいEPUBの検証に失敗しました。';

  @override
  String get readAlongErrorPublish => '新しいEPUBをこのブックに追加できませんでした。';

  @override
  String get readAlongErrorDiscarded => '確認時に破棄されました。';

  @override
  String get readAlongErrorCancelled => 'キャンセルされました。';

  @override
  String get readAlongErrorUnknown => '同時朗読の作成中に問題が発生しました。';

  @override
  String get fileInfoNoAudiobook => 'オーディオブックはまだありません';

  @override
  String get fileInfoNoEbook => '電子書籍はまだありません';

  @override
  String get fileInfoRequestedBySomeone => '他のユーザーによるリクエスト';

  @override
  String get fileInfoOwnedSeparately => '別のブックとしてライブラリにあります';

  @override
  String get fileInfoCopyPath => 'パスをコピー';

  @override
  String get fileInfoSave => 'コピーを保存';

  @override
  String get fileInfoSaveFailed => 'ファイルを保存できませんでした';

  @override
  String get fileInfoDeleteTitle => 'ファイルを削除しますか？';

  @override
  String fileInfoDeletePrompt(String name) {
    return '「$name」をサーバーから削除します。この操作は元に戻せません。';
  }

  @override
  String get fileInfoDeleteLast =>
      'このブックの最後の音声ファイルまたは電子書籍ファイルであるため、ブックは「見つかりません」と表示されます。';

  @override
  String get fileInfoDeleteNotAllowed => 'ファイルを削除する権限がありません';

  @override
  String get chapterSourceEmbedded => '音声ファイルから読み取り';

  @override
  String get chapterSourceTracks => '音声ファイルごとに1チャプター（未保存）';

  @override
  String get chapterSourceProvider => '取得したメタデータから';

  @override
  String get chapterSourceMigration => 'Audiobookshelfからインポート';

  @override
  String get chapterSourceManual => 'BookOrbitで編集';

  @override
  String chapterSourceManualBy(String name) {
    return '$nameが編集';
  }

  @override
  String get chapterSourceNone => 'チャプターはまだありません';

  @override
  String get chapterProtected => '再スキャンから保護中';

  @override
  String get chapterNotProtected => '再スキャンで置き換えられる場合があります';

  @override
  String get chapterProtectOnSave => '再スキャンから保護';

  @override
  String get chapterGetFrom => 'チャプターの取得元';

  @override
  String get chapterFromFiles => '音声ファイル';

  @override
  String get chapterFromEbookToc => '電子書籍の目次';

  @override
  String get chapterFromReadAlong => '同時朗読';

  @override
  String get chapterFromHistory => '以前のバージョン';

  @override
  String get chapterHistoryTitle => '以前のバージョン';

  @override
  String get chapterHistoryEmpty => '保存されたバージョンがここに表示されます。';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source（$name）';
  }

  @override
  String get chapterReadingFiles => '音声ファイルを読み込んでいます…';

  @override
  String get chapterRevertToFiles => 'ファイルの内容に戻す';

  @override
  String get chapterRevertTitle => 'ファイル内のチャプターに戻しますか？';

  @override
  String get chapterRevertMessage =>
      'BookOrbitが音声ファイル内のチャプターを再度読み込み、再スキャンからの保護を解除します。未保存の編集は失われます。現在のリストは以前のバージョンに残ります。';

  @override
  String get chapterReverted => 'チャプターを音声ファイルの内容に戻しました';

  @override
  String get chapterWriteFiles => 'ファイルに書き込む';

  @override
  String get chapterWriteTitle => '音声ファイルにチャプターを書き込みますか？';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'このブックの$count個の音声ファイルにこれらのチャプターを上書きします。',
      one: 'このブックの音声ファイルにこれらのチャプターを上書きします。',
    );
    return '$_temp0音声自体は変更されずにコピーされます。すでにブックをダウンロード済みのデバイスでは、再ダウンロードするまで元のコピーが保持されます。';
  }

  @override
  String get chapterWriteConfirm => '書き込む';

  @override
  String get chapterWriting => '音声ファイルにチャプターを書き込んでいます…';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全$count個の音声ファイルにチャプターを書き込みました',
      one: '音声ファイルにチャプターを書き込みました',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return '$total個中$written個のファイルにチャプターを書き込みました。残りのファイルは変更されませんでした。';
  }

  @override
  String get chapterStaleTitle => 'チャプターが変更されました';

  @override
  String get chapterStaleMessage =>
      '開いた後に他のユーザーがこれらのチャプターを保存しました。最新のバージョンを確認するには再読み込みしてください。再読み込みするまで、あなたの編集は保持されます。';

  @override
  String get chapterReload => '再読み込み';

  @override
  String get chapterKeepEditing => '編集を続ける';

  @override
  String get matchExplicitYes => '露骨な表現あり';

  @override
  String get matchExplicitNo => '露骨な表現なし';

  @override
  String get matchAbridgedYes => '短縮版';

  @override
  String get matchAbridgedNo => '完全版';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'これら$count冊のブック',
      one: 'このブック',
    );
    return 'BookOrbitがメタデータ設定に従って$_temp0を検索し、見つかった情報を入力します。';
  }

  @override
  String get boQuickMatchIgnoreCache => 'すべてのソースに再問い合わせ';

  @override
  String get boQuickMatchIgnoreCacheHint =>
      '保存された回答をスキップします。処理に時間がかかり、各ソースのリクエスト上限をより多く消費します。';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のメールサーバー',
      one: '1件のメールサーバー',
      zero: 'まだありません',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => 'メールで送信';

  @override
  String get boEmailSubtitle => 'ブックを送信するためのデバイス、メールサーバー、テンプレート';

  @override
  String get boEmailTabDevices => 'デバイス';

  @override
  String get boEmailTabServers => 'メールサーバー';

  @override
  String get boEmailTabTemplates => 'テンプレート';

  @override
  String get boEmailTabHistory => '履歴';

  @override
  String get boEmailName => '名前';

  @override
  String boEmailDeleteTitle(String name) {
    return '$nameを削除しますか？';
  }

  @override
  String get boEmailMakeDefault => 'デフォルトに設定';

  @override
  String get boEmailBadgeDefault => 'デフォルト';

  @override
  String get boEmailBadgeShared => '共有';

  @override
  String get boEmailBadgeSystem => 'パスワードリセット';

  @override
  String get boEmailBadgeBuiltIn => '組み込み';

  @override
  String get boEmailDevicesEmpty =>
      'デバイスはまだありません。電子書籍リーダーのメールアドレスを追加するとブックを送信できます。';

  @override
  String get boEmailAddDevice => 'デバイスを追加';

  @override
  String get boEmailNewDevice => '新しいデバイス';

  @override
  String get boEmailDeviceNameHint => 'マイKindle';

  @override
  String get boEmailDeviceAddress => 'メールアドレス';

  @override
  String get boEmailDeviceType => 'デバイス';

  @override
  String get boEmailDeviceNone => '個人または受信トレイ';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => 'その他の電子書籍リーダー';

  @override
  String get boEmailKindleHint =>
      'Kindleでは件名に「convert」が使用され、メールで送信できるのはEPUBとPDFのみです。';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindleは不明なアドレスからのメールを破棄します。Amazonのパーソナル・ドキュメント設定で、$addressを承認済みリストに追加してください。';
  }

  @override
  String get boEmailKindleApproveNoServer =>
      'Kindleで承認が必要なアドレスを確認するには、先にメールサーバーを追加してください。';

  @override
  String get boEmailFormat => '形式';

  @override
  String get boEmailFormatPrimary => 'ブックのメインファイル';

  @override
  String get boEmailFormatHint => 'この形式がないブックにはメインファイルが使用されます。';

  @override
  String get boEmailReadAlong => '同時朗読ブック';

  @override
  String get boEmailReadAlongAuto => '自動';

  @override
  String get boEmailReadAlongAutoHint =>
      'テキストのみのコピーを作成できる場合はテキストのみ、それ以外は元のファイルを送信します。';

  @override
  String get boEmailReadAlongText => 'テキストのみ';

  @override
  String get boEmailReadAlongTextHint => 'ナレーションを削除します。メール送信に十分な小さいサイズになります。';

  @override
  String get boEmailReadAlongOriginal => 'ナレーション付き';

  @override
  String get boEmailReadAlongOriginalHint =>
      'ナレーションを保持します。100MB以上になることが多く、ほとんどのメールサーバーの上限を超えます。';

  @override
  String get boEmailTemplate => 'テンプレート';

  @override
  String get boEmailTemplateYourDefault => '自分のデフォルト';

  @override
  String get boEmailTemplateKindleHint => 'Kindleでは本文が表示されないため、テンプレートは使用されません。';

  @override
  String get boEmailDefaultDevice => 'デフォルトのデバイス';

  @override
  String get boEmailDefaultDeviceHint => 'ブックを送信するときに最初に選択されます。';

  @override
  String get boEmailSendTest => 'テストメールを送信';

  @override
  String get boEmailTestSubject => 'Absorbからのテストメール';

  @override
  String boEmailTestBody(String name) {
    return 'これはAbsorbからのテストメールです。このメールを読めていれば、$nameに送信したブックもここに届きます。';
  }

  @override
  String boEmailTestSent(String name) {
    return '$nameにテストメールを送信しました';
  }

  @override
  String boEmailTestFailed(String error) {
    return 'テストメールを送信できませんでした: $error';
  }

  @override
  String get boEmailDeleteDevice => 'デバイスを削除';

  @override
  String get boEmailDeleteDeviceBody => '送信履歴は残ります。';

  @override
  String get boEmailDeviceRequired => '名前とメールアドレスを入力してください';

  @override
  String get boEmailLastSendFailed => '前回の送信に失敗';

  @override
  String get boEmailGroups => 'グループ';

  @override
  String get boEmailGroupsHint => '複数のデバイスに一度に送信します。';

  @override
  String get boEmailNewGroup => '新しいグループ';

  @override
  String get boEmailGroupNameHint => '読書会';

  @override
  String get boEmailGroupMembers => 'このグループのデバイス';

  @override
  String get boEmailGroupMembersEmpty => '先にデバイスを追加してください。';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count台のデバイス',
      one: '1台のデバイス',
      zero: 'デバイスなし',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => 'グループを削除';

  @override
  String get boEmailDeleteGroupBody => 'グループ内のデバイスは残ります。';

  @override
  String get boEmailGroupRequired => 'グループ名を入力してください';

  @override
  String get boEmailServersEmptyManage =>
      'メールサーバーはまだありません。ブックの送信を開始するには追加してください。';

  @override
  String get boEmailServersEmpty => 'メールサーバーはまだありません。管理者に追加を依頼してください。';

  @override
  String get boEmailAddServer => 'メールサーバーを追加';

  @override
  String get boEmailNewServer => '新しいメールサーバー';

  @override
  String get boEmailServerPresetOther => 'その他';

  @override
  String get boEmailServerPresetHint =>
      'プリセットを使用するとホスト、ポート、セキュリティが自動入力されます。後から変更することもできます。';

  @override
  String get boEmailServerHost => 'ホスト';

  @override
  String get boEmailServerPort => 'ポート';

  @override
  String get boEmailServerSecurity => 'セキュリティ';

  @override
  String get boEmailServerSecurityNone => 'なし';

  @override
  String get boEmailServerSecurityHint =>
      'ポート587ではSTARTTLS、465ではSSL/TLSを使用します。';

  @override
  String get boEmailServerNeedsPassword => 'パスワードでログイン';

  @override
  String get boEmailServerUsername => 'ユーザー名';

  @override
  String get boEmailServerPassword => 'パスワード';

  @override
  String get boEmailServerAppPassword => 'アプリパスワード';

  @override
  String get boEmailServerPasswordKeep => '保存済み（変更する場合は入力）';

  @override
  String get boEmailServerAppPasswordHint =>
      'GmailやiCloudでは、アカウントのパスワードではなくアプリパスワードが必要です。';

  @override
  String get boEmailServerFromName => '送信者名';

  @override
  String get boEmailServerFromAddress => '送信元アドレス';

  @override
  String get boEmailServerFromAddressHint => 'Kindleの所有者はこのアドレスを承認する必要があります。';

  @override
  String get boEmailServerShare => '全員と共有';

  @override
  String get boEmailServerShareHint =>
      '他のユーザーはパスワードを見ることなく、このサーバー経由でブックを送信できます。';

  @override
  String get boEmailServerSystem => 'パスワードリセットとログインリンクを送信';

  @override
  String get boEmailServerSystemHint => 'BookOrbitがシステムメールの送信に使用するサーバーです。';

  @override
  String get boEmailServerVerifyTls => 'サーバー証明書を確認';

  @override
  String get boEmailServerVerifyTlsHint =>
      '自己署名証明書を使用する自宅ネットワーク上のサーバーの場合のみオフにしてください。';

  @override
  String get boEmailServerTest => '接続をテスト';

  @override
  String get boEmailServerTestSaveFirst => '先に保存してからテストしてください';

  @override
  String get boEmailServerTestOk => '接続しました';

  @override
  String boEmailServerTestFailed(String error) {
    return '接続できません: $error';
  }

  @override
  String get boEmailServerDelete => 'メールサーバーを削除';

  @override
  String get boEmailServerDeleteBody => '共有している全員が利用できなくなります。';

  @override
  String get boEmailServerSystemFirst => '削除する前に、このサーバーのパスワードリセットをオフにしてください。';

  @override
  String get boEmailServerRequired => '名前とホストを入力してください';

  @override
  String get boEmailServerNotYours => '他のユーザーが追加したサーバーです。追加した本人のみが変更できます。';

  @override
  String get boEmailTemplatesEmpty => 'テンプレートはまだありません。';

  @override
  String get boEmailNewTemplate => '新しいテンプレート';

  @override
  String get boEmailTemplateSubject => '件名';

  @override
  String get boEmailTemplateMessage => '本文';

  @override
  String get boEmailTemplateInsert => '挿入';

  @override
  String get boEmailTemplateInsertHint =>
      'カーソル位置に挿入されます。ブックに該当する情報がない場合は空欄になります。';

  @override
  String get boEmailVarBook => 'ブック';

  @override
  String get boEmailVarFile => 'ファイル';

  @override
  String get boEmailVarOther => 'その他';

  @override
  String get boEmailTemplatePreview => 'プレビュー';

  @override
  String get boEmailTemplatePreviewNone =>
      'ブックを1回送信すると、そのブックでテンプレートをプレビューできます。';

  @override
  String boEmailTemplateAttached(String name) {
    return '添付: $name';
  }

  @override
  String get boEmailTemplateBuiltIn => '組み込みテンプレートです。管理者のみが変更できます。';

  @override
  String get boEmailTemplateKindleNote =>
      'Kindleではテンプレートは表示されません。件名には常に「convert」が使用されます。';

  @override
  String get boEmailTemplateDelete => 'テンプレートを削除';

  @override
  String get boEmailTemplateDeleteBody =>
      'このテンプレートを使用しているデバイスは、デフォルトテンプレートに戻ります。';

  @override
  String get boEmailTemplateRequired => '名前と件名を入力してください';

  @override
  String get boEmailHistoryEmpty => '送信履歴はまだありません。';

  @override
  String get boEmailHistoryAll => 'すべて';

  @override
  String get boEmailHistoryEveryone => '全員';

  @override
  String get boEmailStatusSent => '送信済み';

  @override
  String get boEmailStatusSending => '送信中';

  @override
  String boEmailStatusRetrying(int attempt) {
    return '再試行中（$attempt）';
  }

  @override
  String get boEmailStatusFailed => '失敗';

  @override
  String boEmailTo(String name) {
    return '$name宛て';
  }

  @override
  String get boEmailResend => '再送信';

  @override
  String get boEmailResent => '再送信中';

  @override
  String get boEmailForget => '履歴から削除';

  @override
  String get boEmailLoadMore => 'さらに読み込む';

  @override
  String get boEmailUnknownBook => '削除されたブック';

  @override
  String get boEmailSendNoServer => 'このサーバーにはまだメールサーバーが設定されていません。';

  @override
  String get boEmailSendAskAdmin => '管理者に追加を依頼してください。';

  @override
  String get boEmailSendNoDevices => 'このブックの送信先デバイスを追加してください。';

  @override
  String get boEmailSendOptions => 'オプション';

  @override
  String get boEmailSendFormatEach => '各デバイスの設定';

  @override
  String get boEmailSendServer => 'メールサーバー';

  @override
  String get boEmailSendButton => '送信';

  @override
  String boEmailSendGets(String format, String size) {
    return '$format · $sizeを受信';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return '$formatがないため$gotを受信';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindleはメールでの$format受信に対応していません';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size（Kindleの上限50MBを超過）';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size（Gmailの上限25MBを超過）';
  }

  @override
  String get boEmailSendTextOnly => 'テキストのみのEPUBを受信（ナレーション除外）';

  @override
  String boEmailSendNarrated(String size) {
    return 'ナレーション付きコピーを受信 · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return '$server経由で送信中';
  }

  @override
  String boEmailSendAccepted(String server) {
    return '$server経由で送信済み';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return '送信できませんでした: $error';
  }

  @override
  String get boEmailSendStillGoing => '送信を続けています。完了すると通知が届きます。';

  @override
  String get boEmailKindleOriginal =>
      'Kindleはナレーション付きコピーを受信できません。テキストのみに設定してください。';

  @override
  String get boEmailNoCopy => 'ナレーションなしのコピーを作成できませんでした。';

  @override
  String get boForgotLink => 'パスワードをお忘れですか？';

  @override
  String get boForgotTitle => 'パスワードをリセット';

  @override
  String get boForgotBody =>
      'アカウントに登録されているメールアドレスを入力すると、新しいパスワードを設定するためのリンクがサーバーから送信されます。';

  @override
  String get boForgotSend => 'リンクを送信';

  @override
  String get boForgotSent =>
      'そのメールアドレスがアカウントに登録されている場合、リンクが送信されます。リンクを開いて新しいパスワードを設定してから、ここでログインしてください。';

  @override
  String get boForgotNotSetUp =>
      'このサーバーはメール送信が設定されていません。サーバーの管理者にパスワードリンクを依頼してください。';

  @override
  String get boForgotTooMany => '試行回数が多すぎます。しばらく待ってからもう一度お試しください。';

  @override
  String get boActivityTitle => '読書アクティビティ';

  @override
  String get boActivityPrivate => '読書アクティビティを非公開にしています';

  @override
  String get boActivitySharesSummary => '概要を共有しています。あなたが閲覧すると相手に表示されます。';

  @override
  String get boActivitySharesDetails => 'ブックを含む詳細を共有しています。あなたが閲覧すると相手に表示されます。';

  @override
  String get boActivityNotice => 'あなたがこれを閲覧したことがこのユーザーに表示されます。';

  @override
  String get boActivityNowPrivate => 'このユーザーは読書アクティビティの共有を停止しました。';

  @override
  String get boActivityLoadFailed => '読書アクティビティを読み込めませんでした。';

  @override
  String get boActivityEmpty => 'この期間の読書記録はありません';

  @override
  String get boActivityReadingTime => '読書時間';

  @override
  String get boActivitySessions => 'セッション';

  @override
  String get boActivityActiveDays => 'アクティブ日数';

  @override
  String get boActivityStarted => '開始したブック';

  @override
  String get boActivityFinished => '読み終えたブック';

  @override
  String get boActivityTrend => '日別の読書';

  @override
  String get boActivitySources => '使用した環境';

  @override
  String get boActivityFormats => '形式';

  @override
  String get boActivityGenres => 'ジャンル';

  @override
  String get boActivityTopBooks => 'よく読んだブック';

  @override
  String get boActivityRecentBooks => '最近読んだブック';

  @override
  String get boActivityTopAuthors => 'トップ著者';

  @override
  String get boActivityTopGenres => 'トップジャンル';

  @override
  String get boActivityTopSeries => 'よく読むシリーズ';

  @override
  String get boActivityTopNarrators => 'トップナレーター';

  @override
  String get boActivityUntitled => 'タイトル未設定のブック';

  @override
  String get boActivitySourceWeb => 'Webリーダー';

  @override
  String get boActivitySourceIos => 'iOSアプリ';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'Androidアプリ';

  @override
  String get boActivitySourceManual => '手動';

  @override
  String get boActivitySourceUnknown => '不明';

  @override
  String get boActivityGenreSciFi => 'SF';

  @override
  String get boActivityGenreFantasy => 'ファンタジー';

  @override
  String get boActivityGenreMystery => 'ミステリー・スリラー';

  @override
  String get boActivityGenreRomance => 'ロマンス';

  @override
  String get boActivityGenreHorror => 'ホラー';

  @override
  String get boActivityGenreHistory => '歴史・伝記';

  @override
  String get boActivityGenreScience => '科学・テクノロジー';

  @override
  String get boActivityGenreBusiness => 'ビジネス・経済';

  @override
  String get boActivityGenreSelf => '自己啓発';

  @override
  String get boActivityGenreSociety => '社会・文化';

  @override
  String get boActivityGenreChildren => '児童書・ヤングアダルト';

  @override
  String get boActivityGenreComics => 'コミック・グラフィックノベル';

  @override
  String get boActivityGenrePoetry => '詩';

  @override
  String get boActivityGenreOther => 'その他';

  @override
  String boActivityDays(int count) {
    return '$count日';
  }

  @override
  String boActivityMinutes(int count) {
    return '$count分';
  }

  @override
  String boActivityHours(double count) {
    return '$count時間';
  }

  @override
  String get loginBoKeyOrLink => 'APIキーまたはマジックリンク';

  @override
  String get loginBoKeyOrLinkDescription =>
      'BookOrbitのAPIキーやマジックリンクでログインするか、パスワードリンクを貼り付けてパスワードを設定します。';

  @override
  String get boPermLibraryMergeBooks => 'ブックの統合とリンク';

  @override
  String get boPermLibraryGenerateReadAloud => '同時朗読ブックの生成';

  @override
  String get boPermLibraryGenerateStoryGuide => 'Build story guides';

  @override
  String get boPermDiscoverExternal => 'Discover books beyond the library';

  @override
  String get boPermApiKeys => 'APIキーの作成';

  @override
  String get boAdminApiKeysSubtitle => 'このサーバーでキーを許可し、有効期限の上限を設定します';

  @override
  String get boAccountApiKeysSubtitle => 'パスワードなしでログインできるキーです';

  @override
  String get boAccountKeySession => 'APIキーでログイン中';

  @override
  String get boAccountKeySessionSubtitle =>
      'パスワードやキーを変更するには、先にパスワードでのログインが必要です';

  @override
  String get boAccountKeyReadOnly => 'このキーは読み取り専用のため、操作内容はサーバーに保存されません';

  @override
  String get boUserApiKeysSubtitle => 'このユーザーがAbsorbにログインするためのキーを発行、または失効させます';

  @override
  String get boApiKeysTitle => 'APIキー';

  @override
  String boApiKeysForUser(String name) {
    return '$nameのAPIキー';
  }

  @override
  String get boApiKeysIntro =>
      'キーを使うと、スクリプトや別のAbsorbからパスワードなしでログインできます。キーの権限はあなたの権限を超えず、さらに制限することもできます。';

  @override
  String boApiKeysIntroAdmin(String name) {
    return 'キーを使うと、$nameがパスワードなしでログインできます。キーの権限はそのユーザーの権限を超えず、そのユーザーとして実行されます。';
  }

  @override
  String get boApiKeysDisabled => 'このサーバーではAPIキーが無効になっています';

  @override
  String get boApiKeysNoPermission =>
      'お使いのアカウントにはAPIキーを作成する権限がありません。管理者が権限を付与するか、代わりにキーを発行できます。';

  @override
  String boApiKeysLimit(int count) {
    return '1人あたり有効なキーは最大$count個までです。新しく作成するにはいずれかを失効させてください。';
  }

  @override
  String get boApiKeysEmpty => 'APIキーはまだありません';

  @override
  String get boApiKeyCreate => '新しいキー';

  @override
  String get boApiKeyIssue => 'キーを発行';

  @override
  String boApiKeyIssueFor(String name) {
    return '$nameのキーを発行';
  }

  @override
  String get boApiKeyCreateHint => 'キーは作成直後に一度だけ表示されます。';

  @override
  String get boApiKeyName => '名前';

  @override
  String get boApiKeyNameHint => 'このキーの用途は？';

  @override
  String get boApiKeyAccess => 'アクセス権';

  @override
  String get boApiKeyAccessRead => '読み取り';

  @override
  String get boApiKeyAccessWrite => '読み取りと書き込み';

  @override
  String get boApiKeyAccessReadHint =>
      '閲覧のみ可能で変更はできません。読み取り専用キーではAbsorbは進捗を保存できません。';

  @override
  String get boApiKeyAccessWriteHint => 'Absorbが進捗、ブックマーク、設定を保存するために必要です。';

  @override
  String get boApiKeyExpires => '有効期限';

  @override
  String get boApiKeyExpiryNever => '無期限';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count日';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return 'このサーバーではキーの有効期限が最大$count日に制限されています。';
  }

  @override
  String get boApiKeyAdmin => '管理者アクセス';

  @override
  String get boApiKeyAdminHint => '管理者と同じすべての操作が可能になります。ライブラリ単位の制限はできません。';

  @override
  String get boApiKeyPermissions => '権限';

  @override
  String get boApiKeyPermissionsHint =>
      'キーに許可する操作を選択します。何も選択しない場合でも、ライブラリと個人データの読み取りは可能です。';

  @override
  String get boApiKeyAdminHasAll => '管理者キーにはすべての権限が付与されます。';

  @override
  String get boApiKeyNoGrantable => 'このアカウントにはキーに付与できる権限がありません。';

  @override
  String get boApiKeyLibraries => 'ライブラリ';

  @override
  String get boApiKeyAllLibraries => 'すべてのライブラリ';

  @override
  String get boApiKeyRename => '名前を変更';

  @override
  String get boApiKeyRegenerate => '再生成';

  @override
  String get boApiKeyRegenerateTitle => 'このキーを再生成しますか？';

  @override
  String boApiKeyRegenerateBody(String name) {
    return '「$name」に新しいシークレットが発行され、古いものは即座に無効になります。古いキーを使用している環境はすべて更新する必要があります。';
  }

  @override
  String get boApiKeyRevoke => '失効させる';

  @override
  String get boApiKeyRevokeTitle => 'このキーを失効させますか？';

  @override
  String boApiKeyRevokeBody(String name) {
    return '「$name」は即座に使用できなくなり、このキーでログインしているデバイスはすべてログアウトされます。';
  }

  @override
  String get boApiKeyRevoked => 'キーを失効させました';

  @override
  String get boApiKeyRevokeAll => 'すべて失効させる';

  @override
  String get boApiKeyRevokeAllTitle => 'すべてのキーを失効させますか？';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return '$count個のキーが即座に使用できなくなり、これらのキーでログインしているデバイスはすべてログアウトされます。';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return '$count個のキーを失効させました';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return '$dateに失効';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return '$dateに期限切れ';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return 'まもなく期限切れ（$date）';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return '有効期限: $date';
  }

  @override
  String get boApiKeyNeverExpires => '無期限';

  @override
  String get boApiKeyNeverUsed => '未使用';

  @override
  String boApiKeyLastUsed(String date) {
    return '最終使用: $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return '最終使用: $date（$ip）';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return '$namesのみ';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return '発行者: $name';
  }

  @override
  String get boApiKeyAdminBadge => '管理者';

  @override
  String get boApiKeyExpiringBadge => '間もなく期限切れ';

  @override
  String get boApiKeyExpiredBadge => '期限切れ';

  @override
  String get boApiKeyRevokedBadge => '失効済み';

  @override
  String get boApiKeyRevealHint => '今すぐコピーするか、別のデバイスに送信してください。再表示はできません。';

  @override
  String get boApiKeyCopy => 'キーをコピー';

  @override
  String get boApiKeyCopied => 'キーをコピーしました';

  @override
  String get boApiKeySignInElsewhere => '別のデバイスでログイン';

  @override
  String get boApiKeyRevealWarning => 'キーが表示されるのはこの一度きりです。紛失した場合は再生成してください。';

  @override
  String boApiKeyShareDescription(String username) {
    return '別のデバイスでこのリンクを開くかQRコードをスキャンすると、このキーを使って$usernameとしてAbsorbにログインできます。';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return 'このリンクを知っている人は誰でも、失効するまでキー「$name」を使用できます。';
  }

  @override
  String get boApiKeyErrorExpiryCap => '指定された有効期間はサーバーの上限を超えています';

  @override
  String get boApiKeyErrorOwner => 'このアカウントは現在キーを保持できません: 停止されているか、作成権限がありません';

  @override
  String get boApiKeyErrorAdminLibraries => '管理者キーはライブラリごとに制限できません';

  @override
  String get boApiKeyErrorScope => 'キーが所有者の権限を超える範囲を要求しました';

  @override
  String get boApiKeyErrorKeySession => 'キーでログインしたセッションからはキーを管理できません';

  @override
  String get boPasswordSessionTitle => '続行するにはログイン';

  @override
  String get boPasswordSessionBody =>
      'BookOrbitではAPIキーでこの操作を行えません。一度ログインすると、次回以降のためにAbsorbが保持します。';

  @override
  String get boPasswordSessionSignIn => 'ログイン';

  @override
  String boPasswordSessionWith(String provider) {
    return '$providerでログイン';
  }

  @override
  String get boPasswordSessionWrongPassword => 'パスワードが正しくありません';

  @override
  String get boPasswordSessionOtherAccount => '別のアカウントです';

  @override
  String get boPasswordSessionFailed => 'ログインできませんでした';

  @override
  String get boPasswordSessionNoMethods =>
      'このサーバーにはログインできるパスワードまたはシングルサインオンが設定されていません';

  @override
  String get boPasswordSessionUsed => 'パスワードでのログインを使用中';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return '$providerでのログインを使用中';
  }

  @override
  String get boPasswordSessionNeeded => 'パスワードでのログインが必要です';

  @override
  String get coverNotSavedYet => 'このカバーを使用するには「保存」をタップします';

  @override
  String get boApiKeySettingsSaved => 'APIキー設定を保存しました';

  @override
  String get boApiKeySettingsIntro => 'これらの設定はサーバー上のすべてのキーに適用されます。';

  @override
  String get boApiKeySettingsEnabled => 'APIキーを許可';

  @override
  String get boApiKeySettingsEnabledHint =>
      'オフにすると、既存のキーを失効させずにすべてのキーを無効化し、新規作成も停止します';

  @override
  String get boApiKeySettingsMaxLifetime => '最長有効期間';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      '新規作成および再生成されたキーはこの期間を超えられません。既存のキーの有効期限はそのまま維持されます。';

  @override
  String get boApiKeySettingsNoLimit => '制限なし';

  @override
  String get boApiKeySettingsCustom => 'その他';

  @override
  String get boApiKeySettingsCustomDays => '日数';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return '1〜$max日';
  }

  @override
  String get boUserKeyLink => 'APIキー付きログインリンク';

  @override
  String get boUserKeyLinkSubtitle =>
      'このユーザーが持つすべての権限を含むキーを作成し、AbsorbにログインするためのQRコードを表示します';

  @override
  String get boApiKeyLinkName => 'Absorbログイン';

  @override
  String boApiKeyLinkFor(String name) {
    return '$nameのログインリンク';
  }

  @override
  String get tvSignInTitle => 'スマートフォンからログイン';

  @override
  String get tvSignInStep1 => 'スマートフォンのカメラをこのコードに向けます';

  @override
  String get tvSignInStep2 => '「Absorbで開く」をタップし、「テレビにログイン」をタップします';

  @override
  String get tvSignInNeedsPhone =>
      'スマートフォン版のAbsorbでログインしており、このテレビと同じWi-Fiに接続している必要があります。';

  @override
  String get tvSignInHere => '代わりにテレビでログイン';

  @override
  String get tvSignInNoNetwork =>
      'このテレビはネットワークに接続されていません。スマートフォンからログインするにはWi-Fiに接続してください。';

  @override
  String get tvSignInRetry => '再試行';

  @override
  String get tvHomeEmpty => '続きから再生する項目はまだありません。ライブラリまたは検索で見つけると、ここに表示されます。';

  @override
  String get signInTvTitle => 'TVにログイン';

  @override
  String get signInTvKeyNote =>
      'TVにはAbsorb TVという名前の専用APIキーが発行されます。後からAPIキー設定で削除できます。';

  @override
  String get signInTvPasswordNote =>
      'TVにログインするにはパスワードを入力してください。パスワードはTVに直接送信され、このデバイスには保存されません。';

  @override
  String get signInTvSameKeyNote =>
      'The TV signs in with the same key as this phone.';

  @override
  String get signInTvButton => 'TVにログイン';

  @override
  String get signInTvDone => 'TVにログインしました';

  @override
  String get signInTvNotSignedIn => '先にこのデバイスでログインしてから、TVのコードをもう一度スキャンしてください。';

  @override
  String get signInTvRefused => 'TVがリクエストを拒否しました。TVのコードをもう一度スキャンしてください。';

  @override
  String get signInTvBusy => 'TVはすでにログイン処理中です';

  @override
  String get signInTvNoAnswer => 'TVから応答がありませんでした';

  @override
  String get signInTvUnreachable =>
      'TVに接続できません。このデバイスが同じWi-Fiに接続されているか確認してください。';

  @override
  String get signInTvFailed => 'TVでログインできませんでした';

  @override
  String get signInTvKeyFailed => 'TV用のキーを作成できませんでした';

  @override
  String get signInTvKeyName => 'Absorb TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server（$username）';
  }

  @override
  String get tvHome => 'ホーム';

  @override
  String get tvLibrary => 'ライブラリ';

  @override
  String get tvSearch => '検索';

  @override
  String get tvLibraries => 'ライブラリ';

  @override
  String get tvSortAdded => '最近の追加';

  @override
  String get tvSortTitle => 'タイトル';

  @override
  String get tvSortAuthor => '著者';

  @override
  String get tvSortListened => '最近の再生';

  @override
  String get tvNothingHere => '何もありません';

  @override
  String get tvSearchHint => 'このライブラリを検索';

  @override
  String get tvPlay => '再生';

  @override
  String get tvContinue => '続きから再生';

  @override
  String get tvNoAudio => '音声なし';

  @override
  String get tvSignedInAs => 'ログイン済み';

  @override
  String get tvSignOut => 'ログアウト';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count冊',
      one: '1冊',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => '決定ボタン長押しで開く';

  @override
  String get tvStartOver => '最初から再生';

  @override
  String get tvFinished => '再生済み';

  @override
  String tvNarratedBy(String name) {
    return 'ナレーター: $name';
  }

  @override
  String tvTimeLeft(String time) {
    return '残り$time';
  }

  @override
  String get tvNightMode => 'ナイトモード';

  @override
  String get tvAccounts => 'アカウント';

  @override
  String get tvLayoutHint => '決定ボタンを長押ししてボタンをつかみ、上下で移動してから決定ボタンを押して配置します';

  @override
  String get tvRead => '読む';

  @override
  String get tvOpenInReader => 'Open in reader';

  @override
  String get tvRefreshed => 'サーバーと同期済みです';

  @override
  String get tvStop => '停止';

  @override
  String tvSignOutQuestion(String name) {
    return 'このTVから$nameをログアウトしますか？';
  }

  @override
  String get tvBooks => 'ブック';

  @override
  String get tvLists => 'リスト';

  @override
  String get tvMoreInSeries => '同じシリーズのブック';

  @override
  String get tvPlayback => '再生';

  @override
  String tvSkipBack(int seconds) {
    return '$seconds秒戻す';
  }

  @override
  String tvSkipForward(int seconds) {
    return '$seconds秒送る';
  }

  @override
  String get tvSleep => 'スリープ';

  @override
  String get tvRewindOff => '再開時に巻き戻さない';

  @override
  String get tvAutoSleepOn => '自動スリープタイマー: オン';

  @override
  String get tvAutoSleepOff => '自動スリープタイマー: オフ';

  @override
  String get tvAutoNightOff => 'スリープタイマー連動ナイトモード: オフ';

  @override
  String get tvAutoNightHint => 'スリープタイマーの動作中、リモコンをこの時間操作しないとナイトモードになります。';

  @override
  String tvDefaultSpeed(String speed) {
    return '新しいブックの再生速度: ${speed}x';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return '再開時に$seconds秒巻き戻し';
  }

  @override
  String tvSleepDefault(int minutes) {
    return 'スリープタイマー: $minutes分';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return '開始: $time';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return '終了: $time';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return '$minutes分後にナイトモード';
  }

  @override
  String get tvLoginTitle => 'このTVでログイン';

  @override
  String get tvLoginServerHint => 'サーバーアドレス（例: 192.168.1.10:13378）';

  @override
  String get tvLoginUsername => 'ユーザー名';

  @override
  String get tvLoginFillIn => 'サーバーアドレスとユーザー名を入力してください';

  @override
  String tvPodcastCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件のポッドキャスト',
      one: '1件のポッドキャスト',
    );
    return '$_temp0';
  }

  @override
  String get tvPodcastDetails => 'ポッドキャストの詳細';

  @override
  String get settingsGroupSpeed => '再生速度';

  @override
  String get settingsGroupSkipping => 'スキップ';

  @override
  String get settingsGroupRewind => '再開時の巻き戻し';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x、$back秒巻き戻し、$forward秒早送り';
  }

  @override
  String get settingsGroupApp => 'アプリ';

  @override
  String get settingsGroupLook => '外観';

  @override
  String get settingsGroupColor => 'カラー';

  @override
  String get settingsGroupCoversAndText => 'カバーとテキスト';

  @override
  String get settingsGroupGoals => '目標';

  @override
  String get settingsGroupCharts => 'グラフ';

  @override
  String get settingsGroupPlayer => 'プレイヤー';

  @override
  String get settingsGroupQueue => '再生キュー';

  @override
  String get settingsGroupLockScreen => '通知とロック画面';

  @override
  String get settingsGroupSorting => '並べ替え';

  @override
  String get settingsGroupSleepTriggers => 'シェイクとボタン';

  @override
  String get settingsGroupSleepEnd => 'タイマー終了時';

  @override
  String get settingsGroupSleepSchedule => 'スケジュール';

  @override
  String get settingsGroupDownloading => 'ダウンロード';

  @override
  String get settingsGroupAutoDownloads => '自動ダウンロード';

  @override
  String get settingsGroupStorage => 'ストレージ';

  @override
  String get settingsGroupBrowsing => 'ブラウズ';

  @override
  String get settingsGroupBadges => 'バッジとボタン';

  @override
  String get settingsGroupLibraries => 'ライブラリ';

  @override
  String get settingsGroupHelp => 'ヘルプ';

  @override
  String get settingsGroupContact => 'お問い合わせ';

  @override
  String get settingsGroupLogs => 'ログ';

  @override
  String get settingsGroupConnection => '接続';

  @override
  String get settingsGroupTools => 'ツール';

  @override
  String get trueCoverColorsLabel => 'カバー本来の色';

  @override
  String get trueCoverColorsSubtitle => '色を和らげず、各ブックのカバーに近い色を使用します';

  @override
  String get sectionGeneral => '一般';

  @override
  String get settingsGroupGlow => 'グロー';

  @override
  String get settingsGroupStyle => 'スタイル';

  @override
  String get settingsGroupPlayerCard => 'プレイヤーカード';

  @override
  String get settingsClassicWording => 'クラシックな表記';

  @override
  String get settingsClassicWordingOnSubtitle =>
      '「Play」「Now Playing」「Finished」を使用';

  @override
  String get settingsClassicWordingOffSubtitle =>
      '「Absorb」「Absorbing」「Absorb完了」を使用';

  @override
  String get settingsLockRotation => '画面の回転をロック';

  @override
  String get settingsLockRotationOnSubtitle => '画面を縦向きに固定します';

  @override
  String get settingsLockRotationOffSubtitle => 'デバイスの向きに合わせて画面が回転します';

  @override
  String get settingsDuckInterruptions => '短い割り込み時は音量を下げる';

  @override
  String get settingsDuckInterruptionsOnSubtitle => '通知や音声案内では一時停止せずに音量を下げます';

  @override
  String get settingsDuckInterruptionsOffSubtitle => '通知や音声案内で再生を一時停止します';

  @override
  String get settingsAutoDownloadSeries => 'シリーズの自動ダウンロード';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle =>
      'シリーズのブックを再生すると、次のブックをダウンロードした状態に保ちます';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle =>
      'シリーズのメニューから手動でシリーズのダウンロードをオンにします';

  @override
  String get settingsAutoDownloadShows => 'Auto-download podcasts';

  @override
  String get settingsAutoDownloadShowsOnSubtitle =>
      'Starting an episode keeps that podcast\'s next episodes downloaded';

  @override
  String get settingsAutoDownloadShowsOffSubtitle =>
      'Turn on downloads yourself from each podcast\'s episode list';

  @override
  String get backgroundLabel => '背景';

  @override
  String get expressiveShapesLabel => 'Expressiveシェイプ';

  @override
  String get expressiveShapesOnSubtitle => '押すと縮む丸みのあるシェイプ';

  @override
  String get expressiveShapesOffSubtitle => '標準のボタンとシェイプ';

  @override
  String get backgroundPlain => '無地';

  @override
  String get glowStrengthLabel => 'グローの強さ';

  @override
  String get appColorLabel => 'アプリのカラー';

  @override
  String get appColorSoftCover => 'ソフトカバー';

  @override
  String get appColorTrueCover => 'トゥルーカバー';

  @override
  String get appColorMine => 'マイカラー';

  @override
  String get appColorSoftCoverDescription => '再生中のブックのカバーに合わせた落ち着いた色にします';

  @override
  String get appColorTrueCoverDescription => '再生中のブックのカバー本来の色に近い色にします';

  @override
  String get appColorMineDescription => '再生中のブックに関係なく、選んだ1色を使用します';

  @override
  String get appColorCover => 'カバー';

  @override
  String get appColorCoverDescription =>
      '再生中のブックのカバーに合わせます。トーナルの強さで色の反映度合いを調整します';

  @override
  String get bookDockJoinTitle => '新しいブックですか、既存のブックですか？';

  @override
  String get bookDockJoinHint =>
      '既存のブックに追加すると、このファイルは別フォーマットとしてそのブックのフォルダに配置されます。';

  @override
  String get bookDockJoinNewBook => '新しいブックとして追加';

  @override
  String get bookDockJoinSameIsbn => '同じISBN';

  @override
  String get bookDockJoinSameTitle => '同じタイトルと著者';

  @override
  String get bookDockJoinLooksSame => '同じブックの可能性があります';

  @override
  String bookDockJoinSearch(String library) {
    return '$libraryを検索';
  }

  @override
  String get bookDockJoinSearchFailed => 'このライブラリを検索できませんでした';

  @override
  String get bookDockJoinNoMatch => '一致するブックがありません';

  @override
  String bookDockJoined(String title) {
    return '$titleに別フォーマットとして追加しました';
  }

  @override
  String get breqHoldForReview => '確認のため保留';

  @override
  String get breqHoldForReviewHint => '直接ライブラリに追加せず、確認待ちにします';

  @override
  String get breqGrabbedHeld => 'ダウンロードを開始しました。確認待ちになります';

  @override
  String get boSettingsSaved => '設定を保存しました';

  @override
  String get boDestinationNone => 'なし';

  @override
  String get boDestinationPick => 'ライブラリを選択';

  @override
  String get boReqSettingsTitle => 'リクエスト設定';

  @override
  String get boReqSettingsSubtitle => 'ダウンロード、確認、リクエストの保存先';

  @override
  String get boReqAutoSection => '確認なしでダウンロード';

  @override
  String get boReqAutoGrab => '確認なしでダウンロード';

  @override
  String get boReqAutoGrabHint =>
      '承認されたリクエストは、手動で選択しなくてもBookOrbitが見つけた最適なリリースを自動でダウンロードします';

  @override
  String boReqAutoGrabScore(int score) {
    return 'ダウンロードする最低スコア: $score';
  }

  @override
  String get boReqAutoRetry => '失敗時に次のリリースを試す';

  @override
  String boReqAttempts(int count) {
    return '各リクエストの試行回数: $count';
  }

  @override
  String get boReqSearchSection => '再検索';

  @override
  String get boReqAutoSearch => '見つからない場合は検索を続ける';

  @override
  String get boReqAutoSearchHint => '「確認なしでダウンロード」がオンの場合のみ機能します';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間ごとに再検索',
      one: '1時間ごとに再検索',
    );
    return '$_temp0';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日後に検索を停止',
      one: '1日後に検索を停止',
    );
    return '$_temp0';
  }

  @override
  String get boReqVerifySection => 'ダウンロードの確認';

  @override
  String get boReqVerify => 'ダウンロード内容とリクエストを照合';

  @override
  String get boReqVerifyHint => '一致度が低い場合はライブラリに追加されず、Book Dockで待機します';

  @override
  String boReqVerifyThreshold(int percent) {
    return '追加に必要な一致度: $percent%';
  }

  @override
  String get boReqFormatsSection => '複数フォーマットのダウンロード';

  @override
  String get boReqFormatsAll => 'すべてのフォーマットを保持';

  @override
  String get boReqFormatsPreferred => '優先フォーマットのみ保持';

  @override
  String get boReqDestSection => 'リクエストの保存先';

  @override
  String get boReqDestHint => 'リクエストにライブラリが指定されていない場合に使用します';

  @override
  String get boReqDestEbooks => '電子書籍';

  @override
  String get boReqDestAudiobooks => 'オーディオブック';

  @override
  String get boReqProfilesNote => 'リリースプロファイルはBookOrbitのWebページで設定します。';

  @override
  String get boDockSettingsTitle => 'Book Dock設定';

  @override
  String get boDockSettingsSubtitle => 'Book Dockにファイルが届いたときの処理';

  @override
  String get boDockPaused => 'Book Dockを一時停止';

  @override
  String get boDockPausedHint => 'オフにするまでファイルの取り込みと追加を停止します';

  @override
  String get boDockFolder => 'サーバー上のフォルダ';

  @override
  String get boDockLookUp => 'オンラインで詳細を検索';

  @override
  String get boDockLookUpHint => 'ファイルの到着時に詳細情報を検索します';

  @override
  String get boDockAutoSection => '確認なしでライブラリに追加';

  @override
  String get boDockAutoFile => '一致度の高いファイルを確認なしで追加';

  @override
  String get boDockAutoFileHint => 'オフの場合、すべてのファイルは追加するまでBook Dockで待機します';

  @override
  String boDockAutoThreshold(int percent) {
    return '必要な一致度: $percent%';
  }

  @override
  String get boDockAutoLibrary => '保存先がないファイルのライブラリ';

  @override
  String get boDockAutoLibraryNone => 'なし（確認待ちにする）';

  @override
  String get boDockModeSection => '使用する詳細情報';

  @override
  String get boDockModeSafe => '見つかった詳細を優先し、不足分はファイルの情報を使用';

  @override
  String get boDockModeFound => 'オンラインで見つかった詳細のみ';

  @override
  String get boDockModeFile => 'ファイル自身の詳細のみ';

  @override
  String get boDockModeFileHint => '一致度にかかわらず、準備のできたファイルをすべて追加します';

  @override
  String get boDockUnsortedSection => 'ライブラリ未指定のファイル';

  @override
  String get boDockAutoJoin => '一致するブックに追加';

  @override
  String get boDockAutoJoinHint =>
      'ISBN、ASIN、またはプロバイダーIDが一致する場合のみ対象になります。タイトルと著者だけでは一致とみなしません。';

  @override
  String get boDockKeepOriginal => '元のファイルを保持';

  @override
  String get boDockKeepOriginalHint =>
      'ダウンロードクライアントが共有を続けられるよう、Book Dockのフォルダにファイルを残します';

  @override
  String get upcomingReleasesBulkRescanDates => '日付を再スキャン';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件の日付を確認',
      one: '1件の日付を確認',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return '$count件が失敗';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => 'リリース予定に追加';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count件をリリース予定に追加しました',
      one: '1件をリリース予定に追加しました',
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
  String get deleteFinishedElsewhere => '他で完了した場合も';

  @override
  String get deleteFinishedElsewhereSubtitle => 'ウェブや他のデバイスで完了したダウンロードを削除します';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '他で完了した$count件のダウンロードを削除しました',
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
