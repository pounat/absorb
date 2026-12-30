// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get appTitle => 'A B S O R B';

  @override
  String get audnextServerHint => '填写 HTTPS 站点地址，无需加 /abs。';

  @override
  String get audnextTelegram => 'Telegram 绑定码';

  @override
  String get audnextTelegramHint => '请输入站点机器人私聊提供的 12 位绑定码。';

  @override
  String get audnextVerify => '站点需要极验验证';

  @override
  String get audnextVerifyError => '验证已取消或过期，请重试。';

  @override
  String get audnextConflict => '保存哪个收听位置？';

  @override
  String get audnextConflictHint => '两边的听时都会保留。选择站点位置后，本次播放结束前只记听时，不再更新站点进度。';

  @override
  String get audnextThisDevice => '本机位置';

  @override
  String get audnextServerPosition => '站点位置';

  @override
  String get audnextFavoriteTracks => '单集收藏';

  @override
  String get audnextSaveTrack => '收藏单集';

  @override
  String get audnextRemoveTrack => '取消单集收藏';

  @override
  String get audnextNoTracks => '还没有收藏单集';

  @override
  String get audnextOldTrack => '音频版本已更新，请打开专辑重新选择音轨。';

  @override
  String get audnextFavorites => '专辑收藏';

  @override
  String get audnextAddFavorite => '收藏专辑';

  @override
  String get audnextRemoveFavorite => '取消收藏专辑';

  @override
  String get audnextNoPlayback => '站点或当前账号未开放本书的播放权限。';

  @override
  String get audnextCompletionHint => '此操作只更改听完状态，会保留原来的收听位置。';

  @override
  String get audnextInterrupted => '下载中断，点按重试继续下载。';

  @override
  String get audnextCheckDownload => '离线副本暂不可用，请联网播放以重新检查权限。';

  @override
  String get audnextDeviceLimit => '设备名额已满，请先在站点移除不再使用的设备。';

  @override
  String get audnextMembershipEnded => '账号服务期已结束，请前往站点续期。';

  @override
  String get audnextSiteError => '请检查站点的 HTTPS 地址和证书。';

  @override
  String get audnextRevoked => '当前设备已撤销，请重新登录以登记设备。';

  @override
  String get online => '在线';

  @override
  String get offline => '离线';

  @override
  String get stillOffline => '仍处于离线状态。点击重试。';

  @override
  String get retry => '重试';

  @override
  String get listsNone => '没有收藏集或播放列表';

  @override
  String get listsNoneHint => '收藏集和播放列表在你的 Audiobookshelf 服务器上创建，并会显示在这里。';

  @override
  String get listsLoadFailed => '无法加载你的列表';

  @override
  String get listsLoadFailedHint => 'Absorb 无法连接到服务器获取收藏集和播放列表。';

  @override
  String get listsNoneBookOrbit => '没有收藏集或智能范围';

  @override
  String get listsNoneHintBookOrbit => '收藏集和智能范围在你的 BookOrbit 服务器上创建，并会显示在这里。';

  @override
  String get listsLoadFailedHintBookOrbit => 'Absorb 无法连接到服务器获取收藏集和智能范围。';

  @override
  String get cancel => '取消';

  @override
  String get delete => '删除';

  @override
  String get remove => '移除';

  @override
  String get save => '保存';

  @override
  String get done => '完成';

  @override
  String get edit => '编辑';

  @override
  String get search => '搜索';

  @override
  String get apply => '应用';

  @override
  String get enable => '启用';

  @override
  String get clear => '清除';

  @override
  String get off => '关闭';

  @override
  String get disabled => '已禁用';

  @override
  String get later => '稍后';

  @override
  String get whatsNewTitle => 'Absorb 已更新';

  @override
  String whatsNewContent(String version) {
    return '你现在使用的是 $version。';
  }

  @override
  String get whatsNewButton => '查看新内容';

  @override
  String get whatsNewKeepShowing => '每次更新后都显示';

  @override
  String get whatsNewKeepShowingHint => '你可以在设置中重新开启';

  @override
  String get settingsWhatsNew => '更新后显示新内容';

  @override
  String get settingsWhatsNewSubtitle => 'Absorb 更新后，弹窗会链接到发布说明';

  @override
  String get gotIt => '知道了';

  @override
  String get betaLoggingTitle => '日志已开启';

  @override
  String get betaLoggingContent =>
      '由于这是测试版，Absorb 现在会保留日志，以便排查问题。日志只保存在本设备上，除非你分享出去。\n\n你可以在设置的“问题与支持”中发送日志或关闭日志。关闭后，之后的测试版也会保持关闭。';

  @override
  String get preview => '预览';

  @override
  String get or => '或';

  @override
  String get file => '文件';

  @override
  String get more => '更多';

  @override
  String get unknown => '未知';

  @override
  String get untitled => '无标题';

  @override
  String get noThanks => '不了，谢谢';

  @override
  String get stay => '保留';

  @override
  String get homeTitle => '首页';

  @override
  String get continueListening => '继续收听';

  @override
  String get continueReading => '继续阅读';

  @override
  String get continueSeries => '继续收听系列';

  @override
  String get recentlyAdded => '最近添加';

  @override
  String get listenAgain => '重新收听';

  @override
  String get discover => '发现';

  @override
  String get newEpisodes => '最新单集';

  @override
  String get downloads => '下载';

  @override
  String get noDownloadedBooks => '暂无已下载书籍';

  @override
  String get yourLibraryIsEmpty => '您的媒体库空空如也';

  @override
  String get downloadBooksWhileOnline => '在线时下载书籍以离线收听';

  @override
  String get customizeHome => '自定义首页';

  @override
  String get dragToReorderTapEye => '拖动排序，点击眼睛图标显示/隐藏';

  @override
  String get loginTagline => '开始收听之旅';

  @override
  String get loginConnectToServer => '连接到您的服务器';

  @override
  String get loginServerAddress => '服务器地址';

  @override
  String get loginServerHint => 'my.server.com';

  @override
  String get loginServerHelper => '也支持 IP:端口 格式（例如 192.168.1.5:13378）';

  @override
  String get loginCouldNotReachServer => '无法连接到服务器';

  @override
  String get loginAdvanced => '高级';

  @override
  String get loginCustomHttpHeaders => '自定义 HTTP 请求头';

  @override
  String get loginCustomHeadersDescription =>
      '用于需要额外请求头的 Cloudflare 隧道或反向代理。请在输入服务器 URL 之前添加请求头。';

  @override
  String get loginHeaderName => '请求头名称';

  @override
  String get loginHeaderValue => '值';

  @override
  String get loginAddHeader => '添加请求头';

  @override
  String get loginSelfSignedCertificates => '自签名证书';

  @override
  String get loginTrustAllCertificates => '信任所有证书（用于自签名/自定义 CA 配置）';

  @override
  String get loginApiKey => 'API 密钥';

  @override
  String get loginApiKeyDescription =>
      '使用管理员生成的 API 密钥代替用户名/密码。当账号的令牌刷新失败时很有用。';

  @override
  String get loginWaitingForSso => '正在等待单点登录(SSO)...';

  @override
  String get loginRedirectUri => '重定向 URI: audiobookshelf://oauth';

  @override
  String get loginOrSignInManually => '或手动登录';

  @override
  String get loginUsername => '用户名';

  @override
  String get loginUsernameRequired => '请输入用户名';

  @override
  String get loginPassword => '密码';

  @override
  String get loginSignIn => '登录';

  @override
  String loginSignInAs(String username) {
    return '以 $username 登录？';
  }

  @override
  String get loginSignInToServer => '登录到此服务器？';

  @override
  String loginSignedInAs(String username) {
    return '已登录为 $username';
  }

  @override
  String get adminCreateSetupFile => '共享登录';

  @override
  String adminSetupFileDescription(String username) {
    return '为 $username 创建私密登录链接，只能用于 Absorb。';
  }

  @override
  String get adminSetupFileServerUrl => '新用户将使用的服务器 URL';

  @override
  String get adminSetupFileNoteWithHeaders =>
      '链接中会包含一个专用的 API 密钥和你的自定义请求头，让对方可以连接到服务器。请像对待密码一样对待此链接。';

  @override
  String get adminSetupFileNote => '链接中会包含一个专用的 API 密钥。请像对待密码一样对待此链接。';

  @override
  String get adminSetupFileCreate => '创建链接';

  @override
  String get adminSetupFileSaveTitle => '保存配置文件';

  @override
  String get adminSetupFileKeyError => '无法为此用户创建 API 密钥';

  @override
  String adminSetupFileSaved(String username) {
    return '$username 的配置文件已保存';
  }

  @override
  String adminSetupFileFailed(String error) {
    return '创建登录链接失败：$error';
  }

  @override
  String get setupLinkShareTitle => '共享登录';

  @override
  String setupLinkShareDescription(String username) {
    return '发送此私密链接，或让对方扫描二维码，即可以 $username 的身份登录。';
  }

  @override
  String setupLinkPrivateWarning(String username) {
    return '任何拿到此链接的人都可以以 $username 的身份登录。请像对待密码一样对待它。';
  }

  @override
  String get setupLinkShare => '分享链接';

  @override
  String get setupLinkCopy => '复制链接';

  @override
  String get setupLinkCopied => '登录链接已复制';

  @override
  String get setupLinkSaveFile => '保存配置文件';

  @override
  String get setupLinkQrError => '此配置链接太长，无法生成二维码。请直接分享链接。';

  @override
  String setupLinkShareSubject(String username) {
    return '$username 的 Absorb 登录';
  }

  @override
  String get setupLinkConfirmTitle => '使用此链接登录？';

  @override
  String setupLinkConfirmBody(String server, String username) {
    return '要以 $username 的身份登录 $server 吗？只有在你信任链接发送者时才继续。';
  }

  @override
  String get setupLinkInvalid => '此登录链接无效或不完整';

  @override
  String get setupLinkSigningIn => '正在检查登录链接...';

  @override
  String get loginPlayDownloads => '播放已下载内容';

  @override
  String signedOutDownloadsNote(String username) {
    return '你已退出登录。你在这里收听的内容会在重新登录后同步到 $username。';
  }

  @override
  String get loginPasteLink => '粘贴登录链接';

  @override
  String get loginPasteLinkHelp => '粘贴你收到的完整登录链接。请像对待密码一样对待它。';

  @override
  String get loginFailed => '登录失败';

  @override
  String get loginSsoFailed => '单点登录失败或已取消';

  @override
  String get loginSsoAuthFailed => '单点登录认证失败，请重试。';

  @override
  String get loginRestoreFromBackup => '导入';

  @override
  String get loginInvalidBackupFile => '无效的备份文件';

  @override
  String get loginRestoreBackupTitle => '恢复备份？';

  @override
  String loginRestoreBackupWithAccounts(int count) {
    return '这将恢复所有设置和 $count 个已保存的账户。你将自动登录。';
  }

  @override
  String get loginRestoreBackupNoAccounts => '这将恢复所有设置。此备份中不包含任何账户。';

  @override
  String get loginRestore => '恢复';

  @override
  String loginRestoredAndSignedIn(String username) {
    return '已恢复设置并以 $username 身份登录';
  }

  @override
  String get loginSessionExpired => '设置已恢复。会话已过期 - 请登录以继续。';

  @override
  String get loginSettingsRestored => '设置已恢复';

  @override
  String loginRestoreFailed(String error) {
    return '恢复失败: $error';
  }

  @override
  String get loginSavedAccounts => '已保存账户';

  @override
  String get libraryTitle => '媒体库';

  @override
  String get librarySearchBooksHint => '搜索书籍、系列、作者、旁白...';

  @override
  String get librarySearchShowsHint => '搜索播客和单集...';

  @override
  String get libraryTabLibrary => '媒体库';

  @override
  String get libraryTabSeries => '系列';

  @override
  String get libraryTabAuthors => '作者';

  @override
  String get libraryTabNarrators => '旁白';

  @override
  String get libraryNoBooks => '未找到书籍';

  @override
  String get libraryNoUnfinishedBooks => '没有未听完的书籍';

  @override
  String get libraryNoBooksInProgress => '暂无进行中的书籍';

  @override
  String get libraryNoFinishedBooks => '暂无已完成书籍';

  @override
  String get libraryAllBooksStarted => '所有书籍均已开始';

  @override
  String get libraryNoDownloadedBooks => '暂无已下载书籍';

  @override
  String get libraryNoSeriesFound => '未找到系列';

  @override
  String get libraryNoBooksWithEbooks => '暂无包含电子书的书籍';

  @override
  String get libraryNoBooksMissingMetadata => '没有缺少此元数据的书籍';

  @override
  String get libraryNoItemsMatchingFilter => '没有符合此筛选条件的项目';

  @override
  String libraryNoBooksInGenre(String genre) {
    return '\"$genre\" 中没有找到书籍';
  }

  @override
  String libraryNoBooksWithTag(String tag) {
    return '没有标记为 \"$tag\" 的有声书';
  }

  @override
  String get libraryClearFilter => '清除筛选';

  @override
  String get libraryNoAuthorsFound => '未找到作者';

  @override
  String get libraryNoNarratorsFound => '未找到旁白';

  @override
  String get libraryNoResults => '未找到结果';

  @override
  String get librarySearchBooks => '书籍';

  @override
  String get librarySearchShows => '播客';

  @override
  String get librarySearchEpisodes => '单集';

  @override
  String get librarySearchSeries => '系列';

  @override
  String get librarySearchAuthors => '作者';

  @override
  String get librarySearchTags => '标签';

  @override
  String get librarySearchGenres => '流派';

  @override
  String librarySeriesCount(int count) {
    return '$count 个系列';
  }

  @override
  String libraryAuthorsCount(int count) {
    return '$count 位作者';
  }

  @override
  String libraryNarratorsCount(int count) {
    return '$count 位旁白';
  }

  @override
  String libraryBooksCount(int loaded, int total) {
    return '已加载 $loaded/$total 本书';
  }

  @override
  String get sort => '排序';

  @override
  String get filter => '筛选';

  @override
  String get libraryViewGrid => '网格';

  @override
  String get libraryViewList => '列表';

  @override
  String get filterActive => '筛选 ●';

  @override
  String get name => '名称';

  @override
  String get title => '标题';

  @override
  String get author => '作者';

  @override
  String get dateAdded => '添加日期';

  @override
  String get numberOfBooks => '书籍数量';

  @override
  String get sortTotalDuration => '总时长';

  @override
  String get sortLastBookAdded => '最近添加的书籍';

  @override
  String get sortLastBookUpdated => '最近更新的书籍';

  @override
  String get publishedYear => '出版年份';

  @override
  String get duration => '时长';

  @override
  String get random => '随机';

  @override
  String get collapseSeries => '折叠系列';

  @override
  String get notFinished => '未听完';

  @override
  String get inProgress => '正在收听';

  @override
  String get filterFinished => '已听完';

  @override
  String get notStarted => '未开始';

  @override
  String get downloaded => '已下载';

  @override
  String get hasEbook => '含电子书';

  @override
  String get noEbook => '无电子书';

  @override
  String get hasSupplementaryEbook => '含附带电子书';

  @override
  String get noSupplementaryEbook => '无附带电子书';

  @override
  String get noSeries => '无系列';

  @override
  String get publishedDecade => '出版年代';

  @override
  String get tracks => '音轨';

  @override
  String get noTracks => '无音轨';

  @override
  String get singleTrack => '单音轨';

  @override
  String get multipleTracks => '多音轨';

  @override
  String get abridged => '删节版';

  @override
  String get issues => '问题';

  @override
  String get rssFeedOpen => 'RSS 订阅已开启';

  @override
  String get explicitContent => '含不宜内容';

  @override
  String get missingMetadata => '缺失元数据';

  @override
  String get genre => '分类';

  @override
  String get tag => '标签';

  @override
  String get clearFilter => '清除筛选';

  @override
  String get noGenresFound => '未找到分类';

  @override
  String get noTagsFound => '未找到标签';

  @override
  String get asc => '升序';

  @override
  String get desc => '降序';

  @override
  String get fileSize => '文件大小';

  @override
  String get lastUpdated => '最后更新';

  @override
  String get fileCreated => '文件创建时间';

  @override
  String get lastModified => '最后修改';

  @override
  String get authorFirstLast => '作者（名 姓）';

  @override
  String get authorLastFirst => '作者（姓, 名）';

  @override
  String get progressSort => '进度';

  @override
  String get dateStarted => '开始日期';

  @override
  String get dateFinished => '完成日期';

  @override
  String get episodeCount => '集数';

  @override
  String get sequence => '系列序号';

  @override
  String get absorbingTitle => '正在收听';

  @override
  String get absorbingStop => '停止';

  @override
  String get absorbingManageQueue => '管理队列';

  @override
  String get absorbingPanelPin => '固定在播放器旁边';

  @override
  String get absorbingPanelUnpin => '浮在播放器上方';

  @override
  String get miniPlayer => '迷你播放器';

  @override
  String get fullScreenWindow => '全屏';

  @override
  String get fullScreenLeave => '退出全屏';

  @override
  String get miniPlayerBack => '返回 Absorb';

  @override
  String get desktopAbsorbingQueueHint => '在书籍或单集上使用“添加到收听中”，即可放到这里。项目会按此顺序播放。';

  @override
  String get desktopUnknownAuthor => '未知作者';

  @override
  String get desktopMute => '静音';

  @override
  String get desktopUnmute => '取消静音';

  @override
  String desktopVolumePercent(int percent) {
    return '音量 $percent%';
  }

  @override
  String get desktopReplaceCovers => '替换封面';

  @override
  String get desktopReplaceDetails => '替换详情';

  @override
  String get workspaceAccount => '账户';

  @override
  String get workspaceDeselect => '取消选择';

  @override
  String get workspaceSmallerCovers => '缩小封面';

  @override
  String get workspaceBiggerCovers => '放大封面';

  @override
  String get workspaceKeepSidebarOpen => '保持侧边栏展开';

  @override
  String get workspaceUnpinSidebar => '取消固定侧边栏';

  @override
  String get workspaceSmartScope => '智能范围';

  @override
  String get absorbingDone => '完成';

  @override
  String get absorbingNoDownloadedEpisodes => '暂无已下载剧集';

  @override
  String get absorbingNoDownloadedBooks => '暂无已下载书籍';

  @override
  String get absorbingNothingPlayingYet => '暂无正在播放的内容';

  @override
  String get absorbingNothingAbsorbingYet => '暂无收听中的内容';

  @override
  String get absorbingDownloadEpisodesToListen => '下载单集以离线收听';

  @override
  String get absorbingDownloadBooksToListen => '下载书籍以离线收听';

  @override
  String get absorbingStartEpisodeFromShows => '从播客标签页开始播放剧集';

  @override
  String get absorbingStartBookFromLibrary => '从媒体库标签页开始播放书籍';

  @override
  String get carModeTitle => '车载模式';

  @override
  String get carModeNoBookLoaded => '未加载书籍';

  @override
  String get carModeBookLabel => '书籍';

  @override
  String get carModeChapterLabel => '章节';

  @override
  String get carModeBookmarkDefault => '书签';

  @override
  String get carModeBookmarkAdded => '已添加书签';

  @override
  String get downloadsTitle => '下载';

  @override
  String get downloadsCancelSelection => '取消选择';

  @override
  String get downloadsSelect => '选择';

  @override
  String get downloadsNoDownloads => '暂无下载';

  @override
  String get downloadsDownloading => '下载中';

  @override
  String get downloadsQueued => '排队中';

  @override
  String get downloadsCompleted => '已完成';

  @override
  String get downloadsEbooks => '电子书';

  @override
  String get downloadsWaiting => '等待中...';

  @override
  String get downloadsCancel => '取消';

  @override
  String get downloadsDelete => '删除';

  @override
  String downloadsDeleteCount(int count) {
    return '删除 $count 个下载项？';
  }

  @override
  String get downloadsFreeUpSpace => '释放空间';

  @override
  String get downloadsPickFinished => '已完成';

  @override
  String get downloadsPickUnopened => '一个月内未打开';

  @override
  String get downloadsPickLarge => '超过 500 MB';

  @override
  String get downloadsDeleteContent => '已下载的文件将从本设备中移除。';

  @override
  String downloadsDeletedCount(int count) {
    return '已删除 $count 个下载项';
  }

  @override
  String get downloadsRemoveTitle => '移除下载？';

  @override
  String downloadsRemoveContent(String title) {
    return '从本设备中删除 \"$title\"？';
  }

  @override
  String downloadsRemovedTitle(String title) {
    return '\"$title\" 已移除';
  }

  @override
  String downloadFailedMissingFile(String title) {
    return '无法下载“$title”：服务器上缺少它的某个文件。扫描媒体库可能会解决。';
  }

  @override
  String downloadFailedNoSpace(String title) {
    return '无法下载“$title”：存储空间不足';
  }

  @override
  String downloadFailedPermission(String title) {
    return '无法下载“$title”：请检查设置中的下载位置';
  }

  @override
  String downloadFailedGeneric(String title) {
    return '无法下载“$title”';
  }

  @override
  String downloadsSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get bookmarksTitle => '全部书签';

  @override
  String get bookmarksTabBookmarks => '书签';

  @override
  String get bookmarksTabHighlights => '高亮';

  @override
  String get highlightOpenInBook => '在书中打开';

  @override
  String get bookmarksTabWords => '生词';

  @override
  String get wordsEmpty => '阅读时查询过的词会保存在这里。';

  @override
  String wordsReviewDue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '复习 $count 个词',
      one: '复习 1 个词',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewTitle => '复习生词';

  @override
  String wordsReviewLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 个词',
      one: '还剩 1 个词',
    );
    return '$_temp0';
  }

  @override
  String get wordsReviewDone => '全部复习完了';

  @override
  String get wordsShowMeaning => '显示释义';

  @override
  String get wordsForgot => '忘了';

  @override
  String get wordsGotIt => '记住了';

  @override
  String get wordsSave => '保存生词';

  @override
  String get wordsRemoveFromSaved => '从已保存的生词中移除';

  @override
  String wordsRemoved(String word) {
    return '已移除“$word”';
  }

  @override
  String get highlightDeleteAction => '删除高亮';

  @override
  String get highlightDeleted => '高亮已删除';

  @override
  String highlightsDeleteCount(int count) {
    return '删除 $count 条高亮？';
  }

  @override
  String highlightsDeletedCount(int count) {
    return '已删除 $count 条高亮';
  }

  @override
  String get quoteShareTitle => '分享引文';

  @override
  String get quoteShareAction => '分享';

  @override
  String get quoteShareFailed => '无法生成引文图片';

  @override
  String get quoteShapePortrait => '竖版';

  @override
  String get quoteShapeSquare => '方形';

  @override
  String get quoteShapeStory => '快拍';

  @override
  String get quoteStyleBlur => '模糊';

  @override
  String get quoteStyleDim => '暗化';

  @override
  String get quoteStyleNone => '原始封面';

  @override
  String get quoteTextLight => '浅色文字';

  @override
  String get quoteTextDark => '深色文字';

  @override
  String get quoteFieldTitle => '标题';

  @override
  String get quoteFieldDetail => '详情';

  @override
  String get quoteFieldDetailHint => '作者、章节、页码、说话人';

  @override
  String highlightsMeta(String chapter, String date) {
    return '$chapter · $date';
  }

  @override
  String get bookmarksCancelSelection => '取消选择';

  @override
  String get bookmarksSortedByNewest => '按最新排序';

  @override
  String get bookmarksSortedByPosition => '按位置排序';

  @override
  String get bookmarksSelect => '选择';

  @override
  String get bookmarksNoBookmarks => '暂无书签';

  @override
  String get bookmarksSearchHint => '搜索书签';

  @override
  String get bookmarksNoMatches => '没有符合搜索条件的书签';

  @override
  String batchDownloadQueued(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在下载 $count 本书',
      one: '正在下载 1 本书',
    );
    return '$_temp0';
  }

  @override
  String get batchDownloadNothingNew => '已全部下载';

  @override
  String bookmarksDeleteCount(int count) {
    return '删除 $count 个书签？';
  }

  @override
  String get bookmarksDeleteContent => '此操作无法撤销。';

  @override
  String bookmarksDeletedCount(int count) {
    return '已删除 $count 个书签';
  }

  @override
  String get bookmarksJumpTitle => '跳转到书签？';

  @override
  String bookmarksJumpContent(String title, String position, String bookTitle) {
    return '\"$title\" 位于 $position\n在《$bookTitle》中';
  }

  @override
  String get bookmarksJump => '跳转';

  @override
  String get bookmarksNotConnected => '未连接到服务器';

  @override
  String get bookmarksCouldNotLoad => '无法加载书籍';

  @override
  String bookmarksSelectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get statsTitle => '你的统计';

  @override
  String get statsCouldNotLoad => '无法加载统计数据';

  @override
  String get statsTotalListeningTime => '总收听时长';

  @override
  String get statsHoursUnit => '小时';

  @override
  String get statsMinutesUnit => '分钟';

  @override
  String get statsSecondsUnit => '秒';

  @override
  String statsDaysOfAudio(String days) {
    return '相当于 $days 天的音频';
  }

  @override
  String statsHoursOfAudio(String hours) {
    return '相当于 $hours 小时的音频';
  }

  @override
  String get statsToday => '今日';

  @override
  String get statsThisWeek => '本周';

  @override
  String get statsThisMonth => '本月';

  @override
  String get statsActivity => '活动';

  @override
  String get statsCurrentStreak => '当前连续天数';

  @override
  String get statsBestStreak => '最佳连续天数';

  @override
  String get statsFinished => '已完成';

  @override
  String get statsBooksFinished => '书籍';

  @override
  String get statsEpisodesFinished => '单集';

  @override
  String get statsBooksThisYear => '今年书籍';

  @override
  String get statsEpisodesThisYear => '今年单集';

  @override
  String get statsRemoveFromYearTitle => '从今年列表中移除';

  @override
  String statsRemoveFromYearWithDate(String date, String title) {
    return '服务器上的完成日期仍为 $date。此操作仅将 \"$title\" 从您的 Absorb 年度书单中移除。';
  }

  @override
  String statsRemoveFromYearNoDate(String title) {
    return '完成日期仍保留在服务器上。此操作仅将 \"$title\" 从您的 Absorb 年度书单中移除。';
  }

  @override
  String get statsRemovedFromYear => '已从今年列表中移除';

  @override
  String get statsAddBackToYearTitle => '重新加入今年列表';

  @override
  String statsAddBackToYearBody(String title) {
    return '将 \"$title\" 重新加入您的 Absorb 年度书单？';
  }

  @override
  String get statsAddBack => '重新加入';

  @override
  String get statsAddedBackToYear => '已重新加入今年列表';

  @override
  String get statsHiddenFromYear => '已从今年隐藏';

  @override
  String get statsNothingHidden => '没有隐藏项';

  @override
  String get settingsCustomizeStats => '自定义统计';

  @override
  String get statsGoalTitle => '收听目标';

  @override
  String get statsGoalOff => '关闭';

  @override
  String get statsGoalDaily => '每天';

  @override
  String get statsGoalWeekly => '每周';

  @override
  String get statsGoalMonthly => '每月';

  @override
  String get statsGoalTarget => '目标';

  @override
  String get statsGoalEnterTitle => '设置目标';

  @override
  String get statsGoalEnterTimeHint => '分钟或 h:mm';

  @override
  String statsBooksShort(int count) {
    return '$count 本有声书';
  }

  @override
  String get statsBookChallengeTitle => '阅读挑战';

  @override
  String get statsBookChallengeDesc => '今年待完成的有声书';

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
  String get statsDailyGoal => '每日目标';

  @override
  String get statsWeeklyGoal => '每周目标';

  @override
  String get statsMonthlyGoal => '每月目标';

  @override
  String statsGoalProgress(String done, String target) {
    return '$done / $target';
  }

  @override
  String statsBookChallengeProgress(int done, int target) {
    return '$done / $target 本书';
  }

  @override
  String get statsGoalReached => '已达成目标';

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
  String get statsChartTitle => '收听图表';

  @override
  String get statsChartBar => '柱状图';

  @override
  String get statsChartLine => '折线图';

  @override
  String get statsChartHeatmap => '热力图';

  @override
  String get statsChartDays7 => '7 天';

  @override
  String get statsChartDays30 => '30天';

  @override
  String get statsLast30Days => '过去 30 天';

  @override
  String get statsThisYearTitle => '今年';

  @override
  String get statsSectionsTitle => '板块';

  @override
  String get statsSectionTimePeriods => '时间段';

  @override
  String get statsHeatmapLess => '更少';

  @override
  String get statsHeatmapMore => '更多';

  @override
  String get statsDayOfWeek => '每周日均';

  @override
  String get statsTimeSavedLabel => '倍速节省';

  @override
  String statsTimeSavedSince(String date) {
    return '自 $date 起';
  }

  @override
  String get statsTimeSavedReset => '重置节省时间';

  @override
  String get statsTimeSavedResetConfirm => '节省的时间将从今天起重新开始计算。';

  @override
  String get statsTimeSavedResetDone => '节省时间已重置';

  @override
  String statsOnPaceFor(int count) {
    return '按当前进度可读完 $count 本书';
  }

  @override
  String get statsDaysActive => '活跃天数';

  @override
  String get statsDailyAverage => '日均时长';

  @override
  String get statsLast7Days => '过去7天';

  @override
  String get statsMostListened => '收听最多';

  @override
  String get statsRecentSessions => '最近会话';

  @override
  String get appShellHomeTab => '首页';

  @override
  String get appShellLibraryTab => '媒体库';

  @override
  String get appShellDockTab => 'Dock';

  @override
  String get lpFinishedOnAnotherDevice => 'Finished on another device';

  @override
  String get appShellAbsorbingTab => '正在收听';

  @override
  String get appShellStatsTab => '统计';

  @override
  String get appShellSettingsTab => '设置';

  @override
  String get appShellDiscoverTab => '发现';

  @override
  String get appShellShowsTab => '节目';

  @override
  String get appShellPodcastsTab => '播客';

  @override
  String get libraryTabEpisodes => '单集';

  @override
  String get filterAllEpisodes => '全部';

  @override
  String get filterUnplayed => '未播放';

  @override
  String get episodeFeedEmpty => '没有符合此筛选条件的单集';

  @override
  String get podcastFilterUpNext => '接下来';

  @override
  String get podcastFilterNew => '最新';

  @override
  String get settingsPodcastTab => '播客标签页';

  @override
  String get settingsPodcastTabDesc => '为一个播客媒体库在底部栏设置独立标签页';

  @override
  String get settingsPodcastTabLibrary => '播客标签页的媒体库';

  @override
  String get settingsStatsTab => '统计标签页';

  @override
  String get settingsStatsTabDesc => '在底部栏保留统计。关闭后，小屏幕上会有更多空间';

  @override
  String get settingsOpenStats => '打开统计';

  @override
  String get liquidGlassNavLabel => 'Liquid Glass';

  @override
  String get liquidGlassNavSubtitle => '标签栏、媒体库胶囊按钮和提示使用 iOS 玻璃效果';

  @override
  String get materialExpressiveLabel => 'Material 3 Expressive';

  @override
  String get materialExpressiveSubtitle => '标签栏、播放按钮和开关采用活泼的形状';

  @override
  String get settingsMergeImpliedByPodcastTab => '启用播客标签页时始终开启';

  @override
  String get settingsEpisodeNotifs => '通知设置';

  @override
  String get settingsEpisodeNotifsDesc => '新播客单集、即将发布的书籍和 BookOrbit 通知，在后台检查';

  @override
  String get notifIntervalOff => '关闭';

  @override
  String notifIntervalMinutes(int n) {
    return '每 $n 分钟';
  }

  @override
  String get notifIntervalHour => '每小时';

  @override
  String notifIntervalHours(int n) {
    return '每 $n 小时';
  }

  @override
  String get settingsBatteryUnrestricted => '允许不受限制地使用电池';

  @override
  String get settingsBatteryUnrestrictedDesc => '防止部分手机暂停后台检查';

  @override
  String get appShellPressBackToExit => '再按一次返回键退出';

  @override
  String get settingsTitle => '设置';

  @override
  String get sectionAppearance => '外观';

  @override
  String get appIconLabel => '应用图标';

  @override
  String get appIconClassic => '经典';

  @override
  String get appIconAurora => '极光';

  @override
  String get appIconLight => '浅色';

  @override
  String get appIconTeal => '青色';

  @override
  String get appIconBlue => '蓝色';

  @override
  String get appIconSky => '天蓝';

  @override
  String get appIconPurple => '紫色';

  @override
  String get appIconPink => '粉色';

  @override
  String get appIconRed => '红色';

  @override
  String get appIconOrange => '橙色';

  @override
  String get appIconYellow => '黄色';

  @override
  String get appIconGreen => '绿色';

  @override
  String get appIconFailed => '无法更改应用图标';

  @override
  String get appIconAndroidNote =>
      '启动器可能需要一点时间才会显示新图标，主屏幕上的 Absorb 快捷方式可能需要重新添加。';

  @override
  String get languageLabel => '语言';

  @override
  String get languageSystemDefault => '跟随系统';

  @override
  String get languageHelpTranslateInvite => '想帮 Absorb 翻译成你的语言吗？';

  @override
  String get themeLabel => '主题';

  @override
  String get themeDark => '深色';

  @override
  String get themeOled => 'OLED';

  @override
  String get themeLight => '浅色';

  @override
  String get themeAuto => '自动';

  @override
  String get colorSourceLabel => '颜色来源';

  @override
  String get colorSourceCoverDescription => '应用颜色跟随当前播放书籍的封面';

  @override
  String get colorSourceWallpaperDescription => '应用颜色跟随系统壁纸';

  @override
  String get colorSourceWallpaper => '壁纸';

  @override
  String get colorSourceNowPlaying => '正在播放';

  @override
  String get colorSourceDynamic => '动态';

  @override
  String get colorSourceManual => '手动';

  @override
  String get colorSourceManualDescription => '使用你在下方选择的固定应用颜色';

  @override
  String get colorSourceCustom => '自定义';

  @override
  String get useColorEverywhereLabel => '处处使用此颜色';

  @override
  String get useColorEverywhereSubtitle => '书籍详情页和播放器卡片也使用你设置的颜色，而不是各自的封面颜色';

  @override
  String get flatBackgroundLabel => '纯色背景';

  @override
  String get flatBackgroundSubtitle => '页面后方没有光晕。深色模式下为纯黑，适合 OLED 屏幕。';

  @override
  String get appStyleLabel => '样式';

  @override
  String get appStyleGlow => '光晕';

  @override
  String get appStyleTonal => '色调';

  @override
  String get appStyleFlat => '纯色';

  @override
  String get appStyleGlowDescription => '灰色页面，顶部带有柔和的彩色光晕';

  @override
  String get appStyleTonalDescription => '页面、栏和面板都采用该颜色';

  @override
  String get tonalStrengthLabel => '色调强度';

  @override
  String get windowBackground => '窗口背景';

  @override
  String get windowBackgroundSubtitle => '显示在侧边栏、标题栏和播放栏后方的内容';

  @override
  String get windowBackgroundSolid => '纯色';

  @override
  String get windowBackgroundMica => '云母';

  @override
  String get windowBackgroundFrosted => '磨砂';

  @override
  String get popupLook => '弹窗和面板';

  @override
  String get popupLookSubtitle => '磨砂会模糊弹窗、侧边栏和媒体库标题栏后方的内容';

  @override
  String get einkModeLabel => '墨水屏模式';

  @override
  String get einkModeSubtitle => '高对比度黑白，无动画，专为墨水屏设计';

  @override
  String get einkModeIntroBody =>
      '专为墨水屏设计。应用会切换为高对比度的纯黑白外观，关闭动画，播放卡片不再带背景，并保持与服务器的实时连接关闭以节省电量。播放和进度仍会正常同步。你的外观设置会保留，关闭此模式后会恢复。';

  @override
  String get einkModeIntroConfirm => '开启';

  @override
  String get backgroundIntensityLabel => '背景强度';

  @override
  String get startScreenLabel => '启动画面';

  @override
  String get startScreenSubtitle => '应用启动时打开的标签页';

  @override
  String get startScreenHome => '首页';

  @override
  String get startScreenLibrary => '媒体库';

  @override
  String get startScreenAbsorb => '正在收听';

  @override
  String get startScreenStats => '统计';

  @override
  String get animationsLabel => '动画';

  @override
  String get animationsDefault => '默认';

  @override
  String get animationsFaster => '更快';

  @override
  String get animationsOff => '关闭';

  @override
  String get animationsDefaultSubtitle => '页面滑动切换，卡片展开和翻转';

  @override
  String get animationsFasterSubtitle => '同样的动画，用时约减半';

  @override
  String get animationsOffSubtitle => '所有内容都立即打开和切换';

  @override
  String get hapticFeedback => '触感反馈';

  @override
  String get hapticFeedbackOnSubtitle => '按下或拖动时轻微振动';

  @override
  String get hapticFeedbackOffSubtitle => '按下或拖动时不振动';

  @override
  String get rectangleBookCovers => '矩形书籍封面';

  @override
  String get progressTextSize => '进度文字大小';

  @override
  String get rectangleBookCoversOnSubtitle => '封面以 2:3 的书籍比例显示';

  @override
  String get rectangleBookCoversOffSubtitle => '封面为正方形';

  @override
  String get coverSize => '封面大小';

  @override
  String get coverSizeSubtitle => '媒体库网格中每行能放下多少个封面';

  @override
  String get coverSizeSmall => '小';

  @override
  String get coverSizeMedium => '中';

  @override
  String get coverSizeLarge => '大';

  @override
  String get sectionAbsorbingCards => '收听卡片';

  @override
  String get fullScreenPlayer => '全屏播放器';

  @override
  String get fullScreenPlayerOnSubtitle => '开启 - 播放时以全屏方式打开书籍';

  @override
  String get fullScreenPlayerOffSubtitle => '关闭 - 在卡片视图内播放';

  @override
  String get fullBookScrubber => '全书进度条';

  @override
  String get fullBookScrubberOnSubtitle => '开启 - 可拖动滑块跳转至全书任意位置';

  @override
  String get fullBookScrubberOffSubtitle => '关闭 - 仅显示进度条';

  @override
  String get cardScrubbers => '进度条';

  @override
  String get cardScrubbersBoth => '两者';

  @override
  String get cardScrubbersChapter => '章节';

  @override
  String get cardScrubbersLocked => '已锁定';

  @override
  String get cardScrubbersBothSubtitle => '整本书和章节进度条都可以拖动定位';

  @override
  String get cardScrubbersChapterSubtitle => '只有章节进度条可以拖动定位';

  @override
  String get cardScrubbersLockedSubtitle => '仅显示进度，不可拖动定位';

  @override
  String get bookBarChapterMarks => '章节标记';

  @override
  String get bookBarChapterMarksSubtitle => '在整本书的进度条上显示每个章节的结束位置';

  @override
  String get cardControlShapes => '控制按钮的形状';

  @override
  String get cardControlShapesSubtitle => '在卡片上的快进快退和章节按钮后方加一个形状';

  @override
  String get cardTitleUnderCover => '标题显示在封面下方';

  @override
  String get cardTitleUnderCoverSubtitle => '在卡片上封面的下方显示标题和作者';

  @override
  String get chapterButtonsOnBar => '章节按钮放在章节进度条上';

  @override
  String get chapterButtonsOnBarSubtitle => '将上一章和下一章放在章节进度条的两端';

  @override
  String get chapterButtonsOnBarHint => '为快进快退按钮腾出空间';

  @override
  String get chapterButtonsOnBarHintSubtitle => '章节按钮也可以改放在章节进度条的两端';

  @override
  String get chapterButtonsOnBarHintAction => '移过去';

  @override
  String get speedAdjustedTime => '变速后时间';

  @override
  String get speedAdjustedTimeOnSubtitle => '开启 - 剩余时间会根据播放速度变化';

  @override
  String get speedAdjustedTimeOffSubtitle => '关闭 - 显示原始音频时长';

  @override
  String get buttonLayout => '按钮布局';

  @override
  String get buttonLayoutSubtitle => '卡片上操作按钮的排列方式';

  @override
  String get whenAbsorbed => '当收听完成时';

  @override
  String get whenAbsorbedInfoTitle => '当收听完成时';

  @override
  String get whenAbsorbedInfoContent =>
      '控制当您完成一本书或一集后收听卡片的行为。\n\n已完成的卡片会自动从从您的“正在收听”屏幕中移除。';

  @override
  String get whenAbsorbedSubtitle => '听完一本书或或一集后收听卡片的处理方式';

  @override
  String get whenAbsorbedShowOverlay => '显示覆盖层';

  @override
  String get whenAbsorbedAutoRelease => '自动释放';

  @override
  String get mergeLibraries => '合并媒体库';

  @override
  String get mergeLibrariesInfoTitle => '合并媒体库';

  @override
  String get mergeLibrariesInfoContent =>
      '启用后，“正在收听”界面会将您所有媒体库中正在进行的书籍和播客集中显示在一个视图中。禁用时，仅显示您当前所选媒体库中的项目。';

  @override
  String get mergeLibrariesOnSubtitle => '正在收听页面显示来自所有媒体库的项目';

  @override
  String get mergeLibrariesOffSubtitle => '正在收听页面仅显示当前媒体库';

  @override
  String get queueMode => '队列模式';

  @override
  String get queueModeInfoTitle => '队列模式';

  @override
  String get queueModeInfoOff => '关闭';

  @override
  String get queueModeInfoOffDesc => '当前书籍或单集播放完成后停止播放。';

  @override
  String get queueModeInfoManual => '手动队列';

  @override
  String get queueModeInfoManualDesc =>
      '你的收听卡片将作为播放列表使用。当一个播放完成时，会自动播放下一个未完成的卡片。通过书籍或单集详情页的\"添加至正在收听\"按钮添加项目，并在收听界面重新排序。';

  @override
  String get queueModeOff => '关闭';

  @override
  String get queueModeManual => '手动';

  @override
  String get queueModeAuto => '自动';

  @override
  String get queueModePlaylist => '播放列表';

  @override
  String get queueModeCollection => '收藏集';

  @override
  String get queueModeInfoPlaylist => '播放队列';

  @override
  String get queueModeInfoPlaylistDesc => '按所选播放列表的顺序播放，跳过已完成的项目，并在列表结束时停止。';

  @override
  String get queuePlaylistPickerTitle => '选择一个播放列表';

  @override
  String get queuePlaylistNone => '没有选择播放列表';

  @override
  String queuePlaylistActiveLabel(String name) {
    return '播放列表：$name';
  }

  @override
  String get queueModePlaylistHint => '在首页打开一个播放列表，即可开始播放列表队列。';

  @override
  String get exit => '退出';

  @override
  String upNext(String label) {
    return '接下来：$label';
  }

  @override
  String get nothingUpNext => '接下来没有内容';

  @override
  String get showUpNextLabel => '在正在收听页面显示“接下来”';

  @override
  String get openSeries => '打开系列';

  @override
  String get openPlaylist => '打开播放列表';

  @override
  String get openCollection => '打开收藏集';

  @override
  String get playlistPlayAction => '播放列表';

  @override
  String get playlistAllFinished => '已全部听完';

  @override
  String get queueModeBooks => '书籍';

  @override
  String get queueModePodcasts => '播客';

  @override
  String get autoDownloadQueue => '自动下载队列';

  @override
  String get autoDownloadThisSeriesLabel => '自动下载此系列';

  @override
  String get autoDownloadThisShowLabel => '自动下载此播客';

  @override
  String get autoDownloadThisPlaylistLabel => '自动下载此播放列表';

  @override
  String get autoDownloadThisCollectionLabel => '自动下载此收藏集';

  @override
  String autoDownloadQueueOnSubtitle(int count) {
    return '保留接下来 $count 个项目的下载';
  }

  @override
  String get autoDownloadQueueOffSubtitle => '关闭 - 仅手动下载';

  @override
  String get sectionPlayback => '播放';

  @override
  String get sectionMediaControls => '媒体控制';

  @override
  String get defaultSpeed => '默认速度';

  @override
  String get defaultSpeedSubtitle => '新书以此速度开始播放 - 每本书会记住自己的速度';

  @override
  String get skipBack => '快退';

  @override
  String get skipForward => '快进';

  @override
  String get iosLockScreenSkipHint =>
      '锁屏界面只会显示 iOS 有图标的数字（5、10、15、30、45、60、75、90）。其他数值在按钮上显示 +，但仍按你的设置快进快退。';

  @override
  String get longSkipButtons => '长跳转按钮';

  @override
  String get longSkipButtonsOnSubtitle => '开启 - 播放器会显示第二组更大的快进快退按钮';

  @override
  String get longSkipButtonsOffSubtitle => '关闭 - 只有常规的快进快退按钮';

  @override
  String get longSkipBack => '长快退';

  @override
  String get longSkipForward => '长快进';

  @override
  String get coverShapeDefault => '默认';

  @override
  String get coverShapeSquare => '方形';

  @override
  String get coverShapeRectangle => '矩形';

  @override
  String get coverShapeLabel => '封面形状';

  @override
  String get showSubtitles => '显示副标题';

  @override
  String get showSubtitlesOnSubtitle => '副标题显示在媒体库和首页的书名下方';

  @override
  String get showSubtitlesOffSubtitle => '关闭 - 副标题仅在书籍详情面板中显示';

  @override
  String get subtitleVisibilityLabel => '副标题';

  @override
  String get subtitleVisibilityDefault => '默认';

  @override
  String get subtitleVisibilityShow => '显示';

  @override
  String get subtitleVisibilityHide => '隐藏';

  @override
  String currentLibrarySettingsTitle(String name) {
    return '当前媒体库：$name';
  }

  @override
  String get currentLibrarySkipOverride => '自定义快进快退时长';

  @override
  String get currentLibrarySkipOverrideOnSubtitle => '开启 - 此媒体库使用自己的快进快退时长';

  @override
  String get currentLibrarySkipOverrideOffSubtitle => '关闭 - 此媒体库使用全局快进快退时长';

  @override
  String get currentLibrarySpeedOverride => '自定义默认速度';

  @override
  String get currentLibrarySpeedOverrideOnSubtitle =>
      '开启 - 此媒体库中的新项目以此媒体库自己的速度开始';

  @override
  String get currentLibrarySpeedOverrideOffSubtitle =>
      '关闭 - 此媒体库中的新项目以全局默认速度开始';

  @override
  String get currentLibrarySpeed => '默认速度';

  @override
  String get currentLibrarySkipBack => '快退';

  @override
  String get currentLibrarySkipForward => '快进';

  @override
  String get chapterProgressInNotification => '通知中显示章节进度';

  @override
  String get chapterProgressOnSubtitle => '开启 - 锁屏显示章节进度';

  @override
  String get chapterProgressOffSubtitle => '关闭 - 锁屏显示全书进度';

  @override
  String get chapterProgressInNotificationIos => '锁屏和 CarPlay 中显示章节进度';

  @override
  String get chapterProgressOnSubtitleIos => '开启 - 锁屏和 CarPlay 显示章节进度';

  @override
  String get chapterProgressInNowPlayingBar => '在播放栏中显示章节进度';

  @override
  String get chapterProgressInNowPlayingBarOnSubtitle => '开启 - 底部播放器显示当前章节进度';

  @override
  String get chapterProgressInNowPlayingBarOffSubtitle => '关闭 - 底部播放器显示整本书的进度';

  @override
  String get nowPlayingText => '正在播放文字';

  @override
  String get nowPlayingTextSubtitle => '选择媒体控制每一行显示的内容';

  @override
  String get nowPlayingTopLine => '第一行';

  @override
  String get nowPlayingSecondLine => '第二行';

  @override
  String get nowPlayingNotShown => '不显示';

  @override
  String get nowPlayingTopLineRequired => '第一行至少需要一项';

  @override
  String get nowPlayingPieceChapter => '章节';

  @override
  String get nowPlayingPieceTitle => '书名';

  @override
  String get nowPlayingPieceNarrator => '旁白';

  @override
  String get nowPlayingPieceSeries => '系列';

  @override
  String get nowPlayingPiecePercent => '整本书百分比';

  @override
  String get nowPlayingPieceChapterNumber => '章节序号';

  @override
  String get nowPlayingPieceTimeLeft => '剩余时间';

  @override
  String nowPlayingChapterNumber(int number, int total) {
    return '第 $number/$total 章';
  }

  @override
  String nowPlayingTimeLeft(String time) {
    return '剩余 $time';
  }

  @override
  String get bookDockBadgePending => '等待中';

  @override
  String get bookDockBadgeExtracting => '读取文件中';

  @override
  String get bookDockBadgeFetching => '查找中';

  @override
  String get bookDockBadgeError => '错误';

  @override
  String get bookDockNeedsReview => '需要检查';

  @override
  String get bookDockNoMatch => '无匹配';

  @override
  String get bookDockApplied => '已应用';

  @override
  String get bookDockNotApplied => '未使用找到的详情';

  @override
  String get bookDockNoDestination => '未设置目标位置';

  @override
  String get bookDockNoAuthor => '暂无作者';

  @override
  String get bookDockLookUpAgain => '重新查找';

  @override
  String get bookDockLookingUp => '正在重新查找详情';

  @override
  String get bookDockLookUpFailed => '无法查找详情';

  @override
  String get bookDockProposedChanges => '建议的更改';

  @override
  String get bookDockNoChanges => '暂未在网上找到详情';

  @override
  String get bookDockStillReading => '服务器仍在读取此文件';

  @override
  String get bookDockRoleBook => '书籍';

  @override
  String get bookDockRoleCover => '封面';

  @override
  String get bookDockRoleMetadata => '元数据';

  @override
  String get bookDockRoleExtra => '附加文件';

  @override
  String get bookDockFieldTitle => '标题';

  @override
  String get bookDockFieldSubtitle => '副标题';

  @override
  String get bookDockFieldAuthors => '作者';

  @override
  String get bookDockFieldSeries => '系列';

  @override
  String get bookDockFieldPublisher => '出版社';

  @override
  String get bookDockFieldYear => '年份';

  @override
  String get bookDockFieldLanguage => '语言';

  @override
  String get bookDockFieldIsbn => 'ISBN';

  @override
  String bookDockMatch(int percent) {
    return '匹配度 $percent%';
  }

  @override
  String bookDockFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String bookDockGoesTo(String library) {
    return '将放入 $library';
  }

  @override
  String bookDockChangedFields(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个字段',
    );
    return '$_temp0';
  }

  @override
  String bookDockFilesInEntry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '此条目中有 $count 个文件',
    );
    return '$_temp0';
  }

  @override
  String bookDockAdded(String date) {
    return '添加于 $date';
  }

  @override
  String get bookDockAddToLibrary => '添加到媒体库';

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
  String get bookDockUseFound => '使用找到的详情';

  @override
  String get bookDockRemoveTitle => '从 Book Dock 中移除？';

  @override
  String get bookDockRemoveFailed => '无法移除此文件';

  @override
  String get bookDockPickLibrary => '添加到哪个媒体库？';

  @override
  String get bookDockNoLibraries => '你的账户无法向媒体库添加书籍';

  @override
  String get bookDockFileFailed => '无法将此文件添加到媒体库';

  @override
  String get bookDockDuplicateBody => '该媒体库中已有同名文件。要从 Book Dock 中移除它吗？';

  @override
  String get bookDockDetailsUpdated => '详情已更新';

  @override
  String get bookDockUseFoundFailed => '没有可使用的已找到详情';

  @override
  String bookDockRemoveBody(String title) {
    return '这会从服务器上删除 $title。';
  }

  @override
  String bookDockRemoved(String title) {
    return '已从 Book Dock 中移除 $title';
  }

  @override
  String bookDockFiled(String title, String library) {
    return '已将 $title 添加到 $library';
  }

  @override
  String bookDockFileFailedReason(String reason) {
    return '无法添加此文件：$reason';
  }

  @override
  String bookDockDuplicateTitle(String library) {
    return '$library 中已存在';
  }

  @override
  String get bomatchSearchAll => '搜索所有来源';

  @override
  String get bomatchSearching => '正在搜索...';

  @override
  String get bomatchSearchFailed => '无法搜索匹配项。请检查网络连接后重试。';

  @override
  String get bomatchNoResults => '未找到匹配项';

  @override
  String get bomatchStrong => '高度匹配';

  @override
  String get bomatchPossible => '可能的匹配';

  @override
  String get bomatchSourceTimeout => '超时';

  @override
  String get bomatchSourceBusy => '繁忙';

  @override
  String get bomatchSourceFailed => '失败';

  @override
  String get bomatchLinked => '已关联';

  @override
  String get bomatchSameIsbn => '相同 ISBN';

  @override
  String get bomatchFewDetails => '详情较少';

  @override
  String get bomatchBack => '所有结果';

  @override
  String get bomatchFillEmpty => '填充空白项';

  @override
  String get bomatchTakeAll => '全部采用';

  @override
  String get bomatchOnlyDifferences => '仅显示差异';

  @override
  String get bomatchNow => '当前';

  @override
  String get bomatchEmpty => '空';

  @override
  String get bomatchKindNew => '新增';

  @override
  String get bomatchKindChange => '更改';

  @override
  String get bomatchKindSmall => '小幅更改';

  @override
  String get bomatchKindSame => '相同';

  @override
  String get bomatchKindNone => '结果中没有';

  @override
  String get bomatchKeep => '保留';

  @override
  String get bomatchUse => '使用';

  @override
  String get bomatchMerge => '合并';

  @override
  String get bomatchReplace => '替换';

  @override
  String get bomatchUseThis => '使用此项';

  @override
  String get bomatchChosen => '已选择';

  @override
  String bomatchOther(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另外 $count 本书',
    );
    return '$_temp0';
  }

  @override
  String bomatchChanged(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 处更改',
    );
    return '$_temp0';
  }

  @override
  String bomatchNew(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 项新增',
    );
    return '$_temp0';
  }

  @override
  String bomatchApply(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '应用 $count 处更改',
      zero: '应用',
    );
    return '$_temp0';
  }

  @override
  String bomatchOtherSources(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另外 $count 个来源',
    );
    return '$_temp0';
  }

  @override
  String bomatchFrom(String source) {
    return '来自 $source';
  }

  @override
  String get breqTitle => '书籍请求';

  @override
  String get breqTabRequest => '请求一本书';

  @override
  String get breqTabMine => '我的请求';

  @override
  String get breqTabAll => '所有请求';

  @override
  String get breqNoAccess => '你的账户无法在此服务器上请求书籍。';

  @override
  String get breqTitleHint => '书名';

  @override
  String get breqAuthorHint => '作者';

  @override
  String get breqKindAudiobook => '有声书';

  @override
  String get breqKindEbook => '电子书';

  @override
  String get breqKindComic => '漫画';

  @override
  String get breqSearch => '搜索';

  @override
  String get breqSearching => '正在搜索...';

  @override
  String get breqSearchFailed => '无法搜索。请检查网络连接后重试。';

  @override
  String get breqSearchPrompt => '搜索媒体库中还没有的书来提出请求。';

  @override
  String get breqNoResults => '未找到匹配的书籍';

  @override
  String get breqInLibrary => '已在你的媒体库中';

  @override
  String get breqYouAsked => '你已请求过这本书';

  @override
  String get breqSomeoneAsked => '已有其他人请求过';

  @override
  String get breqView => '查看';

  @override
  String get breqRequest => '请求';

  @override
  String get breqRequested => '已请求';

  @override
  String get breqAddMeToo => '我也要';

  @override
  String get breqLibrary => '媒体库';

  @override
  String get breqLibraryApprover => '由审批人决定';

  @override
  String get breqLibraryChoose => '选择媒体库';

  @override
  String get breqNote => '给审批人的备注';

  @override
  String get breqNoteHint => '关于此请求的任何需要了解的信息';

  @override
  String get breqAutoApproved => '你的请求会立即获得批准。';

  @override
  String get breqSubmitted => '请求已提交';

  @override
  String get breqJoined => '已将你加入现有请求';

  @override
  String get breqFailed => '无法发送请求';

  @override
  String get breqStatusPending => '待处理';

  @override
  String get breqStatusApproved => '已批准';

  @override
  String get breqStatusRejected => '已拒绝';

  @override
  String get breqStatusCancelled => '已取消';

  @override
  String get breqStatusSearching => '搜索中';

  @override
  String get breqStatusGrabbed => '已找到版本';

  @override
  String get breqStatusDownloading => '下载中';

  @override
  String get breqStatusImporting => '导入中';

  @override
  String get breqStatusNeedsReview => '需要检查';

  @override
  String get breqStatusAvailable => '可用';

  @override
  String get breqStatusFailed => '失败';

  @override
  String get breqWaitingApproval => '等待批准';

  @override
  String get breqWaitingRelease => '等待选定版本';

  @override
  String get breqLookingForRelease => '正在寻找版本';

  @override
  String get breqStartingDownload => '正在开始下载';

  @override
  String get breqAddingToLibrary => '正在添加到媒体库';

  @override
  String get breqWaitingCheck => '等待人工检查';

  @override
  String get breqReady => '已在你的媒体库中就绪';

  @override
  String get breqSomethingWrong => '出了点问题';

  @override
  String get breqShowHidden => '显示已隐藏项';

  @override
  String get yirShareWeek => '分享你的一周';

  @override
  String get yirShareMonth => '分享你的一个月';

  @override
  String get yirShareYear => '分享你的年度回顾';

  @override
  String get yirTotalTime => '总时长';

  @override
  String get yirDailyAverage => '每日平均';

  @override
  String get yirSessions => '次数';

  @override
  String get yirParts => '包含内容';

  @override
  String get yirPartsHint => '拖动以调整顺序';

  @override
  String get yirNumbers => '数字';

  @override
  String get yirChart => '图表';

  @override
  String get yirHowManyBooks => '书籍数量';

  @override
  String get yirBackground => '背景';

  @override
  String get yirBackgroundColor => '颜色';

  @override
  String get yirBackgroundCover => '书籍封面';

  @override
  String get yirBackgroundPlain => '纯色';

  @override
  String get yirOwnTitle => '自定义标题';

  @override
  String get yirBookOrder => '书籍顺序';

  @override
  String get yirOrderTime => '时长最多';

  @override
  String get yirOrderRating => '你的评分';

  @override
  String get yirOrderMine => '我的顺序';

  @override
  String get yirArrangeBooks => '排列书籍';

  @override
  String get yirArrangeHint => '把你最喜欢的拖到最前面';

  @override
  String get yirMoveToTop => '移到最前';

  @override
  String get yirShareStats => '分享你的统计';

  @override
  String get yirWeek => '周';

  @override
  String get yirMonth => '月';

  @override
  String get yirYear => '年';

  @override
  String get yirPastWeek => '过去 7 天';

  @override
  String get yirPastMonth => '过去 30 天';

  @override
  String get yirPastYear => '过去 12 个月';

  @override
  String get yirWeekInReview => '每周回顾';

  @override
  String get yirMonthInReview => '每月回顾';

  @override
  String get yirLayoutDays => '天';

  @override
  String get yirTopDay => '最忙的一天';

  @override
  String get yirBooks => '书籍';

  @override
  String get yirLoadFailedHere => '无法加载你的统计';

  @override
  String get yirNothingHere => '这段时间内还没有内容';

  @override
  String yirBooksCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n 本书',
      one: '1 本书',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesListened(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分钟收听',
      one: '分钟收听',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesRead(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分钟阅读',
      one: '分钟阅读',
    );
    return '$_temp0';
  }

  @override
  String yirMinutesBoth(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '分钟收听与阅读',
      one: '分钟收听与阅读',
    );
    return '$_temp0';
  }

  @override
  String get yirLayout => '布局';

  @override
  String get yirLayoutHighlights => '亮点';

  @override
  String get yirLayoutCovers => '封面';

  @override
  String get yirLayoutTopBooks => '热门书籍';

  @override
  String get yirLayoutMonths => '月份';

  @override
  String get yirShape => '形状';

  @override
  String get yirShapeSquare => '方形';

  @override
  String get yirShapeTall => '竖长';

  @override
  String get yirColor => '颜色';

  @override
  String get yirColorApp => '应用颜色';

  @override
  String get yirLightBackground => '浅色背景';

  @override
  String get yirShow => '显示';

  @override
  String get yirShowSplit => '收听与阅读分别统计';

  @override
  String get yirShowMark => 'Absorb 名称';

  @override
  String get yirCount => '统计范围';

  @override
  String get yirCountAll => '全部';

  @override
  String get yirCountListening => '收听';

  @override
  String get yirCountReading => '阅读';

  @override
  String get yirCountPodcasts => '统计播客';

  @override
  String get yirShortBooks => '排除较短的书';

  @override
  String get yirShortBooksHelp => '当年收听时间少于此值的书会被排除。';

  @override
  String get yirShortOff => '全部保留';

  @override
  String get yirHoursListened => '小时收听';

  @override
  String get yirHoursRead => '小时阅读';

  @override
  String get yirHoursBoth => '小时收听与阅读';

  @override
  String get yirBooksFinished => '已完成的书籍';

  @override
  String get yirDaysActive => '活跃天数';

  @override
  String get yirLongestStreak => '最长连续天数';

  @override
  String get yirTopMonth => '最佳月份';

  @override
  String get yirListened => '已收听';

  @override
  String get yirTopAuthors => '热门作者';

  @override
  String get yirTopBook => '最佳书籍';

  @override
  String get yirBooksListened => '收听的书籍';

  @override
  String get yirTopNarrator => '最常听的朗读者';

  @override
  String get yirLongestFinished => '完成的最长书籍';

  @override
  String get yirShare => '分享';

  @override
  String get yirSavePicture => '保存图片';

  @override
  String get yirSaved => '已保存到“下载”';

  @override
  String get yirPictureFailed => '无法生成图片';

  @override
  String get yirMissingWeeks => '部分周数据未能加载，因此时长可能偏少。';

  @override
  String yirUnderMinutes(int n) {
    return '不到 $n 分钟';
  }

  @override
  String yirUnderHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '不到 $n 小时',
    );
    return '$_temp0';
  }

  @override
  String yirDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(n, locale: localeName, other: '$n 天');
    return '$_temp0';
  }

  @override
  String yirBooksFinishedCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '完成 $n 本书',
    );
    return '$_temp0';
  }

  @override
  String yirDurH(int h) {
    return '$h 小时';
  }

  @override
  String yirDurHM(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String yirDurM(int m) {
    return '$m 分钟';
  }

  @override
  String get breqSort => '排序';

  @override
  String get breqSortStatus => '按状态';

  @override
  String get breqSortDate => '按日期';

  @override
  String get breqHidden => '已隐藏';

  @override
  String get breqMineEmpty => '你还没有请求过任何书。';

  @override
  String get breqAllEmpty => '还没有请求。';

  @override
  String get breqLoadFailed => '无法加载请求。';

  @override
  String get breqLoadMore => '加载更多';

  @override
  String get breqApprove => '批准';

  @override
  String get breqReject => '拒绝';

  @override
  String get breqCancel => '取消请求';

  @override
  String get breqHide => '从我的列表中隐藏';

  @override
  String get breqUnhide => '在我的列表中显示';

  @override
  String get breqLeave => '退出请求';

  @override
  String get breqDelete => '删除请求';

  @override
  String get breqOpenBook => '打开书籍';

  @override
  String get breqInLibraryAction => '已在媒体库中';

  @override
  String get breqInLibraryTitle => '已在媒体库中';

  @override
  String get breqInLibraryBody => '选择满足此请求的书籍。请求将被关闭，相关的下载也会停止。';

  @override
  String get breqInLibraryNothing => '未找到书籍';

  @override
  String get breqInLibraryConfirm => '关闭请求';

  @override
  String get breqInLibraryToast => '请求已关闭';

  @override
  String get breqCancelConfirm => '取消此请求？进行中的下载也会停止。';

  @override
  String get breqDeleteConfirm => '删除此请求？此操作无法撤销。';

  @override
  String get breqRejectTitle => '拒绝请求';

  @override
  String get breqRejectReason => '原因（可选）';

  @override
  String get breqApproveTitle => '批准请求';

  @override
  String get breqApproveLibraryNeeded => '请选择这本书要放入的媒体库。';

  @override
  String get breqApprovedToast => '请求已批准';

  @override
  String get breqRejectedToast => '请求已拒绝';

  @override
  String get breqCancelledToast => '请求已取消';

  @override
  String get breqHiddenToast => '已从你的列表中隐藏';

  @override
  String get breqRestoredToast => '已恢复到你的列表';

  @override
  String get breqDeletedToast => '请求已删除';

  @override
  String get breqLeftToast => '你已退出此请求';

  @override
  String get breqActionFailed => '无法更新请求';

  @override
  String get breqFactRequestedBy => '请求人';

  @override
  String get breqFactRequestedOn => '请求时间';

  @override
  String get breqFactLibrary => '媒体库';

  @override
  String get breqFactDecidedBy => '决定人';

  @override
  String get breqFactNote => '请求人的备注';

  @override
  String get breqFactDecisionNote => '决定备注';

  @override
  String get breqFactAlsoWanted => '同样想要的人';

  @override
  String get breqLibraryCta => '请求一本书';

  @override
  String get breqSettingsSubtitle => '请求媒体库中还没有的书';

  @override
  String get navHoldBookRequests => '书籍请求';

  @override
  String breqLibraryDefault(String library) {
    return '默认（$library）';
  }

  @override
  String breqFailedReason(String reason) {
    return '无法发送请求：$reason';
  }

  @override
  String breqBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String breqDownloadingPercent(int percent) {
    return '下载中，$percent%';
  }

  @override
  String breqAddedTo(String library) {
    return '已添加到 $library';
  }

  @override
  String breqRejectedWithNote(String note) {
    return '已拒绝：$note';
  }

  @override
  String breqFailedWithReason(String reason) {
    return '失败：$reason';
  }

  @override
  String breqRequestedBy(String name) {
    return '请求人：$name';
  }

  @override
  String breqActionFailedReason(String reason) {
    return '无法更新请求：$reason';
  }

  @override
  String breqFooterCta(String query) {
    return '请求“$query”';
  }

  @override
  String breqCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个请求',
      zero: '没有请求',
    );
    return '$_temp0';
  }

  @override
  String get breqFindRelease => '查找版本';

  @override
  String get breqTryAnotherRelease => '尝试其他版本';

  @override
  String get breqApproveAndFind => '批准并查找版本';

  @override
  String get breqReviewButton => '检查下载';

  @override
  String get breqStopDownload => '停止下载';

  @override
  String get breqStopDownloadConfirm => '停止此下载？请求会恢复为已批准状态，以便选择其他版本。';

  @override
  String get breqDiscardImport => '丢弃下载';

  @override
  String get breqDiscardConfirm => '丢弃此下载？请求会被标记为失败，之后可以换一个版本重试。';

  @override
  String get breqFileAnyway => '添加到媒体库';

  @override
  String get breqFiledToast => '已添加到媒体库';

  @override
  String get breqDiscardedToast => '下载已丢弃';

  @override
  String get breqStoppedToast => '下载已停止';

  @override
  String get breqGrabTitle => '下载此版本？';

  @override
  String get breqGrab => '下载';

  @override
  String get breqGrabbed => '下载已开始';

  @override
  String get breqGrabFailed => '无法开始下载';

  @override
  String get breqReleaseVipWarning => '此 Tracker 仅允许 VIP 账户下载。';

  @override
  String get breqReleaseNoBookFile => '此版本中没有 BookOrbit 可添加到媒体库的书籍文件。';

  @override
  String get breqReleaseCheckFailed => '无法检查此版本包含的内容。请重试或选择其他版本。';

  @override
  String get breqCheckingRelease => '正在检查文件...';

  @override
  String get breqSearchAgain => '重新搜索';

  @override
  String get breqSearchTerms => '搜索词';

  @override
  String get breqIsbnHint => '留空则按书名和作者搜索';

  @override
  String get breqSearchingIndexers => '正在搜索你的索引器。最多可能需要一分钟。';

  @override
  String get breqReleasesFailed => '无法搜索版本。';

  @override
  String get breqNoSourcesSetUp => 'BookOrbit 中尚未设置搜索来源。';

  @override
  String get breqNoSourcesOn => 'BookOrbit 中所有搜索来源都已关闭。';

  @override
  String get breqNoSourceCarries => '你的搜索来源都不提供这类书籍。';

  @override
  String get breqNoReleases => '未找到版本。请尝试其他搜索词。';

  @override
  String get breqFromCache => '来自最近的搜索';

  @override
  String get breqIndexerUnauthorized => '登录失败';

  @override
  String get breqIndexerThrottled => '繁忙';

  @override
  String get breqIndexerTimeout => '超时';

  @override
  String get breqIndexerUnreachable => '无法连接';

  @override
  String get breqIndexerNoMedium => '不提供此类内容';

  @override
  String get breqIndexerError => '失败';

  @override
  String get breqSortBest => '最佳匹配';

  @override
  String get breqSortSeeders => '做种数';

  @override
  String get breqSortSize => '大小';

  @override
  String get breqSortNewest => '最新';

  @override
  String get breqFreeleech => '免费下载';

  @override
  String get breqVipOnly => '仅限 VIP';

  @override
  String get breqAlreadyGrabbed => '之前下载过';

  @override
  String get breqReasonIsbn => 'ISBN';

  @override
  String get breqReasonTitle => '书名';

  @override
  String get breqReasonAuthor => '作者';

  @override
  String get breqReasonUnknownFormat => '未知格式';

  @override
  String get breqReasonExpectedSize => '大小';

  @override
  String get breqReasonSuspiciousSize => '大小异常';

  @override
  String get breqReasonFreeleech => '免费下载';

  @override
  String get breqReasonSeveralBooks => '包含多本书';

  @override
  String get breqReviewTitle => '下载等待检查';

  @override
  String get breqReviewFailed => '无法加载下载详情。';

  @override
  String get breqReviewDockGone => '下载的文件已不在 Book Dock 中。';

  @override
  String get breqReviewNoLibrary => '此请求没有可添加书籍的媒体库。';

  @override
  String breqGrabFailedReason(String reason) {
    return '无法开始下载：$reason';
  }

  @override
  String breqReleaseCheckFailedReason(String reason) {
    return '无法检查此版本包含的内容：$reason';
  }

  @override
  String breqReleasesFailedReason(String reason) {
    return '无法搜索版本：$reason';
  }

  @override
  String breqReviewFailedReason(String reason) {
    return '无法加载下载详情：$reason';
  }

  @override
  String breqReleaseCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个版本',
      zero: '没有版本',
    );
    return '$_temp0';
  }

  @override
  String breqFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String breqReviewFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String breqSeeders(int seeders, int leechers) {
    return '$seeders 个做种，$leechers 个下载';
  }

  @override
  String breqScore(int score) {
    return '得分 $score';
  }

  @override
  String breqReasonPreferredFormat(String format) {
    return '首选 $format';
  }

  @override
  String breqReasonFormat(String format) {
    return '$format';
  }

  @override
  String breqReasonSeeders(String count) {
    return '$count 个做种';
  }

  @override
  String breqReviewScore(int score, int threshold) {
    return '匹配得分 $score。得分达到 $threshold 或更高的下载会自动添加。';
  }

  @override
  String breqReviewRequested(String value) {
    return '请求内容：$value';
  }

  @override
  String breqReviewImported(String value) {
    return '已下载内容：$value';
  }

  @override
  String get breqKindBoth => '两者';

  @override
  String get breqEbookLibrary => '电子书媒体库';

  @override
  String get breqAudiobookLibrary => '有声书媒体库';

  @override
  String get breqRequestBoth => '两者都请求';

  @override
  String get breqAddMeToBoth => '两个请求都加入我';

  @override
  String get breqRequestEbook => '请求电子书';

  @override
  String get breqRequestAudiobook => '请求有声书';

  @override
  String get breqAddMeEbook => '加入电子书请求';

  @override
  String get breqAddMeAudiobook => '加入有声书请求';

  @override
  String get breqPairSubmitted => '已请求电子书和有声书';

  @override
  String get breqPairOneJoined => '已请求两者。其中一个已在处理中，因此你已加入该请求';

  @override
  String get breqJoinedBoth => '已将你加入两个请求';

  @override
  String get breqJoinsOwned => '已请求。它会并入你媒体库中已有的副本';

  @override
  String get speedBookmarkInControls => '媒体控制中显示速度和书签';

  @override
  String get speedBookmarkOnSubtitle =>
      '开启 - 通知显示速度和书签，章节跳转仍保留在 Android Auto 中';

  @override
  String get speedBookmarkOffSubtitle =>
      '关闭 - 通知显示章节跳转，速度和书签仍保留在 Android Auto 中';

  @override
  String get lockSeekBar => '锁定搜索栏';

  @override
  String get lockSeekBarOnSubtitle => '开启 - 通知、锁屏和车机上的进度条只显示进度，不能拖动';

  @override
  String get lockSeekBarOffSubtitle => '关闭 - 可在通知、锁屏和车机上拖动进度条来跳转';

  @override
  String get autoRewindOnResume => '恢复播放时自动倒退';

  @override
  String autoRewindOnSubtitle(String min, String max) {
    return '开启 - 根据暂停时长倒回 $min 秒至 $max 秒';
  }

  @override
  String get autoRewindOffSubtitle => '关闭';

  @override
  String get rewindRange => '倒回范围';

  @override
  String get rewindAfterPausedFor => '暂停后倒回';

  @override
  String get rewindAnyPause => '任何暂停';

  @override
  String get rewindAlwaysLabel => '始终';

  @override
  String get rewindAlwaysDescription => '每次恢复播放都倒回，即使是短暂中断';

  @override
  String rewindAfterDescription(String seconds) {
    return '仅在暂停 $seconds 秒以上时倒回';
  }

  @override
  String get chapterBarrier => '章节边界';

  @override
  String get chapterBarrierSubtitle => '不回退到当前章节开头之前';

  @override
  String get rewindInstant => '立即';

  @override
  String rewindPause(String duration) {
    return '暂停 $duration';
  }

  @override
  String get rewindNoRewind => '不倒回';

  @override
  String rewindSeconds(String seconds) {
    return '倒回 $seconds 秒';
  }

  @override
  String get sectionSleepTimer => '睡眠定时器';

  @override
  String get sleep => '睡眠';

  @override
  String get sleepTimer => '睡眠定时器';

  @override
  String get shakeDuringSleepTimer => '睡眠定时器期间摇一摇';

  @override
  String get shakeOff => '关闭';

  @override
  String get shakeAddTime => '添加时间';

  @override
  String get shakeReset => '重置';

  @override
  String get shakeAdds => '摇一摇添加';

  @override
  String get sleepAddAmount => '增加的时间';

  @override
  String shakeAddsValue(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get shakeSensitivity => '摇一摇灵敏度';

  @override
  String get shakeSensitivityVeryLow => '非常低';

  @override
  String get shakeSensitivityLow => '低';

  @override
  String get shakeSensitivityMedium => '中';

  @override
  String get shakeSensitivityHigh => '高';

  @override
  String get shakeSensitivityVeryHigh => '非常高';

  @override
  String get buttonDuringSleepTimer => '渐弱阶段的耳机按键';

  @override
  String get buttonDuringSleepTimerHint => '在最后的渐弱阶段，按一下会重置定时器，而不是暂停。双击仍然是跳过。';

  @override
  String get resetTimerOnPause => '暂停时重置定时器';

  @override
  String get resetTimerOnPauseOnSubtitle => '恢复播放时，定时器从完整时长重新开始';

  @override
  String get resetTimerOnPauseOffSubtitle => '定时器从上次停止的位置继续';

  @override
  String get fadeVolumeBeforeSleep => '睡前渐弱音量';

  @override
  String get fadeVolumeOnSubtitle => '在最后30秒逐渐降低音量';

  @override
  String get fadeVolumeOffSubtitle => '定时器结束时立即停止播放';

  @override
  String get autoSleepTimer => '自动睡眠定时器';

  @override
  String autoSleepTimerOnSubtitle(String start, String end, int duration) {
    return '$start - $end - $duration 分钟';
  }

  @override
  String get autoSleepTimerOffSubtitle => '在指定时间段内自动启动睡眠定时器';

  @override
  String get windowStart => '开始时间';

  @override
  String get windowEnd => '结束时间';

  @override
  String get timerDuration => '定时器时长';

  @override
  String get timer => '定时器';

  @override
  String get endOfChapter => '章节结束';

  @override
  String startMinTimer(int minutes) {
    return '启动 $minutes 分钟定时器';
  }

  @override
  String sleepAfterChapters(int count, String label) {
    return '在 $count $label后睡眠';
  }

  @override
  String get addMoreTime => '添加时间';

  @override
  String get cancelTimer => '取消定时器';

  @override
  String chaptersLeftCount(int count) {
    return '剩余 $count 章';
  }

  @override
  String chaptersShortCount(int count) {
    return '$count 章';
  }

  @override
  String get sectionDownloadsAndStorage => '下载与存储';

  @override
  String get downloadOverWifiOnly => '仅在 Wi-Fi 下下载';

  @override
  String get downloadOverWifiOnSubtitle => '开启 - 禁止使用移动数据下载';

  @override
  String get downloadOverWifiOffSubtitle => '关闭 - 任何网络均可下载';

  @override
  String get autoDownloadOnWifi => 'Wi-Fi 下自动下载';

  @override
  String get autoDownloadOnWifiInfoTitle => 'Wi-Fi 下自动下载';

  @override
  String get autoDownloadOnWifiInfoContent =>
      '当您开始在线播放书籍时，系统会在后台同步下载完整内容，无需手动操作即可实现离线收听。后台下载将严格遵循上方的“下载网络设置”，若您希望在移动网络下也能自动下载，请将其设置为“任意网络”。';

  @override
  String get autoDownloadOnWifiOnSubtitle => '在 Wi-Fi 下开始流式播放时，书籍将在后台下载';

  @override
  String get autoDownloadOnWifiOffSubtitle => '关闭';

  @override
  String get concurrentDownloads => '同时下载数';

  @override
  String get autoDownload => '自动下载';

  @override
  String get autoDownloadSubtitle => '在系列或播客详情页单独启用';

  @override
  String get autoDownloadEnabledFor => '已开启的项目';

  @override
  String get autoDownloadEnabledForNone => '暂无';

  @override
  String get autoDownloadSourceUnnamed => '尚未加载';

  @override
  String get keepNext => '保留接下来';

  @override
  String get keepNextInfoTitle => '保留接下来';

  @override
  String get keepNextInfoContent =>
      '要保留下载的项目数量，包括你当前正在收听的项目。例如，\"保留接下来3个\"意味着当前书籍加上系列或播客中的下2本将保持下载状态。';

  @override
  String get deleteAbsorbedDownloads => '删除已完成的下载';

  @override
  String get deleteAbsorbedDownloadsInfoTitle => '删除已完成的下载';

  @override
  String get deleteAbsorbedDownloadsInfoContent =>
      '启用后，在 Absorb 中听完的已下载书籍或剧集会自动从此设备删除。如果你在网页端或其他设备上听完，保存在此设备上的下载不会被删除。';

  @override
  String get deleteAbsorbedOnSubtitle => '已完成项目将被移除以节省空间';

  @override
  String get deleteAbsorbedOffSubtitle => '关闭 - 保留已完成的下载';

  @override
  String get downloadLocation => '下载位置';

  @override
  String get storageUsed => '已用存储';

  @override
  String storageUsedByDownloads(String size) {
    return '下载已使用 $size';
  }

  @override
  String storageFreeOfTotal(String free, String total) {
    return '总计 $total，可用 $free';
  }

  @override
  String get manageDownloads => '管理下载';

  @override
  String get streamingCache => '流式缓存';

  @override
  String get streamingCacheInfoTitle => '流式缓存';

  @override
  String get streamingCacheInfoContent =>
      '将流式播放的音频缓存到磁盘，以便在快退或重复收听时无需重新下载。缓存会自动管理 - 达到大小限制时，最旧的文件会被移除。这与完全下载的书籍是分开的';

  @override
  String get streamingCacheOff => '关闭';

  @override
  String get streamingCacheOffSubtitle => '关闭 - 音频直接流式播放，不缓存';

  @override
  String streamingCacheOnSubtitle(int size) {
    return '$size MB - 最近流式播放的音频将缓存到磁盘';
  }

  @override
  String get clearCache => '清除缓存';

  @override
  String get streamingCacheCleared => '流式缓存已清除';

  @override
  String get sectionLibrary => '媒体库';

  @override
  String get hideEbookOnlyTitles => '隐藏仅含电子书的标题';

  @override
  String get hideEbookOnlyOnSubtitle => '隐藏没有音频文件的书籍';

  @override
  String get hideEbookOnlyOffSubtitle => '关 - 显示所有媒体库项目';

  @override
  String get audibleRatings => 'Audible 评分';

  @override
  String get audibleRatingsOnSubtitle => '开启 - 书籍详情显示 Audible 评分';

  @override
  String get audibleRatingsOffSubtitle => '关闭 - 不查询 Audible，也不显示星级';

  @override
  String get homeCardsOpenDetails => '从首页打开详情';

  @override
  String get homeCardsOpenDetailsOnSubtitle => '点击“继续收听”或“继续阅读”卡片会打开其详情';

  @override
  String get homeCardsOpenDetailsOffSubtitle => '点击“继续收听”或“继续阅读”卡片会从上次停下的位置继续';

  @override
  String get showGoodreadsButton => '显示 Goodreads 按钮';

  @override
  String get showGoodreadsOnSubtitle => '书籍详情页显示 Goodreads 的链接';

  @override
  String get showGoodreadsOffSubtitle => '关 - 隐藏 Goodreads 按钮';

  @override
  String get sectionPermissions => '权限';

  @override
  String get notifications => '通知';

  @override
  String get notificationsSubtitle => '用于下载进度和播放控制';

  @override
  String get notificationsAlreadyEnabled => '通知权限已启用';

  @override
  String get unrestrictedBattery => '无限制电池权限';

  @override
  String get unrestrictedBatterySubtitle => '防止 Android 终止后台播放';

  @override
  String get batteryAlreadyUnrestricted => '电池优化已关闭';

  @override
  String get sectionIssuesAndSupport => '问题与支持';

  @override
  String get bugsAndFeatureRequests => '错误报告与功能请求';

  @override
  String get bugsAndFeatureRequestsSubtitle => '在 GitHub 上提交问题';

  @override
  String get joinDiscord => '加入 Discord';

  @override
  String get joinDiscordSubtitle => '社区、支持与更新';

  @override
  String get contact => '联系我们';

  @override
  String get contactSubtitle => '通过邮件发送设备信息';

  @override
  String get enableLogging => '启用日志记录';

  @override
  String get enableLoggingOnSubtitle => '开启 - 日志保存到文件（重启生效）';

  @override
  String get enableLoggingOffSubtitle => '关闭 - 不捕获日志';

  @override
  String get loggingEnabledSnackbar => '日志记录已启用 - 重启应用以开始捕获';

  @override
  String get loggingDisabledSnackbar => '日志记录已禁用 - 重启应用以停止捕获';

  @override
  String get sendLogs => '发送日志';

  @override
  String get sendLogsSubtitle => '以附件形式分享日志文件';

  @override
  String failedToShare(String error) {
    return '分享失败: $error';
  }

  @override
  String get clearLogs => '清除日志';

  @override
  String get logsCleared => '日志已清除';

  @override
  String get clearLogsQuestion => '清除日志？';

  @override
  String get clearLogsContent => '此操作无法撤销。如果可能需要日志，请先发送出去。';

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
  String get sectionAdvanced => '高级';

  @override
  String get localServer => '本地服务器';

  @override
  String get localServerInfoTitle => '本地服务器';

  @override
  String get localServerInfoContent =>
      '如果你在家运行 Audiobookshelf 服务器，可以在此设置本地/局域网 URL。Absorb 在检测到您处于家庭网络时会自动切换到更快的本地连接，而在外出时则回退到远程 URL。';

  @override
  String get localServerOnConnectedSubtitle => '已通过本地服务器连接';

  @override
  String get localServerOnRemoteSubtitle => '已启用 - 正在使用远程服务器';

  @override
  String get localServerOffSubtitle => '在家庭 Wi-Fi 下自动切换到局域网服务器';

  @override
  String get localServerUrlLabel => '本地服务器 URL';

  @override
  String get localServerUrlHint => 'http://192.168.1.100:13378';

  @override
  String get localServerUrlSetSnackbar => '本地服务器 URL 已设置 - 当处于家庭网络时将自动连接';

  @override
  String get disableAudioFocus => '禁用音频焦点';

  @override
  String get disableAudioFocusInfoTitle => '音频焦点';

  @override
  String get disableAudioFocusInfoContent =>
      '默认情况下，Android 一次只给一个应用音频“焦点” - 当 Absorb 播放时，其他音频（音乐、视频）会暂停。禁用音频焦点可让 Absorb 与其他应用同时播放。无论此设置如何，来电时始终会暂停播放。';

  @override
  String get disableAudioFocusOnSubtitle => '开启 - 与其他音频同时播放（来电时仍会暂停）';

  @override
  String get disableAudioFocusOffSubtitle => '关闭 - Absorb 播放时其他音频暂停';

  @override
  String get restartRequired => '需要重启';

  @override
  String get restartRequiredContent => '音频焦点更改需要完全重启应用才能生效。立即关闭应用？';

  @override
  String get closeApp => '关闭应用';

  @override
  String get trustAllCertificates => '信任所有证书';

  @override
  String get trustAllCertificatesInfoTitle => '自签名证书';

  @override
  String get mp3IndexSeeking => 'MP3 索引定位';

  @override
  String get mp3IndexSeekingInfoTitle => 'MP3 索引定位';

  @override
  String get mp3IndexSeekingInfoContent =>
      '仅当你的 MP3 文件无法定位到正确位置时才开启。定位不准通常来自可变码率（VBR）的 MP3。索引定位会在读取文件时建立精确的时间对照表，因此跳转到大型 MP3 的接近末尾处可能需要稍等片刻，在流式播放时尤其如此，因为必须读到那个位置。在下一次开始播放书籍或播客单集时生效。';

  @override
  String get mp3IndexSeekingOnSubtitle => '开启 - 对 VBR MP3 文件进行精确定位';

  @override
  String get mp3IndexSeekingOffSubtitle => '关闭 - 普通定位';

  @override
  String get trustAllCertificatesInfoContent =>
      '如果你的 Audiobookshelf 服务器使用自签名证书或自定义根 CA，请启用此选项。启用后，Absorb 将跳过所有连接的 TLS 证书验证。仅在您信任当前网络环境时启用。';

  @override
  String get trustAllCertificatesOnSubtitle => '开启 - 接受所有证书';

  @override
  String get trustAllCertificatesOffSubtitle => '关闭 - 仅接受受信任的证书';

  @override
  String get supportTheDev => '支持开发者';

  @override
  String get buyMeACoffee => '请我喝杯咖啡';

  @override
  String appVersionFormat(String version) {
    return 'Absorb v$version';
  }

  @override
  String betaLabel(int number) {
    return '测试版 $number';
  }

  @override
  String appVersionWithServerFormat(String version, String serverVersion) {
    return 'Absorb v$version  -  服务器 $serverVersion';
  }

  @override
  String get backupAndRestore => '备份与恢复';

  @override
  String get backupAndRestoreSubtitle => '将所有设置保存到文件或从文件恢复';

  @override
  String get backUp => '备份';

  @override
  String get restore => '恢复';

  @override
  String get allBookmarks => '所有书签';

  @override
  String get allBookmarksSubtitle => '查看所有书籍的书签';

  @override
  String get switchAccount => '切换账户';

  @override
  String get addAccount => '添加账户';

  @override
  String get logOut => '退出登录';

  @override
  String get includeLoginInfoTitle => '包含登录信息？';

  @override
  String get includeLoginInfoContent =>
      '你是否希望在备份中包含所有已保存账号的登录凭据？\n\n这会让在新设备上恢复变得容易，但文件中将包含您的身份验证令牌。';

  @override
  String get noSettingsOnly => '否，仅设置';

  @override
  String get yesIncludeAccounts => '是，包含账户';

  @override
  String get backupSavedWithAccounts => '备份已保存（包含账户）';

  @override
  String get backupSavedSettingsOnly => '备份已保存（仅设置）';

  @override
  String backupFailed(String error) {
    return '备份失败: $error';
  }

  @override
  String get restoreBackupTitle => '恢复备份？';

  @override
  String get restoreBackupContent => '这将用备份中的值替换您当前的所有设置。';

  @override
  String fromAbsorbVersion(String version) {
    return '来自 Absorb v$version';
  }

  @override
  String restoreAccountsChip(int count) {
    return '$count 个账户';
  }

  @override
  String restoreBookmarksChip(int count) {
    return '$count 本书的书签';
  }

  @override
  String get restoreCustomHeadersChip => '自定义请求头';

  @override
  String get invalidBackupFile => '无效的备份文件';

  @override
  String get settingsRestoredSuccessfully => '设置恢复成功';

  @override
  String restoreFailed(String error) {
    return '恢复失败: $error';
  }

  @override
  String get logOutTitle => '退出登录？';

  @override
  String get logOutContent => '这将使你退出登录。你的下载内容将保留在本设备上。';

  @override
  String get signOut => '退出登录';

  @override
  String get changePasswordTitle => '修改密码';

  @override
  String get changePasswordSubtitle => '安全地更新你的 Audiobookshelf 密码';

  @override
  String get currentPassword => '当前密码';

  @override
  String get newPassword => '新密码';

  @override
  String get confirmNewPassword => '确认新密码';

  @override
  String get passwordChangeEffect =>
      '修改密码会让你在 Audiobookshelf 上的其他会话退出登录。此设备保持登录。';

  @override
  String get passwordFieldsRequired => '请填写所有密码栏';

  @override
  String get passwordsDoNotMatch => '两次输入的新密码不一致';

  @override
  String get passwordChanged => '密码已修改。其他已登录的设备已断开连接。';

  @override
  String get passwordInvalid => '当前密码不正确';

  @override
  String get passwordChangeUnsupported => '此服务器版本不支持在 Absorb 中安全修改密码';

  @override
  String get passwordChangeFailed => '无法修改你的密码';

  @override
  String get otherUserPasswordResetWarning => '修改此密码会让该用户在所有设备上退出登录。';

  @override
  String get manageSessionsTitle => '已登录的设备';

  @override
  String get manageSessionsSubtitle => '查看并移除 Audiobookshelf 会话';

  @override
  String get sessionsCurrent => '当前设备';

  @override
  String get sessionsUnknownDevice => '未知设备';

  @override
  String sessionsLastActive(String date) {
    return '最后活跃于 $date';
  }

  @override
  String get sessionsNone => '没有活跃的会话';

  @override
  String get sessionsLoadMore => '加载更多';

  @override
  String get sessionsUnsupported => '会话管理需要 Audiobookshelf 2.36 或更高版本。';

  @override
  String get sessionsLoadFailed => '无法加载已登录的设备';

  @override
  String get sessionsLegacyNotice => '此登录没有刷新会话，因此 Absorb 无法在列表中识别此设备。';

  @override
  String get sessionsRemove => '让设备退出登录';

  @override
  String get sessionsRemoveTitle => '让此设备退出登录？';

  @override
  String get sessionsRemoveContent => '这会移除它的刷新会话。在这个短期令牌过期之前，它当前的访问权限可能仍然有效。';

  @override
  String get sessionsRemoved => '设备已退出登录';

  @override
  String get sessionsRemoveFailed => '无法让该设备退出登录';

  @override
  String get sessionsSignOutAll => '让所有设备退出登录';

  @override
  String get sessionsSignOutAllTitle => '让所有设备都退出登录？';

  @override
  String get sessionsSignOutAllContent =>
      '这会移除所有刷新会话，包括此设备。现有的访问令牌在过期之前可能仍然有效。';

  @override
  String podcastScheduleServerTime(String timeZone) {
    return '计划使用服务器时间（$timeZone）';
  }

  @override
  String get podcastScheduleServerTimeUnknown => '计划使用服务器时间';

  @override
  String get editServerAddressTitle => '编辑服务器地址';

  @override
  String editServerAddressSubtitle(String username) {
    return '更新 $username 的地址。适用于服务器还是同一台、只是网址变了的情况。你的统计和下载会保留。';
  }

  @override
  String get editServerAddressField => '服务器地址';

  @override
  String get editServerAddressUpdated => '服务器地址已更新';

  @override
  String get editServerAddressFailed => '无法更新服务器地址';

  @override
  String get editServerAddressAction => '编辑服务器地址';

  @override
  String get editServerConnectionTitle => '编辑服务器连接';

  @override
  String editServerConnectionSubtitle(String username) {
    return '更新 $username 的服务器地址和自定义请求头。你的统计和下载会保留。';
  }

  @override
  String get editServerConnectionAction => '编辑服务器连接';

  @override
  String get editServerConnectionUpdated => '服务器连接已更新';

  @override
  String get editServerConnectionFailed => '无法更新服务器连接';

  @override
  String get editCustomHeadersDescription =>
      '用于 Cloudflare 隧道或反向代理。这些请求头只对此已保存的账户生效。';

  @override
  String get removeAccountAction => '移除账户';

  @override
  String get removeAccountTitle => '移除账户？';

  @override
  String removeAccountContent(String username, String server) {
    return '从已保存账户中移除 $server 上的 $username？\n\n您可以稍后通过重新登录来再次添加。';
  }

  @override
  String get switchAccountTitle => '切换账户？';

  @override
  String switchAccountContent(String username, String server) {
    return '切换到 $server 上的 $username？\n\n你当前的播放将停止，应用将重新加载另一个账户的数据。';
  }

  @override
  String get switchButton => '切换';

  @override
  String get downloadLocationSheetTitle => '下载位置';

  @override
  String get downloadLocationSheetSubtitle => '选择有声读物的保存位置';

  @override
  String get currentLocation => '当前位置';

  @override
  String get existingDownloadsWarning => '现有的下载内容会保留在其当前位置。只有新的下载内容才会使用新路径。';

  @override
  String get chooseFolder => '选择文件夹';

  @override
  String get openFolder => '打开文件夹';

  @override
  String get chooseDownloadFolder => '选择下载文件夹';

  @override
  String get storagePermissionDenied => '存储权限已被永久拒绝 - 请在应用设置中启用';

  @override
  String get openSettings => '打开设置';

  @override
  String get storagePermissionRequired => '自定义下载位置需要存储权限';

  @override
  String get cannotWriteToFolder => '无法写入该文件夹 - 请选择其他位置或在系统设置中授予文件访问权限';

  @override
  String downloadLocationSetTo(String label) {
    return '下载位置已设置为 $label';
  }

  @override
  String get resetToDefault => '重置为默认';

  @override
  String get resetToDefaultStorage => '重置为默认存储';

  @override
  String legacyDownloadsNotice(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 个下载位于旧的自定义文件夹中，已无法打开。请重新下载，或关闭此提示。',
    );
    return '$_temp0';
  }

  @override
  String get redownload => '重新下载';

  @override
  String get redownloadStarted => '正在重新下载';

  @override
  String get dismiss => '关闭';

  @override
  String get tipsAndHiddenFeatures => '技巧与隐藏功能';

  @override
  String get tipsSubtitle => '充分利用 Absorb';

  @override
  String get adminTitle => '服务器管理';

  @override
  String get adminTasksTitle => '服务器活动';

  @override
  String adminTasksRunning(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个任务运行中',
    );
    return '$_temp0';
  }

  @override
  String get adminTasksRecent => '最近的服务器活动';

  @override
  String get adminTasksEmpty => '没有正在运行的服务器任务';

  @override
  String adminTaskScanSummary(int added, int updated, int missing) {
    return '新增 $added - 更新 $updated - 缺失 $missing';
  }

  @override
  String get adminServer => '服务器';

  @override
  String get adminVersion => '版本';

  @override
  String get adminUsers => '用户';

  @override
  String get adminOnline => '在线';

  @override
  String get adminBackup => '备份';

  @override
  String get adminPurgeCache => '清除缓存';

  @override
  String get adminManage => '管理';

  @override
  String adminUsersSubtitle(int userCount, int onlineCount) {
    return '$userCount 个账户 - $onlineCount 人在线';
  }

  @override
  String get adminPodcasts => '播客';

  @override
  String get adminPodcastsSubtitle => '搜索、添加和管理节目';

  @override
  String get adminScan => '扫描';

  @override
  String get adminScanning => '正在扫描...';

  @override
  String get adminMatchAll => '匹配全部';

  @override
  String get adminMatching => '正在匹配...';

  @override
  String get adminMatchAllTitle => '匹配所有项目？';

  @override
  String adminMatchAllContent(String name) {
    return '为 $name 中的所有项目匹配元数据？这可能需要一些时间。';
  }

  @override
  String adminScanStarted(String name) {
    return '已开始扫描 $name';
  }

  @override
  String get adminBackupCreated => '备份已创建';

  @override
  String get adminBackupFailed => '备份失败';

  @override
  String get adminCachePurged => '缓存已清除';

  @override
  String get adminRmab => 'ReadMeABook';

  @override
  String get adminRmabSubtitle => '在应用中打开';

  @override
  String get adminRmabAdd => '添加 ReadMeABook 集成';

  @override
  String get adminRmabUrlTitle => 'ReadMeABook URL';

  @override
  String get adminRmabUrlHelp => '粘贴包含登录令牌的 URL。在 RMAB 的管理 -> 用户中生成。';

  @override
  String get adminRmabUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get adminRmabInvalidUrl => '请输入有效的 http(s) URL';

  @override
  String get adminRmabSaved => '已保存 ReadMeABook';

  @override
  String get adminRmabRemoved => '已移除 ReadMeABook';

  @override
  String get adminRmabReload => '重新加载';

  @override
  String get adminRmabLoadFailed => '无法加载 ReadMeABook，请检查 URL。';

  @override
  String get adminRmabConnected => '已连接';

  @override
  String get adminRmabAskAdmin => '请向您的服务器管理员获取登录 URL';

  @override
  String get adminRmabUrlHelpUser =>
      '请向您的服务器管理员获取登录 URL，管理员可在 RMAB 的管理 -> 用户中生成。';

  @override
  String get adminRmabSettingsInfo =>
      'ReadMeABook 是一个用于请求和下载有声书的自托管服务，需要由您的服务器管理员安装和设置。';

  @override
  String get rmabConfigTitle => '连接 ReadMeABook';

  @override
  String get rmabConfigExplainerAdmin =>
      'ReadMeABook 是一项可自行托管的有声书请求服务。在 RMAB 的 Admin Dashboard > Settings > API 下生成 API 令牌，然后在下方粘贴服务器 URL 和令牌。Absorb 不托管也不下载任何内容，只是把请求发送到你的服务器。';

  @override
  String get rmabConfigExplainerUser =>
      'ReadMeABook 是一项可自行托管的有声书请求服务。请向服务器管理员索取 RMAB 的 URL 和 API 令牌。Absorb 不托管也不下载任何内容，只是把请求发送到你的服务器。';

  @override
  String get rmabConfigLearnMore => '了解更多关于 ReadMeABook 的信息';

  @override
  String get rmabConfigBaseUrlLabel => 'RMAB 服务器 URL';

  @override
  String get rmabConfigBaseUrlHint => 'https://rmab.example.com';

  @override
  String get rmabConfigTokenLabel => 'API 令牌';

  @override
  String get rmabConfigTokenHint => 'rmab_...';

  @override
  String get rmabConfigLegacyUrlLabel => '网页登录 URL（可选）';

  @override
  String get rmabConfigLegacyUrlHint => 'https://rmab.example.com/?token=...';

  @override
  String get rmabConfigLegacyUrlHelp =>
      '粘贴你的自动登录 URL，这样“在浏览器视图中打开”时就是已登录状态。留空则使用普通登录。';

  @override
  String get rmabConfigHeadersHelp =>
      '随每个 ReadMeABook 请求发送的额外请求头，适用于 Cloudflare Access 等反向代理。';

  @override
  String get rmabConfigConnect => '连接';

  @override
  String get rmabConfigDisconnect => '断开连接';

  @override
  String get rmabConfigOpenWebView => '在浏览器视图中打开';

  @override
  String rmabConfigConnectedAs(String name) {
    return '已连接为 $name';
  }

  @override
  String get rmabConfigErrorInvalidUrl => '请输入有效的 http(s) URL';

  @override
  String get rmabConfigErrorMissingToken => '请输入你的 API 令牌';

  @override
  String get rmabConfigErrorUnauthorized => '令牌被服务器拒绝';

  @override
  String get rmabConfigErrorForbidden => '此令牌无权执行该操作';

  @override
  String get rmabConfigErrorNetwork => '无法连接到 RMAB。请检查 URL。';

  @override
  String get rmabConfigErrorGeneric => '无法连接';

  @override
  String get rmabConfigSavedSnackbar => 'ReadMeABook 已连接';

  @override
  String get rmabConfigDisconnectedSnackbar => 'ReadMeABook 已断开连接';

  @override
  String get rmabRequestCta => '通过 ReadMeABook 请求';

  @override
  String get rmabSearchHeader => '通过 ReadMeABook 请求';

  @override
  String get rmabSearchHint => '按书名或作者搜索';

  @override
  String get rmabSearchEmpty => '你的 ReadMeABook 服务器上没有匹配项';

  @override
  String get rmabSearchError => '无法搜索 ReadMeABook';

  @override
  String get rmabSearchPrompt => '输入书名或作者进行搜索';

  @override
  String get rmabSearchFooterPrompt => '想找别的？';

  @override
  String rmabSearchFooterCta(String query) {
    return '在 ReadMeABook 中搜索“$query”';
  }

  @override
  String get rmabBookDetailExplainer =>
      '此请求会通过你的 ReadMeABook 服务器发送，由管理员审核并处理。你可以在 ReadMeABook 磁贴的“我的请求”下跟踪进度。';

  @override
  String get rmabBookAlreadyAvailable => '已在你的媒体库中';

  @override
  String get rmabBookAlreadyRequested => '已请求过';

  @override
  String get rmabRequestSubmitting => '正在提交…';

  @override
  String get rmabRequestSent => '请求已发送';

  @override
  String get rmabRequestErrorAlreadyAvailable => '已在你的媒体库中';

  @override
  String get rmabRequestErrorBeingProcessed => '已在处理中';

  @override
  String get rmabRequestErrorDuplicate => '你已经请求过这本书';

  @override
  String get rmabRequestErrorValidation => '无法发送请求';

  @override
  String get rmabRequestErrorUserNotFound => '令牌对应的用户已不存在。请重新连接 ReadMeABook。';

  @override
  String get rmabRequestErrorIgnored => '这本书在你的忽略列表中';

  @override
  String get rmabRequestErrorGeneric => '无法发送请求';

  @override
  String get rmabRequestErrorTokenRejected => '令牌被服务器拒绝。请重新连接 ReadMeABook。';

  @override
  String get rmabMyRequestsTab => '我的请求';

  @override
  String get rmabSetupTab => '设置';

  @override
  String get rmabMyRequestsEmpty => '你还没有请求过任何书';

  @override
  String get rmabMyRequestsError => '无法加载请求';

  @override
  String get rmabMyRequestsRefresh => '刷新';

  @override
  String get rmabRequestDetailTitle => '请求详情';

  @override
  String get rmabRequestDetailStatus => '状态';

  @override
  String get rmabRequestDetailRequestedOn => '请求时间';

  @override
  String get rmabRequestDetailCompletedOn => '完成时间';

  @override
  String get rmabRequestDetailProgress => '进度';

  @override
  String get rmabStatusActive => '进行中';

  @override
  String get rmabStatusWaiting => '等待中';

  @override
  String get rmabStatusAvailable => '可用';

  @override
  String get rmabStatusDownloaded => '已下载';

  @override
  String get rmabStatusFailed => '失败';

  @override
  String get rmabStatusCancelled => '已取消';

  @override
  String get rmabStatusDenied => '已拒绝';

  @override
  String get rmabStatusUnknown => '未知';

  @override
  String narratedBy(String narrator) {
    return '朗读者: $narrator';
  }

  @override
  String get onAudible => '在 Audible 上';

  @override
  String percentComplete(String percent) {
    return '已完成 $percent%';
  }

  @override
  String get absorbing => '收听中...';

  @override
  String get absorbAgain => '重新收听';

  @override
  String get absorb => '收听';

  @override
  String get ebookOnlyNoAudio => '仅电子书 - 无音频';

  @override
  String get absorbAudioNotDownloaded => '音频未下载';

  @override
  String get absorbAudioNotDownloadedEbookOnly => '音频未下载，仅有电子书';

  @override
  String get fullyAbsorbed => '已完成';

  @override
  String get fullyAbsorbAction => '标记为已完成';

  @override
  String get fullyAbsorbAllAction => '全部标记为已完成';

  @override
  String get removeFromAbsorbing => '从收听中移除';

  @override
  String get addToAbsorbing => '添加到收听中';

  @override
  String get absorbNext => '下一个收听';

  @override
  String get absorbNextAdded => '已设为下一个收听';

  @override
  String get absorbLast => '排到最后收听';

  @override
  String get absorbNextHint => '紧接在当前播放的内容之后';

  @override
  String get absorbLastHint => '排在列表末尾';

  @override
  String get removedFromAbsorbing => '已从收听中移除';

  @override
  String get addedToAbsorbing => '已添加到收听中';

  @override
  String get removeFromContinueListening => '移出继续收听';

  @override
  String get removedFromContinueListening => '已从“继续收听”中移出';

  @override
  String get removeFromContinueReading => '从“继续阅读”中移除';

  @override
  String get removedFromContinueReading => '已从“继续阅读”中移除';

  @override
  String get sessionAdd => '添加会话';

  @override
  String sessionListenedFor(String duration) {
    return '已收听 $duration';
  }

  @override
  String sessionReadFor(String duration) {
    return '已阅读 $duration';
  }

  @override
  String get sessionStartLabel => '开始于';

  @override
  String get sessionAdded => '会话已添加';

  @override
  String get sessionAddFailed => '无法添加会话';

  @override
  String get removeSeriesFromContinueSeries => '从“继续收听系列”中移除';

  @override
  String get removedSeriesFromContinueSeries => '已从“继续收听系列”中移除';

  @override
  String get couldNotUpdate => '无法更新，请重试';

  @override
  String get addToPlaylist => '添加到播放列表';

  @override
  String get addToCollection => '添加到收藏集';

  @override
  String get downloadEbook => '下载电子书';

  @override
  String get downloadEbookAgain => '重新下载电子书';

  @override
  String get resetProgress => '重置进度';

  @override
  String get lookupLocalMetadata => '查找本地元数据';

  @override
  String get reLookupLocalMetadata => '重新查找本地元数据';

  @override
  String get clearLocalMetadata => '清除本地元数据';

  @override
  String get searchOnGoodreads => '在 Goodreads 上搜索';

  @override
  String get editServerDetails => '编辑服务器详情';

  @override
  String get encodeTab => '编码';

  @override
  String get codec => '编解码器';

  @override
  String get bitrate => '比特率';

  @override
  String get channels => '声道';

  @override
  String get mono => '单声道';

  @override
  String get stereo => '立体声';

  @override
  String get startM4bEncode => '开始 M4B 编码';

  @override
  String get encodeStarted => 'M4B 编码已开始';

  @override
  String get encodeFailed => '无法开始编码';

  @override
  String get encodeFinished => 'M4B 编码已完成';

  @override
  String get currentlyLabel => '当前：';

  @override
  String encodeOutputPathNote(String path) {
    return '完成的 M4B 会放入你的有声书文件夹：$path/';
  }

  @override
  String encodeBackupNote(String itemId) {
    return '原始音频文件的备份会保存在：/metadata/cache/items/$itemId/。请定期清理项目缓存。';
  }

  @override
  String get encodeTimeNote => '编码最多可能需要 30 分钟。';

  @override
  String get encodeRescanNote => '如果你关闭了监视功能，之后需要重新扫描这本有声书。';

  @override
  String get aboutSection => '关于';

  @override
  String chaptersCount(int count) {
    return '章节 ($count)';
  }

  @override
  String audioTracksCount(int count) {
    return '音轨 ($count)';
  }

  @override
  String libraryFilesCount(int count) {
    return '媒体库文件 ($count)';
  }

  @override
  String get chapters => '章节';

  @override
  String get noChaptersBook => '这本书没有章节';

  @override
  String get noChaptersPodcast => '这个播客没有章节';

  @override
  String get failedToLoad => '加载失败';

  @override
  String startedDate(String date) {
    return '开始于 $date';
  }

  @override
  String finishedDate(String date) {
    return '完成于 $date';
  }

  @override
  String andCountMore(int count) {
    return '还有 $count 个';
  }

  @override
  String get markAsFullyAbsorbedQuestion => '标记为已完成？';

  @override
  String get markAsFullyAbsorbedContent => '这将把你的进度设置为100%，如果这本书正在播放则停止播放。';

  @override
  String get markedAsFinishedNiceWork => '已标记为完成 - 干得漂亮！';

  @override
  String get failedToUpdateCheckConnection => '更新失败 - 请检查您的网络连接';

  @override
  String get markedFinishedWillSync => '已标记为听完，联网后会同步';

  @override
  String get markAsNotFinishedQuestion => '标记为未完成？';

  @override
  String get markAsNotFinishedContent => '这将清除完成状态，但保留你当前的位置。';

  @override
  String get unmark => '取消标记';

  @override
  String get markedAsNotFinishedBackAtIt => '已标记为未完成 - 继续加油！';

  @override
  String get resetProgressQuestion => '重置进度？';

  @override
  String get resetProgressListeningAndReading => '你的收听进度和阅读进度都会回到 0%。';

  @override
  String get resetProgressListening => '你的收听进度会回到 0%。';

  @override
  String get resetProgressReading => '你的阅读进度会回到 0%。';

  @override
  String get resetProgressMarksUnread => '这本书也会被标记为未读。';

  @override
  String get resetProgressCantUndo => '此操作无法撤销。';

  @override
  String get progressResetFreshStart => '进度已重置 - 全新开始！';

  @override
  String get clearLocalMetadataQuestion => '清除本地元数据？';

  @override
  String get clearLocalMetadataContent => '这将删除本地存储的元数据并恢复为服务器上的内容。';

  @override
  String get localMetadataCleared => '本地元数据已清除';

  @override
  String get saveEbook => '保存电子书';

  @override
  String get noEbookFileFound => '未找到电子书文件';

  @override
  String get bookmark => '书签';

  @override
  String get bookmarks => '书签';

  @override
  String bookmarksWithCount(int count) {
    return '书签 ($count)';
  }

  @override
  String get playbackSpeed => '播放速度';

  @override
  String get noBookmarksYet => '暂无书签';

  @override
  String get longPressBookmarkHint => '长按书签按钮快速保存';

  @override
  String get addBookmark => '添加书签';

  @override
  String get editBookmark => '编辑书签';

  @override
  String get titleLabel => '标题';

  @override
  String get noteOptionalLabel => '备注（可选）';

  @override
  String get editLayout => '编辑布局';

  @override
  String get inMenu => '在菜单中';

  @override
  String get bookmarkAdded => '已添加书签';

  @override
  String get startPlayingSomethingFirst => '请先开始播放内容';

  @override
  String get playbackHistory => '播放历史';

  @override
  String get historyLocalTab => '历史';

  @override
  String get historyServerTab => '会话';

  @override
  String get historyNoServerSessions => '此项目还没有服务器会话';

  @override
  String get historyServerLoadFailed => '无法加载服务器会话';

  @override
  String get clearHistoryTooltip => '清除历史';

  @override
  String get tapEventToJump => '点击事件跳转到对应位置';

  @override
  String get noHistoryYet => '暂无历史';

  @override
  String jumpedToPosition(String position) {
    return '已跳转到 $position';
  }

  @override
  String get jumpUndoMessage => '已移动你的位置';

  @override
  String get jumpUndoAction => '撤销';

  @override
  String booksInSeriesCount(int count) {
    return '本系列共 $count 本书';
  }

  @override
  String bookNumber(String number) {
    return '第 $number 本';
  }

  @override
  String downloadRemainingCount(int count) {
    return '剩余下载 ($count)';
  }

  @override
  String get downloadAll => '全部下载';

  @override
  String get markAllNotFinished => '全部标记为未完成';

  @override
  String get markAllFinished => '全部标记为已完成';

  @override
  String get markAllNotFinishedQuestion => '全部标记为未完成？';

  @override
  String get fullyAbsorbSeries => '将系列全部标记为已完成？';

  @override
  String get turnAutoDownloadOff => '关闭自动下载';

  @override
  String get turnAutoDownloadOn => '开启自动下载';

  @override
  String get autoDownloadThisSeries => '自动下载此系列？';

  @override
  String get autoDownloadSeriesContent => '边听边自动下载后续书籍。';

  @override
  String get standalone => '独立';

  @override
  String get episodes => '剧集';

  @override
  String get noEpisodesFound => '未找到剧集';

  @override
  String get markFinished => '标记为完成';

  @override
  String get markUnfinished => '标记为未完成';

  @override
  String get allEpisodes => '全部剧集';

  @override
  String get aboutThisEpisode => '关于本集';

  @override
  String get reversePlayOrder => '倒序播放';

  @override
  String selectedCount(int count) {
    return '已选择 $count 项';
  }

  @override
  String get selectAll => '全选';

  @override
  String get deselectAll => '取消全选';

  @override
  String get autoDownloadThisPodcast => '自动下载此播客？';

  @override
  String get autoDownloadPodcastContent => '边听边自动下载后续剧集。';

  @override
  String get download => '下载';

  @override
  String get deleteDownload => '删除下载';

  @override
  String get casting => '投屏';

  @override
  String get castingTo => '正在投屏到';

  @override
  String get editDetails => '编辑详情';

  @override
  String get quickMatch => '快速匹配';

  @override
  String get quickMatchNoUpdates => '无需更新';

  @override
  String get custom => '自定义';

  @override
  String get authorOptionalLabel => '作者（可选）';

  @override
  String get noResultsFound => '未找到结果。\n请调整搜索条件或提供商。';

  @override
  String get searchForMetadataAbove => '搜索上方的元数据';

  @override
  String get applyThisMatch => '应用此匹配？';

  @override
  String get metadataUpdated => '元数据已更新';

  @override
  String get failedToUpdateMetadata => '元数据更新失败';

  @override
  String get subtitleLabel => '副标题';

  @override
  String get authorLabel => '作者';

  @override
  String get narratorLabel => '朗读者';

  @override
  String get seriesLabel => '系列';

  @override
  String get addSeries => 'Add series';

  @override
  String get removeSeries => 'Remove series';

  @override
  String get descriptionLabel => '描述';

  @override
  String get publisherLabel => '出版商';

  @override
  String get yearLabel => '年份';

  @override
  String get genresLabel => '分类';

  @override
  String get tagsLabel => '标签';

  @override
  String get commaSeparated => '逗号分隔';

  @override
  String get asinLabel => 'ASIN';

  @override
  String get isbnLabel => 'ISBN';

  @override
  String get coverImage => '封面图片';

  @override
  String get coverRemove => '移除封面';

  @override
  String get coverRemoveConfirm => '移除这本书的封面？将改为显示自动生成的标题卡。';

  @override
  String get coverRemoved => '封面已移除';

  @override
  String get coverRemoveFailed => '无法移除封面';

  @override
  String get coverUrlLabel => '封面 URL';

  @override
  String get coverUrlHint => 'https://...';

  @override
  String get localMetadata => '本地元数据';

  @override
  String get overrideLocalDisplay => '覆盖本地显示';

  @override
  String get metadataSavedLocally => '元数据已本地保存';

  @override
  String get notes => '笔记';

  @override
  String get newNote => '新建笔记';

  @override
  String get editNote => '编辑笔记';

  @override
  String get noNotesYet => '暂无笔记';

  @override
  String get markdownIsSupported => '支持 Markdown';

  @override
  String get markdownMd => 'Markdown (.md)';

  @override
  String get keepsFormattingIntact => '保留完整格式';

  @override
  String get plainTextTxt => '纯文本 (.txt)';

  @override
  String get simpleTextNoFormatting => '简单文本，无格式';

  @override
  String get untitledNote => '无标题笔记';

  @override
  String get titleHint => '标题';

  @override
  String get noteBodyHint => '写下你的笔记...（支持 Markdown）';

  @override
  String get nothingToPreview => '暂无预览内容';

  @override
  String get audioEnhancements => '音频增强';

  @override
  String get presets => '预设';

  @override
  String get equalizer => '均衡器';

  @override
  String get effects => '效果';

  @override
  String get bassBoost => '低音增强';

  @override
  String get surround => '环绕声';

  @override
  String get loudness => '响度';

  @override
  String get pitch => '音调';

  @override
  String get monoAudio => '单声道音频';

  @override
  String get skipSilence => 'Skip Silence';

  @override
  String get resetAll => '全部重置';

  @override
  String get collectionNotFound => '未找到收藏集';

  @override
  String get deleteCollection => '删除收藏集';

  @override
  String get deleteCollectionContent => '你确定要删除此收藏集吗？';

  @override
  String get deleteCollectionFailed => '无法删除收藏集';

  @override
  String get deletePermissionRequired => '需要删除权限。请让超级管理员授予你删除权限。';

  @override
  String get deleteFilesCheckbox => '同时删除服务器上的文件';

  @override
  String get deleteFilesCheckedHint => '文件会从服务器上永久删除。';

  @override
  String get deleteFilesUncheckedHint => '文件会保留在服务器上，因此下次扫描媒体库时可能会重新添加。';

  @override
  String get deleteFromServerAction => '从服务器删除';

  @override
  String get deleteFromServerTitle => '从服务器删除';

  @override
  String deleteFromServerContent(String title) {
    return '从 Audiobookshelf 中删除“$title”？';
  }

  @override
  String deletedFromServer(String title) {
    return '已删除“$title”';
  }

  @override
  String get deleteFromServerFailed => '无法删除。请查看服务器日志。';

  @override
  String get playlistNotFound => '未找到播放列表';

  @override
  String get deletePlaylist => '删除播放列表';

  @override
  String get deletePlaylistContent => '你确定要删除此播放列表吗？';

  @override
  String get newPlaylist => '新建播放列表';

  @override
  String get playlistNameHint => '播放列表名称';

  @override
  String addedToName(String name) {
    return '已添加到 \"$name\"';
  }

  @override
  String get failedToAdd => '添加失败';

  @override
  String get newCollection => '新建收藏集';

  @override
  String get collectionNameHint => '收藏集名称';

  @override
  String get listsNewCollectionSubtitle => '把书归到一个你自己保存的列表中';

  @override
  String get listsNewCollectionNeedsBookSubtitle => '创建时至少需要一本书';

  @override
  String get listsNewPlaylistSubtitle => '把书排成顺序，依次收听';

  @override
  String get listsAddBooksNow => '现在添加书籍';

  @override
  String get listsPickBooksNext => '接下来你要选书。此服务器上的收藏集至少需要一本书。';

  @override
  String get listsCreate => '创建';

  @override
  String get listsCollectionNeedsBook => '收藏集至少需要一本书，因此没有创建。';

  @override
  String get listsCreateFailed => '无法创建';

  @override
  String get castToDevice => '投屏到设备';

  @override
  String get settingsGroupCasting => '投放';

  @override
  String get castThroughPhoneLabel => '通过这部手机投放';

  @override
  String get castThroughPhoneSubtitle =>
      '适用于投放设备无法自行访问的服务器。投放期间手机必须保持在同一个 Wi-Fi 下';

  @override
  String get castNarratedUnavailable => '由电子书朗读的书无法投放';

  @override
  String get searchingForCastDevices => '正在搜索投屏设备...';

  @override
  String get castDevice => '投屏设备';

  @override
  String get stopCasting => '停止投屏';

  @override
  String get disconnect => '断开连接';

  @override
  String get audioOutput => '音频输出';

  @override
  String get noOutputDevicesFound => '未找到输出设备';

  @override
  String get welcomeToAbsorb => '欢迎使用 Absorb';

  @override
  String get welcomeTagline => '一个 Audiobookshelf 客户端。';

  @override
  String get welcomeAbsorbingTitle => '正在收听';

  @override
  String get welcomeAbsorbingIntro => '我们用 \"absorb\" 代替 \"播放\" 和 \"收听\"。';

  @override
  String get welcomeAbsorbingTabBullet => '正在收听标签页 - 你当前正在收听的内容';

  @override
  String get welcomeAbsorbButtonBullet => 'Absorb 按钮 - 开始播放';

  @override
  String get welcomeFullyAbsorbBullet => 'Fully Absorb - 标记为已完成';

  @override
  String get welcomeGettingAroundTitle => '界面操作';

  @override
  String get welcomeGettingAroundBody =>
      '点击任意封面打开详情。继续收听卡片不一样 - 点击立即播放，长按打开详情。';

  @override
  String get welcomeMakeItYoursTitle => '个性化设置';

  @override
  String get welcomeMakeItYoursBody =>
      '在设置中自定义 Absorb 以符合你的喜好。其中的「技巧与隐藏功能」区块值得一看。';

  @override
  String get getStarted => '开始使用';

  @override
  String get showMore => '显示更多';

  @override
  String get showLess => '显示更少';

  @override
  String get readMore => '阅读更多';

  @override
  String get removeDownloadQuestion => '移除下载？';

  @override
  String get removeDownloadContent => '这将从你的设备中移除。';

  @override
  String get removeWhichDownload => '有声书和电子书都在这台设备上。请选择要移除哪一个。';

  @override
  String get downloadRemoved => '下载已移除';

  @override
  String get finished => '已完成';

  @override
  String get saved => '已保存';

  @override
  String get selectLibrary => '选择媒体库';

  @override
  String get switchLibraryTooltip => '切换媒体库';

  @override
  String get refreshTooltip => '刷新';

  @override
  String get openNowPlayingTooltip => '打开正在播放';

  @override
  String get previousChapterTooltip => '上一章';

  @override
  String get nextChapterTooltip => '下一章';

  @override
  String get noBooksFound => '未找到书籍';

  @override
  String get userFallback => '用户';

  @override
  String get rootAdmin => '超级管理员';

  @override
  String get admin => '管理员';

  @override
  String get serverAdmin => '服务器管理员';

  @override
  String get serverAdminSubtitle => '管理用户、媒体库和服务器设置';

  @override
  String serverUpdateAvailable(String version) {
    return '服务器有可用更新 $version';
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
  String get justNow => '刚刚';

  @override
  String minutesAgo(int count) {
    return '$count 分钟前';
  }

  @override
  String hoursAgo(int count) {
    return '$count 小时前';
  }

  @override
  String daysAgo(int count) {
    return '$count 天前';
  }

  @override
  String get audible => 'Audible';

  @override
  String get iTunes => 'iTunes';

  @override
  String get openLibrary => '打开媒体库';

  @override
  String get root => '超级管理员';

  @override
  String get coverPlayPause => '点击封面播放/暂停';

  @override
  String get coverPlayPauseOnSubtitle => '开启 - 点击封面播放/暂停';

  @override
  String get coverPlayPauseOffSubtitle => '关闭 - 使用控制栏中的播放/暂停按钮';

  @override
  String get cardBackground => '卡片背景';

  @override
  String get bookCardsBackground => '书籍卡片';

  @override
  String get bookCardsBackgroundSubtitle => '播放卡片和书籍详情的背景';

  @override
  String get cardBackgroundBlurred => '模糊';

  @override
  String get cardBackgroundGradient => '渐变';

  @override
  String get cardBackgroundSolid => '纯色';

  @override
  String get cardMotionTitle => 'While playing';

  @override
  String get cardMotionSubtitle => 'On the card of the book that is playing';

  @override
  String get cardMotionGlow => 'Glow';

  @override
  String get cardMotionFireflies => 'Fireflies';

  @override
  String get cardBackgroundTonal => '色调';

  @override
  String get watchVersionMismatchTitle => '手表和手机版本不一致';

  @override
  String get keyboardShortcuts => '键盘快捷键';

  @override
  String get startWithWindowsLabel => 'Start with Windows';

  @override
  String get startWithWindowsSubtitle =>
      'Open the app when you sign in to this computer';

  @override
  String get startWithWindowsFailed => 'Could not change this in Windows';

  @override
  String get shortcutPlayPause => '播放或暂停';

  @override
  String get shortcutSkip => '快退或快进';

  @override
  String get shortcutChapter => '上一章或下一章';

  @override
  String get shortcutTabs => '切换标签页';

  @override
  String get shortcutSearch => '搜索';

  @override
  String get shortcutBack => '返回';

  @override
  String get shortcutKeysPlayPause => '空格键';

  @override
  String shortcutKeysSkip(String mod) {
    return '$mod + 左或右方向键';
  }

  @override
  String shortcutKeysChapter(String mod) {
    return '$mod + Shift + 左或右方向键';
  }

  @override
  String shortcutKeysTabs(String mod) {
    return '$mod + 1 至 5';
  }

  @override
  String shortcutKeysSearch(String mod) {
    return '$mod + F';
  }

  @override
  String shortcutKeysSettings(String mod) {
    return '$mod + 逗号';
  }

  @override
  String get shortcutKeysBack => 'Alt + 左方向键，或鼠标的后退键';

  @override
  String get watchVersionOlderBody =>
      '手表上的 Absorb 版本比这部手机上的旧。请在手表应用的设置中开启自动更新，或安装新的手表应用。';

  @override
  String get watchVersionNewerBody =>
      '手表上的 Absorb 版本比这部手机上的新。请更新这部手机上的 Absorb，让两者保持一致。';

  @override
  String get cardBackgroundHydroDip => '水转印';

  @override
  String get cardBackgroundSoak => '浸染';

  @override
  String get cardBackgroundSoakIn => '渗入';

  @override
  String get cardSwipeStyle => '卡片滑动样式';

  @override
  String get cardSwipeStyleClassic => '经典';

  @override
  String get cardSwipeStyleCarousel => '轮播';

  @override
  String get cardSwipeStyleStack => '堆叠';

  @override
  String get queueModeMergedSubtitle => '可选择停止播放、手动队列，或自动播放下一项';

  @override
  String get queueModeSeriesLabel => '系列';

  @override
  String get queueModeShowLabel => '播客';

  @override
  String get queueModeInfoSeries => '系列';

  @override
  String get queueModeInfoSeriesDesc => '自动播放同系列的下一本书，或播客节目的下一集。';

  @override
  String get resetButtonGridQuestion => '确认重置按钮布局？';

  @override
  String get resetButtonGridContent => '这将恢复默认的按钮布局、顺序和开关设置。';

  @override
  String get reset => '重置';

  @override
  String get buttonGridReset => '按钮网格已重置';

  @override
  String get resetButtonGrid => '重置按钮布局';

  @override
  String get chapterBarrierOnRewind => '倒回时遵守章节边界';

  @override
  String get chapterBarrierInfoTitle => '章节边界';

  @override
  String get chapterBarrierInfoContent =>
      '快退时，播放会停在当前章节的开头，而不是退到上一章。\n\n在 2 秒内双击快退按钮，即可越过边界。';

  @override
  String get chapterBarrierOnRewindOnSubtitle => '开启 - 倒回会停在章节开头';

  @override
  String get chapterBarrierOnRewindOffSubtitle => '关闭 - 倒回可以越过章节边界';

  @override
  String autoRewindOnSubtitleFormat(String min, String max) {
    return '开启 - 根据暂停时长倒回 $min 至 $max 秒';
  }

  @override
  String get rewindOnSessionStart => '新会话开始时倒回';

  @override
  String get rewindOnSessionStartInfoContent =>
      '通常的自动倒回是在活动会话中从暂停恢复时触发。此设置会在开始全新会话时也倒回一次，例如应用被关闭、播放已停止，或你重新打开应用之后。\n\n开启后，每次新会话开始时都会按最大倒回量完整倒回，让你重听上次停下的地方。';

  @override
  String rewindOnSessionStartOnSubtitle(String seconds) {
    return '开启 - 新会话开始时倒回 $seconds 秒';
  }

  @override
  String rewindActivationDelayValue(String seconds) {
    return '$seconds 秒以上';
  }

  @override
  String rewindRangeValue(String min, String max) {
    return '$min 秒 – $max 秒';
  }

  @override
  String rewindSecondsPause(String seconds) {
    return '暂停 $seconds 秒';
  }

  @override
  String rewindMinPause(String minutes) {
    return '暂停 $minutes 分钟';
  }

  @override
  String rewindHrPause(String hours) {
    return '暂停 $hours 小时';
  }

  @override
  String get rewindOneHrPause => '暂停 1 小时';

  @override
  String speedValue(String speed) {
    return '${speed}x';
  }

  @override
  String secondsValue(String seconds) {
    return '$seconds 秒';
  }

  @override
  String minutesValue(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get chimeBeforeSleep => '睡前提示音';

  @override
  String get chimeBeforeSleepOnSubtitle => '在定时器即将结束时播放轻柔的提示铃声';

  @override
  String get chimeBeforeSleepOffSubtitle => '睡前无提示音';

  @override
  String get windDownDuration => '渐弱时长';

  @override
  String windDownDurationSubtitle(int seconds) {
    return '定时结束$seconds 秒前开始淡出并提示';
  }

  @override
  String fadeVolumeOnSubtitleDynamic(int seconds) {
    return '在最后 $seconds 秒内逐渐降低音量';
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
  String get endOfChapterShort => '章节结束';

  @override
  String get endOfChapterOnSubtitle => '在当前章节结束时停止播放';

  @override
  String get endOfChapterOffSubtitle => '使用睡眠定时器';

  @override
  String get showExplicitBadge => '显示敏感内容标记';

  @override
  String get showExplicitBadgeOnSubtitle => '敏感内容会显示 “E” 标记';

  @override
  String get showExplicitBadgeOffSubtitle => '关闭 - 隐藏敏感内容标记';

  @override
  String get showEbookBadge => '显示电子书标记';

  @override
  String get showEbookBadgeOnSubtitle => '带有电子书的书籍会在封面上显示书本图标';

  @override
  String get showEbookBadgeOffSubtitle => '关闭 - 隐藏电子书标记';

  @override
  String get libraryFallback => '媒体库';

  @override
  String get preReleaseUpdatesInfoTitle => '预发布版更新';

  @override
  String get preReleaseUpdatesInfoContent =>
      '开启后，更新检查还会通知你 GitHub 上的 alpha 版和预发布版。这些版本可能不太稳定，但包含最新的功能和修复。';

  @override
  String get includePreReleases => '包含预发布版';

  @override
  String get includePreReleasesOnSubtitle => '开启 - 同时检查 alpha 版和预发布版';

  @override
  String get includePreReleasesOffSubtitle => '关闭 - 仅检查稳定版';

  @override
  String get setTooltip => '设置';

  @override
  String get saveAbsorbBackup => '保存 Absorb 备份';

  @override
  String get checkForUpdate => '检查更新';

  @override
  String get onLatestVersion => '你使用的已是最新版本';

  @override
  String get updateAvailable => '有可用更新';

  @override
  String get preReleaseAvailable => '有可用的预发布版';

  @override
  String updateDialogContent(String kind, String latest, String current) {
    return 'Absorb 有新的$kind可用：$latest\n\n你当前使用的是 $current。';
  }

  @override
  String get updateKindPreRelease => '预发布版';

  @override
  String get updateKindVersion => '版本';

  @override
  String get downloadButton => '下载';

  @override
  String get updateDownloading => '正在下载更新...';

  @override
  String get updateInstallPermissionDenied =>
      '安装权限被拒绝。请在系统设置中为 Absorb 开启“安装未知应用”。';

  @override
  String get updateOpeningInBrowser => '应用内更新失败，正在打开浏览器';

  @override
  String get sendToEreader => '发送到电子阅读器';

  @override
  String sendingToEreader(String device) {
    return '正在发送到 $device...';
  }

  @override
  String sendToEreaderSuccess(String device) {
    return '已发送到 $device';
  }

  @override
  String get sendToEreaderFailed => '无法发送电子书';

  @override
  String get pickEreaderDevice => '选择设备';

  @override
  String get adminEmail => '邮件';

  @override
  String get adminEmailSubtitle => 'SMTP 和电子阅读器设备';

  @override
  String get smtpSection => 'SMTP';

  @override
  String get smtpSetupGuide => '设置指南';

  @override
  String get smtpHost => '主机';

  @override
  String get smtpPort => '端口';

  @override
  String get smtpSecure => '安全连接';

  @override
  String get smtpRejectUnauthorized => '拒绝未经授权的 TLS';

  @override
  String get smtpUser => '用户名';

  @override
  String get smtpPass => '密码';

  @override
  String get smtpFromAddress => '发件地址';

  @override
  String get smtpTestAddress => '测试地址';

  @override
  String get smtpSendTest => '发送测试';

  @override
  String get smtpSaveSettings => '保存';

  @override
  String get smtpSaved => '邮件设置已保存';

  @override
  String get smtpSaveFailed => '无法保存邮件设置';

  @override
  String get smtpTestSent => '测试邮件已发送';

  @override
  String get smtpTestFailed => '测试邮件发送失败';

  @override
  String get ereaderDevicesTitle => '电子阅读器设备';

  @override
  String get ereaderDevicesEmpty => '还没有设备。请在下方添加。';

  @override
  String get addEreaderDevice => '添加设备';

  @override
  String get editEreaderDevice => '编辑设备';

  @override
  String get deleteEreaderDevice => '删除';

  @override
  String get ereaderDeviceName => '名称';

  @override
  String get ereaderDeviceEmail => '邮箱';

  @override
  String get ereaderAvailability => '谁可以使用此设备';

  @override
  String get ereaderAvailAdminOrUp => '仅管理员';

  @override
  String get ereaderAvailUserOrUp => '所有用户';

  @override
  String get ereaderAvailGuestOrUp => '所有人';

  @override
  String get ereaderAvailSpecificUsers => '指定用户';

  @override
  String ereaderSpecificUsersN(int count) {
    return '指定用户 ($count)';
  }

  @override
  String get ereaderDevicesSaved => '设备已保存';

  @override
  String get ereaderDevicesSaveFailed => '无法保存设备';

  @override
  String libraryCountOne(int count) {
    return '$count 个媒体库';
  }

  @override
  String libraryCountOther(int count) {
    return '$count 个媒体库';
  }

  @override
  String serverVersionLabel(String version) {
    return '服务器 $version';
  }

  @override
  String appVersionServerSuffix(String version) {
    return '  ·  服务器 $version';
  }

  @override
  String backupDateFormat(int month, int day, int year) {
    return '$year/$month/$day';
  }

  @override
  String get backupDetailsSeparator => ' · ';

  @override
  String get bookmarksSortedByPositionReversed => '按位置排序（倒序）';

  @override
  String bookmarksJumpShortContent(String title, String position) {
    return '“$title”，位置 $position';
  }

  @override
  String get deleteBookmarkQuestion => '删除书签？';

  @override
  String get cardIconsOnlyChip => '仅图标';

  @override
  String get cardMoreInGridChip => '更多';

  @override
  String get cardLayoutHidden => '已隐藏';

  @override
  String get roundNameWake => '屏幕常亮';

  @override
  String get roundNameFind => '定位';

  @override
  String get roundNameTranscript => '文字稿';

  @override
  String cardLayoutLimit(int count) {
    return '卡片上最多 $count 个按钮';
  }

  @override
  String cardLayoutLimitBar(int count) {
    return '栏中最多 $count 个按钮，包括“更多”';
  }

  @override
  String get speed => '速度';

  @override
  String get details => '详情';

  @override
  String get episodeDetailsLabel => '单集详情';

  @override
  String get bookDetailsLabel => '书籍详情';

  @override
  String get equalizerShort => 'EQ';

  @override
  String get equalizerLabel => '音频增强';

  @override
  String get cast => '投放';

  @override
  String castingToDevice(String device) {
    return '正在投放到 $device';
  }

  @override
  String castToDeviceNamed(String device) {
    return '投放到 $device';
  }

  @override
  String get historyShort => '历史';

  @override
  String atPosition(String position) {
    return '位置 $position';
  }

  @override
  String chaptersChip(int count) {
    return '$count 章';
  }

  @override
  String chapterNumber(int number) {
    return '第 $number 章';
  }

  @override
  String kbpsValue(int value) {
    return '$value kbps';
  }

  @override
  String get fileInfoTitle => '文件信息';

  @override
  String fileInfoFileCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get fileInfoNone => '这本书没有文件详情。';

  @override
  String get fileInfoAudio => '音频';

  @override
  String get fileInfoEbook => '电子书';

  @override
  String get fileInfoOther => '其他文件';

  @override
  String get fileInfoBookOrbitNote => 'BookOrbit 不提供编解码器或比特率信息。';

  @override
  String fileInfoChannels(int count) {
    return '$count 个声道';
  }

  @override
  String get fileInfoCover => '封面';

  @override
  String get fileInfoMetadata => '元数据';

  @override
  String get fileInfoSupplement => '附加文件';

  @override
  String get fileInfoPathCopied => '路径已复制';

  @override
  String get resetMayNotHaveSynced => '重置可能尚未同步，请检查你的服务器';

  @override
  String failedToDownloadEbook(int code) {
    return '无法下载电子书 ($code)';
  }

  @override
  String get serverReturnedErrorPage => '服务器返回的是错误页面，而不是电子书文件';

  @override
  String ebookSaved(String filename) {
    return '已保存：$filename';
  }

  @override
  String errorSavingEbook(String error) {
    return '保存电子书时出错：$error';
  }

  @override
  String failedToSaveError(String error) {
    return '保存失败：$error';
  }

  @override
  String get adminBackupsLabel => '备份';

  @override
  String get adminListeningNow => '正在收听';

  @override
  String get adminLibraries => '媒体库';

  @override
  String get adminLibraryShows => '个播客';

  @override
  String get adminLibraryBooks => '本书';

  @override
  String get adminLibraryFolders => '个文件夹';

  @override
  String get adminLibrarySize => '大小';

  @override
  String get adminLibraryDuration => '时长';

  @override
  String adminLibraryIssues(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个缺失或无效的项目',
    );
    return '$_temp0';
  }

  @override
  String get adminLibraryReview => '检查';

  @override
  String get adminMissingTitle => '缺失的项目';

  @override
  String adminMissingSubtitle(String library) {
    return '$library 中文件缺失或无法读取的条目';
  }

  @override
  String get adminMissingNone => '没有缺失或无效的项目';

  @override
  String get adminMissingBadge => '缺失';

  @override
  String get adminInvalidBadge => '无效';

  @override
  String get adminMissingDeleteTitle => '移除条目';

  @override
  String adminMissingDeleteOneContent(String title) {
    return '从 Audiobookshelf 中移除“$title”？';
  }

  @override
  String adminMissingDeleteManyContent(int count) {
    return '从 Audiobookshelf 中移除 $count 个条目？';
  }

  @override
  String adminMissingDeleteCount(int count) {
    return '删除 $count 个';
  }

  @override
  String adminMissingRemovedOne(String title) {
    return '已移除 $title';
  }

  @override
  String adminMissingRemovedMany(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移除 $count 个条目',
    );
    return '$_temp0';
  }

  @override
  String get adminMissingDeleteFailed => '无法删除条目';

  @override
  String get adminMatchAction => '匹配';

  @override
  String adminMatchingStarted(String name) {
    return '已开始匹配 $name';
  }

  @override
  String get adminMatchFailed => '失败';

  @override
  String adminScanFailed(String name) {
    return '无法扫描 $name';
  }

  @override
  String get adminPurgeCacheFailed => '失败';

  @override
  String get adminUsersRootBadge => '超级管理员';

  @override
  String get adminUsersAdminBadge => '管理员';

  @override
  String get adminUsersDisabledBadge => '已停用';

  @override
  String get adminUsersEditUserTooltip => '编辑用户';

  @override
  String get adminUsersOnlineNow => '当前在线';

  @override
  String adminUsersLastSeen(String time) {
    return '最后上线 $time';
  }

  @override
  String get adminUsersNever => '从未';

  @override
  String get adminUsersTotal => '总计';

  @override
  String get adminUsersNoReadingActivity => '没有阅读记录';

  @override
  String get adminUsersLoadingDots => '正在加载...';

  @override
  String get adminUsersLoadMoreSessions => '加载更多会话';

  @override
  String get adminUsersNoRecentSessions => '没有最近的会话';

  @override
  String get adminUsersLibraryProgress => '媒体库进度';

  @override
  String adminUsersLoadMoreRemaining(int count) {
    return '加载更多（还剩 $count 个）';
  }

  @override
  String adminUsersMonthsAgo(int count) {
    return '$count 个月前';
  }

  @override
  String get adminUsersNewUser => '新用户';

  @override
  String get adminUsersEditUser => '编辑用户';

  @override
  String get adminUsersUsername => '用户名';

  @override
  String get adminUsersEnterUsername => '输入用户名';

  @override
  String get adminUsersPassword => '密码';

  @override
  String get adminUsersNewPassword => '新密码';

  @override
  String get adminUsersEnterPassword => '输入密码';

  @override
  String get adminUsersLeaveBlankToKeep => '留空则保持当前密码';

  @override
  String get adminUsersAccountType => '账户类型';

  @override
  String get adminUsersTypeGuest => '访客';

  @override
  String get adminUsersTypeUser => '用户';

  @override
  String get adminUsersTypeAdmin => '管理员';

  @override
  String get adminUsersStatus => '状态';

  @override
  String get adminUsersAccountActive => '账户已启用';

  @override
  String get adminUsersAccountActiveSub => '已停用的账户无法登录';

  @override
  String get adminUsersLocked => '已锁定';

  @override
  String get adminUsersLockedSub => '禁止修改密码';

  @override
  String get adminUsersPermissions => '权限';

  @override
  String get adminUsersPermDownload => '下载';

  @override
  String get adminUsersPermUpdate => '更新';

  @override
  String get adminUsersPermUpdateSub => '编辑元数据和媒体库项目';

  @override
  String get adminUsersPermDelete => '删除';

  @override
  String get adminUsersPermUpload => '上传';

  @override
  String get adminUsersPermExplicit => '不宜内容';

  @override
  String get adminUsersLibraryAccess => '媒体库访问';

  @override
  String get adminUsersAccessAllLibraries => '访问所有媒体库';

  @override
  String get adminUsersCreateUser => '创建用户';

  @override
  String get adminUsersSaveChanges => '保存更改';

  @override
  String get adminUsersUsernameRequired => '必须填写用户名';

  @override
  String get adminUsersPickLibrary => '请至少选择一个媒体库，或开启访问所有媒体库';

  @override
  String get adminUsersPasswordRequired => '必须填写密码';

  @override
  String get adminUsersUserCreated => '用户已创建';

  @override
  String get adminUsersUserUpdated => '用户已更新';

  @override
  String get adminUsersFailedCreate => '无法创建用户';

  @override
  String get adminUsersFailedUpdate => '无法更新用户';

  @override
  String get adminUsersThisUser => '此用户';

  @override
  String get adminUsersDeleteUserTitle => '删除用户？';

  @override
  String adminUsersDeleteUserContent(String name) {
    return '永久删除 $name？';
  }

  @override
  String adminUsersUserDeleted(String name) {
    return '$name 已删除';
  }

  @override
  String get adminUsersFailedDelete => '无法删除用户';

  @override
  String get adminUsersUnlinkOpenId => '取消关联 OpenID';

  @override
  String get adminUsersUnlinkOpenIdTitle => '取消关联 OpenID？';

  @override
  String adminUsersUnlinkOpenIdContent(String name) {
    return '移除 $name 的 OpenID 关联？他们需要再次使用 OpenID 登录才能重新关联。';
  }

  @override
  String get adminUsersOpenIdUnlinked => '已取消关联 OpenID';

  @override
  String get adminUsersFailedUnlinkOpenId => '无法取消关联 OpenID';

  @override
  String adminUsersByAuthor(String author) {
    return '作者：$author';
  }

  @override
  String get adminUsersListened => '已收听';

  @override
  String get adminUsersStartedAtPosition => '开始位置';

  @override
  String get adminUsersEndedAtPosition => '结束位置';

  @override
  String get adminUsersTotalDuration => '总时长';

  @override
  String get adminUsersStarted => '开始时间';

  @override
  String get adminUsersUpdated => '更新时间';

  @override
  String get adminUsersClient => '客户端';

  @override
  String get adminUsersDevice => '设备';

  @override
  String get adminUsersOs => '操作系统';

  @override
  String get adminUsersPlayMethod => '播放方式';

  @override
  String get adminUsersPlayDirect => '直接播放';

  @override
  String get adminUsersPlayDirectStream => '直接串流';

  @override
  String get adminUsersPlayTranscode => '转码';

  @override
  String get adminUsersPlayLocal => '本地';

  @override
  String get adminPodcastsCheckNewEpisodesTitle => '检查新单集';

  @override
  String get adminPodcastsCheckNewEpisodesContent =>
      '这会检查所有播客的 RSS 订阅源，并下载找到的新单集（如果已启用自动下载）。';

  @override
  String get adminPodcastsCheckNewEpisodesSubtitle => '扫描 RSS 订阅源并下载新单集';

  @override
  String get adminPodcastsCheck => '检查';

  @override
  String get adminPodcastsCheckingForNew => '正在检查新单集…';

  @override
  String get adminPodcastsCheckingForNewDots => '正在检查新单集...';

  @override
  String get adminPodcastsFailedCheckEpisodes => '无法检查单集';

  @override
  String get adminPodcastsCheckFeedsTooltip => '检查订阅源中的新单集';

  @override
  String get adminPodcastsNoPodcastsYet => '还没有播客';

  @override
  String get adminPodcastsTapPlusHint => '点击 + 搜索并添加播客';

  @override
  String adminPodcastsEpisodesCount(int count) {
    return '$count 个单集';
  }

  @override
  String get adminPodcastsAddPodcast => '添加播客';

  @override
  String get adminPodcastsCouldNotFindFeed => '找不到播客订阅源';

  @override
  String get adminPodcastsSearchHint => '搜索播客…';

  @override
  String get adminPodcastsSearchItunesHint => '搜索 iTunes...';

  @override
  String adminPodcastsSearchItunesFor(String query) {
    return '在 iTunes 中搜索“$query”';
  }

  @override
  String get adminPodcastsNoPodcastsFound => '未找到播客';

  @override
  String get adminPodcastsRelToday => '今天';

  @override
  String adminPodcastsWeeksAgo(int count) {
    return '$count 周前';
  }

  @override
  String adminPodcastsMonthsAgo(int count) {
    return '$count 个月前';
  }

  @override
  String adminPodcastsYearsAgo(int count) {
    return '$count 年前';
  }

  @override
  String adminPodcastsUpdated(String when) {
    return '更新于 $when';
  }

  @override
  String get adminPodcastsGenreAll => '全部';

  @override
  String get adminPodcastsGenreTrending => '热门';

  @override
  String get adminPodcastsGenreArts => '艺术';

  @override
  String get adminPodcastsGenreComedy => '喜剧';

  @override
  String get adminPodcastsGenreEducation => '教育';

  @override
  String get adminPodcastsGenreTvFilm => '电视与电影';

  @override
  String get adminPodcastsGenreMusic => '音乐';

  @override
  String get adminPodcastsGenreNews => '新闻';

  @override
  String get adminPodcastsGenreReligion => '宗教';

  @override
  String get adminPodcastsGenreScience => '科学';

  @override
  String get adminPodcastsGenreSports => '体育';

  @override
  String get adminPodcastsGenreTechnology => '科技';

  @override
  String get adminPodcastsGenreBusiness => '商业';

  @override
  String get adminPodcastsGenreFiction => '小说';

  @override
  String get adminPodcastsGenreSocietyCulture => '社会与文化';

  @override
  String get adminPodcastsGenreHealthFitness => '健康与健身';

  @override
  String get adminPodcastsGenreTrueCrime => '真实犯罪';

  @override
  String get adminPodcastsGenreHistory => '历史';

  @override
  String get adminPodcastsGenreKidsFamily => '儿童与家庭';

  @override
  String get adminPodcastsPodcastFallback => '播客';

  @override
  String get adminPodcastsEpisodeFallback => '单集';

  @override
  String get adminPodcastsNoFeedFound => '未找到订阅源 URL';

  @override
  String get adminPodcastsNoFeedAvailable => '没有可用的订阅源 URL';

  @override
  String adminPodcastsAddedToLibrary(String title) {
    return '$title 已添加到媒体库';
  }

  @override
  String adminPodcastsFailedToAdd(String title) {
    return '无法添加 $title';
  }

  @override
  String adminPodcastsEpisodesInFeed(int count) {
    return '订阅源中有 $count 个单集';
  }

  @override
  String adminPodcastsMoreEpisodes(int count) {
    return '另有 $count 个单集';
  }

  @override
  String get adminPodcastsAdding => '正在添加…';

  @override
  String get adminPodcastsAddToLibrary => '添加到媒体库';

  @override
  String get adminPodcastsRemoveShowTitle => '移除播客？';

  @override
  String adminPodcastsRemoveShowContent(String title) {
    return '从服务器移除“$title”及其所有单集？此操作无法撤销。';
  }

  @override
  String adminPodcastsRemovedShow(String title) {
    return '已移除“$title”';
  }

  @override
  String get adminPodcastsFailedRemoveShow => '无法移除播客';

  @override
  String get adminPodcastsRemoveShowTooltip => '移除播客';

  @override
  String get adminPodcastsSelectMultipleTooltip => '多选';

  @override
  String adminPodcastsDownloadedCount(int count) {
    return '已下载 $count 个';
  }

  @override
  String get adminPodcastsTabDownloaded => '已下载';

  @override
  String get adminPodcastsTabFeed => '订阅源';

  @override
  String get adminPodcastsTabSettings => '设置';

  @override
  String adminPodcastsDownloadingEpisode(String title) {
    return '正在下载“$title”';
  }

  @override
  String get adminPodcastsFailedDownload => '下载失败';

  @override
  String get adminPodcastsDeleteEpisodeTitle => '删除单集？';

  @override
  String adminPodcastsDeleteEpisodeContent(String title) {
    return '删除“$title”？';
  }

  @override
  String get adminPodcastsDeleted => '已删除';

  @override
  String get adminPodcastsFailed => '失败';

  @override
  String get adminPodcastsDeleteEpisodesTitle => '删除单集？';

  @override
  String adminPodcastsDeleteEpisodesContent(int count) {
    return '从服务器删除 $count 个单集？';
  }

  @override
  String adminPodcastsDeletedEpisodes(int count) {
    return '已删除 $count 个单集';
  }

  @override
  String get adminPodcastsBrowseFeedToDownload => '浏览订阅源以下载';

  @override
  String get adminPodcastsDownloadingDots => '正在下载...';

  @override
  String adminPodcastsDeleteEpisodesCount(int count) {
    return '删除 $count 个单集';
  }

  @override
  String adminPodcastsDownloadingCount(int count) {
    return '正在下载 $count 个单集';
  }

  @override
  String adminPodcastsDownloadEpisodesCount(int count) {
    return '下载 $count 个单集';
  }

  @override
  String get adminPodcastsLookForEpisodesAfter => '查找此日期之后的单集';

  @override
  String get adminPodcastsSelectDate => '选择日期';

  @override
  String get adminPodcastsMaxEpisodes => '最多下载单集数';

  @override
  String adminPodcastsNoNewEpisodesAfter(String date) {
    return '在 $date 之后没有找到新单集';
  }

  @override
  String adminPodcastsFoundNewEpisodes(int count) {
    return '找到 $count 个新单集，正在下载';
  }

  @override
  String get adminPodcastsFailedToCheckNew => '无法检查新单集';

  @override
  String get adminPodcastsCheckAndDownload => '检查并下载';

  @override
  String get adminPodcastsMatchPodcast => '匹配播客';

  @override
  String get adminPodcastsMatchPodcastSubtitle => '搜索 iTunes 以更新封面和元数据';

  @override
  String get adminPodcastsAutoDownloadNewEpisodes => '自动下载新单集';

  @override
  String get adminPodcastsAutoDownloadOnSubtitle => '服务器会自动下载新单集';

  @override
  String get adminPodcastsAutoDownloadOffSubtitle => '新单集不会自动下载';

  @override
  String get adminPodcastsFailedAutoDownloadUpdate => '无法更新自动下载设置';

  @override
  String get adminPodcastsMaxEpisodesToKeep => '最多保留单集数';

  @override
  String get adminPodcastsMaxEpisodesToKeepHelp =>
      '0 表示保留所有单集。自动下载新单集后，如果播客超过此上限，Audiobookshelf 会移除最旧的单集。';

  @override
  String get adminPodcastsNoEpisodeLimit => '无限制';

  @override
  String get adminPodcastsEpisodeLimitInvalid => '请输入 0 或整数';

  @override
  String get adminPodcastsCheckSchedule => '检查计划';

  @override
  String get adminPodcastsFrequency => '频率';

  @override
  String get adminPodcastsFreqHourly => '每小时';

  @override
  String get adminPodcastsFreqDaily => '每天';

  @override
  String get adminPodcastsFreqWeekly => '每周';

  @override
  String get adminPodcastsDay => '星期';

  @override
  String get adminPodcastsTime => '时间';

  @override
  String get adminPodcastsDaySun => '周日';

  @override
  String get adminPodcastsDayMon => '周一';

  @override
  String get adminPodcastsDayTue => '周二';

  @override
  String get adminPodcastsDayWed => '周三';

  @override
  String get adminPodcastsDayThu => '周四';

  @override
  String get adminPodcastsDayFri => '周五';

  @override
  String get adminPodcastsDaySat => '周六';

  @override
  String get adminPodcastsFeedUrl => '订阅源 URL';

  @override
  String get adminPodcastsBack => '返回';

  @override
  String get adminPodcastsRootOnly => '仅超级管理员';

  @override
  String get adminPodcastsDeleting => '正在删除...';

  @override
  String get adminPodcastsDeleteEpisode => '删除单集';

  @override
  String adminPodcastsSeasonChip(String season) {
    return '第 $season 季';
  }

  @override
  String adminPodcastsEpChip(String number) {
    return '第 $number 集';
  }

  @override
  String get adminPodcastsApplyingMatch => '正在应用匹配...';

  @override
  String get adminPodcastsNoResults => '没有结果';

  @override
  String get adminPodcastsPodcastMatched => '播客已匹配并更新';

  @override
  String get adminPodcastsFailedMatch => '无法匹配播客';

  @override
  String get adminPodcastsSelectAll => '全选';

  @override
  String get adminPodcastsSelectAllNew => '仅新单集';

  @override
  String get adminPodcastsSortNewestFirst => '最新优先';

  @override
  String get adminPodcastsSortOldestFirst => '最早优先';

  @override
  String get adminPodcastsEditInfo => '编辑信息';

  @override
  String get adminPodcastsEditInfoSubtitle => '更改标题、简介、封面等';

  @override
  String get adminPodcastsEditTitle => '编辑播客';

  @override
  String get adminPodcastsReleaseDate => '发布日期';

  @override
  String get adminPodcastsExplicit => '含不宜内容';

  @override
  String get adminPodcastsExplicitSubtitle => '将此播客标记为含不宜内容';

  @override
  String get episodeListEpisodeFallback => '单集';

  @override
  String get episodeListUnknownPodcast => '未知播客';

  @override
  String episodeListMarkedFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个单集标记为听完',
    );
    return '$_temp0';
  }

  @override
  String episodeListMarkedUnfinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 个单集标记为未听完',
    );
    return '$_temp0';
  }

  @override
  String get episodeListUnsubscribeFromNewEpisodes => '取消订阅新单集';

  @override
  String get episodeListSubscribeToNewEpisodes => '订阅新单集';

  @override
  String get episodeListSubscribeTitle => '订阅此播客？';

  @override
  String get episodeListSubscribeContent => '新单集出现在服务器上时，会自动下载并添加到你的收听队列。';

  @override
  String get episodeListSubscribe => '订阅';

  @override
  String get episodeListShowFinishedEpisodes => '显示已听完的单集';

  @override
  String get episodeListHideFinishedEpisodes => '隐藏已听完的单集';

  @override
  String get episodeListHideFinished => '隐藏已完成';

  @override
  String get episodeListShowSettings => '播客设置';

  @override
  String get episodeListPlaysNewerToOlder => '从新到旧依次播放单集';

  @override
  String get episodeListPlaysOlderToNewer => '从旧到新依次播放单集';

  @override
  String episodeListEpisodeCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个单集',
    );
    return '$_temp0';
  }

  @override
  String episodeListUnfinishedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个未听完',
    );
    return '$_temp0';
  }

  @override
  String get episodeListAutoDownloadChip => '自动下载';

  @override
  String get episodeListSubscribedChip => '已订阅';

  @override
  String get episodeListExplicitChip => '含不宜内容';

  @override
  String get episodeListSortNewest => '最新';

  @override
  String get episodeListSortOldest => '最早';

  @override
  String get episodeListSortBy => '单集排序';

  @override
  String get episodeListSortPubDate => '发布日期';

  @override
  String get episodeListSortTitle => '标题';

  @override
  String get episodeListSortSeason => '季';

  @override
  String get episodeListSortEpisode => '单集序号';

  @override
  String get episodeListSortFileName => '文件名';

  @override
  String get episodeListSortReverseHint => '再点一次可反转顺序';

  @override
  String episodeListAddedToAbsorbing(String title) {
    return '已将“$title”添加到收听中';
  }

  @override
  String get episodeDetailEpisodeFallback => '单集';

  @override
  String get episodeDetailMarkedNotFinished => '已标记为未听完';

  @override
  String get episodeDetailMarkedFinishedNice => '已标记为听完，真棒！';

  @override
  String get episodeDetailMarkAbsorbedContent => '这会把这一集的进度设为 100%。';

  @override
  String get episodeDetailResetProgressContent => '这会清除这一集的所有进度，并回到开头。此操作无法撤销。';

  @override
  String get episodeDetailToday => '今天';

  @override
  String get episodeDetailYesterday => '昨天';

  @override
  String episodeDetailDaysAgo(int count) {
    return '$count 天前';
  }

  @override
  String episodeDetailWeeksAgo(int count) {
    return '$count 周前';
  }

  @override
  String episodeDetailDurationHm(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String episodeDetailDurationM(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get episodeDetailResume => '继续';

  @override
  String get episodeDetailPlayEpisode => '播放单集';

  @override
  String episodeDetailEpisodeNumber(String number) {
    return '第 $number 集';
  }

  @override
  String episodeDetailSeasonNumber(String number) {
    return '第 $number 季';
  }

  @override
  String get editMetadataUpdatedFromMatch => '已根据匹配结果更新元数据';

  @override
  String editMetadataConfirmMatch(String title) {
    return '这会使用以下内容更新这本书在服务器上的元数据：\n\n“$title”\n\n所有字段和封面都会在服务器上被覆盖。';
  }

  @override
  String editMetadataConfirmMatchWithAuthor(String title, String author) {
    return '这会使用以下内容更新这本书在服务器上的元数据：\n\n“$title”，作者 $author\n\n所有字段和封面都会在服务器上被覆盖。';
  }

  @override
  String get seriesBooksFindMissingTitle => '扫描缺失书籍';

  @override
  String get seriesBooksFindMissingContent =>
      '此功能将检索 Audible以查找该系列中你的媒体库可能缺失的书籍。\n\n系统会优先通过 ASIN 进行匹配（取决于你的服务器中书籍是否包含 ASIN），若无则通过书名进行匹配。搜索结果可能不会完全准确。';

  @override
  String get seriesBooksCouldNotFindOnAudible => '在 Audible 上找不到此系列';

  @override
  String seriesBooksMarkAllNotFinishedContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这会清除此系列中全部 $count 本书的已听完状态。',
    );
    return '$_temp0';
  }

  @override
  String seriesBooksFullyAbsorbContent(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这会把此系列中全部 $count 本书标记为已听完。',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksUnmarkAll => '全部取消标记';

  @override
  String get seriesBooksShowAllBooks => '显示所有书籍';

  @override
  String get seriesBooksGroupBySubSeries => '按子系列分组';

  @override
  String get seriesBooksLoadingSubSeries => '正在加载子系列...';

  @override
  String seriesBooksBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get seriesBooksDone => '完成';

  @override
  String get seriesBooksExplicitBadge => 'E';

  @override
  String get expandedCardStreaming => '串流播放';

  @override
  String get expandedCardDeviceFallback => '设备';

  @override
  String bookmarksScreenPositionInBook(String position, String bookTitle) {
    return '《$bookTitle》中的 $position';
  }

  @override
  String get bookmarksScreenClose => '关闭';

  @override
  String get bookmarksScreenSortNewest => '最新';

  @override
  String get bookmarksScreenSortPosition => '位置';

  @override
  String statsScreenStreakDays(int count) {
    return '$count 天';
  }

  @override
  String statsScreenSessionCountOne(int count) {
    return '$count 个会话';
  }

  @override
  String statsScreenSessionCountOther(int count) {
    return '$count 个会话';
  }

  @override
  String get statsScreenDayMon => '周一';

  @override
  String get statsScreenDayTue => '周二';

  @override
  String get statsScreenDayWed => '周三';

  @override
  String get statsScreenDayThu => '周四';

  @override
  String get statsScreenDayFri => '周五';

  @override
  String get statsScreenDaySat => '周六';

  @override
  String get statsScreenDaySun => '周日';

  @override
  String statsScreenDurationHm(int h, int m) {
    return '$h 小时 $m 分钟';
  }

  @override
  String statsScreenDurationM(int m) {
    return '$m 分钟';
  }

  @override
  String get statsScreenDurationLessThanMin => '<1 分钟';

  @override
  String get statsScreenDurationZero => '0 分钟';

  @override
  String statsScreenDurationShortH(int h) {
    return '$h 小时';
  }

  @override
  String statsScreenDurationShortM(int m) {
    return '$m 分钟';
  }

  @override
  String get statsScreenCouldNotLoadItem => '无法加载项目';

  @override
  String get statsScreenCouldNotFindEpisode => '找不到单集';

  @override
  String statsScreenByAuthor(String author) {
    return '作者：$author';
  }

  @override
  String get statsScreenListened => '已收听';

  @override
  String get sessionEditTitle => '编辑会话';

  @override
  String get sessionDayLabel => '日期';

  @override
  String get sessionEndPosition => '结束位置';

  @override
  String get sessionEndPositionHint => '修改此项可能也会更新你当前的进度。';

  @override
  String get statsViewSessions => '查看会话';

  @override
  String statsSessionsForDate(String date) {
    return '$date 的会话';
  }

  @override
  String get statsNoSessionsForDate => '这一天没有收听会话';

  @override
  String get statsSearchSessions => '搜索会话';

  @override
  String get statsNoSessionSearchResults => '没有符合搜索条件的会话';

  @override
  String get statsSessionsLoadFailed => '无法加载这一天的会话';

  @override
  String get sessionDeleteConfirmTitle => '删除会话？';

  @override
  String get sessionDeleteConfirmBody => '这会移除该会话，并按其时长减少你的收听总时长。此操作无法撤销。';

  @override
  String get sessionSaved => '会话已更新';

  @override
  String get sessionDeleted => '会话已删除';

  @override
  String get sessionSaveFailed => '无法保存更改';

  @override
  String get sessionDeleteFailed => '无法删除此会话';

  @override
  String get statsScreenStartedAtPosition => '开始位置';

  @override
  String get statsScreenEndedAtPosition => '结束位置';

  @override
  String get statsScreenTotalDuration => '总时长';

  @override
  String get statsScreenStarted => '开始时间';

  @override
  String get statsScreenUpdated => '更新时间';

  @override
  String get statsScreenClient => '客户端';

  @override
  String get statsScreenDevice => '设备';

  @override
  String get statsScreenOs => '操作系统';

  @override
  String get statsScreenPlayMethod => '播放方式';

  @override
  String get statsScreenLoading => '正在加载...';

  @override
  String get statsScreenJumpToStart => '跳到开头';

  @override
  String get statsScreenJumpToEnd => '跳到结尾';

  @override
  String get statsScreenPlayMethodDirect => '直接播放';

  @override
  String get statsScreenPlayMethodDirectStream => '直接串流';

  @override
  String get statsScreenPlayMethodTranscode => '转码';

  @override
  String get statsScreenPlayMethodLocal => '本地';

  @override
  String get statsScreenAmLabel => '上午';

  @override
  String get statsScreenPmLabel => '下午';

  @override
  String statsScreenDateAtTime(
    String month,
    int day,
    int year,
    int hour,
    String minute,
    String ampm,
  ) {
    return '$year 年 $month $day 日 $ampm $hour:$minute';
  }

  @override
  String get statsScreenMonthJan => '1 月';

  @override
  String get statsScreenMonthFeb => '2 月';

  @override
  String get statsScreenMonthMar => '3 月';

  @override
  String get statsScreenMonthApr => '4 月';

  @override
  String get statsScreenMonthMay => '5 月';

  @override
  String get statsScreenMonthJun => '6 月';

  @override
  String get statsScreenMonthJul => '7 月';

  @override
  String get statsScreenMonthAug => '8 月';

  @override
  String get statsScreenMonthSep => '9 月';

  @override
  String get statsScreenMonthOct => '10 月';

  @override
  String get statsScreenMonthNov => '11 月';

  @override
  String get statsScreenMonthDec => '12 月';

  @override
  String get upcomingReleasesTitle => '即将上架';

  @override
  String get upcomingReleasesRescanTitle => '重新扫描？';

  @override
  String upcomingReleasesRescanContent(int days) {
    return '这些结果是 $days 天前获取的。发布日期可能已发生变更——是否需要重新扫描？';
  }

  @override
  String get upcomingReleasesNotNow => '稍后再说';

  @override
  String get upcomingReleasesRescan => '重新扫描';

  @override
  String get upcomingReleasesRescanReleaseDate => '重新扫描发布日期';

  @override
  String get upcomingReleasesRescanning => '正在重新扫描...';

  @override
  String upcomingReleasesUpdatedWithDate(String date) {
    return '更新于 $date';
  }

  @override
  String get upcomingReleasesNoReleaseDateFound => '未找到发布日期';

  @override
  String get upcomingReleasesRescanFailed => '重新扫描失败';

  @override
  String get upcomingReleasesRemoveFromList => '从列表中移除';

  @override
  String get upcomingReleasesRemovedFromList => '已从列表中移除';

  @override
  String get upcomingReleasesDateChip => '发布日期';

  @override
  String upcomingReleasesCheckingSeries(String name, int processed, int total) {
    return '正在获取 $name... ($processed/$total)';
  }

  @override
  String get upcomingReleasesLoadingSeries => '系列加载中...';

  @override
  String get upcomingReleasesScannedToday => '(今天已扫描)';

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
  String get upcomingReleasesScannedYesterday => '(昨天已扫描)';

  @override
  String upcomingReleasesScannedDaysAgo(int days) {
    return '(扫描于 $days 天前)';
  }

  @override
  String upcomingReleasesUpcomingCount(int count) {
    return '$count 个即将发布';
  }

  @override
  String upcomingReleasesRecentCount(int count) {
    return '$count 个最近更新';
  }

  @override
  String get upcomingReleasesNoneFound => '未找到即将推出或最近更新的内容';

  @override
  String upcomingReleasesAcrossSeries(String summary, int count) {
    return '$summary共 $count 个系列';
  }

  @override
  String upcomingReleasesCheckedSeries(int count) {
    return '已扫描 Audible 上的 $count 个系列';
  }

  @override
  String upcomingReleasesDateFormat(String month, int day, int year) {
    return '$year-$month-$day';
  }

  @override
  String upcomingReleasesSequenceLabel(String sequence) {
    return '#$sequence';
  }

  @override
  String get upcomingReleasesBadgeUpcoming => '即将发布';

  @override
  String get upcomingReleasesBadgeAdded => '已添加';

  @override
  String get upcomingReleasesBadgeMissing => '缺失';

  @override
  String get upcomingReleasesScanSettingsTitle => '扫描设置';

  @override
  String get upcomingReleasesFinishedAfterTitle => '将系列视为已完结的时间';

  @override
  String get upcomingReleasesFinishedAfterDesc =>
      '最后一本书早于此时间的系列会在扫描时被跳过，只会每隔一两个月重新检查一次。';

  @override
  String upcomingReleasesFinishedAfterYears(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 年',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesFinishedAfterNever => '从不';

  @override
  String get upcomingReleasesSkippedTitle => '已跳过的系列';

  @override
  String get upcomingReleasesSkippedNone => '暂无跳过的系列';

  @override
  String upcomingReleasesSkippedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已跳过 $count 个',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesSkippedLastBook(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最后一本书出版于 $count 年前',
      zero: '最后一本书出版不到一年',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesSkippedUnmatched => '无法在 Audible 上匹配此系列';

  @override
  String get upcomingReleasesSkippedScanNow => '立即扫描';

  @override
  String get upcomingReleasesSkippedAlwaysScan => '始终扫描';

  @override
  String get upcomingReleasesSkippedNeverScan => '从不扫描';

  @override
  String upcomingReleasesSkippedScanFound(String name) {
    return '在 $name 中发现新发布';
  }

  @override
  String upcomingReleasesSkippedScanNone(String name) {
    return '$name 中没有新内容';
  }

  @override
  String get upcomingReleasesSkippedOtherLibrary => '此列表来自另一个媒体库。请重新扫描来刷新。';

  @override
  String get upcomingReleasesChipUpcoming => '即将发布';

  @override
  String upcomingReleasesChipMissing(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '缺失 $count 本',
      zero: '缺失',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesNoMissing => '没有发现缺失的书籍';

  @override
  String get upcomingReleasesScanSeries => '扫描系列';

  @override
  String get upcomingReleasesScanUpcomingOption => '即将发布';

  @override
  String get upcomingReleasesScanUpcomingOptionDesc => '快速扫描新书和即将发布的书';

  @override
  String get upcomingReleasesScanDeepOption => '深度扫描';

  @override
  String get upcomingReleasesScanDeepOptionDesc => '还会找出每个系列中缺失的书，耗时更长';

  @override
  String get upcomingReleasesFirstScanNote =>
      '首次扫描会在 Audible 上检查每个系列，可能需要几分钟。等你的系列整理好后，之后的扫描会快得多。';

  @override
  String get upcomingReleasesLastScanReport => '上次扫描报告';

  @override
  String upcomingReleasesReportChecked(int count) {
    return '已在 Audible 上检查：$count';
  }

  @override
  String upcomingReleasesReportSkipped(int count) {
    return '已跳过：$count';
  }

  @override
  String upcomingReleasesReportUnmatched(int count) {
    return '无法在 Audible 上匹配：$count';
  }

  @override
  String upcomingReleasesReportFailed(int count) {
    return '检查失败：$count';
  }

  @override
  String upcomingReleasesReportFound(int upcoming, int recent) {
    return '发现 $upcoming 本即将发布，$recent 本近期发布';
  }

  @override
  String upcomingReleasesReportFoundDeep(
    int upcoming,
    int recent,
    int missing,
  ) {
    return '发现 $upcoming 本即将发布，$recent 本近期发布，$missing 本缺失';
  }

  @override
  String upcomingReleasesReportMore(int count) {
    return '另外 $count 个';
  }

  @override
  String get upcomingReleasesBadgeNew => '新';

  @override
  String get upcomingReleasesOpenSeries => '在 Audible 上打开系列';

  @override
  String get upcomingReleasesOpenLibrarySeries => '在媒体库中打开系列';

  @override
  String get upcomingReleasesAsinCopied => '系列 ASIN 已复制';

  @override
  String get upcomingReleasesSetSeriesAsin => '设置系列 ASIN';

  @override
  String get upcomingReleasesSetAsinInstructions =>
      '在 audible.com 上找到该系列并复制页面链接，ASIN 是以 B0 开头的 10 位代码（例如 B08S2YN3YS）。直接粘贴整个链接也可以。';

  @override
  String get upcomingReleasesSetAsinHint => 'B0… 或 audible.com 链接';

  @override
  String get upcomingReleasesSetAsinSave => '保存';

  @override
  String get upcomingReleasesSetAsinInvalid => '在该文本中没有找到 ASIN';

  @override
  String get upcomingReleasesSetAsinSaved => '系列已关联，正在扫描';

  @override
  String upcomingReleasesRemoveTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '移除 $count 本书',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemoveThisScan => '从本次扫描中移除';

  @override
  String get upcomingReleasesRemoveThisScanDesc => '之后的扫描可能会再次出现';

  @override
  String get upcomingReleasesRemoveForever => '从本次和之后的扫描中移除';

  @override
  String get upcomingReleasesRemoveForeverDesc => '会移到已移除列表，随时可以恢复';

  @override
  String get upcomingReleasesRemovedForeverToast => '已移除，之后的扫描不会再显示';

  @override
  String get upcomingReleasesRemovedBooksTitle => '已移除的书籍';

  @override
  String upcomingReleasesRemovedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesRemovedNone => '没有已移除的书籍';

  @override
  String get upcomingReleasesRestore => '恢复';

  @override
  String get upcomingReleasesRestoredToast => '已恢复';

  @override
  String get upcomingReleasesRestoredNextScan => '已恢复，下次扫描后会显示';

  @override
  String upcomingReleasesSelectedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已选择 $count 项',
    );
    return '$_temp0';
  }

  @override
  String get upcomingReleasesBulkRequest => '请求';

  @override
  String get upcomingReleasesBulkRemove => '移除';

  @override
  String upcomingReleasesBulkRemoved(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已移除 $count 项',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已发送 $count 个请求',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkRequestSkipped(int count) {
    return '已跳过 $count 项';
  }

  @override
  String upcomingReleasesBulkScanned(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已重新扫描 $count 个系列',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkScanFound(int count) {
    return '$count 个系列有新书';
  }

  @override
  String get seriesExcludeFromScan => '不参与系列扫描';

  @override
  String get seriesIncludeInScan => '参与系列扫描';

  @override
  String get homeScreenEpisodeFallback => '单集';

  @override
  String get libraryScreenUnknownTitle => '未知标题';

  @override
  String get playlistDetailDefaultName => '播放列表';

  @override
  String playlistDetailItemCount(int count) {
    return '$count 个项目';
  }

  @override
  String get playlistDetailUnfinished => '未听完';

  @override
  String get playlistDetailRemoveFromPlaylist => '从播放列表中移除';

  @override
  String get playlistDetailDone => '完成';

  @override
  String playlistDetailItemsMarkedFinished(int count) {
    return '已将 $count 个项目标记为听完';
  }

  @override
  String playlistDetailItemsMarkedUnfinished(int count) {
    return '已将 $count 个项目标记为未听完';
  }

  @override
  String playlistDetailItemsRemoved(int count) {
    return '已移除 $count 个项目';
  }

  @override
  String playlistDetailAddedToAbsorbing(String title) {
    return '已将“$title”添加到收听中';
  }

  @override
  String get collectionDetailDefaultName => '收藏集';

  @override
  String smartScopeBookCount(int count) {
    return '智能范围 · $count 本书';
  }

  @override
  String get smartScopeNew => '新建智能范围';

  @override
  String get smartScopeNewSubtitle => '把一组筛选条件保存为会自动更新的列表';

  @override
  String get smartScopeEditTitle => '编辑智能范围';

  @override
  String get smartScopeIcon => '图标';

  @override
  String get smartScopePublic => '所有用户可见';

  @override
  String get smartScopeKobo => '同步到 Kobo';

  @override
  String get smartScopeRules => '规则';

  @override
  String get smartScopeMatchAll => '全部匹配';

  @override
  String get smartScopeMatchAny => '任一匹配';

  @override
  String get smartScopeAddRule => '添加规则';

  @override
  String get smartScopeAddGroup => '添加规则组';

  @override
  String get smartScopeGroup => '规则组';

  @override
  String get smartScopeStartFrom => '从模板开始';

  @override
  String get smartScopeFromScratch => '从头开始创建';

  @override
  String get smartScopeTplHasSeries => '有系列';

  @override
  String get smartScopeTplRecent => '最近添加';

  @override
  String get smartScopeTplPdf => '仅 PDF';

  @override
  String get smartScopeTplNoGenres => '无分类';

  @override
  String get smartScopeTplEpub => '仅 EPUB';

  @override
  String get smartScopeCounting => '正在统计...';

  @override
  String get smartScopeSort => '默认排序';

  @override
  String get smartScopeAddSort => '添加排序级别';

  @override
  String get smartScopeSortNone => '未设置排序，因此书籍按标题排序。';

  @override
  String get smartScopeAscending => '升序';

  @override
  String get smartScopeDescending => '降序';

  @override
  String get smartScopeDelete => '删除智能范围';

  @override
  String get smartScopeSaveFailed => '无法保存智能范围';

  @override
  String get smartScopeDeleteFailed => '无法删除智能范围';

  @override
  String get smartScopeLoadFailed => '无法加载智能范围';

  @override
  String get smartScopeUnsupportedRule => '此规则只能在 BookOrbit 网页版中修改，目前保持原样。';

  @override
  String get smartScopeAnd => '和';

  @override
  String get smartScopeDays => '天';

  @override
  String get smartScopeWeeks => '周';

  @override
  String get smartScopeMonths => '个月';

  @override
  String get smartScopePickDate => '选择日期';

  @override
  String get smartScopeAddValue => '添加一个值';

  @override
  String get smartScopeValue => '值';

  @override
  String get smartScopeCustomFields => '自定义字段';

  @override
  String get smartScopeAnyProvider => '任意来源';

  @override
  String get smartScopeScoreOutstanding => '优秀';

  @override
  String get smartScopeScoreGood => '良好';

  @override
  String get smartScopeScoreFair => '一般';

  @override
  String get smartScopeScorePoor => '较差';

  @override
  String get smartScopeMb => 'MB';

  @override
  String get smartScopeMaxValues => '最多 20 个值';

  @override
  String get scopeFieldTitle => '标题';

  @override
  String get scopeFieldAuthor => '作者';

  @override
  String get scopeFieldSeries => '系列';

  @override
  String get scopeFieldSeriesIndex => '系列序号';

  @override
  String get scopeFieldGenre => '分类';

  @override
  String get scopeFieldTag => '标签';

  @override
  String get scopeFieldReadStatus => '阅读状态';

  @override
  String get scopeFieldReadProgress => '阅读进度';

  @override
  String get scopeFieldRating => '你的评分';

  @override
  String get scopeFieldFormat => '格式';

  @override
  String get scopeFieldLibrary => '媒体库';

  @override
  String get scopeFieldCollection => '收藏集';

  @override
  String get scopeFieldPublisher => '出版社';

  @override
  String get scopeFieldLanguage => '语言';

  @override
  String get scopeFieldPublishedDate => '出版日期';

  @override
  String get scopeFieldPublishedYear => '出版年份';

  @override
  String get scopeFieldAddedAt => '添加日期';

  @override
  String get scopeFieldStartedAt => '开始日期';

  @override
  String get scopeFieldFinishedAt => '完成日期';

  @override
  String get scopeFieldPageCount => '页数';

  @override
  String get scopeFieldFileSize => '文件大小';

  @override
  String get scopeFieldCommunityRating => '社区评分';

  @override
  String get scopeFieldCommunityRatingCount => '社区评价数';

  @override
  String get scopeFieldMetadataScore => '元数据评分';

  @override
  String get scopeFieldIsbn => 'ISBN';

  @override
  String get scopeFieldDescription => '简介';

  @override
  String get scopeFieldCover => '封面';

  @override
  String get scopeFieldAudioCover => '有声书封面';

  @override
  String get scopeFieldFileAvailability => '文件可用性';

  @override
  String get scopeFieldLockStatus => '锁定状态';

  @override
  String get scopeFieldSeriesStatus => '系列状态';

  @override
  String get scopeSortUpdatedAt => '更新日期';

  @override
  String get scopeSortLastReadAt => '最后阅读';

  @override
  String get scopeSortRandom => '随机';

  @override
  String get scopeOpContains => '包含';

  @override
  String get scopeOpNotContains => '不包含';

  @override
  String get scopeOpStartsWith => '开头是';

  @override
  String get scopeOpEndsWith => '结尾是';

  @override
  String get scopeOpEq => '等于';

  @override
  String get scopeOpNotEq => '不等于';

  @override
  String get scopeOpIsEmpty => '为空';

  @override
  String get scopeOpIsNotEmpty => '不为空';

  @override
  String get scopeOpGt => '大于';

  @override
  String get scopeOpGte => '至少';

  @override
  String get scopeOpLt => '小于';

  @override
  String get scopeOpLte => '至多';

  @override
  String get scopeOpBetween => '介于';

  @override
  String get scopeOpIncludesAny => '包含其中任一';

  @override
  String get scopeOpIncludesAll => '包含全部';

  @override
  String get scopeOpExcludesAll => '不含其中任何一个';

  @override
  String get scopeOpBefore => '早于';

  @override
  String get scopeOpAfter => '晚于';

  @override
  String get scopeOpWithinLast => '在最近';

  @override
  String get scopeOpIsMissing => '缺失';

  @override
  String get scopeOpIsPresent => '存在';

  @override
  String get scopeOpIsUnread => '未读';

  @override
  String get scopeOpIsInProgress => '进行中';

  @override
  String get scopeOpIsFinished => '已完成';

  @override
  String get scopeOpIsLocked => '已锁定';

  @override
  String get scopeOpIsUnlocked => '未锁定';

  @override
  String get scopeOpIsUpNext => '接下来';

  @override
  String get scopeOpIsTrue => '为是';

  @override
  String get scopeOpIsFalse => '为否';

  @override
  String smartScopeMatchCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书匹配',
      zero: '没有匹配的书',
    );
    return '$_temp0';
  }

  @override
  String smartScopeDeleteConfirm(String name) {
    return '删除“$name”？此操作无法撤销。';
  }

  @override
  String collectionDetailBookCount(int count) {
    return '$count本书';
  }

  @override
  String get collectionDetailDone => '完成';

  @override
  String collectionDetailAddedToAbsorbing(String title) {
    return '已将“$title”添加到收听中';
  }

  @override
  String get audibleSeriesNoBooksFound => '在 Audible 上没有找到书籍';

  @override
  String get audibleSeriesFailedToLoad => '无法从 Audible 加载系列';

  @override
  String audibleSeriesSummary(int total, int missing) {
    return 'Audible 上有 $total 本 · 缺失 $missing 本';
  }

  @override
  String audibleSeriesSummaryWithUpcoming(
    int total,
    int missing,
    int upcoming,
  ) {
    return 'Audible 上有 $total 本 · 缺失 $missing 本 · 即将发布 $upcoming 本';
  }

  @override
  String audibleSeriesFilterMissing(int count) {
    return '缺失 ($count)';
  }

  @override
  String audibleSeriesFilterUpcoming(int count) {
    return '即将发布 ($count)';
  }

  @override
  String audibleSeriesFilterAll(int count) {
    return '全部 ($count)';
  }

  @override
  String get audibleSeriesSearching => '正在搜索 Audible...';

  @override
  String get audibleSeriesCompleteSeries => '你已集齐整个系列！';

  @override
  String get audibleSeriesNoUpcoming => '未找到即将上架的内容';

  @override
  String get audibleSeriesUpcomingBadge => '即将发布';

  @override
  String get audibleSeriesAbridged => '删节版';

  @override
  String get audibleSeriesRegionTitle => 'Audible 地区';

  @override
  String get audibleSeriesOpenOnAudible => '在 Audible 上打开';

  @override
  String get audibleSeriesAddToCalendar => '添加到日历';

  @override
  String get audibleSeriesAddToUpcoming => '添加到“即将上架”';

  @override
  String get audibleSeriesAddedToUpcoming => '已添加到“即将上架”';

  @override
  String get audibleSeriesAlreadyInUpcoming => '已在“即将上架”页面中';

  @override
  String get audibleSeriesCouldNotOpenAudible => '无法打开 Audible';

  @override
  String get audibleSeriesCouldNotOpenCalendar => '无法打开日历';

  @override
  String audibleSeriesCalendarDescription(String seriesName) {
    return '$seriesName 系列的有声书新作发布';
  }

  @override
  String get authorBooksGroupBySeries => '按系列分组';

  @override
  String get authorBooksList => '列表';

  @override
  String get authorBooksGrid => '网格';

  @override
  String authorBooksBookCount(int count) {
    return '$count 本书';
  }

  @override
  String get metadataLookupCover => '封面';

  @override
  String get metadataLookupChooseFields => '选择要应用的字段';

  @override
  String metadataLookupApplyFields(int count) {
    return '应用 $count 个字段';
  }

  @override
  String metadataLookupFieldsSavedLocally(int count) {
    return '$count 个字段已保存在本地';
  }

  @override
  String get metadataLookupOverrideLocalDisplay => '覆盖本地显示';

  @override
  String get equalizerPresetFlat => '原声';

  @override
  String get equalizerPresetVoiceBoost => '人声增强';

  @override
  String get equalizerPresetBassBoost => '低音增强';

  @override
  String get equalizerPresetTrebleBoost => '高音增强';

  @override
  String get equalizerPresetPodcast => '播客模式';

  @override
  String get equalizerPresetAudiobook => '有声书';

  @override
  String get equalizerPresetReduceNoise => '降噪模式';

  @override
  String get equalizerPresetLoudness => '响度';

  @override
  String equalizerEditingSavedNamed(String title) {
    return '正在编辑\"$title\"';
  }

  @override
  String get equalizerEditingSavedGeneric => '正在编辑已保存的 EQ';

  @override
  String get equalizerPerBookEq => '每本书单独配置';

  @override
  String get notesDeleteNoteQuestion => '删除笔记？';

  @override
  String notesDeleteNoteContent(String title) {
    return '删除“$title”？';
  }

  @override
  String get notesExport => '导出';

  @override
  String get notesNewNote => '新笔记';

  @override
  String get librarySortFilterUpcomingReleases => '即将发布';

  @override
  String get librarySortFilterMatchAllAuthorsSubtitle => '从元数据提供方获取每位作者的照片和简介';

  @override
  String get librarySortFilterUpcomingReleasesSubtitle => 'Audible 中检查系列新书';

  @override
  String sleepTimerSheetChaptersLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $count 章',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetAddMinutesChip(int minutes) {
    return '+$minutes 分钟';
  }

  @override
  String sleepTimerSheetAddChaptersChip(int count) {
    return '+$count 章';
  }

  @override
  String sleepTimerSheetMinShort(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String sleepTimerSheetSecondsShort(int seconds) {
    return '$seconds 秒';
  }

  @override
  String sleepTimerSheetMinSecShort(int minutes, int seconds) {
    return '$minutes 分 $seconds 秒';
  }

  @override
  String sleepTimerSheetChaptersValue(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 章',
    );
    return '$_temp0';
  }

  @override
  String sleepTimerSheetChaptersChip(int count) {
    return '$count 章';
  }

  @override
  String sleepTimerSheetStartChapterSleep(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '听完 $count 章结束',
      one: '听完 1 章结束',
    );
    return '$_temp0';
  }

  @override
  String get sleepTimerSheetRewindOnSleep => '定时结束自动倒回';

  @override
  String get sleepTimerSheetShake => '摇一摇';

  @override
  String sleepTimerSheetAddsMinutes(int minutes) {
    return '增加 $minutes 分钟';
  }

  @override
  String get sleepTimerSheetAddsOneChapter => '增加 1 章';

  @override
  String get sleepTimerSheetResetsToFull => '重置为完整时长';

  @override
  String get sleepTimerSheetTabSpecificChapter => '章节';

  @override
  String get sleepTimerSheetSpecificNoChapters => '没有可用的章节';

  @override
  String sleepTimerSheetSpecificChapterFallback(int number) {
    return '第 $number 章';
  }

  @override
  String get sleepTimerSheetSpecificPassedShort => '已过';

  @override
  String get sleepTimerSheetSpecificStart => '章节开始';

  @override
  String get sleepTimerSheetSpecificEnd => '章节结束';

  @override
  String get sleepTimerSheetSpecificEndsAt => '睡眠定时器将于';

  @override
  String sleepTimerSheetSpecificCountdown(String countdown) {
    return '$countdown 后';
  }

  @override
  String get sleepTimerSheetSpecificAlreadyPassed => '此时间点已过';

  @override
  String get sleepTimerSheetSpecificStartButton => '启动定时器';

  @override
  String get sleepTimerSheetSpecificStartButtonPassed => '已过';

  @override
  String get timeAm => '上午';

  @override
  String get timePm => '下午';

  @override
  String get collectionPickerCollectionFallback => '收藏集';

  @override
  String collectionPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get playlistPickerPlaylistFallback => '播放列表';

  @override
  String playlistPickerNameWithCount(String name, int count) {
    return '$name ($count)';
  }

  @override
  String get cardChaptersPlayFromChapterTitle => '从该章节开始播放？';

  @override
  String cardChaptersPlayFromChapterContent(String title) {
    return '从“$title”开始播放？';
  }

  @override
  String get cardChaptersPlay => '播放';

  @override
  String get absorbingSharedToday => '今天';

  @override
  String get absorbingSharedYesterday => '昨天';

  @override
  String get absorbingSharedMonday => '星期一';

  @override
  String get absorbingSharedTuesday => '星期二';

  @override
  String get absorbingSharedWednesday => '星期三';

  @override
  String get absorbingSharedThursday => '星期四';

  @override
  String get absorbingSharedFriday => '星期五';

  @override
  String get absorbingSharedSaturday => '星期六';

  @override
  String get absorbingSharedSunday => '星期日';

  @override
  String get absorbingSharedAm => '上午';

  @override
  String get absorbingSharedPm => '下午';

  @override
  String sectionDetailAddedToAbsorbing(String title) {
    return '已将“$title”添加到收听中';
  }

  @override
  String get sectionDetailDoneBadge => '完成';

  @override
  String get homeCustomizeAddGenreTitle => '新增类型分区';

  @override
  String get homeCustomizeAddGenreSubtitle => '选择一个类型显示在你的首页';

  @override
  String get homeSectionDoneBadge => '完成';

  @override
  String get tipsSheetQuickBookmarksTitle => '快速书签';

  @override
  String get tipsSheetQuickBookmarksDesc => '长按任意卡片上的书签按钮即可立即添加书签，无需打开书签页面。';

  @override
  String get tipsSheetCoverPlayPauseTitle => '点击封面播放/暂停';

  @override
  String get tipsSheetCoverPlayPauseDesc =>
      '点击任意卡片的封面即可播放或暂停。可在设置的“收听卡片”中切换此功能。播放时会显示淡淡的暂停图标，提示封面可点击。';

  @override
  String get tipsSheetFullScreenPlayerTitle => '全屏播放器';

  @override
  String get tipsSheetFullScreenPlayerDesc => '在任意沉浸卡片上向上滑动即可打开全屏播放器，向下滑动即可关闭。';

  @override
  String get tipsSheetQuickAddAbsorbingTitle => '快速加入收听卡片';

  @override
  String get tipsSheetQuickAddAbsorbingDesc =>
      '在列表页（系列、作者、搜索结果）中向右滑动任意书籍，即可将其立即加入收听队列。';

  @override
  String get tipsSheetShakeExtendSleepTitle => '摇一摇延长睡眠定时';

  @override
  String get tipsSheetShakeExtendSleepDesc =>
      '如果睡眠定时器正在运行，摇动手机即可延长时间。可在设置中的“睡眠定时器”调整延长的分钟数。';

  @override
  String get tipsSheetSeriesNavigationTitle => '系列导航';

  @override
  String get tipsSheetSeriesNavigationDesc =>
      '在任意书籍的详情弹窗中点击系列名称，即可查看该系列的所有书籍，并按阅读顺序排序，每本书的封面都会显示序号徽章。';

  @override
  String get tipsSheetSwipeBetweenBooksTitle => '滑动切换书籍';

  @override
  String get tipsSheetSwipeBetweenBooksDesc =>
      '在收听界面左右滑动即可切换你正在收听的书籍。开启手动队列模式后，卡片也会作为你的队列使用，因此当前书籍播放结束时会自动播放下一本。';

  @override
  String get tipsSheetTapToSeekTitle => '点击跳转';

  @override
  String get tipsSheetTapToSeekDesc =>
      '点击章节或书籍进度条的任意位置即可直接跳转到对应进度。你也可以拖动进度条以进行更精细的控制。';

  @override
  String get tipsSheetSpeedAdjustedTimeTitle => '实际播放时长';

  @override
  String get tipsSheetSpeedAdjustedTimeDesc =>
      '剩余时间和章节时长会根据你的播放速度自动调整。用 1.5×倍播放？界面显示的时间就是你实际需要的时长。';

  @override
  String get tipsSheetPlaybackHistoryTitle => '播放历史';

  @override
  String get tipsSheetPlaybackHistoryDesc =>
      '点击任意卡片上的历史按钮即可查看所有播放、暂停、跳转和倍速调整的时间线。点击任意事件即可跳回对应位置。';

  @override
  String get tipsSheetAutoRewindTitle => '自动回退';

  @override
  String get tipsSheetAutoRewindDesc =>
      '暂停后恢复播放时，Absorb 会自动回退几秒，确保你不会错过内容。回退时长会根据你离开的时间自动调整。你可以在设置中进行修改。';

  @override
  String get tipsSheetSeriesQueueModeTitle => '系列连播模式';

  @override
  String get tipsSheetSeriesQueueModeDesc =>
      '当你听完某个系列中的一本书时，Absorb 可以自动播放下一本书。请在“设置”中将队列模式更改为“系列”。';

  @override
  String get tipsSheetOfflineModeTitle => '离线模式';

  @override
  String get tipsSheetOfflineModeDesc =>
      '点击“正在收听”界面顶部的绿色云朵即可离线。同步会暂停，不再消耗流量，并且只显示你已下载的内容。离线时云朵为橙色，再点一次即可重新连接。红色云朵表示你已被登出：下载的内容仍可播放，重新登录后收听记录会同步。也可以在设置的“标签长按快捷方式”中让长按某个标签切换离线模式。';

  @override
  String get tipsSheetUpcomingReleasesTitle => '即将上架';

  @override
  String get tipsSheetUpcomingReleasesDesc =>
      '在“系列”标签页中，再次点击该标签即可打开其排序与筛选面板，然后选择“即将上架”，即可按出版日期查看当前系列中已推出和即将推出的新书。';

  @override
  String get tipsSheetPerBookEqTitle => '为每本书单独配置均衡器';

  @override
  String get tipsSheetPerBookEqDesc =>
      '每本书都会记住自己的均衡器设置。为一部科幻史诗调好一次 EQ，下次播放时听起来还是一样的效果。';

  @override
  String get tipsSheetPerBookSpeedTitle => '针对单本有声书的语速设置';

  @override
  String get tipsSheetPerBookSpeedDesc =>
      '播放速度支持书籍单独配置。非虚构内容 1.5x 效率拉满，有声剧 1.0x 原汁原味，省去频繁调整的麻烦。';

  @override
  String get tipsSheetAutoSleepWindowTitle => '自动睡眠时间段';

  @override
  String get tipsSheetAutoSleepWindowDesc => '设定您常睡的时间段，在此时间段内听书，睡眠定时器将自动启用。';

  @override
  String get tipsSheetSleepFadeChimeTitle => '睡眠淡出与提示音';

  @override
  String get tipsSheetSleepFadeChimeDesc =>
      '睡眠定时结束时，音频将逐渐淡出并伴有可选提示音，避免在听书时突然中断。';

  @override
  String get tipsSheetCarModeTitle => '车载模式';

  @override
  String get tipsSheetCarModeDesc => '轻点汽车图标，开启车载模式，让行车操作更安全舒适。';

  @override
  String get tipsSheetAudibleSeriesTitle => '获取 Audible 系列信息';

  @override
  String get tipsSheetAudibleSeriesDesc =>
      '打开任意系列，点击右上角的“更多”图标（三个点），即可从 Audible 获取完整的系列清单，包含缺失以及您尚未开始阅读的书籍。';

  @override
  String get tipsSheetTranscribeBookmarkTitle => '转录书签';

  @override
  String get tipsSheetTranscribeBookmarkDesc =>
      '把任意书签处的音频转成文字，全程在你的设备上完成。在设置的高级 > 转录中开启并下载模型，然后点击书签上的“转录”，文字会放进它的笔记里，方便你修改或分享。';

  @override
  String get tipsSheetFindBetweenFormatsTitle => '在有声书和电子书之间跳转';

  @override
  String get tipsSheetFindBetweenFormatsDesc =>
      '开启转录并下载这本书后，暂停并点击播放器上的“在电子书中定位”，即可在你刚听到的段落处打开电子书。在阅读器中选中一些文字并点击耳机图标，就能从那里开始播放有声书。';

  @override
  String get tipsSheetShareQuoteTitle => '分享引文';

  @override
  String get tipsSheetShareQuoteDesc =>
      '把电子书高亮或书签笔记分享为图片，引文叠在书籍封面上。可在高亮和书签面板中找到分享选项。';

  @override
  String get tipsSheetClipExportTitle => '导出音频片段';

  @override
  String get tipsSheetClipExportDesc =>
      '打开一个书签并点击“导出片段”，即可裁剪并保存书中的一小段音频，并带有封面图，很适合分享你喜欢的场景。';

  @override
  String get tipsSheetAllHighlightsTitle => '所有高亮集中在一处';

  @override
  String get tipsSheetAllHighlightsDesc =>
      '“所有书签”页面有一个“高亮”标签页，汇集了每本书的所有电子书高亮。点击其中一条即可分享，或回到那本书。';

  @override
  String get tipsSheetVolumeKeyPagesTitle => '音量键翻页';

  @override
  String get tipsSheetVolumeKeyPagesDesc =>
      '用音量键翻电子书的页。在阅读器设置中开启，可选正常或镜像方向，播放音频时也可以保持开启。';

  @override
  String get tipsSheetSettingsSyncTitle => '设置同步';

  @override
  String get tipsSheetSettingsSyncDesc =>
      '通过你自己的 WebDAV 服务器，让你的设置、每本书的速度和收听顺序在各设备间保持一致。在设置的“备份与同步”中进行设置。';

  @override
  String get tipsSheetNavLongPressTitle => '长按底部标签';

  @override
  String get tipsSheetNavLongPressDesc =>
      '按住“首页”标签，可在任何页面切换媒体库。按住“媒体库”标签，可直接进入搜索。';

  @override
  String get tipsSheetReadAlongTitle => '在卡片上跟读';

  @override
  String get tipsSheetReadAlongDesc =>
      '点击卡片上的“跟读”，封面会让位给正在朗读的文字。朗读版 EPUB 可以直接使用，其他有声书需要开启转录。大小、颜色和打开位置可在设置的“高级”中调整。';

  @override
  String get tipsSheetJumpUndoTitle => '撤销跳转';

  @override
  String get tipsSheetJumpUndoDesc => '不小心碰到了进度条？马上点击卡片上的“撤销”，就能回到原来的位置。';

  @override
  String get tipsSheetReaderSwipeTitle => '滑动阅读器中的播放器';

  @override
  String get tipsSheetReaderSwipeDesc =>
      '在阅读器中播放书籍时，向右或向左滑动小播放器即可快进或快退。向上滑动可显示其余控件。';

  @override
  String get tipsSheetSentenceModeTitle => '逐句模式';

  @override
  String get tipsSheetSentenceModeDesc => '一次只读一句，页面上没有其他内容。可在阅读器设置中开启。';

  @override
  String get tipsSheetTapZonesTitle => '自定义点按区域';

  @override
  String get tipsSheetTapZonesDesc =>
      '选择点按页面各部分时的操作，拖动分隔线可调整方块大小。请在阅读器设置中找到“点按区域”。';

  @override
  String get tipsSheetAutoScrollTitle => '自动滚动';

  @override
  String get tipsSheetAutoScrollDesc =>
      '在阅读器中点击“自动滚动”，页面会自动移动。拖动屏幕中间可调整速度，点击即可停止。长按该按钮可为它设置睡眠定时器。';

  @override
  String get tipsSheetQuickMenuTitle => '长按书籍';

  @override
  String get tipsSheetQuickMenuDesc => '在首页或媒体库中长按一本书，无需打开详情即可使用快捷操作。';

  @override
  String get tipsSheetShareStatsTitle => '分享你的统计';

  @override
  String get tipsSheetShareStatsDesc =>
      '在统计页面点击分享按钮，把你一周、一个月或一年的收听和阅读变成图片。图片里放什么由你决定。';

  @override
  String get tipsSheetLibrarySpeedTitle => '为每个媒体库设置速度';

  @override
  String get tipsSheetLibrarySpeedDesc =>
      '为每个媒体库设置各自的默认速度和快进快退时长，这样播客就能比有声书播放得更快。可在设置的“媒体库”中找到。';

  @override
  String get tipsSheetEditLayoutTitle => '排列卡片按钮';

  @override
  String get tipsSheetEditLayoutDesc =>
      '在卡片上打开“更多”并点击铅笔图标，即可选择卡片上显示哪些按钮以及它们的顺序。';

  @override
  String get tipsSheetAppLookTitle => '取自封面的颜色';

  @override
  String get tipsSheetAppLookDesc =>
      '在设置的“外观”中，可以让应用采用正在播放的书的颜色。“色调”背景会把这种颜色带到每个页面。';

  @override
  String get tipsSectionListening => '收听';

  @override
  String get tipsSectionReading => '阅读';

  @override
  String get tipsSectionFinding => '查找书籍';

  @override
  String get tipsSectionSaving => '书签和分享';

  @override
  String get tipsSectionYours => '个性化';

  @override
  String get bookCardUnknownTitle => '未知标题';

  @override
  String get bookCardExplicitBadge => 'E';

  @override
  String get bookCardDone => '完成';

  @override
  String get bookCardSaved => '已保存';

  @override
  String get episodeRowEpisode => '单集';

  @override
  String get episodeRowToday => '今天';

  @override
  String get episodeRowYesterday => '昨天';

  @override
  String episodeRowDaysAgo(int count) {
    return '$count 天前';
  }

  @override
  String episodeRowWeeksAgo(int count) {
    return '$count 周前';
  }

  @override
  String episodeRowDurationHm(int hours, int minutes) {
    return '$hours 小时 $minutes 分钟';
  }

  @override
  String episodeRowDurationM(int minutes) {
    return '$minutes 分钟';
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
  String get librarySearchResultsDone => '完成';

  @override
  String get librarySearchResultsSaved => '已保存';

  @override
  String librarySearchResultsSequence(String number) {
    return '#$number';
  }

  @override
  String get librarySearchResultsUnknownSeries => '未知系列';

  @override
  String get librarySearchResultsUnknownEpisode => '未知单集';

  @override
  String librarySearchResultsBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get libraryGridTilesExplicitBadge => 'E';

  @override
  String get libraryGridTilesDone => '完成';

  @override
  String get libraryGridTilesSaved => '已保存';

  @override
  String libraryGridTilesSequence(String number) {
    return '#$number';
  }

  @override
  String get libraryGridTilesUnknownSeries => '未知系列';

  @override
  String get seriesCardUnknownSeries => '未知系列';

  @override
  String seriesCardBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get cardProgressFineScrubbing => '精细拖动';

  @override
  String get cardProgressQuarterSpeed => '四分之一速度';

  @override
  String get cardProgressHalfSpeed => '半速';

  @override
  String cardProgressChapterPrefix(String number) {
    return '第 $number 章';
  }

  @override
  String get cardEdgeProgressFineScrubbing => '精细拖动';

  @override
  String get cardEdgeProgressQuarterSpeed => '四分之一速度';

  @override
  String get cardEdgeProgressHalfSpeed => '半速';

  @override
  String get authSessionExpired => '登录已过期，请重新登录。';

  @override
  String authCannotReachServer(String url) {
    return '无法连接到 $url 上的服务器';
  }

  @override
  String get authInvalidUsernameOrPassword => '用户名或密码无效';

  @override
  String get authTooManyTries => '登录尝试次数过多。请等几分钟后再试。';

  @override
  String get authInvalidApiKey => 'API 密钥无效';

  @override
  String get authLoginFailedDetail => '登录失败，请检查服务器地址和登录信息';

  @override
  String get authUnexpectedServerResponse => '服务器返回了意外的响应';

  @override
  String get authSsoUnexpectedResponse => '单点登录返回了意外的响应';

  @override
  String get authSwitchedToLocalServer => '已切换到本地服务器';

  @override
  String get authSwitchedToRemoteServer => '已切换到远程服务器';

  @override
  String get lpDeletedFinishedDownload => '已删除听完的下载';

  @override
  String lpSubscribedPodcastDownloading(String showTitle, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在下载 $count 个新单集',
    );
    return '$showTitle：$_temp0';
  }

  @override
  String lpSubscribedEpisodeAddedStart(String showTitle) {
    return '$showTitle 已添加到队列最前面';
  }

  @override
  String lpSubscribedEpisodeAddedSecond(String showTitle) {
    return '$showTitle 已添加为队列第 2 位';
  }

  @override
  String lpSubscribedEpisodeAddedEnd(String showTitle) {
    return '$showTitle 已添加到队列末尾';
  }

  @override
  String lpSubscribedEpisodeDownloaded(String showTitle) {
    return '$showTitle 的新单集已下载';
  }

  @override
  String get statsWeekStartsOn => '每周开始于';

  @override
  String get episodeListNewEpisodePosition => '新单集的位置';

  @override
  String get episodeListPositionTop => '队列最前面';

  @override
  String get episodeListPositionSecond => '队列第二位';

  @override
  String get episodeListPositionEnd => '队列末尾';

  @override
  String get episodeListPositionNone => '不添加到队列';

  @override
  String get episodeListPositionNoneDesc => '仍会通知并下载';

  @override
  String sleepRewindUndoNote(int minutes) {
    return '在 $minutes 分钟内点击播放，倒回就会被撤销';
  }

  @override
  String lpQueueDownloadingItems(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '队列：正在下载 $count 个项目',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingBooks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在下载 $count 本书',
    );
    return '$_temp0';
  }

  @override
  String lpDownloadingEpisodes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '正在下载 $count 个单集',
    );
    return '$_temp0';
  }

  @override
  String get downloadNotifProgressChannelName => '下载进度';

  @override
  String get downloadNotifProgressChannelDesc => '显示有声书下载期间的进度';

  @override
  String get downloadNotifAlertChannelName => '下载提醒';

  @override
  String get downloadNotifAlertChannelDesc => '下载完成或失败时发出通知';

  @override
  String get downloadNotifDownloadingTitle => '正在下载…';

  @override
  String downloadNotifActiveCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个下载进行中',
    );
    return '$_temp0';
  }

  @override
  String downloadNotifSlotTitle(String title) {
    return '正在下载：$title';
  }

  @override
  String get downloadNotifStartingLabel => '正在开始…';

  @override
  String get downloadNotifCompleteTitle => '下载完成';

  @override
  String downloadNotifCompleteBody(String title) {
    return '《$title》已经下载好，随时随地开始听吧';
  }

  @override
  String get downloadNotifFailedTitle => '下载失败';

  @override
  String get upcomingNotifChannelName => '扫描即将发布内容';

  @override
  String get upcomingNotifChannelDesc => '显示即将发布扫描的进度';

  @override
  String get upcomingNotifScanTitle => '即将发布内容扫描中';

  @override
  String get upcomingNotifStartingScan => '正在开始扫描…';

  @override
  String upcomingNotifCheckingSeries(
    String seriesName,
    int current,
    int total,
  ) {
    return '正在检查 $seriesName…（$current/$total）';
  }

  @override
  String get upcomingNotifFoundTitle => '查找到即将发布内容！';

  @override
  String upcomingNotifFoundBody(int books, int series) {
    String _temp0 = intl.Intl.pluralLogic(
      series,
      locale: localeName,
      other: '$series 个系列',
    );
    return '$_temp0中共有 $books 本即将发布';
  }

  @override
  String get androidAutoTabContinue => '继续';

  @override
  String get androidAutoTabLibrary => '媒体库';

  @override
  String get androidAutoTabDownloads => '下载';

  @override
  String get settingsSearchHint => '搜索设置...';

  @override
  String get settingsSearchNoResults => '没有匹配的设置';

  @override
  String get carConnectAutoplay => 'Android Auto 连接时开始播放';

  @override
  String get carConnectAutoplayIos => 'CarPlay 连接时开始播放';

  @override
  String get carConnectAutoplayOnSubtitle => '连接汽车时，会自动开始播放你上次收听的书';

  @override
  String get carConnectAutoplayOffSubtitle => '等你按下播放才会开始播放';

  @override
  String get sectionCar => 'Android Auto';

  @override
  String get sectionCarIos => 'CarPlay';

  @override
  String get sectionSiri => 'Siri';

  @override
  String get siriUseWithSiri => '配合 Siri 使用';

  @override
  String get siriStatusOn => '已开启。Siri 可以按名称查找并播放你的书籍和播客。';

  @override
  String get siriStatusAsk => '让 Siri 按名称查找并播放你的书籍和播客。';

  @override
  String get siriStatusOff => 'Absorb 的 Siri 已关闭。请在 iOS 设置中开启。';

  @override
  String get siriAllow => '允许';

  @override
  String get siriOpenSettings => '打开设置';

  @override
  String get siriThingsToSay => '可以这样说';

  @override
  String get siriExamples =>
      '“在 Absorb 中播放 [书名]”\n“在 Absorb 中播放 [系列名称]”\n“在 Absorb 中播放 [作者] 的作品”\n“在 Absorb 中播放 [播客] 的最新一集”\n“继续播放 Absorb”\n“在 Absorb 中快退”\n“在 Absorb 中播放下一章”\n“在 Absorb 中设置睡眠定时器”\n“在 Absorb 中添加书签”\n“我在 Absorb 里正在听什么”';

  @override
  String get siriShortcutsNote =>
      '继续播放、暂停、快进快退、章节、睡眠定时器、书签和正在播放的内容，即使没有此权限也能使用。它们也可在“快捷指令”应用中用于自动化和操作按钮。';

  @override
  String get carBookOrder => '车内书籍顺序';

  @override
  String get carBookOrderReverse => '书籍倒序';

  @override
  String get carBookOrderReverseSubtitle => '从 Z 到 A，或最早添加的在前';

  @override
  String get carPodcastOrder => '车内播客顺序';

  @override
  String get carEpisodesOldestFirst => '最早的单集在前';

  @override
  String get carEpisodesOldestFirstSubtitle => '适合从头开始收听的播客';

  @override
  String get carGroupContinue => '按媒体库分组“继续”';

  @override
  String get carGroupContinueSubtitle => '先显示每个媒体库的文件夹，然后是你最近的 10 项';

  @override
  String get androidAutoCatBooks => '书籍';

  @override
  String get androidAutoCatSeries => '系列';

  @override
  String get androidAutoCatAuthors => '作者';

  @override
  String get androidAutoCatCollections => '收藏集';

  @override
  String get androidAutoCatPlaylists => '播放列表';

  @override
  String get showTipsAgain => '再次显示提示';

  @override
  String get showTipsAgainSubtitle => '恢复你已关闭的功能提示';

  @override
  String get tipsRestored => '已恢复提示';

  @override
  String get resetSpeedPresets => '重置速度预设';

  @override
  String get resetSpeedPresetsSubtitle => '恢复默认的播放速度选项';

  @override
  String get speedPresetsReset => '速度预设已重置';

  @override
  String get editAuthor => '编辑作者';

  @override
  String get authorName => '名称';

  @override
  String get authorImage => '作者图片';

  @override
  String get authorRemoveImage => '移除图片';

  @override
  String get authorRemoveImageTitle => '移除作者图片？';

  @override
  String get authorRemoveImageConfirm => '这会删除服务器上的图片。';

  @override
  String get authorImageRemoved => '图片已移除';

  @override
  String get authorImageFailed => '无法更新作者图片';

  @override
  String get authorUpdated => '作者已更新';

  @override
  String get authorUpdateFailed => '无法更新作者';

  @override
  String get authorMatched => '已根据匹配结果更新作者';

  @override
  String get authorNoMatchFound => '未找到匹配项';

  @override
  String authorMergedInto(String name) {
    return '已合并到 $name';
  }

  @override
  String get authorQuickMatchHint => '从所选地区的 Audible 获取名称、ASIN、简介和图片。';

  @override
  String get region => '地区';

  @override
  String get editTabDetails => '详情';

  @override
  String get editTabCover => '封面';

  @override
  String get editTabMatch => '匹配';

  @override
  String get editTabEmbed => '嵌入';

  @override
  String get chapterEditorTitle => '编辑章节';

  @override
  String get chapterNotConnected => '未连接到服务器';

  @override
  String get chapterErrorFirstNotZero => '第一章必须从 0:00 开始';

  @override
  String get chapterErrorStartAfterPrevious => '开始时间必须晚于上一章';

  @override
  String get chapterErrorStartBeforeEnd => '开始时间必须早于全书结束';

  @override
  String get chapterErrorTitleRequired => '必须填写标题';

  @override
  String get chapterEditStartTitle => '编辑开始时间';

  @override
  String get chapterTimeHintSeconds => '秒';

  @override
  String get chapterTimeHintFull => 'HH:MM:SS 或秒数';

  @override
  String get chapterInvalidTime => '时间无效';

  @override
  String get chapterLocked => '章节已锁定';

  @override
  String get chapterAllLocked => '所有章节都已锁定';

  @override
  String chapterTrackTitle(int number) {
    return '音轨 $number';
  }

  @override
  String get chapterNoAudioForPosition => '此位置没有音频';

  @override
  String get chapterCouldNotPlayPreview => '无法播放预览';

  @override
  String chapterStartSetTo(String time) {
    return '开始时间已设为 $time';
  }

  @override
  String get chapterAddNumberedTitle => '添加带编号的章节';

  @override
  String chapterNextPreview(String first, String second) {
    return '接下来：“$first”、“$second”...';
  }

  @override
  String get chapterHowMany => '章节数量';

  @override
  String get add => '添加';

  @override
  String get chapterCountRange => '请输入 1 到 150 之间的数量';

  @override
  String get chapterTitlesUpdated => '章节标题已更新';

  @override
  String get chaptersApplied => '章节已应用';

  @override
  String get chapterDiscardTitle => '放弃更改？';

  @override
  String get chapterDiscardMessage => '恢复为已保存的章节。';

  @override
  String get chapterRemoveAllTitle => '移除所有章节？';

  @override
  String get chapterRemoveAllMessage => '这会移除这本书的所有章节。';

  @override
  String get chapterAllRemoved => '已移除所有章节';

  @override
  String get chapterFixHighlighted => '请先修正高亮显示的章节';

  @override
  String get chaptersUpdated => '章节已更新';

  @override
  String get chapterReadAlongOnly => '这本书的章节来自其跟读电子书，无法编辑';

  @override
  String get ok => '确定';

  @override
  String get chapterSaveButton => '保存章节';

  @override
  String get chapterAddHint => '添加章节（例如“第 01 章”）';

  @override
  String get chapterAddTooltip => '添加章节';

  @override
  String get chapterRemoveAll => '全部移除';

  @override
  String get chapterShiftTimes => '整体平移时间';

  @override
  String get chapterFromTracks => '从音轨生成';

  @override
  String get chapterLookup => '查找';

  @override
  String get chapterShowSeconds => '显示秒';

  @override
  String chapterWindowMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String get chapterLoopCut => '循环播放截取段';

  @override
  String get chapterFindStart => '查找开头';

  @override
  String get chapterFindStartListening => '正在收听标记点前后的音频';

  @override
  String get chapterFindStartNone => '这里没有听起来像章节开头的内容';

  @override
  String get chapterFindStartWider => '扩大搜索范围';

  @override
  String get chapterFindStartCeiling => '已搜索标记点前后各半小时。开头比这更远，或者没有可听到的章节播报。';

  @override
  String get chapterFindStartStrong => '听起来像这一章';

  @override
  String get chapterFindStartMaybe => '类似章节的字词';

  @override
  String chapterFindStartGap(String seconds) {
    return '间隔 $seconds 秒';
  }

  @override
  String chapterFindStartRange(String from, String to) {
    return '已搜索 $from 到 $to';
  }

  @override
  String get chapterFindStartNeedsModel => '请先在设置中开启转录并下载模型';

  @override
  String get chapterFindStartUseThis => '使用此处';

  @override
  String chapterFindStartTitle(String title) {
    return '标题：$title';
  }

  @override
  String get chapterShiftBySeconds => '平移（秒）';

  @override
  String get chapterShiftHint => '平移所有未锁定的章节。使用负值可让它们提前。';

  @override
  String get chapterTitleHint => '章节标题';

  @override
  String get chapterStopPreview => '停止预览';

  @override
  String get chapterPreviewFromHere => '从这里预览';

  @override
  String get chapterScrubHint => '拖动或微调来移动开头';

  @override
  String chapterStartAt(String time) {
    return '开始于 $time';
  }

  @override
  String get chapterUnlock => '解锁';

  @override
  String get chapterLock => '锁定';

  @override
  String get chapterInsertBelow => '在下方插入';

  @override
  String get chapterFindTitle => '查找章节';

  @override
  String get chapterFindSubtitle => '通过 ASIN 从 Audible/Audnexus 查找章节。';

  @override
  String get chapterEnterAsin => '输入 ASIN';

  @override
  String get chapterLookupFailed => '查找失败，请检查 ASIN';

  @override
  String get chapterNoChaptersFound => '没有找到该 ASIN 的章节';

  @override
  String get chapterRemoveBranding => '移除 Audible 品牌音频（片头/片尾）';

  @override
  String chapterFoundCount(int count) {
    return '找到 $count 个章节';
  }

  @override
  String chapterAudibleVsBook(String audible, String book) {
    return 'Audible $audible  -  书籍 $book';
  }

  @override
  String get chapterAudibleLonger => 'Audible 版本比你的文件更长，后面的章节可能对不上。';

  @override
  String get chapterAudibleShorter => 'Audible 版本比你的文件更短，章节可能对不上。';

  @override
  String get chapterTitlesOnly => '仅标题';

  @override
  String get chapterApplyChapters => '应用章节';

  @override
  String get coverSearchTitle => '搜索封面';

  @override
  String get coverSearchRefineHint => '调整书名或作者来精简结果，这不会改动这本书。';

  @override
  String get coverNoneFound => '未找到封面';

  @override
  String get coverEnterTitleFirst => '请先输入标题';

  @override
  String get coverUpdated => '封面已更新';

  @override
  String get coverCouldNotUpdate => '无法更新封面';

  @override
  String get coverApply => '应用封面';

  @override
  String get coverUnknownResolution => '分辨率未知';

  @override
  String get embedIntro => '把元数据嵌入音频文件，包括封面图片和章节。';

  @override
  String get embedBackupOption => '先备份音频文件';

  @override
  String get embedNoteInFolder => '元数据会嵌入你有声书文件夹内的音轨中。';

  @override
  String get embedNoteMultiTrack => '多音轨有声书不会嵌入章节。';

  @override
  String get embedNoteNavigateAway => '任务开始后，你可以离开此页面。';

  @override
  String get embedStartButton => '开始嵌入元数据';

  @override
  String embedProgress(String percent) {
    return '正在嵌入 $percent%';
  }

  @override
  String get embedProgressIndeterminate => '正在嵌入...';

  @override
  String taskProgressKeepsRunning(String percent) {
    return '$percent% - 离开此页面后仍会继续运行';
  }

  @override
  String get taskStarting => '正在开始...';

  @override
  String get embedBackupNoteIntro => '原始音频文件的备份会保存在服务器的 ';

  @override
  String embedBackupNotePath(String itemId) {
    return '/metadata/cache/items/$itemId/';
  }

  @override
  String get embedBackupNoteOutro => '。请定期清理项目缓存。';

  @override
  String get embedDialogTitle => '嵌入元数据';

  @override
  String embedConfirmMessage(int count, String backup) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# 个音频文件',
    );
    return '将元数据嵌入 $_temp0？你的音频文件将被重写$backup。';
  }

  @override
  String get embedConfirmBackupClause => ' （会先备份原文件）';

  @override
  String get embedConfirmAction => '嵌入';

  @override
  String get embedCouldNotStart => '无法开始嵌入';

  @override
  String get embedStarted => '嵌入已开始';

  @override
  String get embedComplete => '嵌入完成';

  @override
  String get embedFailed => '嵌入失败';

  @override
  String get encodeComplete => '编码完成';

  @override
  String get encodeFailedTask => '编码失败';

  @override
  String encodeProgress(String percent) {
    return '正在编码 $percent%';
  }

  @override
  String get encodeProgressIndeterminate => '正在编码...';

  @override
  String get adminApiKeys => 'API 密钥';

  @override
  String get adminApiKeysSubtitle => '程序化访问令牌';

  @override
  String get adminApiKeysNewTitle => '新建 API 密钥';

  @override
  String get adminApiKeysName => '名称';

  @override
  String get adminApiKeysNameHint => '例如 Home Assistant';

  @override
  String get adminApiKeysOwner => '用户';

  @override
  String get adminApiKeysExpiration => '有效期';

  @override
  String get adminApiKeysActive => '启用';

  @override
  String get adminApiKeysActiveSub => '密钥创建后立即生效';

  @override
  String get adminApiKeysInactive => '未启用';

  @override
  String get adminApiKeysExpired => '已过期';

  @override
  String get adminApiKeysCreate => '创建密钥';

  @override
  String get adminApiKeysCreated => 'API 密钥已创建';

  @override
  String get adminApiKeysTokenLabel => '你的新 API 密钥';

  @override
  String get adminApiKeysCopyWarning => '请现在复制此密钥。出于安全考虑，之后不会再显示。';

  @override
  String get adminApiKeysCopy => '复制';

  @override
  String get adminApiKeysCopied => '已复制到剪贴板';

  @override
  String get adminApiKeysDone => '完成';

  @override
  String get adminApiKeysDeleteTitle => '撤销 API 密钥？';

  @override
  String get adminApiKeysDeleted => 'API 密钥已撤销';

  @override
  String get adminApiKeysRevoke => '撤销';

  @override
  String get adminApiKeysSetActive => '设为启用';

  @override
  String get adminApiKeysSetInactive => '设为未启用';

  @override
  String get adminApiKeysFailedCreate => '无法创建 API 密钥';

  @override
  String get adminApiKeysFailedDelete => '无法撤销 API 密钥';

  @override
  String get adminApiKeysFailedUpdate => '无法更新 API 密钥';

  @override
  String get adminApiKeysEmpty => '还没有 API 密钥';

  @override
  String get adminApiKeysEmptySub => '创建一个，让应用和脚本可以访问你的服务器';

  @override
  String get adminApiKeysNeverUsed => '从未使用';

  @override
  String get adminApiKeysNeverExpires => '永不过期';

  @override
  String get adminApiKeysNameRequired => '请输入名称';

  @override
  String get adminApiKeysUserRequired => '请选择用户';

  @override
  String get adminApiKeysExpNever => '永不';

  @override
  String get adminApiKeysExp7d => '7 天';

  @override
  String get adminApiKeysExp30d => '30 天';

  @override
  String get adminApiKeysExp90d => '90 天';

  @override
  String get adminApiKeysExp1y => '1 年';

  @override
  String adminApiKeysLastUsed(String time) {
    return '最后使用于 $time';
  }

  @override
  String adminApiKeysExpiresOn(String date) {
    return '过期时间：$date';
  }

  @override
  String adminApiKeysDeleteContent(String name) {
    return '撤销“$name”？使用此密钥的应用会立即失去访问权限。';
  }

  @override
  String get endOfEpisode => '单集结束';

  @override
  String get sleepTimerSheetEpisodeSleepStart => '在单集结束时睡眠';

  @override
  String get bookmarkListen => '收听';

  @override
  String get bookmarkPause => '暂停';

  @override
  String get bookmarkPreviewFailed => '无法播放此处。';

  @override
  String get clipExport => '导出片段';

  @override
  String get clipJumpToStart => '跳到开头';

  @override
  String get clipJumpToEnd => '跳到结尾';

  @override
  String get clipSetStart => '设置开头';

  @override
  String get clipSetEnd => '设置结尾';

  @override
  String get clipInLabel => '入点';

  @override
  String get clipOutLabel => '出点';

  @override
  String get clipSave => '保存片段';

  @override
  String clipExportSaved(String filename) {
    return '已保存 $filename';
  }

  @override
  String get clipExportClamped => '片段已保存，已缩短到此音轨的结尾';

  @override
  String get clipExportFailed => '无法导出片段。';

  @override
  String get clipDownloadToExport => '请先下载这本书，才能在 iPhone 上导出片段。';

  @override
  String get fsPickerTitle => '选择文件夹';

  @override
  String get fsServerRoot => '服务器根目录';

  @override
  String get fsEmptyFolder => '这里没有子文件夹';

  @override
  String get fsUseThisFolder => '使用此文件夹';

  @override
  String get adminLibrariesManage => '媒体库';

  @override
  String get adminLibrariesManageSubtitle => '创建、编辑和重新排序';

  @override
  String get adminUploadTitle => '上传媒体';

  @override
  String get adminUploadSubtitle => '从文件添加书籍和播客';

  @override
  String get adminUploadNoLibraries => '上传媒体之前请先创建媒体库。';

  @override
  String get adminUploadDestination => '目标位置';

  @override
  String get adminUploadFolder => '媒体库文件夹';

  @override
  String get adminUploadDetails => '项目详情';

  @override
  String get adminUploadOptional => '可选';

  @override
  String get adminUploadAutoMetadata => '自动获取元数据';

  @override
  String get adminUploadAutoMetadataSubtitle => '根据最佳匹配填写标题、作者和系列';

  @override
  String get adminUploadMetadataProvider => '元数据提供方';

  @override
  String get adminUploadMetadataSearching => '正在搜索元数据...';

  @override
  String get adminUploadMetadataNoResults => '没有找到匹配的元数据。你仍然可以上传此项目。';

  @override
  String get adminUploadMetadataFailed => '无法搜索元数据。你仍然可以上传此项目。';

  @override
  String get adminUploadDestinationPreview => '服务器目标位置';

  @override
  String get adminUploadFiles => '文件';

  @override
  String adminUploadSelectedFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String get adminUploadChooseFiles => '选择文件';

  @override
  String get adminUploadAddFiles => '添加文件';

  @override
  String get adminUploadBookFilesHint => '选择音频或电子书文件。也可以包含封面和元数据文件。';

  @override
  String get adminUploadPodcastFilesHint => '选择一个或多个音频文件。也可以包含封面和元数据文件。';

  @override
  String get adminUploadUnsupportedFiles => '所选的部分文件不受 Audiobookshelf 支持。';

  @override
  String get adminUploadFilePickerFailed => '无法打开所选文件。';

  @override
  String get adminUploadTitleRequired => '请输入标题';

  @override
  String get adminUploadLibraryRequired => '请选择媒体库';

  @override
  String get adminUploadFolderRequired => '请选择媒体库文件夹';

  @override
  String get adminUploadFilesRequired => '请至少选择一个文件';

  @override
  String get adminUploadPodcastFileRequired => '请至少为此播客选择一个音频文件。';

  @override
  String get adminUploadBookFileRequired => '请至少为这本书选择一个音频或电子书文件。';

  @override
  String get adminUploadPathCheckFailed => '无法检查目标文件夹。没有上传任何内容。';

  @override
  String get adminUploadDestinationExists => '该目标文件夹在服务器上已存在。';

  @override
  String adminUploadDestinationUsedBy(String title) {
    return '该目标位置已被“$title”使用。';
  }

  @override
  String get adminUploadAddToExistingTitle => '文件夹已存在';

  @override
  String adminUploadAddToExisting(String title) {
    return '该文件夹属于“$title”。要把文件添加进去吗？服务器会在下次扫描时识别它们。';
  }

  @override
  String get adminUploadAddToExistingNoItem => '该文件夹在服务器上已存在。要把文件添加进去吗？';

  @override
  String get adminUploadAddToBook => '添加到现有书籍';

  @override
  String get adminUploadAddToBookHint => '搜索此媒体库';

  @override
  String get adminUploadNoBooksFound => '未找到书籍';

  @override
  String adminUploadAddingTo(String title) {
    return '正在向“$title”添加文件';
  }

  @override
  String adminUploadAddedTo(String title) {
    return '已向“$title”添加文件';
  }

  @override
  String get adminUploadTargetNoFolder => '在服务器上找不到该书的文件夹。';

  @override
  String adminUploadTargetFolderMismatch(String preview, String folder) {
    return '服务器会把这些文件放到“$preview”，而不是该书的文件夹“$folder”。没有上传任何内容。';
  }

  @override
  String get adminUploadUploading => '正在上传...';

  @override
  String adminUploadProgress(int percent) {
    return '正在上传 $percent%';
  }

  @override
  String get adminUploadButton => '上传';

  @override
  String adminUploadComplete(String title) {
    return '已上传“$title”';
  }

  @override
  String get adminUploadFailed => '上传失败';

  @override
  String adminUploadFailedReason(String error) {
    return '上传失败：$error';
  }

  @override
  String get adminUploadReselectFiles => '重试之前请重新选择文件。';

  @override
  String get adminServerSettings => '服务器设置';

  @override
  String get adminServerSettingsSubtitle => '扫描器、存储和排序';

  @override
  String get adminAuthentication => '身份验证';

  @override
  String get adminAuthenticationSubtitle => '密码和 OpenID Connect 登录';

  @override
  String get adminStats => '统计数据';

  @override
  String get adminStatsSubtitle => '媒体库和收听总量';

  @override
  String get adminAllSessions => '所有会话';

  @override
  String get adminAllSessionsSubtitle => '查看并管理所有收听会话';

  @override
  String get adminSessionsAllUsers => '所有用户';

  @override
  String get adminSessionsEmpty => '没有会话';

  @override
  String get statsLibraryTotals => '媒体库总计';

  @override
  String get statsTotalItems => '项目';

  @override
  String get statsAudioFiles => '音频文件';

  @override
  String get statsTotalSize => '总大小';

  @override
  String get statsBooks => '书籍';

  @override
  String get statsPodcasts => '播客';

  @override
  String get statsBooksSize => '书籍大小';

  @override
  String get statsYearReview => '年度回顾';

  @override
  String get statsNoYearData => '今年没有数据';

  @override
  String get statsListeningTime => '收听时长';

  @override
  String get statsSessions => '会话';

  @override
  String get statsBooksAdded => '新增书籍';

  @override
  String get statsAuthorsAdded => '新增作者';

  @override
  String get statsTopAuthors => '热门作者';

  @override
  String get statsTopNarrators => '热门旁白';

  @override
  String get statsTopGenres => '热门分类';

  @override
  String get srvScannerSection => '扫描器';

  @override
  String get srvFindCovers => '查找封面';

  @override
  String get srvCoverProvider => '封面提供方';

  @override
  String get srvParseSubtitles => '从文件名解析副标题';

  @override
  String get srvPreferMatched => '优先使用匹配的元数据';

  @override
  String get srvDisableWatcher => '禁用文件夹监视';

  @override
  String get srvStorageSection => '存储';

  @override
  String get srvStoreCover => '将封面与项目存放在一起';

  @override
  String get srvStoreMetadata => '将元数据与项目存放在一起';

  @override
  String get srvMetadataFormat => '元数据文件格式';

  @override
  String get srvFormatSection => '显示与格式';

  @override
  String get srvDateFormat => '日期格式';

  @override
  String get srvTimeFormat => '时间格式';

  @override
  String get srvLanguage => '服务器语言';

  @override
  String get srvChromecast => 'Chromecast 支持';

  @override
  String get srvAllowIframe => '允许 iframe 嵌入';

  @override
  String get srvSortingSection => '排序';

  @override
  String get srvIgnorePrefixes => '排序时忽略前缀';

  @override
  String get srvSortingPrefixes => '排序前缀';

  @override
  String get srvAddPrefix => '添加前缀';

  @override
  String get srvSave => '保存设置';

  @override
  String get srvSavePrefixes => '保存前缀';

  @override
  String get srvSaved => '设置已保存';

  @override
  String get srvSaveFailed => '无法保存设置';

  @override
  String get srvPrefixesSaved => '排序前缀已更新';

  @override
  String get authSetLoadFailed => '无法加载身份验证设置';

  @override
  String get authSetCustomMessage => '登录页自定义消息';

  @override
  String get authSetMessage => '消息';

  @override
  String get authSetPasswordAuth => '密码验证';

  @override
  String get authSetOpenId => 'OpenID Connect 验证';

  @override
  String get authSetGuide => '设置指南';

  @override
  String get authSetIssuerUrl => 'Issuer URL';

  @override
  String get authSetAutoPopulate => '自动填充';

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
  String get authSetSigningAlgorithm => '签名算法';

  @override
  String get authSetRedirectUris => '允许的移动端重定向 URI';

  @override
  String get authSetRedirectUrisInfo =>
      '登录后，应用只能返回到这些地址。Absorb 使用 absorb://oauth。如果唯一的条目是星号 (*)，则允许任何地址。';

  @override
  String get authSetAddRedirectUri => '添加 URI';

  @override
  String get authSetAddAbsorbRedirect => '添加 absorb://oauth';

  @override
  String get authSetSubfolder => '重定向 URL 的子文件夹';

  @override
  String get authSetSubfolderNone => '无';

  @override
  String get authSetWebRedirectInfo => '请在你的 OAuth 提供方中允许这些 URL，这样登录后才能返回网页版：';

  @override
  String get authSetButtonText => '按钮文字';

  @override
  String get authSetMatchExisting => '匹配现有用户的依据';

  @override
  String get authSetMatchNone => '不匹配';

  @override
  String get authSetMatchEmail => '邮箱';

  @override
  String get authSetMatchUsername => '用户名';

  @override
  String get authSetMatchExistingInfo => '用于关联现有用户。关联之后，会按提供方给出的唯一 ID 来匹配用户。';

  @override
  String get authSetAutoLaunch => '自动启动';

  @override
  String get authSetAutoLaunchInfo => '从网页登录页自动打开提供方。/login?autoLaunch=0 可跳过。';

  @override
  String get authSetAutoRegister => '自动注册';

  @override
  String get authSetAutoRegisterInfo => '新用户登录后自动创建账户';

  @override
  String get authSetClaimsInfo => '留空则关闭群组和权限分配。新用户将获得“用户”角色。';

  @override
  String get authSetGroupClaim => '群组声明';

  @override
  String get authSetGroupClaimInfo =>
      '列出用户所属群组的声明，通常是 groups。名为 admin、user 或 guest 的群组决定角色，取其中最高的一个。如果没有任何群组匹配，则拒绝登录。';

  @override
  String get authSetPermsClaim => '高级权限声明';

  @override
  String get authSetPermsClaimInfo =>
      '包含非管理员用户权限的声明。如果缺少该声明，则拒绝登录，缺少的选项视为关闭。预期格式：';

  @override
  String get authSetRestartNote => '保存后请重启服务器，以应用 OpenID Connect 的更改。';

  @override
  String get authSetNoChanges => '没有需要保存的更改';

  @override
  String get authSetNeedOneMethod => '请至少开启一种登录方式';

  @override
  String authSetFieldRequired(String field) {
    return '$field 为必填项';
  }

  @override
  String authSetInvalidRedirectUri(String uri) {
    return '重定向 URI 无效：$uri';
  }

  @override
  String get authSetAsteriskAlone => '星号 (*) 必须是唯一的重定向 URI';

  @override
  String authSetInvalidClaim(String field) {
    return '$field 不是有效的声明名称';
  }

  @override
  String authSetIssuerFailed(String error) {
    return '无法读取 Issuer：$error';
  }

  @override
  String get libNoneYet => '还没有媒体库';

  @override
  String get libReorderFailed => '无法保存新的顺序';

  @override
  String get libDeleteTitle => '删除媒体库？';

  @override
  String get libDeleteBody => '这会从服务器上永久移除该媒体库及其中的所有项目。';

  @override
  String get libDeleted => '媒体库已删除';

  @override
  String get libDeleteFailed => '无法删除媒体库';

  @override
  String libFolderCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件夹',
    );
    return '$_temp0';
  }

  @override
  String get libNewTitle => '新建媒体库';

  @override
  String get libEditTitle => '编辑媒体库';

  @override
  String get libName => '媒体库名称';

  @override
  String get libMediaType => '媒体类型';

  @override
  String get libMediaBook => '书籍';

  @override
  String get libMediaPodcast => '播客';

  @override
  String get libProvider => '元数据提供方';

  @override
  String get libIcon => '图标';

  @override
  String get libFolders => '文件夹';

  @override
  String get libAddFolder => '添加文件夹';

  @override
  String get libNoFolders => '请至少添加一个文件夹';

  @override
  String get libAdvanced => '高级设置';

  @override
  String get libCoverShape => '封面形状';

  @override
  String get libCoverSquare => '方形';

  @override
  String get libCoverStandard => '标准';

  @override
  String get libDisableWatcher => '禁用文件夹监视';

  @override
  String get libSkipAsin => '跳过匹配已有 ASIN 的书籍';

  @override
  String get libSkipIsbn => '跳过匹配已有 ISBN 的书籍';

  @override
  String get libHideSingleSeries => '隐藏只有一本书的系列';

  @override
  String get libAudiobooksOnly => '仅有声书';

  @override
  String get libEpubScripted => '允许带脚本的 ePub 内容';

  @override
  String get libLaterBooksOnly => '在“继续收听系列”中只显示后续的书';

  @override
  String get libPodcastRegion => '播客搜索地区';

  @override
  String get libMarkPercent => '完成进度达到 % 时视为听完';

  @override
  String get libMarkTime => '剩余秒数达到时视为听完';

  @override
  String get libAutoScan => '自动扫描计划 (cron)';

  @override
  String get libCreate => '创建媒体库';

  @override
  String get libUpdate => '保存更改';

  @override
  String get libNameRequired => '请输入媒体库名称';

  @override
  String get libCreated => '媒体库已创建';

  @override
  String get libCreateFailed => '无法创建媒体库';

  @override
  String get libUpdated => '媒体库已更新';

  @override
  String get libUpdateFailed => '无法更新媒体库';

  @override
  String get libRemoveFoldersTitle => '移除文件夹？';

  @override
  String get libRemoveFoldersBody => '移除文件夹会把其中的项目从媒体库中删除。此操作无法撤销。';

  @override
  String get readEbook => '阅读';

  @override
  String get ebookDownload => '下载';

  @override
  String get ebookDownloaded => '已下载';

  @override
  String get ebookSavedOffline => '已保存，可离线阅读';

  @override
  String get ebookRemovedOffline => '已从离线中移除';

  @override
  String get ebookOfflineFailed => '无法下载电子书';

  @override
  String get ebookSaveToDevice => '保存到设备';

  @override
  String get ebookSaveToDeviceTitle => '保存到设备？';

  @override
  String get ebookSaveToDeviceBody =>
      '这会把电子书文件的副本保存到你设备上的某个位置（由你选择）。这不会让书在阅读器中离线可用，要离线可用请使用“下载”。';

  @override
  String get ebookSaveNarratedBody =>
      '这本 EPUB 内置了朗读音频，所以完整文件很大。“仅文字”只保存书的文字和图片，体积小得多。';

  @override
  String get ebookSaveTextOnly => '仅文字';

  @override
  String get ebookSaveWithNarration => '含朗读';

  @override
  String get readerFormatUnsupported => '阅读器暂时还无法打开这种电子书格式';

  @override
  String get readerCouldNotOpen => '无法打开这本电子书。文件可能已损坏。';

  @override
  String get moreActions => '更多';

  @override
  String get readerChapters => '章节';

  @override
  String get readerAudioChapters => '音频章节';

  @override
  String get readerSettings => '阅读器设置';

  @override
  String get readerFontSize => '字号';

  @override
  String get readerLineSpacing => '行距';

  @override
  String get readerTextAlignment => '对齐方式';

  @override
  String get readerAlignJustified => '两端对齐';

  @override
  String get readerAlignLeft => '左对齐';

  @override
  String get readerSideMargins => '左右边距';

  @override
  String get readerTopBottom => '上下边距';

  @override
  String get readerPageLayout => '页面布局';

  @override
  String get readerPinTopBar => '在屏幕上保留标题和进度栏';

  @override
  String get readerPinTopBarHint => '把它们固定在页面上方，而不是点击后才显示。页面会稍微变短，这样就不会遮住文字。';

  @override
  String get readerTopBarProgress => '顶栏进度';

  @override
  String get readerTopBarProgressBook => '整本书';

  @override
  String get readerTopBarProgressChapter => '章节';

  @override
  String get readerTopBarProgressBoth => '两者';

  @override
  String get readerSectionText => '文字';

  @override
  String get readerSectionPage => '页面';

  @override
  String get readerSectionTopBar => '顶栏和屏幕';

  @override
  String get readerSectionControls => '控制';

  @override
  String get readerSectionStats => '统计';

  @override
  String get readerSectionReading => '阅读';

  @override
  String get readerSectionScreen => '屏幕';

  @override
  String get readerParagraphSpacing => '段间距';

  @override
  String get readerParagraphSpacingBook => '书籍自带';

  @override
  String get readerTapZones => '点按区域';

  @override
  String get readerTapZonesHint => '拖动线条可调整方块大小。点按一个方块可更改它的功能，也可以从预设布局开始。';

  @override
  String get readerTapZonesCardTop => '移到顶部';

  @override
  String get readerTapZonesCardBottom => '移到底部';

  @override
  String get readerTapZonesCardHide => '收起卡片';

  @override
  String get readerTapZonesCardShow => '显示卡片';

  @override
  String get readerTapPrev => '上一页';

  @override
  String get readerTapNext => '下一页';

  @override
  String get readerTapMenu => '显示控制栏';

  @override
  String get readerTapNothing => '无操作';

  @override
  String get readerTapKeepMenu => '必须有一个方块用来显示控制栏';

  @override
  String get readerHideControls => '多久后隐藏控制栏';

  @override
  String get readerHideControlsNever => '从不';

  @override
  String get readerBarNotes => '笔记和高亮';

  @override
  String readerHideControlsAfter(int seconds) {
    return '$seconds 秒';
  }

  @override
  String get playerDownloadStreamingInstead =>
      '此下载无法播放，所以改为从服务器流式播放。重新下载可能会解决问题。';

  @override
  String get readerPageTurn => '翻页效果';

  @override
  String get readerTurnInput => '翻页方式';

  @override
  String get readerTurnInputBoth => '点按和滑动';

  @override
  String get readerTurnInputTap => '点按';

  @override
  String get readerTurnInputSwipe => '滑动';

  @override
  String get readerPageTurnNone => '无';

  @override
  String get readerPageTurnSlide => '滑动';

  @override
  String get readerPageTurnCurl => '卷页';

  @override
  String get readerPageTurnRipple => '涟漪';

  @override
  String get readerScrollMode => '滚动模式';

  @override
  String get readerSentenceMode => '逐句模式';

  @override
  String get readerSentenceModeHint => '一次显示一句，点按或滑动即可继续。适用于所有书籍。';

  @override
  String get readerSentencesAtATime => '每次显示的句数';

  @override
  String get readerSentenceTransition => '过渡效果';

  @override
  String get readerSentenceTransitionFade => '淡入淡出';

  @override
  String get readerSentenceTransitionBurst => '迸发';

  @override
  String get readerSentenceSpeed => '速度';

  @override
  String get readerSentenceAutoAdvance => '自动前进';

  @override
  String readerSentenceWpmValue(int wpm) {
    return '每分钟 $wpm 词';
  }

  @override
  String get readerSentencePreparing => '正在准备句子';

  @override
  String get readerSentenceEnd => '这就是全书的结尾';

  @override
  String get readerScrollModeHint => '向下滚动阅读整本书，而不是翻页。适用于所有书籍。';

  @override
  String get readerKeepAwake => '保持屏幕常亮';

  @override
  String get readerKeepAwakeHint => '按自己的节奏阅读时，防止屏幕自动熄灭。自动滚动和跟读始终会保持常亮。';

  @override
  String get readerLayoutAuto => '自动';

  @override
  String get readerLayoutSingle => '单页';

  @override
  String get readerLayoutTwoPage => '双页';

  @override
  String get readerTheme => '主题';

  @override
  String get readerFont => '字体';

  @override
  String get readerVolumeNav => '音量键翻页';

  @override
  String get readerVolumeNavOff => '关闭';

  @override
  String get readerVolumeNavNormal => '正常';

  @override
  String get readerVolumeNavMirrored => '镜像';

  @override
  String get readerAutoScroll => '自动滚动';

  @override
  String get readerAutoScrollSubtitle => '下一页会从上往下覆盖当前页。拖动屏幕中间可调整速度，点按可停止';

  @override
  String get readerAutoScrollStarted => '自动滚动已开始';

  @override
  String get readerAutoScrollLook => '自动滚动外观';

  @override
  String get readerAutoScrollLookHint =>
      '“卷帘”会从上往下把下一页覆盖到当前页上。“渐隐墨迹”会按你的阅读速度把页面写出来，并在身后淡去。';

  @override
  String get readerAutoScrollLookBlind => '卷帘';

  @override
  String get readerAutoScrollPaused => '已暂停，长按可停止';

  @override
  String get readerAutoScrollResumed => '自动滚动已恢复';

  @override
  String get readerAutoScrollStopped => '自动滚动已关闭';

  @override
  String get readerAutoScrollEndOfBook => '已到书末，自动滚动已关闭';

  @override
  String get readerMoreControls => '更多控制';

  @override
  String get readerTuckPlayer => '收起播放器';

  @override
  String get readerShowPlayer => '显示播放器';

  @override
  String get readerSwipeToSkip => '向右或向左滑动播放器即可快进或快退。向上滑动可显示其余控件。';

  @override
  String get readerAutoScrollSleep => '自动滚动睡眠定时器';

  @override
  String get readerAutoScrollSleepHint => '一段时间后停止滚动，并让屏幕熄灭。';

  @override
  String readerAutoScrollSleepMinutes(int minutes) {
    return '$minutes 分钟';
  }

  @override
  String readerAutoScrollSleepLeft(int minutes) {
    return '剩余 $minutes 分钟';
  }

  @override
  String readerAutoScrollSleepIn(int minutes) {
    return '自动滚动将在 $minutes 分钟后停止';
  }

  @override
  String get readerAutoScrollSleepOff => '自动滚动睡眠定时器已关闭';

  @override
  String get readerAutoScrollSleepEnded => '睡眠定时器已到，自动滚动已关闭';

  @override
  String get readerDownloadStarted => '下载已开始';

  @override
  String get detailChaptersJumpTitle => '跳转到此章节？';

  @override
  String detailChaptersJumpContent(String title) {
    return '播放会跳到“$title”。';
  }

  @override
  String get detailChaptersJump => '跳转';

  @override
  String detailChaptersFinished(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已听完 $count 章',
    );
    return '$_temp0';
  }

  @override
  String detailOtherListeners(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另有 $count 位收听者',
      zero: '没有其他收听者',
    );
    return '$_temp0';
  }

  @override
  String get seriesUpNext => '接下来';

  @override
  String get seriesJumpToUpNext => '跳到接下来的一本';

  @override
  String get seriesStatsFinished => '已听完';

  @override
  String get seriesStatsListened => '已收听';

  @override
  String get seriesStatsLeft => '剩余';

  @override
  String seriesFinishedOf(int done, int total) {
    return '$done / $total';
  }

  @override
  String get detailSessionsNone => '还没有收听会话';

  @override
  String detailSessionsAll(int count) {
    return '全部 $count 个会话';
  }

  @override
  String get readerVolumeNavWhilePlaying => '播放音频时也生效';

  @override
  String get readerTranslateWith => '翻译方式';

  @override
  String get readerTranslateApp => '此设备上的应用';

  @override
  String get readerTranslateApple => 'iOS 内置';

  @override
  String get readerTranslateWeb => '在浏览器中打开';

  @override
  String get readerTranslateHint => '所选文字会发送给你选择的翻译服务。';

  @override
  String get readerMoreFonts => '下载更多字体';

  @override
  String get readerFontRemove => '移除下载';

  @override
  String get readerServerFonts => '来自你的服务器';

  @override
  String readerFontNewerVersion(String name) {
    return 'A newer version is out: $name';
  }

  @override
  String get readerFontGetNewer => 'Get the newer version';

  @override
  String get readerFontTooLarge => '太大，无法在阅读器中使用';

  @override
  String readerFontDownloadFailed(String font) {
    return '无法下载 $font';
  }

  @override
  String get readerAnnotations => '批注';

  @override
  String readerHighlights(int count) {
    return '高亮 ($count)';
  }

  @override
  String readerBookmarks(int count) {
    return '书签 ($count)';
  }

  @override
  String get readerNoHighlights => '暂无高亮';

  @override
  String readerWords(int count) {
    return '生词 ($count)';
  }

  @override
  String get readerHistory => '历史';

  @override
  String get sessionReading => '阅读';

  @override
  String get readerHistoryEmpty => '你离开的页面会列在这里，方便随时回去。';

  @override
  String get readerHistoryClosed => '关闭了这本书';

  @override
  String get readerHistoryBeforeJump => '跳转之前';

  @override
  String get readerHistoryBeforeSync => '匹配音频之前';

  @override
  String get readerLogReading => '把阅读时间计入统计';

  @override
  String get readerLogReadingHint =>
      '把你在阅读器中的时间记录为一个会话，让它显示在统计中。在 Audiobookshelf 上，它会算作收听时间。';

  @override
  String get readerNoBookmarks => '暂无书签';

  @override
  String get readerBookmarkDefault => '书签';

  @override
  String get readerNoteTitle => '笔记';

  @override
  String get readerNoteHint => '添加笔记...';

  @override
  String get backupAndSync => '备份与同步';

  @override
  String get backupAndSyncSubtitle => '保存备份文件，或让各设备的设置保持一致';

  @override
  String get syncSettingsNeedServer => '需要服务器？';

  @override
  String get syncSettingsNeedServerSub =>
      '任何 WebDAV 服务器都可以。Nextcloud 是一个免费的自托管选择。';

  @override
  String get syncSettingsConnection => '连接';

  @override
  String get syncSettingsConnectionNotSet => '尚未设置';

  @override
  String get syncSettingsBackupFile => '备份文件';

  @override
  String get syncSettingsBackupFilePlain => '把所有内容保存到一个由你保管的文件中。';

  @override
  String get syncSettingsBackupFileWithSync =>
      '把所有内容保存到一个由你保管的文件中。包含登录信息，在另一部手机上恢复时也会在那里开启同步。';

  @override
  String get syncSettingsStatusOff => '未同步';

  @override
  String get syncSettingsStatusProblem => '无法连接到你的服务器';

  @override
  String get syncSettings => '在设备之间同步设置';

  @override
  String get syncSettingsExtras => '同时同步';

  @override
  String get syncSettingsIncludeLook => '主题和外观';

  @override
  String get syncSettingsIncludeLookSub => '关闭后，此设备会保留自己的主题、颜色和卡片背景';

  @override
  String get syncSettingsIncludeRmab => 'ReadMeABook 设置';

  @override
  String get syncSettingsIncludeRmabSub => '会把你的 ReadMeABook API 令牌放入同步文件中';

  @override
  String get syncSettingsSubtitle => '通过你自己的 WebDAV 服务器让设置保持一致';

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
  String get syncSettingsEnable => '同步设置';

  @override
  String get syncSettingsServerUrl => 'WebDAV 文件夹 URL';

  @override
  String get syncSettingsServerUrlHint =>
      'https://cloud.example.com/remote.php/dav/files/you/Absorb';

  @override
  String get syncSettingsUsername => '用户名';

  @override
  String get syncSettingsPassword => '密码';

  @override
  String get syncSettingsHeaders => '自定义请求头（可选）';

  @override
  String get syncSettingsHeadersHint => '每行一个，例如 CF-Access-Client-Id: abc123';

  @override
  String get syncSettingsTest => '测试连接';

  @override
  String get syncSettingsHoldToUpload => '长按立即上传';

  @override
  String get syncSettingsUploadNow => '立即上传';

  @override
  String get syncSettingsDownloadNow => '立即下载';

  @override
  String get syncSettingsOk => '已连接';

  @override
  String get syncSettingsNoRemote => '已连接，尚未同步任何内容';

  @override
  String get syncSettingsAuthFailed => '用户名或密码错误';

  @override
  String get syncSettingsNetworkError => '无法连接到该地址';

  @override
  String get syncSettingsNotConfigured => '请先填写地址、用户名和密码';

  @override
  String get syncSettingsTooLarge => '你的设置太大，无法同步';

  @override
  String get syncSettingsUploaded => '设置已上传';

  @override
  String get syncSettingsApplied => '已根据你的另一台设备更新设置';

  @override
  String syncSettingsAppliedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已根据你的另一台设备更新 $count 项设置',
    );
    return '$_temp0';
  }

  @override
  String get syncSettingsUpToDate => '已是最新';

  @override
  String syncSettingsLastSynced(String when) {
    return '上次同步：$when';
  }

  @override
  String get syncSettingsNever => '尚未同步';

  @override
  String navHoldPickTitle(String tab) {
    return '按住 $tab 将...';
  }

  @override
  String get navHoldPickBody => '选择长按此标签页时执行的操作。你之后可以在设置中更改。';

  @override
  String get navHoldSettingTitle => '标签页长按快捷操作';

  @override
  String get navHoldSettingSubtitle => '按住每个标签页时执行的操作';

  @override
  String get navHoldAskNextTime => '下次再问';

  @override
  String get navHoldNothing => '无操作';

  @override
  String get navHoldPlayPause => '播放 / 暂停';

  @override
  String get navHoldOfflineMode => '离线模式';

  @override
  String get navHoldOfflineOn => '离线模式已开启';

  @override
  String get navHoldOfflineOff => '离线模式已关闭';

  @override
  String get navHoldMenu => '始终显示菜单';

  @override
  String get navHoldStop => '停止播放';

  @override
  String get navHoldRmabSearch => 'ReadMeABook 搜索';

  @override
  String get navHoldRmabRequests => '我的书籍请求';

  @override
  String get navHoldRmabWeb => 'ReadMeABook 网站';

  @override
  String get navHoldAdd => '添加';

  @override
  String get navHoldMoveLeft => '左移';

  @override
  String get navHoldMoveRight => '右移';

  @override
  String get navHoldRemoveFromMenu => '从菜单中移除';

  @override
  String get navHoldEditHint => '按住某一项可移动或移除';

  @override
  String get navHoldResetMenu => '重置长按菜单项';

  @override
  String get navHoldMenuReset => '菜单项已重置';

  @override
  String get bookStatsAction => '收听统计';

  @override
  String get bookStatsYou => '你';

  @override
  String get bookStatsEveryone => '所有人';

  @override
  String get bookStatsListened => '收听时长';

  @override
  String get bookStatsSessions => '会话';

  @override
  String get bookStatsFirst => '首次收听';

  @override
  String get bookStatsLast => '最近收听';

  @override
  String get bookStatsListeners => '开始收听的人';

  @override
  String get bookStatsFinishedCount => '听完的人';

  @override
  String get bookStatsTotalTime => '所有人的收听时长';

  @override
  String get bookStatsNobody => '还没有人开始收听这本书';

  @override
  String get bookStatsScanning => '正在逐个检查会话，这可能需要一些时间...';

  @override
  String bookStatsScanningCount(int done, int total) {
    return '正在逐个检查会话，已检查 $done / $total 人...';
  }

  @override
  String bookStatsLastChecked(String when) {
    return '检查于 $when';
  }

  @override
  String get activityYourReading => '你的阅读';

  @override
  String get activityYourListening => '你的收听';

  @override
  String activityLastRead(String when) {
    return '最后阅读：$when';
  }

  @override
  String activityLastListened(String when) {
    return '最后收听：$when';
  }

  @override
  String get activityNotStarted => '未开始';

  @override
  String get activityNoReading => '还没有阅读会话';

  @override
  String get activityTime => '时间';

  @override
  String get activityAverage => '平均';

  @override
  String get activityProgress => '进度';

  @override
  String activityReached(String percent) {
    return '已达到 $percent';
  }

  @override
  String get readingLogTitle => '阅读记录';

  @override
  String get readingLogTotalTime => '总时长';

  @override
  String get readingLogAverageSession => '平均会话时长';

  @override
  String get readingLogActiveDays => '活跃天数';

  @override
  String readingLogActiveDaysOf(int active, int total) {
    return '$active / $total';
  }

  @override
  String get readingLogPace => '速度';

  @override
  String readingLogPacePerHour(String percent) {
    return '$percent%/小时';
  }

  @override
  String get readingLogLastRead => '最后阅读';

  @override
  String get readingLogStarted => '开始';

  @override
  String get readingLogFinished => '完成';

  @override
  String get readingLogNotSet => '未设置';

  @override
  String readingLogLeftMinutes(int m) {
    return '大约还需 $m 分钟读完';
  }

  @override
  String readingLogLeftHours(int h) {
    return '大约还需 $h 小时读完';
  }

  @override
  String readingLogLeftHoursMinutes(int h, int m) {
    return '大约还需 $h 小时 $m 分钟读完';
  }

  @override
  String get readingLogLeftMax => '还需超过 99 小时读完';

  @override
  String readingLogUpOnLastWeek(int percent) {
    return '比前一周增加 $percent%';
  }

  @override
  String readingLogDownOnLastWeek(int percent) {
    return '比前一周减少 $percent%';
  }

  @override
  String get readingLogNewThisWeek => '本周新增';

  @override
  String get readingLogSameAsLastWeek => '与前一周相同';

  @override
  String get readingLogQuietTwoWeeks => '最近两周没有记录';

  @override
  String get readingLogWhereYouRead => '你在哪里阅读';

  @override
  String get readingLogSourceIos => 'iOS 应用';

  @override
  String get readingLogSourceAndroid => 'Android 应用';

  @override
  String get readingLogChartTitle => '进度变化';

  @override
  String get readingLogChartPosition => '到达的位置';

  @override
  String get readingLogChartMinutes => '分钟';

  @override
  String get readingLogRecords => '记录';

  @override
  String get readingLogLongestSession => '最长会话';

  @override
  String get readingLogBestDay => '最佳日期';

  @override
  String get readingLogLongestStreak => '最长连续天数';

  @override
  String readingLogStreakDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get readingLogJumpedBack => '往回跳转';

  @override
  String readingLogJumpedBackTimes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 次',
    );
    return '$_temp0';
  }

  @override
  String get readingLogFirstOpened => '首次打开';

  @override
  String get readingLogAttempts => '尝试';

  @override
  String readingLogAttempt(int index) {
    return '第 $index 次尝试';
  }

  @override
  String readingLogAttemptBegan(int index) {
    return '第 $index 次尝试开始';
  }

  @override
  String get readingLogOutcomeCompleted => '已完成';

  @override
  String get readingLogOutcomeSkimmed => '已略读';

  @override
  String get readingLogOutcomeAbandoned => '已放弃';

  @override
  String get readingLogOutcomeInProgress => '进行中';

  @override
  String readingLogSpanRange(String from, String to) {
    return '$from 至 $to';
  }

  @override
  String readingLogSpanSince(String from) {
    return '自 $from 起';
  }

  @override
  String readingLogSpanEnded(String to) {
    return '结束于 $to';
  }

  @override
  String get readingLogSpanUnknown => '没有记录日期';

  @override
  String readingLogSessionCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个会话',
    );
    return '$_temp0';
  }

  @override
  String readingLogShowing(int shown, int total) {
    return '$shown / $total';
  }

  @override
  String readingLogGapDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 天没有阅读',
    );
    return '$_temp0';
  }

  @override
  String get readingLogEmpty => '还没有记录任何会话';

  @override
  String get readingLogEmptyHint =>
      '当你阅读或收听时，会话会显示在这里，来自任何与 BookOrbit 同步的应用或设备。';

  @override
  String get readingLogNoMatches => '此范围内没有会话';

  @override
  String get readingLogAllTime => '全部时间';

  @override
  String get readingLogLast30 => '最近 30 天';

  @override
  String get readingLogLast90 => '最近 90 天';

  @override
  String get readingLogThisYear => '今年';

  @override
  String get readingLogAllFormats => '所有格式';

  @override
  String get readingLogSortBy => '排序方式';

  @override
  String get readingLogSortDay => '日期';

  @override
  String get readingLogSortLength => '时长';

  @override
  String get readingLogSortChange => '变化';

  @override
  String get readingLogSortReached => '到达位置';

  @override
  String get readingLogNewestFirst => '最新优先';

  @override
  String get readingLogOldestFirst => '最早优先';

  @override
  String get readingLogMostFirst => '最多优先';

  @override
  String get readingLogLeastFirst => '最少优先';

  @override
  String get readingLogDeleteTitle => '删除此会话？';

  @override
  String get readingLogDeleteBody => '它会从这本书的阅读记录和你在 BookOrbit 上的统计中移除。';

  @override
  String get readingLogDeleteFailed => '无法删除会话';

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
  String get readingLogLoadFailed => '无法加载阅读记录';

  @override
  String get navHoldServerScan => '服务器扫描';

  @override
  String get navHoldScanAll => '扫描所有媒体库';

  @override
  String navHoldScanLibrary(String name) {
    return '扫描 $name';
  }

  @override
  String get navHoldScanStarted => '扫描已开始';

  @override
  String get navHoldScanFailed => '无法开始扫描';

  @override
  String get navHoldAdminLogs => '服务器日志';

  @override
  String navHoldAdminPage(String page) {
    return '管理：$page';
  }

  @override
  String get navHoldNothingPlaying => '还没有可播放的内容';

  @override
  String get navHoldReadBook => '阅读当前书籍';

  @override
  String get navHoldBookDetails => '当前书籍详情';

  @override
  String get syncSourceTitle => '同步应保留哪一份？';

  @override
  String get syncSourceBody =>
      '此备份开启了设置同步。要使用服务器上次的同步内容，还是让此备份成为准则？选择备份会替换服务器上的副本，并影响你所有已同步的设备。';

  @override
  String get syncSourceUseServer => '服务器上次的同步';

  @override
  String get syncSourceUseBackup => '此备份';

  @override
  String get syncSettingsWhatTravels =>
      '你的偏好设置、每本书的速度、首页布局、收听顺序、笔记和电子书高亮会同步。登录信息、下载文件夹、自动下载开关、阅读器外观，以及尚未发送到服务器的内容会留在这台设备上。';

  @override
  String get syncSettingsDownloadWarnTitle => '替换这台设备的设置？';

  @override
  String get syncSettingsDownloadWarnBody => '已同步的副本会覆盖这台设备上的设置。';

  @override
  String get syncSettingsDownloadWarnConfirm => '替换';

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
  String get readerCopied => '已复制到剪贴板';

  @override
  String get dictionaryNotFound => '没有找到这个词的释义。';

  @override
  String get dictionaryError => '无法连接词典。请检查网络连接。';

  @override
  String get dictionaryRetry => '重试';

  @override
  String get dictionarySearchWeb => '在网上搜索';

  @override
  String get readerTooltipCopy => '复制';

  @override
  String get readerTooltipSearch => '搜索';

  @override
  String get readerTooltipDefine => '释义';

  @override
  String get readerTooltipTranslate => '翻译';

  @override
  String get readerSearchHint => '在这本书中搜索…';

  @override
  String readerSearchMatches(int count, String query) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '“$query”有 $count 个匹配项',
    );
    return '$_temp0';
  }

  @override
  String get readerSearchEmpty => '输入一个词或短语，然后点击搜索。';

  @override
  String readerSearchNoResults(String query) {
    return '没有“$query”的匹配项。';
  }

  @override
  String get transcriptionTitle => '转录';

  @override
  String get transcriptionAdvancedSubtitle => '用于转录书签，以及在有声书和电子书之间找到你的位置';

  @override
  String get transcriptionEnable => '启用转录';

  @override
  String get transcriptionEnableSubtitle =>
      '为书签添加“转录”，为播放器添加“在电子书中定位”，为阅读器添加“在有声书中定位”';

  @override
  String get transcriptionDisclaimer =>
      '完全在你的设备上运行，不会向任何地方发送数据。运行时会额外消耗电量和处理能力，并且只有已下载的书才能转录。';

  @override
  String get transcriptionNeedModelHint => '请在下方下载一个模型，以开始转录。';

  @override
  String get transcriptionModelSection => '模型';

  @override
  String get transcriptionModelTiny => '微型';

  @override
  String get transcriptionModelTinyDesc => '最快，但准确度较低。约 31 MB。';

  @override
  String get transcriptionModelBase => '基础';

  @override
  String get transcriptionModelBaseDesc => '不错的折中选择。约 57 MB。';

  @override
  String get transcriptionModelSmall => '小型';

  @override
  String get transcriptionModelSmallDesc => '较慢，但最准确，在高端手机上效果最佳。约 182 MB。';

  @override
  String get transcriptionAutoHint =>
      '如果下载了多个模型，每个任务会在它们之间自动选择。带电子书的书会用最快的那个，因为准确的文字本来就来自电子书。没有电子书的书会用最准确的那个，跟读除外，它会使用比“小型”更小的模型，以便跟上旁白。';

  @override
  String get transcriptionDownload => '下载';

  @override
  String get transcriptionDownloadFailed => '下载失败。请检查网络连接后重试。';

  @override
  String get transcribe => '转录';

  @override
  String get transcribing => '正在转录...';

  @override
  String get transcriptionResultTitle => '文字稿';

  @override
  String get transcriptionSaveToNote => '保存到笔记';

  @override
  String get transcriptionSavedToNote => '已保存到书签笔记';

  @override
  String get transcriptionDisabledHint => '请在设置的“高级”中开启书签转录。';

  @override
  String get transcriptionNoModelDownloaded => '请先在设置中下载一个转录模型。';

  @override
  String get transcriptionNotDownloadedBook => '请先下载这本书，或连接到服务器，才能转录它。';

  @override
  String get transcriptionNoMetadataMsg => '无法在下载内容中定位此处。请尝试重新下载这本书。';

  @override
  String get transcriptionBusyMsg => '正在转录其他内容。请稍等片刻。';

  @override
  String get transcriptionEmptyMsg => '此处没有检测到语音。';

  @override
  String get transcriptionFailedMsg => '无法转录此处。请重试。';

  @override
  String get transcriptionPlaySnippet => '收听';

  @override
  String get transcriptionPauseSnippet => '暂停';

  @override
  String get transcriptionIntroBody =>
      '这会收听你选定长度的音频，从书签稍前一点开始，并在你的设备上把它转成文字。越长的片段耗时越长，而且转录并非 100% 准确。完成后，文字会保存到书签的笔记中，方便你修改或分享。';

  @override
  String get transcriptionUseEbookText => '能匹配时使用电子书的准确文字';

  @override
  String get lyricsMode => '实时文字稿';

  @override
  String get lyricsListeningAhead => '正在提前收听...';

  @override
  String get lyricsFindingWords => '正在打开书籍...';

  @override
  String get lyricsAudioUnreadable => '实时文字稿已停止。无法加载这本书的音频。';

  @override
  String get lyricsNoWords => '无法加载这本书的文字';

  @override
  String get cardShowCover => '封面';

  @override
  String get lyricsDisplaySection => '实时文字稿';

  @override
  String get lyricsFontSize => '行大小';

  @override
  String get readAlongSettingsSubtitle => '所需条件，以及文字的显示方式';

  @override
  String get readAlongNeedsOne => '跟读需要以下其中一项';

  @override
  String get readAlongNeedsThis => '跟读需要此项';

  @override
  String get readAlongNeedsEpub => '朗读版 EPUB';

  @override
  String get readAlongNeedsEpubHint => '旁白及其时间信息已包含在书中，无需任何设置。';

  @override
  String get readAlongNeedsWhisper => '转录';

  @override
  String get readAlongNeedsWhisperHint => '对于其他有声书，Whisper 会在此设备上边听边写出文字。';

  @override
  String get readAlongWhisperReady => '已就绪';

  @override
  String get readAlongWhisperSetUp => '设置';

  @override
  String get readAlongOpens => '跟读打开位置';

  @override
  String get readAlongOpensHint => '卡片会在你收听时用文字代替封面显示。阅读器会打开完整的电子书。';

  @override
  String get readAlongOpensCard => '在卡片上';

  @override
  String get readAlongOpensReader => '在阅读器中';

  @override
  String get lyricsBatteryInfo =>
      '实时文字稿和跟读在运行时会额外消耗电量和处理能力。在处理器较慢的手机上，文字行可能需要更长时间才会出现。';

  @override
  String get lyricsClearCache => '清除文字稿缓存';

  @override
  String lyricsClearCacheHint(String size) {
    return '已保存的文字稿行共 $size。清除后，相关的书和单集会在你收听时重新转录。';
  }

  @override
  String get lyricsClearCacheConfirm => '删除所有书籍和单集已保存的文字稿？它们会在你收听时自动重建。';

  @override
  String get lyricsCacheCleared => '文字稿缓存已清除';

  @override
  String get lyricsIntroBody =>
      '这会比旁白稍微提前一点收听，并在每一行被说出时显示出来，转录在你的手机上完成，不会有任何内容离开设备。开启后，请先等几秒再按播放，让它提前跑到前面。等它的提前量准备好后，文字稿才会出现，暂停状态下开始能让它运行得最顺畅。运行时会额外消耗电量和处理能力。';

  @override
  String lyricsBuildingLead(String percent) {
    return '正在赶在旁白之前... $percent';
  }

  @override
  String lyricsCantKeepUp(String speed) {
    return '在 $speed 速度下，转录跟不上你的收听速度';
  }

  @override
  String get lyricsTurnOn => '开启';

  @override
  String get readAlong => '跟读';

  @override
  String get readAlongNeedsPlaying => '请先播放这本书的有声书';

  @override
  String get narrationListen => '收听';

  @override
  String get narrationPlayFromHere => '从这里播放';

  @override
  String get narrationPreparing => '正在准备朗读音频';

  @override
  String get narrationNone => '这本电子书没有可播放的朗读音频';

  @override
  String get narrationDownloadTitle => '下载后收听';

  @override
  String get narrationDownloadBody =>
      '这本书是会自己朗读的 EPUB3。Audiobookshelf 无法流式播放它的朗读音频，所以需要先下载音频才能播放。';

  @override
  String get narrationDownloadStarted => '正在下载朗读音频。完成后点击“收听”。';

  @override
  String get narrationTextBody =>
      '这本书的 EPUB 为音频的每一刻都提供了对应的文字，所以文字直接取自书中。请选择要添加到书签笔记中的内容量。';

  @override
  String get narrationTextLoading => '正在从书中获取文字';

  @override
  String get downloadToAbsorb => '下载到 Absorb';

  @override
  String get narrationUpNextTitle => '下载接下来的内容';

  @override
  String narrationUpNextBody(String title) {
    return '$title 是你队列中的下一项。它是会自己朗读的 EPUB3，所以需要先下载才能播放。';
  }

  @override
  String narrationQueueStopped(String title) {
    return '已在 $title 之前停止。下载后即可继续。';
  }

  @override
  String get transcriptionNeedsDownload => '这需要手机上有音频。现在下载吗？';

  @override
  String get transcriptionDownloadStarted => '正在下载。完成后请再次开启此项';

  @override
  String get readAlongFollow => '跟读高亮单位';

  @override
  String get syncReadingListening => '保持阅读和收听同步';

  @override
  String get syncReadingListeningHint =>
      '适用于同时有有声书和电子书的书籍。停止收听时，电子书会移到你停下的位置。离开阅读器时，有声书会移到你读到的页面。只会向前移动。';

  @override
  String get syncEbookMoved => '电子书已移到你停止收听的位置';

  @override
  String get syncAudioMoved => '有声书已移到你停止阅读的位置';

  @override
  String get syncAudioOffer => '点击即可跳到你停止阅读的位置';

  @override
  String get syncFindingAudio => '正在有声书中查找你读到的页面';

  @override
  String get syncFindingEbook => '正在电子书中查找你的位置';

  @override
  String get syncFailed => '无法同步你的位置';

  @override
  String get syncAlreadyTogether => '已同步';

  @override
  String get syncPosition => '同步位置';

  @override
  String get readAlongFollowHint => '逐词时间是在文字稿的时间戳之间推算出来的，所以在一个句子内部可能会有轻微偏差。';

  @override
  String get readAlongFollowWord => '词';

  @override
  String get readAlongFollowSentence => '句子';

  @override
  String get readAlongStyle => '高亮样式';

  @override
  String get readAlongStyleHint =>
      '“经典”会在朗读到词时给它们上色。“渐隐墨迹”会在朗读到词时把它们写到页面上，并在身后淡去';

  @override
  String get readAlongStyleClassic => '经典';

  @override
  String get readAlongStyleInk => '渐隐墨迹';

  @override
  String get readAlongAsReading => '将跟读计为阅读时间';

  @override
  String get readAlongAsReadingHint => '关闭时，它会在统计中计为收听时间。';

  @override
  String get readAlongColor => '跟读颜色';

  @override
  String get readAlongLost => '在页面上找不到对应的旁白';

  @override
  String get readAlongBackToNarration => '回到旁白位置';

  @override
  String get findInEbook => '在电子书中定位';

  @override
  String get findInEbookSearching => '正在电子书中查找此处...';

  @override
  String get findInEbookNotFound => '在电子书中找不到此处。';

  @override
  String get findInEbookNeedsEpub => '在电子书中定位需要 EPUB 格式的电子书。';

  @override
  String get findInEbookNoEbook => '这本书没有电子书。';

  @override
  String get findInAudiobook => '在有声书中定位';

  @override
  String get findInAudiobookSearching => '正在有声书中查找此处...';

  @override
  String get findInAudiobookStillSearching => '仍在音频中查找此处...';

  @override
  String get findInAudiobookSearchingLong => '章节较长，仍在查找。这可能需要一两分钟...';

  @override
  String get findInAudiobookNotFound => '在有声书中找不到此处。';

  @override
  String get transcriptionWhisperInfo =>
      '转录由 Whisper 提供支持，这是一个开放的语音识别模型，会听取旁白并写出文字，全程在这台设备上完成。';

  @override
  String get transcriptionWhisperLearnMore => '了解更多关于 Whisper 的信息';

  @override
  String get findInAudiobookIntroBody =>
      '这会收听你正在阅读位置附近的有声书，并把它与这段文字匹配，全程在你的设备上完成，最多可能需要一分钟。如果无法确定地匹配到该位置，就不会移动任何内容。';

  @override
  String get findInAudiobookAfterLabel => '找到位置之后';

  @override
  String get findInAudiobookStay => '继续阅读';

  @override
  String get findInAudiobookGoPlayer => '打开播放器';

  @override
  String get findInAudiobookPlaying => '正在播放有声书中的这一段';

  @override
  String get catchUpAudioAhead => '有声书进度更靠前。点击前往。';

  @override
  String get catchUpPageAhead => '此页比有声书更靠前。点击让有声书移到这里。';

  @override
  String get readerShortcutButton => '快捷按钮';

  @override
  String get keepScreenOn => '保持屏幕常亮';

  @override
  String get keepScreenOnActive => '屏幕保持常亮';

  @override
  String get keepScreenOnUntilClosed => '在你关闭应用之前，屏幕保持常亮';

  @override
  String get keepScreenOnOff => '屏幕可以再次熄灭';

  @override
  String get keepScreenOnOffUntilRestart => '关闭，直到应用重启。设置中的开关保持开启';

  @override
  String get keepScreenOnPlayer => '在播放器中保持屏幕常亮';

  @override
  String get keepScreenOnPlayerSubtitle => '播放器打开时屏幕保持常亮';

  @override
  String get keepScreenOnCarMode => '在车载模式下保持屏幕常亮';

  @override
  String get keepScreenOnCarModeSubtitle => '车载模式打开时屏幕保持常亮';

  @override
  String get loginServerType => '服务器类型';

  @override
  String get authBookOrbitDefaultPassword =>
      '此账户仍在使用默认密码。请在 BookOrbit 中修改后，再重新登录。';

  @override
  String get authBookOrbitPasswordOff => '此服务器已关闭密码登录。请使用魔法链接或单点登录。';

  @override
  String get authBookOrbitMagicLinkBrowserOnly =>
      'This server only accepts magic links in a browser. Sign in with your password or an API key instead.';

  @override
  String get authServerIsBookOrbit =>
      '这是一台 BookOrbit 服务器。请在服务器地址上方选择 BookOrbit。';

  @override
  String get authServerIsAudiobookshelf =>
      '这是一台 Audiobookshelf 服务器。请在服务器地址上方选择 Audiobookshelf。';

  @override
  String get castNotAvailableBookOrbit => 'BookOrbit 服务器不支持投放';

  @override
  String get loginMagicLink => '魔法链接';

  @override
  String get loginMagicLinkDescription => '使用 BookOrbit 魔法链接登录，或粘贴密码链接来设置你的密码。';

  @override
  String get collectionPublicTitle => '公开';

  @override
  String get collectionPublicSubtitle => '此服务器上的所有人都能看到这个收藏集';

  @override
  String loginSignInWithProvider(String provider) {
    return '使用 $provider 登录';
  }

  @override
  String get loginSignInWithSso => '通过单点登录 (SSO) 登录';

  @override
  String get loginChooseSsoProvider => '选择登录方式';

  @override
  String get loginRedirectUriBookOrbit =>
      '重定向 URI: bookorbit://oauth2-callback';

  @override
  String get readStatusTitle => '阅读状态';

  @override
  String get readStatusHint => '收听或阅读这本书可能会再次改变此状态。';

  @override
  String get readStatusUnread => '未读';

  @override
  String get readStatusWantToRead => '想读';

  @override
  String get readStatusReading => '在读';

  @override
  String get readStatusOnHold => '搁置';

  @override
  String get readStatusRereading => '重读';

  @override
  String get readStatusRead => '已读';

  @override
  String get readStatusSkimmed => '略读';

  @override
  String get readStatusAbandoned => '弃读';

  @override
  String get personalNoteTitle => '你的笔记';

  @override
  String get personalNoteAdd => '添加私人笔记';

  @override
  String get personalNoteHint => '只有你能看到这条笔记。';

  @override
  String get moreLikeThis => '更多类似内容';

  @override
  String get coverSlotAudiobook => '有声书封面';

  @override
  String get coverSlotBook => '书籍封面';

  @override
  String get cardButtonShape => '按钮形状';

  @override
  String get cardButtonShapeSubtitle => '网格中的宽胶囊按钮，或名称显示在下方的圆形按钮';

  @override
  String get cardButtonShapePills => '胶囊';

  @override
  String get cardButtonShapeRound => '圆形';

  @override
  String get cardButtonShapeBar => '条形';

  @override
  String get cardButtonFill => '按钮背景';

  @override
  String get cardButtonFillSubtitle => '播放器卡片上按钮的填充方式';

  @override
  String get cardButtonFillClear => '透明';

  @override
  String get cardButtonFillSubtle => '淡色';

  @override
  String get cardButtonFillSolid => '纯色';

  @override
  String get signedOutTapToSignIn => '已退出登录。点击重新登录。';

  @override
  String get authSignedOutKeepListening => '你已退出登录。已下载的内容仍可播放。点击红色云朵图标可重新登录。';

  @override
  String signedOutSyncNote(String username, String server) {
    return '退出登录期间你收听的内容会保存在这部手机上，等你以 $username 的身份重新登录 $server 后同步。任何登录该账户的方式都可以。';
  }

  @override
  String get comicReadingDirection => '阅读方向';

  @override
  String comicPageNumber(int page) {
    return '第 $page 页';
  }

  @override
  String get comicBookmarkRemoveFailed => '无法从服务器移除书签。请在联网后重试。';

  @override
  String get comicLeftToRight => '从左到右';

  @override
  String get comicRightToLeft => '从右到左（日漫）';

  @override
  String get readerDirection => '方向';

  @override
  String get comicNeedsConnection => '这本漫画需要从你的服务器逐页打开，因此需要联网。';

  @override
  String get comicNoPages => '这本漫画中没有找到页面。';

  @override
  String get boAdminTitle => '服务器管理';

  @override
  String get boAdminSubtitle => '这台 BookOrbit 服务器上的用户和媒体库';

  @override
  String get boAdminUsers => '用户';

  @override
  String get boAdminLibraries => '媒体库';

  @override
  String boAdminUserCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 人',
    );
    return '$_temp0';
  }

  @override
  String boAdminLibraryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个媒体库',
    );
    return '$_temp0';
  }

  @override
  String get boAdminSaved => '已保存';

  @override
  String get boAdminFailed => '操作没有成功。请重试。';

  @override
  String get boAdminOffline => '无法连接到服务器。';

  @override
  String get boUsersSearch => '搜索用户';

  @override
  String get boUsersNone => '这里没有用户';

  @override
  String get boUsersFilterAll => '全部';

  @override
  String get boUsersFilterAdmins => '管理员';

  @override
  String get boUsersFilterActive => '已启用';

  @override
  String get boUsersFilterInactive => '未启用';

  @override
  String get boUsersFilterAttention => '需要关注';

  @override
  String get boUserBadgeAdmin => '管理员';

  @override
  String get boUserBadgeInactive => '未启用';

  @override
  String get boUserBadgeLocked => '已锁定';

  @override
  String get boUserBadgeNoPassword => '尚未设置密码';

  @override
  String boUserLastActive(String date) {
    return '最后活跃于 $date';
  }

  @override
  String get boUserNeverSignedIn => '从未登录';

  @override
  String get boUserNew => '新用户';

  @override
  String get boUserCreate => '创建';

  @override
  String get boUserUsername => '用户名';

  @override
  String get boUserUsernameHint => '至少 3 个字符。之后无法更改。';

  @override
  String get boUserName => '姓名';

  @override
  String get boUserEmail => '邮箱';

  @override
  String get boUserEmailInvalid => '请输入有效的邮箱地址';

  @override
  String get boUserActive => '启用';

  @override
  String get boUserActiveSubtitle => '未启用的用户无法登录';

  @override
  String get boUserAdmin => '管理员';

  @override
  String get boUserAdminSubtitle => '拥有服务器上所有内容的完全访问权限';

  @override
  String get boUserAdminHasAll => '管理员拥有所有权限，并能看到所有媒体库。';

  @override
  String get boUserPermissions => '权限';

  @override
  String get boUserPresetNone => '无';

  @override
  String get boUserPresetStandard => '标准';

  @override
  String get boUserPresetEverything => '全部';

  @override
  String get boUserLibraries => '媒体库';

  @override
  String get boUserLibrariesHint => '此人可以看到的媒体库。';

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
  String get boUserPasswordLink => '发送密码链接';

  @override
  String get boUserPasswordLinkSubtitle => '用于设置新密码的链接';

  @override
  String get boUserExternal => '使用单点登录，因此密码在那边管理。';

  @override
  String get boUserUnlock => '解锁账户';

  @override
  String get boUserUnlocked => '账户已解锁';

  @override
  String get boUserDelete => '删除用户';

  @override
  String boUserDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get boUserDeleteBody => '他们的账户和他们在此服务器上的所有内容都会被移除。此操作无法撤销。';

  @override
  String get boUserDeleted => '用户已删除';

  @override
  String get boUserLinkTitle => '密码链接';

  @override
  String boUserLinkBody(String name) {
    return '把此链接分享给 $name。通过它可以设置密码，15 分钟内有效。';
  }

  @override
  String boUserLinkBodyUntil(String name, String time) {
    return '把此链接分享给 $name。通过它可以设置密码，有效期至 $time。';
  }

  @override
  String get boPasswordRules => '至少 8 个字符，包含大写字母、小写字母和数字。';

  @override
  String get boSetPasswordTitle => '设置你的密码';

  @override
  String get boSetPasswordSubmit => '设置密码并登录';

  @override
  String boSetPasswordLinkBody(String username, String server) {
    return '为 $server 上的 $username 选择一个密码。';
  }

  @override
  String boSetPasswordLinkBodyNoName(String server) {
    return '为你在 $server 上的账户选择一个密码。';
  }

  @override
  String get boSetPasswordStartingBody => '此账户仍在使用创建时的密码。请选择一个新密码来完成登录。';

  @override
  String get boSetPasswordTrust => '只有在你信任链接发送者时才继续。';

  @override
  String get boPasswordLinkExpired => '此链接已过期或已被使用。请向你的服务器管理员索取新的链接。';

  @override
  String boPasswordSetSignInFailed(String error) {
    return '你的密码已设置，但登录失败：$error';
  }

  @override
  String get boChangePasswordSubtitle => '更新你的 BookOrbit 密码';

  @override
  String get boPasswordChangeEffect => '修改密码会让你在 BookOrbit 上的其他会话退出登录。此设备保持登录。';

  @override
  String get boPasswordChanged => '密码已修改。其他已登录的设备已退出登录。';

  @override
  String boPasswordShareDescription(String username) {
    return '发送此链接，或让 $username 扫描二维码，即可选择密码并登录 Absorb。15 分钟内有效。';
  }

  @override
  String boPasswordShareDescriptionUntil(String username, String time) {
    return '发送此链接，或让 $username 扫描二维码，即可选择密码并登录 Absorb。有效期至 $time。';
  }

  @override
  String boPasswordShareWarning(String username) {
    return '在此链接被使用或过期之前，任何拿到它的人都可以为 $username 选择密码。';
  }

  @override
  String get setupLinkCopyWebLink => '复制网页链接';

  @override
  String get boUserLinkCopy => '复制链接';

  @override
  String get boUserLinkCopied => '链接已复制';

  @override
  String get boUserLinkShare => '分享';

  @override
  String get boUserNoLink => '用户已添加，但服务器没有发送密码链接。请在其页面上发送一个。';

  @override
  String get boPermGroupLibrary => '媒体库和书籍';

  @override
  String get boPermGroupRequests => '书籍请求';

  @override
  String get boPermGroupDevices => '设备';

  @override
  String get boPermGroupIntegrations => '阅读集成';

  @override
  String get boPermGroupDock => 'Book Dock';

  @override
  String get boPermGroupEmail => '邮件和通知';

  @override
  String get boPermGroupAdmin => '管理';

  @override
  String get boPermLibraryDownload => '下载书籍';

  @override
  String get boPermLibraryUpload => '上传书籍';

  @override
  String get boPermLibraryEditMetadata => '编辑元数据';

  @override
  String get boPermLibraryDeleteBooks => '删除书籍';

  @override
  String get boPermBookRequestAccess => '请求书籍';

  @override
  String get boPermBookRequestAutoApprove => '请求自动获批';

  @override
  String get boPermBookRequestSelfFulfill => '直接下载所请求的书籍';

  @override
  String get boPermManageBookRequests => '管理书籍请求';

  @override
  String get boPermKoboSync => 'Kobo 同步';

  @override
  String get boPermKoreaderSync => 'KOReader 同步';

  @override
  String get boPermOpdsAccess => 'OPDS 访问';

  @override
  String get boPermHardcoverSync => 'Hardcover 同步';

  @override
  String get boPermReadwiseSync => 'Readwise 同步';

  @override
  String get boPermStorygraphSync => 'StoryGraph 同步';

  @override
  String get boPermBookDockAccess => '使用 Book Dock';

  @override
  String get boPermManageBookDock => '管理 Book Dock';

  @override
  String get boPermEmailSend => '通过邮件发送书籍';

  @override
  String get boPermNotificationAccess => '通知';

  @override
  String get boPermManageEmail => '管理邮件';

  @override
  String get boPermManageLibraries => '管理媒体库';

  @override
  String get boPermManageMetadataConfig => '元数据设置';

  @override
  String get boPermManageIcons => '管理图标';

  @override
  String get boPermManageUsers => '管理用户';

  @override
  String get boPermViewUserActivity => '查看用户活动';

  @override
  String get boPermViewAuditLog => '查看审计日志';

  @override
  String get boPermManageAppSettings => '应用设置';

  @override
  String get boLibsNone => '还没有媒体库';

  @override
  String boLibBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get boLibScanNow => '立即扫描';

  @override
  String get boLibScanStarted => '扫描已开始';

  @override
  String get boLibScanning => '正在扫描';

  @override
  String boLibLastScan(String date, int added, int updated, int missing) {
    return '扫描于 $date：新增 $added，更新 $updated，缺失 $missing';
  }

  @override
  String get boLibScanFailed => '上次扫描失败';

  @override
  String get boLibNeverScanned => '尚未扫描';

  @override
  String get boLibNew => '新建媒体库';

  @override
  String get boLibName => '名称';

  @override
  String get boLibNeedName => '请为媒体库取个名称';

  @override
  String get boLibIcon => '图标';

  @override
  String get boLibFolders => '文件夹';

  @override
  String get boLibFoldersHint => '此媒体库的书籍所在的服务器文件夹。';

  @override
  String get boLibNeedFolder => '请至少添加一个文件夹';

  @override
  String get boLibAddFolder => '添加文件夹';

  @override
  String boLibFolderFiles(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个文件',
    );
    return '$_temp0';
  }

  @override
  String boLibFolderInUse(String library) {
    return '已在 $library 中';
  }

  @override
  String get boLibFolderUnreadable => '服务器无法读取此文件夹';

  @override
  String get boLibFolderRescan => '更改文件夹会重新扫描媒体库。';

  @override
  String get boLibOrganization => '书籍的存放方式';

  @override
  String get boLibPerFolder => '每个文件夹一本书';

  @override
  String get boLibPerFile => '每个文件一本书';

  @override
  String get boLibOrganizationFixed => '媒体库创建后无法更改。';

  @override
  String get boLibWatch => '监视变化';

  @override
  String get boLibWatchSubtitle => '新增和变动的文件出现时自动识别';

  @override
  String get boLibSchedule => '定时扫描';

  @override
  String get boLibScheduleOff => '关闭';

  @override
  String get boLibScheduleDaily => '每天';

  @override
  String get boLibScheduleWeekly => '每周';

  @override
  String boLibScheduleCustom(String cron) {
    return '自定义 ($cron)';
  }

  @override
  String get boLibScheduleHint => '在服务器时间凌晨 3 点运行。';

  @override
  String get boLibCovers => '封面形状';

  @override
  String get boLibCoverBook => '书籍 (2:3)';

  @override
  String get boLibCoverSquare => '方形 (1:1)';

  @override
  String get boLibAccess => '谁可以看到';

  @override
  String get boLibAccessHint => '管理员能看到所有媒体库。其他人需要在这里获得访问权限。';

  @override
  String get boLibAccessNone => '目前只有管理员';

  @override
  String get boLibAccessAdd => '添加人员';

  @override
  String get boLibAccessEveryoneHas => '所有人都已有访问权限';

  @override
  String get boLibLevelViewer => '查看者';

  @override
  String get boLibLevelEditor => '编辑者';

  @override
  String get boLibLevelOwner => '所有者';

  @override
  String get boLibAccessRemove => '移除访问权限';

  @override
  String get boLibDelete => '删除媒体库';

  @override
  String boLibDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get boLibDeleteBody =>
      '该媒体库会从 BookOrbit 中移除，其中书籍的进度和高亮也会一并移除。服务器上的文件会保留在原处。';

  @override
  String get boLibDeleted => '媒体库已删除';

  @override
  String get boFolderPickTitle => '选择文件夹';

  @override
  String get boFolderUseThis => '使用此文件夹';

  @override
  String get boFolderEmpty => '里面没有文件夹';

  @override
  String get statsTotalTime => '总时长';

  @override
  String get statsTotalReadingTime => '总阅读时长';

  @override
  String statsDaysOfTime(String days) {
    return '即 $days 天';
  }

  @override
  String statsHoursOfTime(String hours) {
    return '即 $hours 小时';
  }

  @override
  String get statsMediaAll => '全部';

  @override
  String get statsMediaListening => '收听';

  @override
  String get statsMediaReading => '阅读';

  @override
  String statsZoneMismatch(String server, String phone) {
    return 'BookOrbit 按 $server 计算你的日期，而这部手机设置为 $phone。一天中较晚的时间可能会被算到错误的日期。';
  }

  @override
  String statsZoneUse(String zone) {
    return '使用 $zone';
  }

  @override
  String statsZoneSaved(String zone) {
    return 'BookOrbit 现在使用 $zone。之前的日期可能需要几分钟才会更新。';
  }

  @override
  String get statsZoneFailed => '无法更改 BookOrbit 上的时区';

  @override
  String get statsTimeOfDay => '一天中的时段';

  @override
  String statsBusiestAround(String time) {
    return '最活跃的时间在 $time 前后';
  }

  @override
  String get statsFinishedByMonth => '每月完成的书籍';

  @override
  String statsFinishedLast12(int count) {
    return '最近 12 个月共 $count 本';
  }

  @override
  String get statsWhereTitle => '你在哪里收听和阅读';

  @override
  String get statsLast12Months => '最近 12 个月';

  @override
  String get statsHabits => '习惯';

  @override
  String get statsTypicalSession => '典型会话';

  @override
  String get statsProgressPerSession => '每次会话的进度';

  @override
  String get statsTimeToFinish => '读完所需时间';

  @override
  String statsDayCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 天',
    );
    return '$_temp0';
  }

  @override
  String get statsBooksStarted => '已开始的书籍';

  @override
  String get statsBooksInProgress => '进行中';

  @override
  String get statsAverageProgress => '平均进度';

  @override
  String get statsTopBooks => '热门书籍';

  @override
  String get statsYearRead => '已读';

  @override
  String boNotificationsUnread(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 条未读',
      zero: '没有新通知',
    );
    return '$_temp0';
  }

  @override
  String get boNotificationsMarkAllRead => '全部标为已读';

  @override
  String get boNotificationsClearAll => '全部清除';

  @override
  String get boNotificationsClearTitle => '清除所有通知？';

  @override
  String get boNotificationsClearBody => '这会移除你 BookOrbit 账户中的所有通知。';

  @override
  String get boNotificationsEmpty => '暂无通知';

  @override
  String get boNotificationsLoadFailed => '无法加载通知';

  @override
  String get boNotificationsUpdateFailed => '无法更新 BookOrbit 上的通知';

  @override
  String boNotificationsOccurrences(int count) {
    return '发生了 $count 次';
  }

  @override
  String get boNotificationsSettings => '通知设置';

  @override
  String get boNotificationsSettingsIntro => '选择 BookOrbit 为你保留哪些通知。';

  @override
  String get boNotificationsProblemsHint => '“仅问题”只会在出现失败或需要关注的情况时通知你。';

  @override
  String get boNotificationLevelOff => '关闭';

  @override
  String get boNotificationLevelProblems => '仅问题';

  @override
  String get boNotificationLevelAll => '全部';

  @override
  String get boNotificationsSaved => '通知设置已保存';

  @override
  String get boNotificationsSaveFailed => '无法保存通知设置';

  @override
  String get boNotificationGroupLibrary => '媒体库';

  @override
  String get boNotificationGroupFiles => '文件';

  @override
  String get boNotificationGroupIntegrations => '集成';

  @override
  String get boNotificationGroupPersonal => '个人';

  @override
  String get boNotifyScanning => '媒体库扫描';

  @override
  String get boNotifyScanningDesc => '媒体库扫描完成、失败或发现缺失书籍时。';

  @override
  String get boNotifyMetadata => '元数据获取';

  @override
  String get boNotifyMetadataDesc => '你的书籍的元数据查找完成或失败时。';

  @override
  String get boNotifyAuthorEnrichment => '作者详情';

  @override
  String get boNotifyAuthorEnrichmentDesc => '作者简介和照片下载完成时。';

  @override
  String get boNotifyFileWriteBack => '保存到文件';

  @override
  String get boNotifyFileWriteBackDesc => '编辑后的详情被保存到磁盘上的书籍文件中时。';

  @override
  String get boNotifyFileRename => '文件重命名';

  @override
  String get boNotifyFileRenameDesc => '书籍文件按你的命名规则重命名时。';

  @override
  String get boNotifyBulkRename => '批量重命名';

  @override
  String get boNotifyBulkRenameDesc => '批量重命名多本书，或在媒体库之间移动书籍完成或失败时。';

  @override
  String get boNotifyMigration => '导入';

  @override
  String get boNotifyMigrationDesc => '从其他媒体库应用导入完成或失败时。';

  @override
  String get boNotifyBookDock => 'Book Dock';

  @override
  String get boNotifyBookDockDesc => 'Book Dock 添加书籍完成或遇到问题时。';

  @override
  String get boNotifyBookRequests => '书籍请求';

  @override
  String get boNotifyBookRequestsDesc => '书籍请求被提交或被决定，或这本书变为可用时。';

  @override
  String get boNotifyEmail => '邮件投递';

  @override
  String get boNotifyEmailDesc => '通过邮件发送书籍成功或失败时。';

  @override
  String get boNotifyAchievements => '成就';

  @override
  String get boNotifyAchievementsDesc => '你解锁新成就时。';

  @override
  String get achievementsTitle => '成就';

  @override
  String achievementsEarnedSummary(int earned, int total) {
    return '已获得 $earned / $total';
  }

  @override
  String get achievementsFilterAll => '全部';

  @override
  String get achievementsFilterEarned => '已获得';

  @override
  String get achievementsFilterInProgress => '进行中';

  @override
  String get achievementsFilterLocked => '未解锁';

  @override
  String get achievementsCategoryReading => '阅读';

  @override
  String get achievementsCategoryLibrary => '媒体库';

  @override
  String get achievementsCategoryExploration => '探索';

  @override
  String get achievementsCategoryDedication => '坚持';

  @override
  String get achievementsCategoryDevices => '设备';

  @override
  String get achievementsRarityCommon => '普通';

  @override
  String get achievementsRarityRare => '稀有';

  @override
  String get achievementsRarityEpic => '史诗';

  @override
  String get achievementsRarityLegendary => '传说';

  @override
  String get achievementsLoadFailed => '无法加载成就';

  @override
  String get achievementsNoneMatch => '没有符合此筛选条件的成就';

  @override
  String get achievementsSecretName => '隐藏成就';

  @override
  String get achievementsSecretHint => '继续阅读，揭晓这一项。';

  @override
  String achievementsEarnedOn(String date) {
    return '获得于 $date';
  }

  @override
  String achievementsWhileReading(String title) {
    return '阅读《$title》时';
  }

  @override
  String achievementsTierOf(int earned, int total) {
    return '第 $earned 级，共 $total 级';
  }

  @override
  String get achievementsTiers => '等级';

  @override
  String get achievementsAllTiers => '已获得所有等级';

  @override
  String achievementsProgress(String current, String threshold) {
    return '$current / $threshold';
  }

  @override
  String achievementsProgressBooks(String current, String threshold) {
    return '$current / $threshold 本书';
  }

  @override
  String achievementsProgressPages(String current, String threshold) {
    return '$current / $threshold 页';
  }

  @override
  String achievementsProgressHours(String current, String threshold) {
    return '$current / $threshold 小时';
  }

  @override
  String achievementsProgressAnnotations(String current, String threshold) {
    return '$current / $threshold 条高亮和笔记';
  }

  @override
  String achievementsProgressRatings(String current, String threshold) {
    return '$current / $threshold 个评分';
  }

  @override
  String achievementsProgressGenres(String current, String threshold) {
    return '$current / $threshold 个分类';
  }

  @override
  String achievementsProgressLanguages(String current, String threshold) {
    return '$current / $threshold 种语言';
  }

  @override
  String achievementsProgressDays(String current, String threshold) {
    return '$current / $threshold 天';
  }

  @override
  String get achievementsHowToGetIt => '如何获得';

  @override
  String achievementsHintReadingPace(int count, int days) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '最近 $days 天里你阅读了 $count 小时。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '按这个速度大约还需 $count 天。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaWeeks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '按这个速度大约还需 $count 周。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintEtaMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '按这个速度大约还需 $count 个月。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintDecadeUnread(int count, String decade) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本 $decade 年代的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintCenturyUnread(int count, String century) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本 $century 年代的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintStalled(String title, String percent, String date) {
    return '《$title》已读 $percent，开始于 $date。';
  }

  @override
  String achievementsHintStalledNoProgress(String title, String date) {
    return '《$title》开始于 $date。';
  }

  @override
  String get achievementsHintUntitledBook => '一本正在读的书';

  @override
  String achievementsHintNearlyFinished(int count, String percent) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '有 $count 本在读的书已超过 $percent。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintUnrated(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你读完的书中有 $count 本还没有评分。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintShortBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本不到 $pages 页的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAlreadyStarted(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '其中 $count 本已经在读了。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintLongBooks(int count, String pages) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本 $pages 页或以上的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintOldBooks(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本 $year 年之前出版的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintAuthorUnread(String author, int finished, int count) {
    return '$author：已读完 $finished 本，书架上还有 $count 本。';
  }

  @override
  String achievementsHintLanguageUnread(int count, String language) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架上还有 $count 本$language的书等着你。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsRead(int count, String year) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$year 年到目前为止，你有 $count 个月读过书。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMonthsLeft(int count, String months) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '还剩 $months。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintNoLongBook(String pages) {
    return '你的书架上还没有 $pages 页或以上的书。';
  }

  @override
  String achievementsHintNothingBefore(String year) {
    return '你的书架上没有 $year 年之前出版的书。';
  }

  @override
  String achievementsHintTooFewDecades(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架目前只跨越 $count 个年代。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintTooFewCenturies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '你的书架目前只跨越 $count 个世纪。',
    );
    return '$_temp0';
  }

  @override
  String achievementsHintMissedMonth(String month, String year) {
    return '你在 $month 没有读书，所以 $year 年已无法达成。计数会在 1 月重新开始。';
  }

  @override
  String get achievementsSwitch => '成就';

  @override
  String get achievementsSwitchSubtitle => '在 BookOrbit 上追踪成就。关闭后会在这里和网页端隐藏它们。';

  @override
  String get achievementsTurnedOn => '成就已开启';

  @override
  String get achievementsTurnedOff => '成就已关闭';

  @override
  String get achievementsSwitchFailed => '无法更改 BookOrbit 上的成就';

  @override
  String get boLibraryVisibilityTitle => '媒体库可见性';

  @override
  String get boLibraryVisibilityIntro =>
      '可以在以下任意位置隐藏某个媒体库。它仍会保留在媒体库列表、搜索和它自己的页面中。此设置保存在你的账户上，所以网页端也会跟随。';

  @override
  String get boLibraryVisibilityShelves => '书架';

  @override
  String get boLibraryVisibilityShelvesDesc => '“继续阅读”、“继续收听”、“系列下一本”和“发现新书”。';

  @override
  String get boLibraryVisibilitySeries => '系列';

  @override
  String get boLibraryVisibilitySeriesDesc =>
      '系列页面。分散在多个媒体库中的系列，会保留仍在显示的媒体库里的书。';

  @override
  String get boLibraryVisibilityStats => '统计';

  @override
  String get boLibraryVisibilityStatsDesc =>
      '统计、阅读历史和年度回顾。阅读仍会被记录，所以重新显示该媒体库后，它的数据会回来。';

  @override
  String get boLibraryVisibilitySaveFailed => '无法保存媒体库可见性';

  @override
  String get readAlongPaused => '已暂停';

  @override
  String get readAlongPausedHint => '它会保留当前位置，恢复后再继续。';

  @override
  String get readAlongPause => '暂停';

  @override
  String get readAlongResume => '继续';

  @override
  String boQuickMatchStillRunning(int count) {
    return '服务器仍在匹配 ($count)';
  }

  @override
  String get boQuickMatchBusy => '服务器上等待中的匹配已经太多。请在一些完成后再试。';

  @override
  String get boNotifyStoryGuides => '故事指南';

  @override
  String get boNotifyStoryGuidesDesc => '你开始制作的故事指南就绪或失败时。';

  @override
  String get boNotifyBulkActions => '批量操作';

  @override
  String get boNotifyBulkActionsDesc => '你开始的批量操作在你离开后完成、停止，或因重启而中断时。';

  @override
  String get boNotifyReadAlong => '跟读';

  @override
  String get boNotifyReadAlongDesc => '你开始制作的跟读就绪、需要查看或失败时。';

  @override
  String get readAlongCreate => '创建跟读';

  @override
  String get readAlongLoadFailed => '无法检查这本书是否可以制作跟读。';

  @override
  String get readAlongCheckAgain => '重新检查';

  @override
  String get readAlongWhyWorkerOffline => 'BookOrbit 的跟读处理程序目前处于离线状态。';

  @override
  String get readAlongWhyWorkerOutdated => 'BookOrbit 的跟读处理程序需要更新，才能配合此服务器使用。';

  @override
  String get readAlongWhyFilesMissing => '请恢复这本书缺失的文件，才能制作跟读。';

  @override
  String get readAlongWhyNoEpub => '请为这本书添加一个普通 EPUB，才能制作跟读。';

  @override
  String get readAlongWhyNoEpubHasOne => '这本书已经有一个跟读，也没有可用来制作另一个的普通 EPUB。';

  @override
  String get readAlongWhyTooManyTracks => '这本有声书的文件数量超过了跟读可处理的范围。';

  @override
  String get readAlongWhyEpubNotAllowed => '此媒体库不接受 EPUB 文件，所以无法添加跟读。';

  @override
  String get readAlongWhyNotMounted => 'BookOrbit 的跟读处理程序无法访问此媒体库的文件夹。';

  @override
  String get readAlongWhyReadOnly => '此媒体库是只读的，所以 BookOrbit 无法向其中添加跟读。';

  @override
  String get readAlongWhyRunning => '这本书的跟读正在制作中。';

  @override
  String get readAlongWhyUnknown => '目前无法为这本书制作跟读。';

  @override
  String get readAlongSheetTitle => '创建跟读';

  @override
  String get readAlongSheetIntro =>
      'BookOrbit 会把旁白与电子书文字匹配起来，并添加一个会随音频一起高亮的 EPUB。';

  @override
  String get readAlongEbook => '电子书';

  @override
  String get readAlongEbookHint => '选择与旁白相符的普通 EPUB。';

  @override
  String get readAlongAudio => '有声书';

  @override
  String readAlongTracks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个音轨',
    );
    return '$_temp0';
  }

  @override
  String readAlongExistingTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这本书已经有 $count 个跟读',
    );
    return '$_temp0';
  }

  @override
  String readAlongReplace(String name) {
    return '替换 $name';
  }

  @override
  String readAlongKeepBoth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '全部保留',
      one: '两个都保留',
    );
    return '$_temp0';
  }

  @override
  String get readAlongKeepHint => '新的跟读会作为另一个文件添加。';

  @override
  String get readAlongReplaceHint => '只有在新文件通过检查后，旧文件才会被替换，阅读位置会保留。';

  @override
  String get readAlongReplaceNotAllowed => '替换跟读需要删除书籍的权限，所以新的会作为另一个文件添加。';

  @override
  String get readAlongMadeByBookOrbit => '由 BookOrbit 制作';

  @override
  String get readAlongImported => '已导入';

  @override
  String get readAlongLanguage => '旁白语言';

  @override
  String get readAlongPickLanguage => '选择语言';

  @override
  String readAlongLanguageUnsupported(String language) {
    return '语音模型不认识这本书的语言 ($language)。';
  }

  @override
  String get readAlongLanguageFromBook => '来自这本书的详情。';

  @override
  String get readAlongLanguageIsDefault => '你的默认语言。';

  @override
  String get readAlongLanguageSaved => '已保存为你的默认语言。';

  @override
  String get readAlongSetDefault => '设为默认';

  @override
  String get readAlongDefaultFailed => '无法保存你的默认语言。';

  @override
  String get readAlongHighlighting => '高亮';

  @override
  String get readAlongSentence => '句子';

  @override
  String get readAlongSentenceHint => '一次高亮一个句子。推荐。';

  @override
  String get readAlongWord => '词';

  @override
  String get readAlongWordHint => '高亮每个词。耗时更长，文件也更大。仍处于实验阶段。';

  @override
  String readAlongEstimatedSize(String size) {
    return '预计大小：$size';
  }

  @override
  String get readAlongBackgroundNote =>
      '在服务器上运行，所以你可以关闭此页面。较长的有声书可能需要数小时，而且某种语言首次运行时会下载其语音模型。';

  @override
  String readAlongLowDisk(String needed, String free) {
    return '磁盘空间不足：这需要处理程序上约 $needed 的工作空间，而它只剩 $free 可用。';
  }

  @override
  String get readAlongStart => '开始';

  @override
  String get readAlongStartFailed => '无法开始制作跟读。请重试。';

  @override
  String get readAlongStartInvalid => '所选的部分文件已不在这本书中。请检查后重试。';

  @override
  String get readAlongStartOffline => 'BookOrbit 的跟读处理程序已离线。请稍后再试。';

  @override
  String get readAlongNotAllowed => '你没有执行此操作的权限。';

  @override
  String get readAlongGone => '这个跟读任务已不存在。';

  @override
  String get readAlongMovedOn => '这个任务已经进入下一步。现在显示的是它当前的状态。';

  @override
  String get readAlongActionFailed => '操作没有成功。请重试。';

  @override
  String readAlongStartedBy(String name) {
    return '发起人：$name';
  }

  @override
  String get readAlongStartedByOther => '由其他用户发起';

  @override
  String get readAlongWaiting => '等待开始';

  @override
  String get readAlongNextInLine => '下一个';

  @override
  String readAlongJobsAhead(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '前面还有 $count 个任务',
    );
    return '$_temp0';
  }

  @override
  String get readAlongStopping => '正在停止';

  @override
  String get readAlongStoppingHint => '完成当前步骤后停止。不会向这本书添加任何内容。';

  @override
  String get readAlongStagePreparingAudio => '正在准备音频';

  @override
  String get readAlongStageDownloadingModel => '正在下载语音模型';

  @override
  String get readAlongStageListening => '正在收听旁白';

  @override
  String get readAlongStageMarkingUp => '正在标记电子书文字';

  @override
  String get readAlongStageAligning => '正在把文字与旁白匹配';

  @override
  String get readAlongStageChecking => '正在检查结果';

  @override
  String get readAlongStagePublishing => '正在把跟读添加到这本书';

  @override
  String get readAlongStageWorking => '处理中';

  @override
  String readAlongFileOf(int current, int total) {
    return '第 $current / $total 个文件';
  }

  @override
  String readAlongTrackOf(int current, int total) {
    return '第 $current / $total 个音轨';
  }

  @override
  String readAlongChapterOf(int current, int total) {
    return '第 $current / $total 章';
  }

  @override
  String readAlongStepOf(int current, int total) {
    return '第 $current / $total 步';
  }

  @override
  String get readAlongFirstRun => '此语言的首次运行';

  @override
  String get readAlongJustStarted => '刚刚开始';

  @override
  String readAlongRunningFor(String duration) {
    return '已运行 $duration';
  }

  @override
  String get readAlongStepAudio => '音频';

  @override
  String get readAlongStepSpeech => '语音';

  @override
  String get readAlongStepText => '文字';

  @override
  String get readAlongStepAlign => '对齐';

  @override
  String get readAlongStepCheck => '检查';

  @override
  String get readAlongStepAdd => '添加';

  @override
  String get readAlongReviewTitle => '等待审核';

  @override
  String readAlongReviewMatched(String percent) {
    return '$percent 的文字与旁白匹配。添加到书中之前请先检查。';
  }

  @override
  String get readAlongReviewPlain => '添加到书中之前请先检查。';

  @override
  String get readAlongReviewWeb => '如果要排除某些章节并重新匹配，请在网页版 BookOrbit 中打开这本书。';

  @override
  String readAlongReviewExpires(String date) {
    return '如果不审核，将在 $date 自动丢弃。';
  }

  @override
  String get readAlongAddAnyway => '仍然添加';

  @override
  String get readAlongDiscard => '丢弃';

  @override
  String get readAlongDiscardPrompt => '丢弃这个跟读？';

  @override
  String get readAlongKeepIt => '保留';

  @override
  String get readAlongReady => '跟读已就绪';

  @override
  String get readAlongReadyWarnings => '跟读已就绪，但有警告';

  @override
  String get readAlongAdded => '已作为新的 EPUB 添加到这本书。';

  @override
  String get readAlongReplaced => '已替换旧的跟读。阅读位置会保留。';

  @override
  String readAlongMatchedSentences(String matched, String total) {
    return '$total 个句子中有 $matched 个与旁白匹配';
  }

  @override
  String readAlongAudioUsed(String percent) {
    return '使用了 $percent 的音频';
  }

  @override
  String readAlongOutside(String chapters) {
    return '不在旁白中，因此没有音频：$chapters。';
  }

  @override
  String readAlongOutsideMore(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '另外还有 $count 章',
    );
    return '$_temp0';
  }

  @override
  String get readAlongWarnUnaligned => '有一个或多个音轨无法匹配。';

  @override
  String get readAlongWarnUnmatched => '电子书文字中有相当一部分没有与旁白匹配。';

  @override
  String get readAlongWarnInterpolated => '部分文字的时间是在可靠匹配之间估算出来的。';

  @override
  String get readAlongWarnDropped => '部分电子书文字没有参与高亮。';

  @override
  String get readAlongFailed => '跟读失败';

  @override
  String get readAlongCancelled => '跟读已取消';

  @override
  String get readAlongDiscarded => '跟读已丢弃';

  @override
  String get readAlongNothingAdded => '没有向这本书添加任何内容。';

  @override
  String get readAlongExpired => '14 天内没有审核，所以没有向这本书添加任何内容。';

  @override
  String readAlongRetryUntil(String date) {
    return '重试会从上一个已完成的步骤继续，截止到 $date。';
  }

  @override
  String get readAlongStartOver => '重新开始';

  @override
  String get readAlongCancel => '取消跟读';

  @override
  String get readAlongCancelPrompt => '取消这个跟读？';

  @override
  String get readAlongKeepRunning => '继续运行';

  @override
  String get readAlongErrorWorkerOffline => 'BookOrbit 无法连接到它的跟读处理程序。';

  @override
  String get readAlongErrorWorkerCrashed => '跟读处理程序意外停止。';

  @override
  String get readAlongErrorSourceMissing => '所选的某个文件已不存在。';

  @override
  String get readAlongErrorSourceChanged => '任务开始后，所选的某个文件发生了变化。';

  @override
  String get readAlongErrorInvalidSource => '无法读取 EPUB 或有声书。';

  @override
  String get readAlongErrorLanguage => '语音模型不认识所选的语言。';

  @override
  String get readAlongErrorStorage => '处理程序上的可用磁盘空间不足，无法完成。';

  @override
  String get readAlongErrorAudio => '无法准备有声书。';

  @override
  String get readAlongErrorModel => '无法下载语音模型。';

  @override
  String get readAlongErrorListening => '收听旁白时语音识别失败。';

  @override
  String get readAlongErrorMarkup => '无法准备用于匹配的电子书文字。';

  @override
  String get readAlongErrorAlignment => '无法把文字与旁白匹配。';

  @override
  String get readAlongErrorOutput => '新的 EPUB 没有通过检查。';

  @override
  String get readAlongErrorPublish => '无法把新的 EPUB 添加到这本书。';

  @override
  String get readAlongErrorDiscarded => '它在审核时被丢弃了。';

  @override
  String get readAlongErrorCancelled => '它已被取消。';

  @override
  String get readAlongErrorUnknown => '制作跟读时出了点问题。';

  @override
  String get fileInfoNoAudiobook => '还没有有声书';

  @override
  String get fileInfoNoEbook => '还没有电子书';

  @override
  String get fileInfoRequestedBySomeone => '已被其他人请求';

  @override
  String get fileInfoOwnedSeparately => '作为单独的一本书在你的媒体库中';

  @override
  String get fileInfoCopyPath => '复制路径';

  @override
  String get fileInfoSave => '保存副本';

  @override
  String get fileInfoSaveFailed => '无法保存文件';

  @override
  String get fileInfoDeleteTitle => '删除文件？';

  @override
  String fileInfoDeletePrompt(String name) {
    return '“$name”将从服务器上删除。此操作无法撤销。';
  }

  @override
  String get fileInfoDeleteLast => '这是这本书的最后一个音频或电子书文件，所以这本书会显示为缺失。';

  @override
  String get fileInfoDeleteNotAllowed => '你没有删除文件的权限';

  @override
  String get chapterSourceEmbedded => '从音频文件中读取';

  @override
  String get chapterSourceTracks => '每个音频文件一章，未保存';

  @override
  String get chapterSourceProvider => '来自获取的元数据';

  @override
  String get chapterSourceMigration => '从 Audiobookshelf 导入';

  @override
  String get chapterSourceManual => '在 BookOrbit 中编辑';

  @override
  String chapterSourceManualBy(String name) {
    return '由 $name 编辑';
  }

  @override
  String get chapterSourceNone => '还没有章节';

  @override
  String get chapterProtected => '不受重新扫描影响';

  @override
  String get chapterNotProtected => '重新扫描可能会替换这些章节';

  @override
  String get chapterProtectOnSave => '不受重新扫描影响';

  @override
  String get chapterGetFrom => '获取章节来源';

  @override
  String get chapterFromFiles => '音频文件';

  @override
  String get chapterFromEbookToc => '电子书的目录';

  @override
  String get chapterFromReadAlong => '跟读';

  @override
  String get chapterFromHistory => '早期版本';

  @override
  String get chapterHistoryTitle => '早期版本';

  @override
  String get chapterHistoryEmpty => '已保存的版本会显示在这里。';

  @override
  String chapterHistoryBy(String source, String name) {
    return '$source，由 $name 编辑';
  }

  @override
  String get chapterReadingFiles => '正在读取音频文件...';

  @override
  String get chapterRevertToFiles => '恢复为文件中的章节';

  @override
  String get chapterRevertTitle => '恢复为文件中的章节？';

  @override
  String get chapterRevertMessage =>
      'BookOrbit 会重新读取音频文件中的章节，并不再保护它们免受重新扫描影响。未保存的编辑会丢失。当前的列表会保留在早期版本中。';

  @override
  String get chapterReverted => '章节已恢复为音频文件中的内容';

  @override
  String get chapterWriteFiles => '写入文件';

  @override
  String get chapterWriteTitle => '把章节写入音频文件？';

  @override
  String chapterWriteMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这会用这些章节重写这本书的 $count 个音频文件。',
    );
    return '$_temp0音频本身会原样复制。已经下载了这本书的手机会保留原来的副本，直到重新下载。';
  }

  @override
  String get chapterWriteConfirm => '写入';

  @override
  String get chapterWriting => '正在把章节写入音频文件...';

  @override
  String chapterWritten(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '章节已写入全部 $count 个音频文件',
    );
    return '$_temp0';
  }

  @override
  String chapterWrittenPartly(int written, int total) {
    return '章节已写入 $total 个文件中的 $written 个。其余文件保持原样。';
  }

  @override
  String get chapterStaleTitle => '这些章节已发生变化';

  @override
  String get chapterStaleMessage =>
      '在你打开之后，有其他人保存了这些章节。请重新加载以查看他们的版本。在此之前，你的编辑会保留。';

  @override
  String get chapterReload => '重新加载';

  @override
  String get chapterKeepEditing => '继续编辑';

  @override
  String get matchExplicitYes => '已标记为含不宜内容';

  @override
  String get matchExplicitNo => '不含不宜内容';

  @override
  String get matchAbridgedYes => '删节版';

  @override
  String get matchAbridgedNo => '未删节版';

  @override
  String boQuickMatchBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '这 $count 本书',
    );
    return 'BookOrbit 会按照元数据设置查找$_temp0，并填入找到的内容。';
  }

  @override
  String get boQuickMatchIgnoreCache => '重新询问每个来源';

  @override
  String get boQuickMatchIgnoreCacheHint => '跳过已保存的结果。速度较慢，并且会占用每个来源更多的请求额度。';

  @override
  String boAdminServerCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台邮件服务器',
      zero: '暂无',
    );
    return '$_temp0';
  }

  @override
  String get boEmailTitle => '通过邮件发送';

  @override
  String get boEmailSubtitle => '用于发送书籍的设备、邮件服务器和模板';

  @override
  String get boEmailTabDevices => '设备';

  @override
  String get boEmailTabServers => '邮件服务器';

  @override
  String get boEmailTabTemplates => '模板';

  @override
  String get boEmailTabHistory => '历史';

  @override
  String get boEmailName => '名称';

  @override
  String boEmailDeleteTitle(String name) {
    return '删除 $name？';
  }

  @override
  String get boEmailMakeDefault => '设为默认';

  @override
  String get boEmailBadgeDefault => '默认';

  @override
  String get boEmailBadgeShared => '已共享';

  @override
  String get boEmailBadgeSystem => '密码重置';

  @override
  String get boEmailBadgeBuiltIn => '内置';

  @override
  String get boEmailDevicesEmpty => '还没有设备。添加你的电子阅读器的邮箱地址，即可向它发送书籍。';

  @override
  String get boEmailAddDevice => '添加设备';

  @override
  String get boEmailNewDevice => '新设备';

  @override
  String get boEmailDeviceNameHint => '我的 Kindle';

  @override
  String get boEmailDeviceAddress => '邮箱地址';

  @override
  String get boEmailDeviceType => '设备';

  @override
  String get boEmailDeviceNone => '个人或收件箱';

  @override
  String get boEmailDeviceKindle => 'Kindle';

  @override
  String get boEmailDeviceKobo => 'Kobo';

  @override
  String get boEmailDeviceOther => '其他电子阅读器';

  @override
  String get boEmailKindleHint =>
      'Kindle 会收到主题为“convert”的邮件，并且通过邮件只接受 EPUB 和 PDF。';

  @override
  String boEmailKindleApprove(String address) {
    return 'Kindle 会丢弃来自它不认识的地址的邮件。请在亚马逊的“个人文档设置”中，把 $address 加入已批准列表。';
  }

  @override
  String get boEmailKindleApproveNoServer => '请先添加一台邮件服务器，才能看到 Kindle 需要批准的地址。';

  @override
  String get boEmailFormat => '格式';

  @override
  String get boEmailFormatPrimary => '书籍的主文件';

  @override
  String get boEmailFormatHint => '没有此格式的书会发送它的主文件。';

  @override
  String get boEmailReadAlong => '跟读书籍';

  @override
  String get boEmailReadAlongAuto => '自动';

  @override
  String get boEmailReadAlongAutoHint => '能制作副本时只发送文字，否则发送原文件。';

  @override
  String get boEmailReadAlongText => '仅文字';

  @override
  String get boEmailReadAlongTextHint => '已去除旁白。小到可以通过邮件发送。';

  @override
  String get boEmailReadAlongOriginal => '含旁白';

  @override
  String get boEmailReadAlongOriginalHint =>
      '保留旁白。通常有 100 MB 或更大，超出大多数邮件服务器的限制。';

  @override
  String get boEmailTemplate => '模板';

  @override
  String get boEmailTemplateYourDefault => '你的默认模板';

  @override
  String get boEmailTemplateKindleHint => 'Kindle 从不显示邮件内容，所以会跳过模板。';

  @override
  String get boEmailDefaultDevice => '默认设备';

  @override
  String get boEmailDefaultDeviceHint => '发送书籍时会优先选中。';

  @override
  String get boEmailSendTest => '发送测试邮件';

  @override
  String get boEmailTestSubject => '来自 Absorb 的测试邮件';

  @override
  String boEmailTestBody(String name) {
    return '这是来自 Absorb 的测试邮件。如果你能读到它，发送给 $name 的书籍也能送达这里。';
  }

  @override
  String boEmailTestSent(String name) {
    return '测试邮件已发送给 $name';
  }

  @override
  String boEmailTestFailed(String error) {
    return '测试邮件没有发出：$error';
  }

  @override
  String get boEmailDeleteDevice => '删除设备';

  @override
  String get boEmailDeleteDeviceBody => '它的发送历史会保留。';

  @override
  String get boEmailDeviceRequired => '请输入名称和邮箱地址';

  @override
  String get boEmailLastSendFailed => '上次发送失败';

  @override
  String get boEmailGroups => '分组';

  @override
  String get boEmailGroupsHint => '一次发送到多台设备。';

  @override
  String get boEmailNewGroup => '新分组';

  @override
  String get boEmailGroupNameHint => '读书会';

  @override
  String get boEmailGroupMembers => '此分组中的设备';

  @override
  String get boEmailGroupMembersEmpty => '请先添加一台设备。';

  @override
  String boEmailGroupMemberCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 台设备',
      zero: '没有设备',
    );
    return '$_temp0';
  }

  @override
  String get boEmailDeleteGroup => '删除分组';

  @override
  String get boEmailDeleteGroupBody => '其中的设备会保留。';

  @override
  String get boEmailGroupRequired => '请输入分组名称';

  @override
  String get boEmailServersEmptyManage => '还没有邮件服务器。添加一台，即可开始发送书籍。';

  @override
  String get boEmailServersEmpty => '还没有邮件服务器。请让管理员添加一台。';

  @override
  String get boEmailAddServer => '添加邮件服务器';

  @override
  String get boEmailNewServer => '新邮件服务器';

  @override
  String get boEmailServerPresetOther => '其他';

  @override
  String get boEmailServerPresetHint => '预设会填入主机、端口和安全设置。你仍然可以修改。';

  @override
  String get boEmailServerHost => '主机';

  @override
  String get boEmailServerPort => '端口';

  @override
  String get boEmailServerSecurity => '安全性';

  @override
  String get boEmailServerSecurityNone => '无';

  @override
  String get boEmailServerSecurityHint => '587 端口使用 STARTTLS，465 端口使用 SSL/TLS。';

  @override
  String get boEmailServerNeedsPassword => '使用密码登录';

  @override
  String get boEmailServerUsername => '用户名';

  @override
  String get boEmailServerPassword => '密码';

  @override
  String get boEmailServerAppPassword => '应用专用密码';

  @override
  String get boEmailServerPasswordKeep => '已保存。输入内容即可替换';

  @override
  String get boEmailServerAppPasswordHint =>
      'Gmail 和 iCloud 需要应用专用密码，而不是你的账户密码。';

  @override
  String get boEmailServerFromName => '发件人名称';

  @override
  String get boEmailServerFromAddress => '发件地址';

  @override
  String get boEmailServerFromAddressHint => 'Kindle 用户需要批准此地址。';

  @override
  String get boEmailServerShare => '与所有人共享';

  @override
  String get boEmailServerShareHint => '其他人可以通过这台服务器发送书籍，而看不到密码。';

  @override
  String get boEmailServerSystem => '发送密码重置和登录链接';

  @override
  String get boEmailServerSystemHint => 'BookOrbit 自己发邮件时使用的服务器。';

  @override
  String get boEmailServerVerifyTls => '检查服务器的证书';

  @override
  String get boEmailServerVerifyTlsHint => '只有在你自己网络里使用自签名证书的服务器时才关闭此项。';

  @override
  String get boEmailServerTest => '测试连接';

  @override
  String get boEmailServerTestSaveFirst => '请先保存，再测试';

  @override
  String get boEmailServerTestOk => '已连接';

  @override
  String boEmailServerTestFailed(String error) {
    return '无法连接：$error';
  }

  @override
  String get boEmailServerDelete => '删除邮件服务器';

  @override
  String get boEmailServerDeleteBody => '与它共享的所有人都会失去它。';

  @override
  String get boEmailServerSystemFirst => '请先在这台服务器上关闭密码重置，再删除它。';

  @override
  String get boEmailServerRequired => '请输入名称和主机';

  @override
  String get boEmailServerNotYours => '这台服务器是其他人添加的。只有他们可以修改。';

  @override
  String get boEmailTemplatesEmpty => '还没有模板。';

  @override
  String get boEmailNewTemplate => '新模板';

  @override
  String get boEmailTemplateSubject => '主题';

  @override
  String get boEmailTemplateMessage => '正文';

  @override
  String get boEmailTemplateInsert => '插入';

  @override
  String get boEmailTemplateInsertHint => '插入到光标所在位置。书籍没有的详情不会输出任何内容。';

  @override
  String get boEmailVarBook => '书籍';

  @override
  String get boEmailVarFile => '文件';

  @override
  String get boEmailVarOther => '其他';

  @override
  String get boEmailTemplatePreview => '预览';

  @override
  String get boEmailTemplatePreviewNone => '发送一次书籍后，即可用它预览模板。';

  @override
  String boEmailTemplateAttached(String name) {
    return '附件：$name';
  }

  @override
  String get boEmailTemplateBuiltIn => '内置。只有管理员可以修改。';

  @override
  String get boEmailTemplateKindleNote => 'Kindle 从不显示模板。它收到的主题始终是“convert”。';

  @override
  String get boEmailTemplateDelete => '删除模板';

  @override
  String get boEmailTemplateDeleteBody => '使用它的设备会改回你的默认模板。';

  @override
  String get boEmailTemplateRequired => '请输入名称和主题';

  @override
  String get boEmailHistoryEmpty => '还没有发送过任何内容。';

  @override
  String get boEmailHistoryAll => '全部';

  @override
  String get boEmailHistoryEveryone => '所有人';

  @override
  String get boEmailStatusSent => '已发送';

  @override
  String get boEmailStatusSending => '正在发送';

  @override
  String boEmailStatusRetrying(int attempt) {
    return '正在重试 ($attempt)';
  }

  @override
  String get boEmailStatusFailed => '失败';

  @override
  String boEmailTo(String name) {
    return '发给 $name';
  }

  @override
  String get boEmailResend => '再次发送';

  @override
  String get boEmailResent => '正在再次发送';

  @override
  String get boEmailForget => '从历史中移除';

  @override
  String get boEmailLoadMore => '加载更多';

  @override
  String get boEmailUnknownBook => '已删除的书籍';

  @override
  String get boEmailSendNoServer => '这台服务器上还没有设置邮件服务器。';

  @override
  String get boEmailSendAskAdmin => '请让管理员添加一台。';

  @override
  String get boEmailSendNoDevices => '请添加一台设备，用来发送这本书。';

  @override
  String get boEmailSendOptions => '选项';

  @override
  String get boEmailSendFormatEach => '各设备自己的格式';

  @override
  String get boEmailSendServer => '邮件服务器';

  @override
  String get boEmailSendButton => '发送';

  @override
  String boEmailSendGets(String format, String size) {
    return '收到 $format · $size';
  }

  @override
  String boEmailSendMissing(String format, String got) {
    return '没有 $format，将收到 $got';
  }

  @override
  String boEmailSendKindleRejects(String format) {
    return 'Kindle 不接受通过邮件发送的 $format';
  }

  @override
  String boEmailSendOverKindle(String size) {
    return '$size，超出 Kindle 的 50 MB 限制';
  }

  @override
  String boEmailSendOverGmail(String size) {
    return '$size，超出 Gmail 的 25 MB 限制';
  }

  @override
  String get boEmailSendTextOnly => '将收到仅文字的 EPUB，不含旁白';

  @override
  String boEmailSendNarrated(String size) {
    return '将收到含旁白的副本 · $size';
  }

  @override
  String boEmailSendHanding(String server) {
    return '正在通过 $server 发送';
  }

  @override
  String boEmailSendAccepted(String server) {
    return '已通过 $server 发送';
  }

  @override
  String boEmailSendFailedLine(String error) {
    return '没有发送出去：$error';
  }

  @override
  String get boEmailSendStillGoing => '仍在发送。完成后你会收到通知。';

  @override
  String get boEmailKindleOriginal => 'Kindle 无法接收含旁白的副本。请改选“仅文字”。';

  @override
  String get boEmailNoCopy => '无法制作不含旁白的副本。';

  @override
  String get boForgotLink => '忘记密码？';

  @override
  String get boForgotTitle => '重置你的密码';

  @override
  String get boForgotBody => '输入你账户上的邮箱，服务器会给你发送一个用来选择新密码的链接。';

  @override
  String get boForgotSend => '发送链接';

  @override
  String get boForgotSent => '如果该邮箱属于某个账户，链接已在发送途中。打开链接选择新密码，然后在这里登录。';

  @override
  String get boForgotNotSetUp => '这台服务器没有设置发送邮件。请向管理员索取密码链接。';

  @override
  String get boForgotTooMany => '尝试次数过多。请稍等一会儿再试。';

  @override
  String get boActivityTitle => '阅读动态';

  @override
  String get boActivityPrivate => '不公开他们的阅读动态';

  @override
  String get boActivitySharesSummary => '分享摘要。你查看时他们能看到。';

  @override
  String get boActivitySharesDetails => '分享详情，包括书籍。你查看时他们能看到。';

  @override
  String get boActivityNotice => '对方可以看到你查看过这里。';

  @override
  String get boActivityNowPrivate => '此人不再分享他们的阅读动态了。';

  @override
  String get boActivityLoadFailed => '无法加载阅读动态。';

  @override
  String get boActivityEmpty => '这段时间没有阅读记录';

  @override
  String get boActivityReadingTime => '阅读时长';

  @override
  String get boActivitySessions => '会话';

  @override
  String get boActivityActiveDays => '活跃天数';

  @override
  String get boActivityStarted => '已开始的书籍';

  @override
  String get boActivityFinished => '已完成的书籍';

  @override
  String get boActivityTrend => '每日阅读';

  @override
  String get boActivitySources => '阅读平台';

  @override
  String get boActivityFormats => '格式';

  @override
  String get boActivityGenres => '分类';

  @override
  String get boActivityTopBooks => '读得最多';

  @override
  String get boActivityRecentBooks => '最近阅读';

  @override
  String get boActivityTopAuthors => '热门作者';

  @override
  String get boActivityTopGenres => '热门分类';

  @override
  String get boActivityTopSeries => '热门系列';

  @override
  String get boActivityTopNarrators => '热门旁白';

  @override
  String get boActivityUntitled => '无标题的书';

  @override
  String get boActivitySourceWeb => '网页阅读器';

  @override
  String get boActivitySourceIos => 'iOS 应用';

  @override
  String get boActivitySourceWatch => 'Apple Watch';

  @override
  String get boActivitySourceAndroid => 'Android 应用';

  @override
  String get boActivitySourceManual => '手动';

  @override
  String get boActivitySourceUnknown => '未知';

  @override
  String get boActivityGenreSciFi => '科幻';

  @override
  String get boActivityGenreFantasy => '奇幻';

  @override
  String get boActivityGenreMystery => '悬疑与惊悚';

  @override
  String get boActivityGenreRomance => '言情';

  @override
  String get boActivityGenreHorror => '恐怖';

  @override
  String get boActivityGenreHistory => '历史与传记';

  @override
  String get boActivityGenreScience => '科学与技术';

  @override
  String get boActivityGenreBusiness => '商业与经济';

  @override
  String get boActivityGenreSelf => '自我提升';

  @override
  String get boActivityGenreSociety => '社会与文化';

  @override
  String get boActivityGenreChildren => '儿童与青少年';

  @override
  String get boActivityGenreComics => '漫画与图像小说';

  @override
  String get boActivityGenrePoetry => '诗歌';

  @override
  String get boActivityGenreOther => '其他';

  @override
  String boActivityDays(int count) {
    return '$count 天';
  }

  @override
  String boActivityMinutes(int count) {
    return '$count 分钟';
  }

  @override
  String boActivityHours(double count) {
    return '$count 小时';
  }

  @override
  String get loginBoKeyOrLink => 'API 密钥或魔法链接';

  @override
  String get loginBoKeyOrLinkDescription =>
      '使用 BookOrbit 的 API 密钥或魔法链接登录，或粘贴密码链接来设置你的密码。';

  @override
  String get boPermLibraryMergeBooks => '合并和关联书籍';

  @override
  String get boPermLibraryGenerateReadAloud => '生成跟读书籍';

  @override
  String get boPermLibraryGenerateStoryGuide => 'Build story guides';

  @override
  String get boPermDiscoverExternal => 'Discover books beyond the library';

  @override
  String get boPermApiKeys => '创建 API 密钥';

  @override
  String get boAdminApiKeysSubtitle => '允许此服务器使用密钥，并限制其有效时长';

  @override
  String get boAccountApiKeysSubtitle => '无需密码即可登录的密钥';

  @override
  String get boAccountKeySession => '已使用 API 密钥登录';

  @override
  String get boAccountKeySessionSubtitle => '修改密码或密钥时，会先要求用密码登录';

  @override
  String get boAccountKeyReadOnly => '此密钥是只读的，所以你的任何操作都不会保存到服务器';

  @override
  String get boUserApiKeysSubtitle => '为此人签发一个用于登录 Absorb 的密钥，或撤销他们的密钥';

  @override
  String get boApiKeysTitle => 'API 密钥';

  @override
  String boApiKeysForUser(String name) {
    return '$name 的 API 密钥';
  }

  @override
  String get boApiKeysIntro =>
      '密钥可以在不使用你的密码的情况下登录，用于脚本或另一个 Absorb。它能做的事不会超过你，你还可以进一步缩小它的范围。';

  @override
  String boApiKeysIntroAdmin(String name) {
    return '密钥可以让 $name 不用密码登录。它能做的事不会超过他们，并以他们的身份运行。';
  }

  @override
  String get boApiKeysDisabled => '此服务器已关闭 API 密钥';

  @override
  String get boApiKeysNoPermission => '你的账户无权创建 API 密钥。管理员可以授予你权限，或为你签发一个。';

  @override
  String boApiKeysLimit(int count) {
    return '每个人最多可以有 $count 个有效密钥。请先撤销一个，腾出名额。';
  }

  @override
  String get boApiKeysEmpty => '还没有 API 密钥';

  @override
  String get boApiKeyCreate => '新建密钥';

  @override
  String get boApiKeyIssue => '签发密钥';

  @override
  String boApiKeyIssueFor(String name) {
    return '为 $name 签发密钥';
  }

  @override
  String get boApiKeyCreateHint => '密钥只会在创建后显示一次。';

  @override
  String get boApiKeyName => '名称';

  @override
  String get boApiKeyNameHint => '这个密钥是做什么用的？';

  @override
  String get boApiKeyAccess => '访问权限';

  @override
  String get boApiKeyAccessRead => '只读';

  @override
  String get boApiKeyAccessWrite => '读写';

  @override
  String get boApiKeyAccessReadHint => '可以查看内容，但不能更改任何东西。Absorb 无法用只读密钥保存进度。';

  @override
  String get boApiKeyAccessWriteHint => 'Absorb 保存进度、书签和设置所需的权限。';

  @override
  String get boApiKeyExpires => '有效期';

  @override
  String get boApiKeyExpiryNever => '永不过期';

  @override
  String boApiKeyExpiryDays(int count) {
    return '$count 天';
  }

  @override
  String boApiKeyExpiryCapped(int count) {
    return '此服务器将密钥的有效期限制为 $count 天。';
  }

  @override
  String get boApiKeyAdmin => '管理员权限';

  @override
  String get boApiKeyAdminHint => '此密钥可以做管理员能做的一切，且无法限制在特定媒体库内。';

  @override
  String get boApiKeyPermissions => '权限';

  @override
  String get boApiKeyPermissionsHint => '选择密钥可以使用的权限。如果一项都不选，它仍然可以读取媒体库和个人数据。';

  @override
  String get boApiKeyAdminHasAll => '管理员密钥拥有所有权限。';

  @override
  String get boApiKeyNoGrantable => '此账户没有可以交给密钥的权限。';

  @override
  String get boApiKeyLibraries => '媒体库';

  @override
  String get boApiKeyAllLibraries => '所有媒体库';

  @override
  String get boApiKeyRename => '重命名';

  @override
  String get boApiKeyRegenerate => '重新生成';

  @override
  String get boApiKeyRegenerateTitle => '重新生成此密钥？';

  @override
  String boApiKeyRegenerateBody(String name) {
    return '“$name”会获得新的密钥值，旧的会立即失效。使用旧密钥的所有地方都需要更新。';
  }

  @override
  String get boApiKeyRevoke => '撤销';

  @override
  String get boApiKeyRevokeTitle => '撤销此密钥？';

  @override
  String boApiKeyRevokeBody(String name) {
    return '“$name”会立即失效。用它登录的所有会话都会退出登录。';
  }

  @override
  String get boApiKeyRevoked => '密钥已撤销';

  @override
  String get boApiKeyRevokeAll => '全部撤销';

  @override
  String get boApiKeyRevokeAllTitle => '撤销所有密钥？';

  @override
  String boApiKeyRevokeAllBody(int count) {
    return '$count 个密钥会立即失效。用它们登录的所有会话都会退出登录。';
  }

  @override
  String boApiKeyRevokedCount(int count) {
    return '已撤销 $count 个密钥';
  }

  @override
  String boApiKeyRevokedOn(String date) {
    return '撤销于 $date';
  }

  @override
  String boApiKeyExpiredOn(String date) {
    return '过期于 $date';
  }

  @override
  String boApiKeyExpiresSoon(String date) {
    return '即将过期，日期为 $date';
  }

  @override
  String boApiKeyExpiresOn(String date) {
    return '过期时间：$date';
  }

  @override
  String get boApiKeyNeverExpires => '永不过期';

  @override
  String get boApiKeyNeverUsed => '从未使用';

  @override
  String boApiKeyLastUsed(String date) {
    return '最后使用于 $date';
  }

  @override
  String boApiKeyLastUsedFrom(String date, String ip) {
    return '最后使用于 $date，来自 $ip';
  }

  @override
  String boApiKeyLibrariesOnly(String names) {
    return '仅限 $names';
  }

  @override
  String boApiKeyIssuedBy(String name) {
    return '签发人：$name';
  }

  @override
  String get boApiKeyAdminBadge => '管理员';

  @override
  String get boApiKeyExpiringBadge => '即将过期';

  @override
  String get boApiKeyExpiredBadge => '已过期';

  @override
  String get boApiKeyRevokedBadge => '已撤销';

  @override
  String get boApiKeyRevealHint => '请现在复制，或发送到另一台设备。之后不会再显示。';

  @override
  String get boApiKeyCopy => '复制密钥';

  @override
  String get boApiKeyCopied => '密钥已复制';

  @override
  String get boApiKeySignInElsewhere => '在另一台设备上登录';

  @override
  String get boApiKeyRevealWarning => '密钥只会显示这一次。如果丢失，请重新生成。';

  @override
  String boApiKeyShareDescription(String username) {
    return '在另一台设备上打开此链接或扫描二维码，即可用此密钥以 $username 的身份登录 Absorb。';
  }

  @override
  String boApiKeyShareWarning(String name) {
    return '在被撤销之前，任何拿到此链接的人都可以使用密钥“$name”。';
  }

  @override
  String get boApiKeyErrorExpiryCap => '该有效期比此服务器允许的更长';

  @override
  String get boApiKeyErrorOwner => '此账户目前无法持有密钥：它已被暂停，或无权创建密钥';

  @override
  String get boApiKeyErrorAdminLibraries => '管理员密钥无法限制在特定媒体库内';

  @override
  String get boApiKeyErrorScope => '该密钥请求的权限超出了其所有者拥有的范围';

  @override
  String get boApiKeyErrorKeySession => '不能在用密钥登录的会话中管理密钥';

  @override
  String get boPasswordSessionTitle => '请登录以继续';

  @override
  String get boPasswordSessionBody =>
      'BookOrbit 不允许用 API 密钥执行此操作。登录一次，Absorb 会为下次保存。';

  @override
  String get boPasswordSessionSignIn => '登录';

  @override
  String boPasswordSessionWith(String provider) {
    return '使用 $provider 登录';
  }

  @override
  String get boPasswordSessionWrongPassword => '密码不对';

  @override
  String get boPasswordSessionOtherAccount => '这是另一个账户';

  @override
  String get boPasswordSessionFailed => '无法登录';

  @override
  String get boPasswordSessionNoMethods => '此服务器没有可用于登录的密码或单点登录';

  @override
  String get boPasswordSessionUsed => '正在使用你的密码登录';

  @override
  String boPasswordSessionUsedWith(String provider) {
    return '正在使用你的 $provider 登录';
  }

  @override
  String get boPasswordSessionNeeded => '这需要用密码登录';

  @override
  String get coverNotSavedYet => '点击“保存”即可使用此封面';

  @override
  String get boApiKeySettingsSaved => 'API 密钥设置已保存';

  @override
  String get boApiKeySettingsIntro => '这些设置适用于服务器上的每一个密钥。';

  @override
  String get boApiKeySettingsEnabled => '允许 API 密钥';

  @override
  String get boApiKeySettingsEnabledHint => '关闭后会拒绝所有密钥但不撤销它们，并且不能再创建新的';

  @override
  String get boApiKeySettingsMaxLifetime => '最长有效期';

  @override
  String get boApiKeySettingsMaxLifetimeHint =>
      '新建和重新生成的密钥有效期不能超过此值。现有密钥保持原来的有效期。';

  @override
  String get boApiKeySettingsNoLimit => '无限制';

  @override
  String get boApiKeySettingsCustom => '其他';

  @override
  String get boApiKeySettingsCustomDays => '天数';

  @override
  String boApiKeySettingsCustomRange(int max) {
    return '介于 1 到 $max 天之间';
  }

  @override
  String get boUserKeyLink => '带 API 密钥的登录链接';

  @override
  String get boUserKeyLinkSubtitle => '生成一个拥有此人全部权限的密钥，并显示可让他们登录 Absorb 的二维码';

  @override
  String get boApiKeyLinkName => 'Absorb 登录';

  @override
  String boApiKeyLinkFor(String name) {
    return '$name 的登录链接';
  }

  @override
  String get tvSignInTitle => '用手机登录';

  @override
  String get tvSignInStep1 => '用手机摄像头对准此二维码';

  @override
  String get tvSignInStep2 => '点击“Open in Absorb”，然后点击“登录电视”';

  @override
  String get tvSignInNeedsPhone => '手机上的 Absorb 需要已登录，并且和这台电视连着同一个 Wi-Fi。';

  @override
  String get tvSignInHere => '改为在电视上登录';

  @override
  String get tvSignInNoNetwork => '这台电视没有联网。请连接 Wi-Fi，以便用手机登录。';

  @override
  String get tvSignInRetry => '重试';

  @override
  String get tvHomeEmpty => '还没有可继续的内容。在媒体库或搜索中找点内容，它就会显示在这里。';

  @override
  String get signInTvTitle => '登录你的电视';

  @override
  String get signInTvKeyNote =>
      '电视会获得一个名为 Absorb TV 的专用 API 密钥。你之后可以在“API 密钥”中移除它。';

  @override
  String get signInTvPasswordNote => '输入你的密码来登录电视。密码会直接发送给电视，不会保存在这部手机上。';

  @override
  String get signInTvSameKeyNote =>
      'The TV signs in with the same key as this phone.';

  @override
  String get signInTvButton => '登录电视';

  @override
  String get signInTvDone => '你的电视已登录';

  @override
  String get signInTvNotSignedIn => '请先在这部手机上登录，然后重新扫描电视上的二维码。';

  @override
  String get signInTvRefused => '电视拒绝了此请求。请重新扫描电视上的二维码。';

  @override
  String get signInTvBusy => '电视正在登录中';

  @override
  String get signInTvNoAnswer => '电视没有响应';

  @override
  String get signInTvUnreachable => '无法连接到电视。请检查这部手机是否在同一个 Wi-Fi 下。';

  @override
  String get signInTvFailed => '电视无法登录';

  @override
  String get signInTvKeyFailed => '无法为电视创建密钥';

  @override
  String get signInTvKeyName => 'Absorb TV';

  @override
  String signInTvAs(String server, String username) {
    return '$server，用户 $username';
  }

  @override
  String get tvHome => '首页';

  @override
  String get tvLibrary => '媒体库';

  @override
  String get tvSearch => '搜索';

  @override
  String get tvLibraries => '媒体库';

  @override
  String get tvSortAdded => '最近添加';

  @override
  String get tvSortTitle => '标题';

  @override
  String get tvSortAuthor => '作者';

  @override
  String get tvSortListened => '最近收听';

  @override
  String get tvNothingHere => '这里没有内容';

  @override
  String get tvSearchHint => '搜索此媒体库';

  @override
  String get tvPlay => '播放';

  @override
  String get tvContinue => '继续';

  @override
  String get tvNoAudio => '无音频';

  @override
  String get tvSignedInAs => '已登录';

  @override
  String get tvSignOut => '退出登录';

  @override
  String tvBookCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 本书',
    );
    return '$_temp0';
  }

  @override
  String get tvNowPlayingHint => '长按确认键打开';

  @override
  String get tvStartOver => '从头开始';

  @override
  String get tvFinished => '已听完';

  @override
  String tvNarratedBy(String name) {
    return '朗读者：$name';
  }

  @override
  String tvTimeLeft(String time) {
    return '剩余 $time';
  }

  @override
  String get tvNightMode => '夜间模式';

  @override
  String get tvAccounts => '账户';

  @override
  String get tvLayoutHint => '长按确认键拿起一个按钮，用上下键移动，再按确认键放下';

  @override
  String get tvRead => '阅读';

  @override
  String get tvOpenInReader => 'Open in reader';

  @override
  String get tvRefreshed => '已与服务器同步到最新';

  @override
  String get tvStop => '停止';

  @override
  String tvSignOutQuestion(String name) {
    return '在这台电视上让 $name 退出登录？';
  }

  @override
  String get tvBooks => '书籍';

  @override
  String get tvLists => '列表';

  @override
  String get tvMoreInSeries => '系列中的更多内容';

  @override
  String get tvPlayback => '播放';

  @override
  String tvSkipBack(int seconds) {
    return '快退 $seconds 秒';
  }

  @override
  String tvSkipForward(int seconds) {
    return '快进 $seconds 秒';
  }

  @override
  String get tvSleep => '睡眠';

  @override
  String get tvRewindOff => '恢复播放时不倒回';

  @override
  String get tvAutoSleepOn => '自动睡眠定时器已开启';

  @override
  String get tvAutoSleepOff => '自动睡眠定时器已关闭';

  @override
  String get tvAutoNightOff => '睡眠定时器运行时不启用夜间模式';

  @override
  String get tvAutoNightHint => '睡眠定时器运行时，遥控器静置这么久后会开启夜间模式。';

  @override
  String tvDefaultSpeed(String speed) {
    return '新书的速度 ${speed}x';
  }

  @override
  String tvRewindOnResume(int seconds) {
    return '恢复播放时倒回 $seconds 秒';
  }

  @override
  String tvSleepDefault(int minutes) {
    return '睡眠定时器 $minutes 分钟';
  }

  @override
  String tvAutoSleepFrom(String time) {
    return '从 $time 起';
  }

  @override
  String tvAutoSleepUntil(String time) {
    return '到 $time 为止';
  }

  @override
  String tvAutoNightAfter(int minutes) {
    return '$minutes 分钟后进入夜间模式';
  }

  @override
  String get tvLoginTitle => '在这台电视上登录';

  @override
  String get tvLoginServerHint => '服务器地址，例如 192.168.1.10:13378';

  @override
  String get tvLoginUsername => '用户名';

  @override
  String get tvLoginFillIn => '请输入服务器地址和你的用户名';

  @override
  String tvPodcastCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个播客',
    );
    return '$_temp0';
  }

  @override
  String get tvPodcastDetails => '播客详情';

  @override
  String get settingsGroupSpeed => '速度';

  @override
  String get settingsGroupSkipping => '快进快退';

  @override
  String get settingsGroupRewind => '恢复播放时倒回';

  @override
  String playbackSummary(String speed, int back, int forward) {
    return '${speed}x，快退 $back 秒，快进 $forward 秒';
  }

  @override
  String get settingsGroupApp => '应用';

  @override
  String get settingsGroupLook => '外观';

  @override
  String get settingsGroupColor => '颜色';

  @override
  String get settingsGroupCoversAndText => '封面和文字';

  @override
  String get settingsGroupGoals => '目标';

  @override
  String get settingsGroupCharts => '图表';

  @override
  String get settingsGroupPlayer => '播放器';

  @override
  String get settingsGroupQueue => '队列';

  @override
  String get settingsGroupLockScreen => '通知和锁屏';

  @override
  String get settingsGroupSorting => '排序';

  @override
  String get settingsGroupSleepTriggers => '摇一摇和按键';

  @override
  String get settingsGroupSleepEnd => '定时结束时';

  @override
  String get settingsGroupSleepSchedule => '计划';

  @override
  String get settingsGroupDownloading => '下载';

  @override
  String get settingsGroupAutoDownloads => '自动下载';

  @override
  String get settingsGroupStorage => '存储';

  @override
  String get settingsGroupBrowsing => '浏览';

  @override
  String get settingsGroupBadges => '标记和按钮';

  @override
  String get settingsGroupLibraries => '媒体库';

  @override
  String get settingsGroupHelp => '帮助';

  @override
  String get settingsGroupContact => '联系我们';

  @override
  String get settingsGroupLogs => '日志';

  @override
  String get settingsGroupConnection => '连接';

  @override
  String get settingsGroupTools => '工具';

  @override
  String get trueCoverColorsLabel => '真实封面颜色';

  @override
  String get trueCoverColorsSubtitle => '让每本书的颜色贴近它的封面，而不是做柔化处理';

  @override
  String get sectionGeneral => '通用';

  @override
  String get settingsGroupGlow => '光晕';

  @override
  String get settingsGroupStyle => '样式';

  @override
  String get settingsGroupPlayerCard => '播放卡片';

  @override
  String get settingsClassicWording => '经典用语';

  @override
  String get settingsClassicWordingOnSubtitle =>
      '使用“Play”“Now Playing”“Finished”';

  @override
  String get settingsClassicWordingOffSubtitle => '使用“收听”“正在收听”“已完成”';

  @override
  String get settingsLockRotation => '锁定旋转';

  @override
  String get settingsLockRotationOnSubtitle => '屏幕保持竖屏';

  @override
  String get settingsLockRotationOffSubtitle => '屏幕可随设备旋转';

  @override
  String get settingsDuckInterruptions => '短暂打断时降低音量';

  @override
  String get settingsDuckInterruptionsOnSubtitle => '通知和提示会降低音量，而不是暂停';

  @override
  String get settingsDuckInterruptionsOffSubtitle => '通知和提示会暂停播放';

  @override
  String get settingsAutoDownloadSeries => '自动下载系列';

  @override
  String get settingsAutoDownloadSeriesOnSubtitle => '开始收听系列中的一本书后，会保持下载后续的书';

  @override
  String get settingsAutoDownloadSeriesOffSubtitle => '在系列菜单中手动开启系列下载';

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
  String get expressiveShapesLabel => 'Expressive 形状';

  @override
  String get expressiveShapesOnSubtitle => '更圆润的形状，按下时会被挤压';

  @override
  String get expressiveShapesOffSubtitle => '标准的按钮和形状';

  @override
  String get backgroundPlain => '纯色';

  @override
  String get glowStrengthLabel => '光晕强度';

  @override
  String get appColorLabel => '应用颜色';

  @override
  String get appColorSoftCover => '柔和封面色';

  @override
  String get appColorTrueCover => '真实封面色';

  @override
  String get appColorMine => '我的颜色';

  @override
  String get appColorSoftCoverDescription => '跟随正在播放的书的封面，颜色经过柔化';

  @override
  String get appColorTrueCoverDescription => '跟随正在播放的书的封面，贴近它的真实颜色';

  @override
  String get appColorMineDescription => '你选的一种颜色，无论播放什么都不变';

  @override
  String get appColorCover => '封面';

  @override
  String get appColorCoverDescription => '跟随正在播放的书的封面。色调强度决定显示多少它的颜色';

  @override
  String get bookDockJoinTitle => '新书，还是你已有的书？';

  @override
  String get bookDockJoinHint => '添加到你已有的书中，会把这个文件作为另一种格式放进那本书的文件夹。';

  @override
  String get bookDockJoinNewBook => '添加为新书';

  @override
  String get bookDockJoinSameIsbn => '相同 ISBN';

  @override
  String get bookDockJoinSameTitle => '相同的标题和作者';

  @override
  String get bookDockJoinLooksSame => '看起来是同一本书';

  @override
  String bookDockJoinSearch(String library) {
    return '搜索 $library';
  }

  @override
  String get bookDockJoinSearchFailed => '无法搜索此媒体库';

  @override
  String get bookDockJoinNoMatch => '没有匹配的书';

  @override
  String bookDockJoined(String title) {
    return '已作为另一种格式添加到 $title';
  }

  @override
  String get breqHoldForReview => '等待审核';

  @override
  String get breqHoldForReviewHint => '等你检查后再处理，而不是直接进入媒体库';

  @override
  String get breqGrabbedHeld => '下载已开始。完成后会等待你检查';

  @override
  String get boSettingsSaved => '设置已保存';

  @override
  String get boDestinationNone => '无';

  @override
  String get boDestinationPick => '选择媒体库';

  @override
  String get boReqSettingsTitle => '请求设置';

  @override
  String get boReqSettingsSubtitle => '下载、检查，以及请求的去向';

  @override
  String get boReqAutoSection => '无需询问直接下载';

  @override
  String get boReqAutoGrab => '无需询问直接下载';

  @override
  String get boReqAutoGrabHint => '获批的请求会交给 BookOrbit 找到的最佳版本，无需任何人挑选';

  @override
  String boReqAutoGrabScore(int score) {
    return '下载所需的最低得分：$score';
  }

  @override
  String get boReqAutoRetry => '某个版本失败时尝试下一个';

  @override
  String boReqAttempts(int count) {
    return '每个请求的尝试次数：$count';
  }

  @override
  String get boReqSearchSection => '再次查找';

  @override
  String get boReqAutoSearch => '找不到时继续查找';

  @override
  String get boReqAutoSearchHint => '只有在开启“无需询问直接下载”时才有作用';

  @override
  String boReqSearchInterval(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours 小时',
    );
    return '每 $_temp0再查找一次';
  }

  @override
  String boReqSearchMaxAge(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days 天',
    );
    return '$_temp0后停止查找';
  }

  @override
  String get boReqVerifySection => '检查下载内容';

  @override
  String get boReqVerify => '对照请求检查下载内容';

  @override
  String get boReqVerifyHint => '匹配度较低的内容会留在 Book Dock 中，而不是进入媒体库';

  @override
  String boReqVerifyThreshold(int percent) {
    return '添加所需的匹配度：$percent%';
  }

  @override
  String get boReqFormatsSection => '包含多种格式的下载';

  @override
  String get boReqFormatsAll => '保留所有格式';

  @override
  String get boReqFormatsPreferred => '只保留首选格式';

  @override
  String get boReqDestSection => '请求的去向';

  @override
  String get boReqDestHint => '在没有人为请求选择媒体库时使用';

  @override
  String get boReqDestEbooks => '电子书';

  @override
  String get boReqDestAudiobooks => '有声书';

  @override
  String get boReqProfilesNote => '版本配置文件需要在 BookOrbit 网页上设置。';

  @override
  String get boDockSettingsTitle => 'Book Dock 设置';

  @override
  String get boDockSettingsSubtitle => '文件进入 Book Dock 后会如何处理';

  @override
  String get boDockPaused => '暂停 Book Dock';

  @override
  String get boDockPausedHint => '在你关闭此项之前，不再接收和添加文件';

  @override
  String get boDockFolder => '服务器上的文件夹';

  @override
  String get boDockLookUp => '在网上查找详情';

  @override
  String get boDockLookUpHint => '文件到达时搜索其详情';

  @override
  String get boDockAutoSection => '无需询问直接添加到媒体库';

  @override
  String get boDockAutoFile => '无需询问直接添加匹配良好的文件';

  @override
  String get boDockAutoFileHint => '关闭后，每个文件都会留在 Book Dock 中，直到你手动添加';

  @override
  String boDockAutoThreshold(int percent) {
    return '所需匹配度：$percent%';
  }

  @override
  String get boDockAutoLibrary => '没有目标位置的文件所放入的媒体库';

  @override
  String get boDockAutoLibraryNone => '无，它们会等你处理';

  @override
  String get boDockModeSection => '使用的详情';

  @override
  String get boDockModeSafe => '优先使用找到的详情，其余使用文件自带的';

  @override
  String get boDockModeFound => '仅使用在网上找到的详情';

  @override
  String get boDockModeFile => '仅使用文件自带的详情';

  @override
  String get boDockModeFileHint => '无论匹配程度如何，都会添加每个就绪的文件';

  @override
  String get boDockUnsortedSection => '没有媒体库的文件';

  @override
  String get boDockAutoJoin => '添加到匹配的书中';

  @override
  String get boDockAutoJoinHint =>
      '只有在它们的 ISBN、ASIN 或提供方 ID 相同时才会添加。仅有标题和作者相同不算。';

  @override
  String get boDockKeepOriginal => '保留原始文件';

  @override
  String get boDockKeepOriginalHint => '把文件留在 Book Dock 的文件夹中，供仍在做种的下载客户端使用';

  @override
  String get upcomingReleasesBulkRescanDates => '重新扫描日期';

  @override
  String upcomingReleasesBulkDatesChecked(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已检查 $count 个日期',
    );
    return '$_temp0';
  }

  @override
  String upcomingReleasesBulkDatesFailed(int count) {
    return '$count 个失败';
  }

  @override
  String get audibleSeriesBulkAddUpcoming => '添加到“即将上架”';

  @override
  String audibleSeriesBulkAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已将 $count 项添加到“即将上架”',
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
  String get deleteFinishedElsewhere => '在其他地方听完时也删除';

  @override
  String get deleteFinishedElsewhereSubtitle => '在网页端或其他设备上听完后，删除对应的下载';

  @override
  String lpDeletedFinishedElsewhere(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '已删除 $count 个在其他地方听完的下载',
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
