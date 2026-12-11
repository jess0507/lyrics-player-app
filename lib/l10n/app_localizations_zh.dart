// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Chinese (`zh`).
class AppLocalizationsZh extends AppLocalizations {
  AppLocalizationsZh([String locale = 'zh']) : super(locale);

  @override
  String get app_title => '歌詞播放器';

  @override
  String get migration_loading_message => '更新後只會執行一次，請勿關閉 App。';

  @override
  String get music_library_refresh_title => '更新音樂庫';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => '音樂';

  @override
  String get tab_player => '播放器';

  @override
  String get tab_profile => '我的';

  @override
  String get tab_more => '更多';

  @override
  String get tab_tools => '工具';

  @override
  String get tools_lyrics => '製作歌詞';

  @override
  String get tools_lyrics_desc => '自動產生或匯入歌詞';

  @override
  String get tools_lyrics_view_edit => '查看 / 編輯歌詞';

  @override
  String get tools_lyrics_edit_desc => '手動輸入或修改歌詞';

  @override
  String get tools_cover_desc => '自訂歌曲封面';

  @override
  String get tools_select_audio => '選擇音訊';

  @override
  String get tools_pick_from_files => '從檔案選擇';

  @override
  String get tools_file_imported => '已匯入音樂庫';

  @override
  String get tools_file_import_failed => '無法將此檔案匯入音樂庫。';

  @override
  String get tools_all_audios => '全部音訊';

  @override
  String get tools_sort_by => '排序方式';

  @override
  String get tools_sort_custom => '清單順序';

  @override
  String get tools_sort_time_added => '加入時間';

  @override
  String get tools_sort_name => '音訊名稱';

  @override
  String get tools_sort_duration => '時長';

  @override
  String get tools_sort_size => '大小';

  @override
  String get tools_sort_play_count => '播放次數';

  @override
  String get tools_sort_last_played => '最近播放';

  @override
  String get tools_sort_new_to_old => '由新到舊';

  @override
  String get tools_sort_old_to_new => '由舊到新';

  @override
  String get tools_sort_a_to_z => '由 A 到 Z';

  @override
  String get tools_sort_z_to_a => '由 Z 到 A';

  @override
  String get tools_sort_large_to_small => '由大到小';

  @override
  String get tools_sort_small_to_large => '由小到大';

  @override
  String get tools_sort_most_to_least => '由多到少';

  @override
  String get tools_sort_least_to_most => '由少到多';

  @override
  String get tools_lyrics_preview => '歌詞預覽';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return '步驟 $current/$total';
  }

  @override
  String get profile_account => '帳戶';

  @override
  String get backup_link => '連結 Google 雲端硬碟';

  @override
  String get backup_unlink => '解除連結';

  @override
  String get backup_relink => '重新連結';

  @override
  String get backup_not_linked => '尚未連結';

  @override
  String get backup_busy => '同步進行中，請稍候。';

  @override
  String backup_linked_as(String email) {
    return '已連結 $email';
  }

  @override
  String get backup_needs_relink => '授權已失效，請重新連結 Google 雲端硬碟。';

  @override
  String get backup_link_failed => '連結失敗，請再試一次。';

  @override
  String get backup_unlink_confirm => '解除連結後將停止備份；Google 雲端硬碟上的備份檔會保留。';

  @override
  String get backup_cloud_found_title => '選擇備份資料';

  @override
  String get backup_cloud_found_message => '發現雲端已有備份，請選擇要使用雲端資料，或保留本機資料。';

  @override
  String get backup_cloud_found_more => '更多';

  @override
  String get backup_cloud_found_includes => '備份包含：';

  @override
  String get backup_item_settings => '設定';

  @override
  String get backup_item_playlists => '播放清單';

  @override
  String get backup_item_statistics => '聆聽統計';

  @override
  String get backup_item_lyrics => '歌詞';

  @override
  String get backup_use_cloud => '使用雲端備份';

  @override
  String get backup_keep_local => '保留本機資料';

  @override
  String get backup_last_backed_up => '上次備份';

  @override
  String get backup_never_backed_up => '尚未同步';

  @override
  String get backup_sync_now => '立即同步';

  @override
  String get backup_description =>
      '備份內容包含設定、播放清單、聆聽統計與歌詞，音樂檔案不會上傳。備份存放在你自己的 Google 雲端硬碟的應用程式資料區，可在雲端硬碟設定 → 管理應用程式 查看或刪除。';

  @override
  String get backup_done => '已同步到雲端';

  @override
  String get backup_restored => '已同步到本地';

  @override
  String get backup_failed => '同步失敗，請檢查網路連線後再試一次。';

  @override
  String get backup_drive_full => 'Google 雲端硬碟空間已滿，請清出空間後再試。';

  @override
  String get profile_statistics => '統計數據';

  @override
  String get profile_settings => '設定';

  @override
  String get profile_about => '關於';

  @override
  String get profile_reset => '重置';

  @override
  String get profile_reset_title => '確定要重置嗎？';

  @override
  String get profile_reset_message => '只會重置應用程式資料，不會刪除本機多媒體檔案。';

  @override
  String get profile_feedback => '意見回饋';

  @override
  String profile_feedback_no_mail_app(String email) {
    return '找不到郵件 App，請直接寄信至 $email。';
  }

  @override
  String get player_play => '播放';

  @override
  String get player_pause => '暫停';

  @override
  String get player_next => '下一首';

  @override
  String get player_previous => '上一首';

  @override
  String get player_shuffle => '隨機播放';

  @override
  String get player_loop => '循環播放';

  @override
  String get player_share => '分享';

  @override
  String get player_mode_sequential => '順序播放';

  @override
  String get player_mode_repeat_one => '單曲循環';

  @override
  String player_forward(int seconds) {
    return '快進$seconds秒';
  }

  @override
  String player_rewind(int seconds) {
    return '快退$seconds秒';
  }

  @override
  String get player_speed => '播放速度';

  @override
  String get player_seek_step => '快進 / 快退秒數';

  @override
  String get common_reset => '重設';

  @override
  String get player_nothing_playing => '目前沒有播放中的曲目';

  @override
  String get music_search => '搜尋';

  @override
  String get music_empty => '尚無音樂，請重新載入裝置音樂。';

  @override
  String get music_remove => '移除';

  @override
  String get music_rescan => '重新掃描';

  @override
  String get music_track_info => '曲目信息';

  @override
  String get track_info_artist => '艺术家';

  @override
  String get track_info_duration => '时长';

  @override
  String get track_info_location => '位置';

  @override
  String get common_unknown => '未知';

  @override
  String get permission_title => '需要儲存權限';

  @override
  String get permission_message => '我們需要存取您的音訊檔案以掃描並播放本機音樂。';

  @override
  String get permission_allow => '允許';

  @override
  String get permission_deny => '暫不';

  @override
  String get permission_open_settings => '前往設定';

  @override
  String get settings_language => '語言';

  @override
  String get settings_language_system => '跟隨系統';

  @override
  String get settings_theme => '主題';

  @override
  String get settings_theme_system => '跟隨系統';

  @override
  String get settings_theme_light => '淺色';

  @override
  String get settings_theme_dark => '深色';

  @override
  String get statistics_total_time => '總聆聽時長';

  @override
  String get statistics_play_count => '總播放次數';

  @override
  String get statistics_top_tracks => '最常聆聽';

  @override
  String get statistics_empty => '尚無統計數據';

  @override
  String get statistics_reset => '重設統計數據';

  @override
  String get statistics_reset_title => '重設統計數據？';

  @override
  String get statistics_reset_message => '將刪除此裝置上的所有聆聽統計，此操作無法復原。';

  @override
  String get statistics_reset_message_cloud => '將刪除此裝置上的所有聆聽統計與雲端備份，此操作無法復原。';

  @override
  String get statistics_reset_confirm => '重設';

  @override
  String get statistics_chart_title => '聆聽時長';

  @override
  String get statistics_chart_week => '週';

  @override
  String get statistics_chart_month => '月';

  @override
  String get statistics_chart_year => '年';

  @override
  String get about_version => '版本';

  @override
  String get about_developer => '開發者';

  @override
  String get about_licenses => '開源授權';

  @override
  String get about_privacy => '隱私權政策';

  @override
  String get about_open_source => '開源套件';

  @override
  String get account_guest => '訪客';

  @override
  String get account_signed_out_message => '登入以在不同裝置間同步你的資料。';

  @override
  String get account_email => '電子郵件';

  @override
  String get account_password => '密碼';

  @override
  String get account_sign_in => '登入';

  @override
  String get account_sign_up => '註冊';

  @override
  String get account_sign_in_google => '使用 Google 登入';

  @override
  String get account_sign_in_facebook => '使用 Facebook 登入';

  @override
  String get account_method_email => '使用 Email 登入';

  @override
  String get account_method_phone => '使用手機號碼登入';

  @override
  String get account_phone => '手機號碼';

  @override
  String get account_send_code => '傳送驗證碼';

  @override
  String get account_sms_code => '驗證碼';

  @override
  String get account_verify_code => '驗證並登入';

  @override
  String get account_code_sent => '已將驗證碼以簡訊傳送到你的手機。';

  @override
  String get account_continue_guest => '以訪客身分繼續';

  @override
  String get account_sign_out => '登出';

  @override
  String get account_delete => '刪除帳號';

  @override
  String get account_delete_confirm => '確定要刪除帳號嗎？此操作無法復原。';

  @override
  String get account_delete_data => '刪除帳號資料';

  @override
  String get account_delete_data_confirm => '確定要刪除你的所有雲端資料但保留帳號嗎？此操作無法復原。';

  @override
  String get account_delete_data_done => '你的帳號資料已刪除。';

  @override
  String get account_forgot_password => '忘記密碼？';

  @override
  String get account_reset_sent => '已寄出密碼重設信';

  @override
  String get account_anonymous => '匿名帳號';

  @override
  String get account_unavailable => '帳戶功能暫時無法使用。';

  @override
  String get account_sign_in_failed => '登入失敗,請稍後再試';

  @override
  String get account_sign_up_failed => '註冊失敗,請再試一次。';

  @override
  String get account_sign_in_success => '登入成功';

  @override
  String get account_invalid_credentials => '帳號或密碼錯誤';

  @override
  String get account_signed_out => '已登出';

  @override
  String get account_sign_out_failed => '登出失敗,請稍後再試';

  @override
  String get account_operation_failed => '操作失敗,請稍後再試。';

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '確定';

  @override
  String get common_ok => '好';

  @override
  String get common_delete => '刪除';

  @override
  String get common_save => '儲存';

  @override
  String get common_undo => '撤销';

  @override
  String get common_redo => '重做';

  @override
  String get common_retry => '重試';

  @override
  String get common_network_offline => '請確認網路連線,並再試一次';

  @override
  String get common_today => '今天';

  @override
  String get common_yesterday => '昨天';

  @override
  String get settings_color => '主題顏色';

  @override
  String get settings_gradient => '渐变主题';

  @override
  String get settings_gradient_desc => '在播放页使用主题色渐变背景';

  @override
  String get settings_gradient_cover => '封面色渐变';

  @override
  String get settings_gradient_cover_desc => '在播放页改用当前封面颜色的渐变';

  @override
  String get settings_player_tab => '播放页默认标签页';

  @override
  String get settings_player_tab_desc => '进入播放页时显示的标签页';

  @override
  String get settings_player_tab_artwork => '封面';

  @override
  String get settings_player_tab_embedded_lyrics => '歌词';

  @override
  String get settings_player_tab_full_screen_lyrics => '满版歌词';

  @override
  String get settings_player_tab_full_screen_lyrics_desc => '没有歌词的曲目退回封面';

  @override
  String get lyrics_import => '匯入歌詞檔';

  @override
  String get lyrics_edit_hint => '在此貼上或輸入歌詞,支援 LRC 時間標記';

  @override
  String get lyrics_import_success => '歌詞已匯入';

  @override
  String get lyrics_import_failed => '無法匯入歌詞';

  @override
  String get lyrics_import_too_large => '歌詞檔案太大';

  @override
  String get lyrics_import_empty => '這個檔案沒有歌詞內容';

  @override
  String get lyrics_search_online => '上網搜尋歌詞';

  @override
  String get lyrics_search_online_searching => '正在搜尋歌詞…';

  @override
  String get lyrics_search_online_no_result => '找不到歌詞，請嘗試其他關鍵字';

  @override
  String get lyrics_search_online_failed => '搜尋歌詞失敗,請檢查網路連線後再試';

  @override
  String get lyrics_search_online_select => '選擇符合的歌詞';

  @override
  String get lyrics_search_online_applied => '已套用歌詞';

  @override
  String get lyrics_empty => '尚未匯入這首歌的歌詞';

  @override
  String get lyrics_empty_hint => '目前沒有歌詞';

  @override
  String get lyrics_empty_import => '匯入歌詞';

  @override
  String get lyrics_download => '下載歌詞';

  @override
  String get lyrics_download_success => '歌詞已儲存';

  @override
  String get lyrics_download_failed => '無法儲存歌詞';

  @override
  String get lyrics_delete => '刪除歌詞';

  @override
  String get lyrics_delete_confirm => '要刪除這首歌的歌詞嗎?';

  @override
  String get lyrics_show => '顯示歌詞';

  @override
  String get lyrics_hide => '退出滿版歌詞';

  @override
  String get cover_edit => '編輯封面';

  @override
  String get lyrics_edit => '編輯歌詞';

  @override
  String get lyrics_edit_export => '导出歌词文件';

  @override
  String get lyrics_edit_open_file => '打开歌词文件';

  @override
  String get cover_add => '新增封面';

  @override
  String get cover_change => '更換封面';

  @override
  String get cover_remove => '移除封面';

  @override
  String get cover_updated => '封面已更新';

  @override
  String get cover_removed => '封面已移除';

  @override
  String get cover_failed => '無法設定封面';

  @override
  String get cover_too_large => '圖片太大';

  @override
  String get cover_unsupported => '不支援這個圖片格式';

  @override
  String get lyrics_font_size => '字體大小';

  @override
  String get lyrics_text_align => '對齊方式';

  @override
  String get lyrics_text_align_left => '置左';

  @override
  String get lyrics_text_align_center => '置中';

  @override
  String get lyrics_text_align_right => '置右';

  @override
  String get lyrics_scroll_to_current => '同步';

  @override
  String get lyrics_auto_align => '同步歌詞';

  @override
  String get lyrics_auto_resync => '重新同步歌詞';

  @override
  String get lyrics_auto_resync_confirm => '重新同步會覆蓋目前的歌詞時間軸,要繼續嗎?';

  @override
  String get lyrics_auto_align_compressing => '處理音訊中…';

  @override
  String get lyrics_auto_align_uploading => '上傳音訊中…';

  @override
  String get lyrics_auto_align_aligning => '對齊歌詞中…';

  @override
  String get lyrics_auto_align_success => '已同步歌詞';

  @override
  String get lyrics_auto_align_failed => '同步失敗,已保留原歌詞';

  @override
  String get lyrics_auto_align_request_success => '發出請求，同步歌詞中...';

  @override
  String get lyrics_auto_align_request_failed => '請求失敗';

  @override
  String get lyrics_upgrade_required => 'App 版本過舊,請更新到最新版本';

  @override
  String get lyrics_background_busy => '已有其他歌曲正在處理中,請稍後再試';

  @override
  String lyrics_background_busy_named(String title) {
    return '請稍後再試,正在處理《$title》';
  }

  @override
  String get lyrics_ai_generate_running_background => '已在背景產生歌詞';

  @override
  String get lyrics_auto_align_running_background => '已在背景對齊歌詞';

  @override
  String get lyrics_auto_align_need_login => '請先登入才能使用歌詞同步';

  @override
  String get lyrics_auto_align_rate_limited => '今日同步次數已達上限,請明天再試';

  @override
  String get lyrics_auto_align_no_audio => '找不到音訊檔';

  @override
  String get lyrics_auto_align_network => '連線問題,請稍後再試';

  @override
  String get lyrics_ai_generate => 'AI製作歌詞';

  @override
  String get lyrics_ai_generate_compressing => '處理音訊中…';

  @override
  String get lyrics_ai_generate_uploading => '上傳音訊中…';

  @override
  String get lyrics_ai_generate_transcribing => '產生歌詞中…';

  @override
  String get lyrics_ai_generate_success => '已產生歌詞';

  @override
  String get lyrics_ai_generate_failed => '產生歌詞失敗';

  @override
  String get lyrics_ai_generate_request_success => '發出請求，生成歌詞中...';

  @override
  String get lyrics_ai_generate_request_failed => '請求失敗';

  @override
  String get lyrics_ai_generate_need_login => '請先登入才能使用自動產生歌詞';

  @override
  String get lyrics_ai_generate_rate_limited => '今日產生次數已達上限,請明天再試';

  @override
  String get lyrics_ai_generate_no_audio => '找不到音訊檔';

  @override
  String get lyrics_ai_generate_network => '連線問題,請稍後再試';

  @override
  String get lyrics_usage_limit_reached => '本月免費額度已用完,請下個月再試';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return '這段音訊約 $audioMinutes 分鐘,本月免費額度只剩 $remainingMinutes 分鐘。請改用較短的歌曲,或下個月再試';
  }

  @override
  String get lyrics_job_busy => '請等待目前的歌詞任務完成';

  @override
  String get lyrics_job_processing => '歌詞處理中…';

  @override
  String get lyrics_job_cancelled => '已取消歌詞任務';

  @override
  String get playback_load_failed => '無法播放這首歌';

  @override
  String get lyrics_action_running_suffix => '（執行中）';

  @override
  String get lyrics_job_error_invalid_request => '處理請求發生錯誤,請重新嘗試。';

  @override
  String get lyrics_job_error_audio_fetch_failed => '無法下載音訊檔案,請重新嘗試。';

  @override
  String get lyrics_job_error_align_model_unavailable => '對齊服務暫時無法使用,請稍後再試。';

  @override
  String get lyrics_job_error_alignment_failed => '無法將歌詞與音訊對齊。';

  @override
  String get lyrics_job_error_transcription_failed => '無法辨識這首歌的歌詞。';

  @override
  String get lyrics_job_error_internal => '發生未預期的錯誤,請稍後再試。';

  @override
  String get lyrics_job_error_firestore_write_failed => '歌詞已處理完成,但儲存失敗,請重新嘗試。';

  @override
  String get lyrics_job_error_unknown => '無法處理歌詞。';

  @override
  String get tab_playlists => '播放清單';

  @override
  String get tab_library => '音訊';

  @override
  String get playlist_favorites => '我的最愛';

  @override
  String get playlist_recently_played => '播放紀錄';

  @override
  String get playlist_with_lyrics => '有歌詞';

  @override
  String get library_songs => '歌曲';

  @override
  String get library_folders => '資料夾';

  @override
  String get library_sort_playlists_title => '播放清單排序';

  @override
  String get library_sort_folders_title => '資料夾排序';

  @override
  String get library_sort_name => '名稱';

  @override
  String get library_sort_track_count => '歌曲數量';

  @override
  String get playlist_clear_recently_played => '清除播放紀錄';

  @override
  String get playlist_clear_recently_played_confirm => '確定要清空播放紀錄嗎？';

  @override
  String get playlist_new => '新增播放清單';

  @override
  String get playlist_name_hint => '播放清單名稱';

  @override
  String get playlist_rename => '重新命名';

  @override
  String get playlist_delete => '刪除播放清單';

  @override
  String get playlist_delete_title => '刪除播放清單?';

  @override
  String get playlist_delete_message => '確定要刪除此播放清單?';

  @override
  String playlist_delete_confirm(String name) {
    return '確定要刪除「$name」嗎?';
  }

  @override
  String get playlist_add_to => '加入播放清單';

  @override
  String get playlist_add_to_favorites => '加入我的最愛';

  @override
  String get playlist_remove_from_favorites => '從我的最愛移除';

  @override
  String get playlist_add_tracks => '新增歌曲';

  @override
  String get playlist_edit_tracks => '編輯播放清單';

  @override
  String get playlist_all_added => '音樂庫的曲目都已加入這個播放清單';

  @override
  String get playlist_select_all => '全選';

  @override
  String playlist_add_tracks_count(int count) {
    return '加入 $count 首歌曲';
  }

  @override
  String get playlist_deselect_all => '取消全選';

  @override
  String get playlist_remove_all => '全部移除';

  @override
  String get playlist_remove_all_confirm => '要從這個播放清單移除列出的所有曲目嗎?';

  @override
  String get playlist_edit => '編輯';

  @override
  String playlist_added(String name) {
    return '已加入「$name」';
  }

  @override
  String playlist_removed(String name) {
    return '已從「$name」移除';
  }

  @override
  String get playlist_remove_track => '從清單移除';

  @override
  String get playlist_empty => '這個播放清單還沒有歌曲';

  @override
  String get playlists_empty => '尚無播放清單';

  @override
  String get playlist_search_hint => '想聽什麼?';

  @override
  String get search_tab_field_hint => '搜尋歌曲或歌詞';

  @override
  String get search_tab_hint => '搜尋本機歌曲或線上歌詞';

  @override
  String get search_history => '搜尋紀錄';

  @override
  String get search_history_clear => '清除搜尋紀錄';

  @override
  String get search_history_clear_confirm => '確定要刪除所有搜尋紀錄嗎?';

  @override
  String search_lyrics_for(String keyword) {
    return '搜尋「$keyword」的歌詞';
  }

  @override
  String get playlist_search_no_result => '沒有符合的歌曲';

  @override
  String get playlist_play_all => '全部播放';

  @override
  String get music_folder_all => '全部';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 首',
      zero: '沒有歌曲',
    );
    return '$_temp0';
  }

  @override
  String get update_later => '稍後';

  @override
  String get update_ready_message => '重新啟動即可套用更新';

  @override
  String get update_ready_title => '更新已就緒';

  @override
  String get update_restart_action => '立即重新啟動';

  @override
  String get update_store_action => '更新';

  @override
  String get update_store_message => 'Google Play 已有新版本，歡迎前往更新';

  @override
  String get update_store_title => '有可用的更新';

  @override
  String get output_tasks => '任務';

  @override
  String get output_tasks_empty => '目前沒有進行中的任務';

  @override
  String get output_task_generate => '產生中';

  @override
  String get output_task_align => '對時中';

  @override
  String get output_bookmarks => '書籤';

  @override
  String get output_bookmarks_empty => '還沒有書籤，播放時可從「更多」選單加入';

  @override
  String get bookmark_add => '加入書籤';

  @override
  String bookmark_added(String position) {
    return '已加入書籤 $position';
  }

  @override
  String get bookmark_delete => '刪除書籤';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個書籤',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => '註記';

  @override
  String get bookmark_track_list => '這首歌的書籤';

  @override
  String get bookmark_track_empty => '這首歌還沒有書籤';

  @override
  String get bookmark_more => '更多書籤';
}

/// The translations for Chinese, as used in China (`zh_CN`).
class AppLocalizationsZhCn extends AppLocalizationsZh {
  AppLocalizationsZhCn() : super('zh_CN');

  @override
  String get app_title => '歌词播放器';

  @override
  String get migration_loading_message => '更新后只会执行一次，请勿关闭 App。';

  @override
  String get music_library_refresh_title => '更新音乐库';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => '音乐';

  @override
  String get tab_player => '播放器';

  @override
  String get tab_profile => '我的';

  @override
  String get tab_more => '更多';

  @override
  String get tab_tools => '工具';

  @override
  String get tools_lyrics => '制作歌词';

  @override
  String get tools_lyrics_desc => '自动生成或导入歌词';

  @override
  String get tools_lyrics_view_edit => '查看 / 编辑歌词';

  @override
  String get tools_lyrics_edit_desc => '手动输入或修改歌词';

  @override
  String get tools_cover_desc => '自定义歌曲封面';

  @override
  String get tools_select_audio => '选择音频';

  @override
  String get tools_pick_from_files => '从文件选择';

  @override
  String get tools_file_imported => '已导入音乐库';

  @override
  String get tools_file_import_failed => '无法将此文件导入音乐库。';

  @override
  String get tools_all_audios => '全部音频';

  @override
  String get tools_sort_by => '排序方式';

  @override
  String get tools_sort_custom => '列表顺序';

  @override
  String get tools_sort_time_added => '添加时间';

  @override
  String get tools_sort_name => '音频名称';

  @override
  String get tools_sort_duration => '时长';

  @override
  String get tools_sort_size => '大小';

  @override
  String get tools_sort_play_count => '播放次数';

  @override
  String get tools_sort_last_played => '最近播放';

  @override
  String get tools_sort_new_to_old => '从新到旧';

  @override
  String get tools_sort_old_to_new => '从旧到新';

  @override
  String get tools_sort_a_to_z => '从 A 到 Z';

  @override
  String get tools_sort_z_to_a => '从 Z 到 A';

  @override
  String get tools_sort_large_to_small => '从大到小';

  @override
  String get tools_sort_small_to_large => '从小到大';

  @override
  String get tools_sort_most_to_least => '从多到少';

  @override
  String get tools_sort_least_to_most => '从少到多';

  @override
  String get tools_lyrics_preview => '歌词预览';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return '步骤 $current/$total';
  }

  @override
  String get profile_account => '账户';

  @override
  String get backup_link => '关联 Google 云端硬盘';

  @override
  String get backup_unlink => '解除关联';

  @override
  String get backup_relink => '重新关联';

  @override
  String get backup_not_linked => '尚未关联';

  @override
  String get backup_busy => '同步进行中，请稍候。';

  @override
  String backup_linked_as(String email) {
    return '已关联 $email';
  }

  @override
  String get backup_needs_relink => '授权已失效，请重新关联 Google 云端硬盘。';

  @override
  String get backup_link_failed => '关联失败，请再试一次。';

  @override
  String get backup_unlink_confirm => '解除关联后将停止备份；Google 云端硬盘上的备份文件会保留。';

  @override
  String get backup_cloud_found_title => '选择备份数据';

  @override
  String get backup_cloud_found_message => '发现云端已有备份，请选择要使用云端数据，或保留本机数据。';

  @override
  String get backup_cloud_found_more => '更多';

  @override
  String get backup_cloud_found_includes => '备份包含：';

  @override
  String get backup_item_settings => '设置';

  @override
  String get backup_item_playlists => '播放列表';

  @override
  String get backup_item_statistics => '收听统计';

  @override
  String get backup_item_lyrics => '歌词';

  @override
  String get backup_use_cloud => '使用云端备份';

  @override
  String get backup_keep_local => '保留本机数据';

  @override
  String get backup_last_backed_up => '上次备份';

  @override
  String get backup_never_backed_up => '尚未同步';

  @override
  String get backup_sync_now => '立即同步';

  @override
  String get backup_description =>
      '备份内容包含设置、播放列表、收听统计与歌词，音乐文件不会上传。备份存放在你自己的 Google 云端硬盘的应用数据区，可在云端硬盘设置 → 管理应用 查看或删除。';

  @override
  String get backup_done => '已同步到云端';

  @override
  String get backup_restored => '已同步到本地';

  @override
  String get backup_failed => '同步失败，请检查网络连接后再试一次。';

  @override
  String get backup_drive_full => 'Google 云端硬盘空间已满，请清理空间后再试。';

  @override
  String get profile_statistics => '统计数据';

  @override
  String get profile_settings => '设置';

  @override
  String get profile_about => '关于';

  @override
  String get profile_reset => '重置';

  @override
  String get profile_reset_title => '确定要重置吗？';

  @override
  String get profile_reset_message => '只会重置应用数据，不会删除本机多媒体文件。';

  @override
  String get profile_feedback => '意见反馈';

  @override
  String profile_feedback_no_mail_app(String email) {
    return '找不到邮件 App，请直接发送邮件至 $email。';
  }

  @override
  String get player_play => '播放';

  @override
  String get player_pause => '暂停';

  @override
  String get player_next => '下一首';

  @override
  String get player_previous => '上一首';

  @override
  String get player_shuffle => '随机播放';

  @override
  String get player_loop => '循环播放';

  @override
  String get player_share => '分享';

  @override
  String get player_mode_sequential => '顺序播放';

  @override
  String get player_mode_repeat_one => '单曲循环';

  @override
  String player_forward(int seconds) {
    return '快进$seconds秒';
  }

  @override
  String player_rewind(int seconds) {
    return '快退$seconds秒';
  }

  @override
  String get player_speed => '播放速度';

  @override
  String get player_seek_step => '快进 / 快退秒数';

  @override
  String get common_reset => '重置';

  @override
  String get player_nothing_playing => '当前没有正在播放的曲目';

  @override
  String get music_search => '搜索';

  @override
  String get music_empty => '尚无音乐，请重新加载设备音乐。';

  @override
  String get music_remove => '移除';

  @override
  String get music_rescan => '重新扫描';

  @override
  String get music_track_info => '曲目信息';

  @override
  String get track_info_artist => '艺术家';

  @override
  String get track_info_duration => '时长';

  @override
  String get track_info_location => '位置';

  @override
  String get common_unknown => '未知';

  @override
  String get permission_title => '需要存储权限';

  @override
  String get permission_message => '我们需要访问您的音频文件以扫描并播放本地音乐。';

  @override
  String get permission_allow => '允许';

  @override
  String get permission_deny => '暂不';

  @override
  String get permission_open_settings => '前往设置';

  @override
  String get settings_language => '语言';

  @override
  String get settings_language_system => '跟随系统';

  @override
  String get settings_theme => '主题';

  @override
  String get settings_theme_system => '跟随系统';

  @override
  String get settings_theme_light => '浅色';

  @override
  String get settings_theme_dark => '深色';

  @override
  String get statistics_total_time => '总收听时长';

  @override
  String get statistics_play_count => '总播放次数';

  @override
  String get statistics_top_tracks => '最常收听';

  @override
  String get statistics_empty => '暂无统计数据';

  @override
  String get statistics_reset => '重置统计数据';

  @override
  String get statistics_reset_title => '重置统计数据？';

  @override
  String get statistics_reset_message => '将删除此设备上的所有收听统计，此操作无法撤销。';

  @override
  String get statistics_reset_message_cloud => '将删除此设备上的所有收听统计与云端备份，此操作无法撤销。';

  @override
  String get statistics_reset_confirm => '重置';

  @override
  String get statistics_chart_title => '收听时长';

  @override
  String get statistics_chart_week => '周';

  @override
  String get statistics_chart_month => '月';

  @override
  String get statistics_chart_year => '年';

  @override
  String get about_version => '版本';

  @override
  String get about_developer => '开发者';

  @override
  String get about_licenses => '开源许可';

  @override
  String get about_privacy => '隐私政策';

  @override
  String get about_open_source => '开源依赖';

  @override
  String get account_guest => '访客';

  @override
  String get account_signed_out_message => '登录以在不同设备间同步你的数据。';

  @override
  String get account_email => '电子邮件';

  @override
  String get account_password => '密码';

  @override
  String get account_sign_in => '登录';

  @override
  String get account_sign_up => '注册';

  @override
  String get account_sign_in_google => '使用 Google 登录';

  @override
  String get account_sign_in_facebook => '使用 Facebook 登录';

  @override
  String get account_method_email => '使用 Email 登录';

  @override
  String get account_method_phone => '使用手机号码登录';

  @override
  String get account_phone => '手机号码';

  @override
  String get account_send_code => '发送验证码';

  @override
  String get account_sms_code => '验证码';

  @override
  String get account_verify_code => '验证并登录';

  @override
  String get account_code_sent => '已将验证码以短信发送到你的手机。';

  @override
  String get account_continue_guest => '以访客身份继续';

  @override
  String get account_sign_out => '退出登录';

  @override
  String get account_delete => '删除账号';

  @override
  String get account_delete_confirm => '确定要删除账号吗？此操作无法撤销。';

  @override
  String get account_delete_data => '删除账号数据';

  @override
  String get account_delete_data_confirm => '确定要删除你的所有云端数据但保留账号吗？此操作无法撤销。';

  @override
  String get account_delete_data_done => '你的账号数据已删除。';

  @override
  String get account_forgot_password => '忘记密码？';

  @override
  String get account_reset_sent => '已发送密码重置邮件';

  @override
  String get account_anonymous => '匿名账号';

  @override
  String get account_unavailable => '账户功能暂时不可用。';

  @override
  String get account_sign_in_failed => '登录失败,请稍后再试';

  @override
  String get account_sign_up_failed => '注册失败,请重试。';

  @override
  String get account_sign_in_success => '登录成功';

  @override
  String get account_invalid_credentials => '账号或密码错误';

  @override
  String get account_signed_out => '已退出登录';

  @override
  String get account_sign_out_failed => '退出登录失败,请稍后再试';

  @override
  String get account_operation_failed => '操作失败,请稍后再试。';

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '确定';

  @override
  String get common_ok => '好';

  @override
  String get common_delete => '删除';

  @override
  String get common_save => '保存';

  @override
  String get common_undo => '撤销';

  @override
  String get common_redo => '重做';

  @override
  String get common_retry => '重试';

  @override
  String get common_network_offline => '请确认网络连接,并再试一次';

  @override
  String get common_today => '今天';

  @override
  String get common_yesterday => '昨天';

  @override
  String get settings_color => '主题颜色';

  @override
  String get settings_gradient => '渐变主题';

  @override
  String get settings_gradient_desc => '在播放页使用主题色渐变背景';

  @override
  String get settings_gradient_cover => '封面色渐变';

  @override
  String get settings_gradient_cover_desc => '在播放页改用当前封面颜色的渐变';

  @override
  String get settings_player_tab => '播放页默认标签页';

  @override
  String get settings_player_tab_desc => '进入播放页时显示的标签页';

  @override
  String get settings_player_tab_artwork => '封面';

  @override
  String get settings_player_tab_embedded_lyrics => '歌词';

  @override
  String get settings_player_tab_full_screen_lyrics => '满版歌词';

  @override
  String get settings_player_tab_full_screen_lyrics_desc => '没有歌词的曲目退回封面';

  @override
  String get lyrics_import => '导入歌词文件';

  @override
  String get lyrics_edit_hint => '在此粘贴或输入歌词,支持 LRC 时间标记';

  @override
  String get lyrics_import_success => '歌词已导入';

  @override
  String get lyrics_import_failed => '无法导入歌词';

  @override
  String get lyrics_import_too_large => '歌词文件太大';

  @override
  String get lyrics_import_empty => '这个文件没有歌词内容';

  @override
  String get lyrics_search_online => '在线搜索歌词';

  @override
  String get lyrics_search_online_searching => '正在搜索歌词…';

  @override
  String get lyrics_search_online_no_result => '未找到歌词,请尝试其他关键词';

  @override
  String get lyrics_search_online_failed => '搜索歌词失败,请检查网络连接后再试';

  @override
  String get lyrics_search_online_select => '选择匹配的歌词';

  @override
  String get lyrics_search_online_applied => '已应用歌词';

  @override
  String get lyrics_empty => '尚未导入这首歌的歌词';

  @override
  String get lyrics_empty_hint => '目前没有歌词';

  @override
  String get lyrics_empty_import => '导入歌词';

  @override
  String get lyrics_download => '下载歌词';

  @override
  String get lyrics_download_success => '歌词已保存';

  @override
  String get lyrics_download_failed => '无法保存歌词';

  @override
  String get lyrics_delete => '删除歌词';

  @override
  String get lyrics_delete_confirm => '要删除这首歌的歌词吗?';

  @override
  String get lyrics_show => '显示歌词';

  @override
  String get lyrics_hide => '退出满版歌词';

  @override
  String get cover_edit => '编辑封面';

  @override
  String get lyrics_edit => '编辑歌词';

  @override
  String get lyrics_edit_export => '导出歌词文件';

  @override
  String get lyrics_edit_open_file => '打开歌词文件';

  @override
  String get cover_add => '添加封面';

  @override
  String get cover_change => '更换封面';

  @override
  String get cover_remove => '移除封面';

  @override
  String get cover_updated => '封面已更新';

  @override
  String get cover_removed => '封面已移除';

  @override
  String get cover_failed => '无法设置封面';

  @override
  String get cover_too_large => '图片太大';

  @override
  String get cover_unsupported => '不支持这个图片格式';

  @override
  String get lyrics_font_size => '字体大小';

  @override
  String get lyrics_text_align => '对齐方式';

  @override
  String get lyrics_text_align_left => '左对齐';

  @override
  String get lyrics_text_align_center => '居中';

  @override
  String get lyrics_text_align_right => '右对齐';

  @override
  String get lyrics_scroll_to_current => '同步';

  @override
  String get lyrics_auto_align => '同步歌词';

  @override
  String get lyrics_auto_resync => '重新同步歌词';

  @override
  String get lyrics_auto_resync_confirm => '重新同步会覆盖当前的歌词时间轴,要继续吗?';

  @override
  String get lyrics_auto_align_compressing => '处理音频中…';

  @override
  String get lyrics_auto_align_uploading => '上传音频中…';

  @override
  String get lyrics_auto_align_aligning => '对齐歌词中…';

  @override
  String get lyrics_auto_align_success => '已同步歌词';

  @override
  String get lyrics_auto_align_failed => '同步失败,已保留原歌词';

  @override
  String get lyrics_auto_align_request_success => '发出请求，同步歌词中...';

  @override
  String get lyrics_auto_align_request_failed => '请求失败';

  @override
  String get lyrics_upgrade_required => 'App 版本过旧,请更新到最新版本';

  @override
  String get lyrics_background_busy => '已有其他歌曲正在处理中,请稍后再试';

  @override
  String lyrics_background_busy_named(String title) {
    return '请稍后再试,正在处理《$title》';
  }

  @override
  String get lyrics_ai_generate_running_background => '已在后台生成歌词';

  @override
  String get lyrics_auto_align_running_background => '已在后台对齐歌词';

  @override
  String get lyrics_auto_align_need_login => '请先登录才能使用歌词同步';

  @override
  String get lyrics_auto_align_rate_limited => '今日同步次数已达上限,请明天再试';

  @override
  String get lyrics_auto_align_no_audio => '找不到音频文件';

  @override
  String get lyrics_auto_align_network => '连接问题,请稍后再试';

  @override
  String get lyrics_ai_generate => 'AI制作歌词';

  @override
  String get lyrics_ai_generate_compressing => '处理音频中…';

  @override
  String get lyrics_ai_generate_uploading => '上传音频中…';

  @override
  String get lyrics_ai_generate_transcribing => '生成歌词中…';

  @override
  String get lyrics_ai_generate_success => '已生成歌词';

  @override
  String get lyrics_ai_generate_failed => '生成歌词失败';

  @override
  String get lyrics_ai_generate_request_success => '发出请求，生成歌词中...';

  @override
  String get lyrics_ai_generate_request_failed => '请求失败';

  @override
  String get lyrics_ai_generate_need_login => '请先登录才能使用自动生成歌词';

  @override
  String get lyrics_ai_generate_rate_limited => '今日生成次数已达上限,请明天再试';

  @override
  String get lyrics_ai_generate_no_audio => '找不到音频文件';

  @override
  String get lyrics_ai_generate_network => '连接问题,请稍后再试';

  @override
  String get lyrics_usage_limit_reached => '本月免费额度已用完,请下个月再试';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return '这段音频约 $audioMinutes 分钟,本月免费额度只剩 $remainingMinutes 分钟。请改用较短的歌曲,或下个月再试';
  }

  @override
  String get lyrics_job_busy => '请等待当前的歌词任务完成';

  @override
  String get lyrics_job_processing => '歌词处理中…';

  @override
  String get lyrics_job_cancelled => '已取消歌词任务';

  @override
  String get playback_load_failed => '无法播放这首歌';

  @override
  String get lyrics_action_running_suffix => '（执行中）';

  @override
  String get lyrics_job_error_invalid_request => '处理请求发生错误,请重新尝试。';

  @override
  String get lyrics_job_error_audio_fetch_failed => '无法下载音频文件,请重新尝试。';

  @override
  String get lyrics_job_error_align_model_unavailable => '对齐服务暂时无法使用,请稍后再试。';

  @override
  String get lyrics_job_error_alignment_failed => '无法将歌词与音频对齐。';

  @override
  String get lyrics_job_error_transcription_failed => '无法识别这首歌的歌词。';

  @override
  String get lyrics_job_error_internal => '发生未预期的错误,请稍后再试。';

  @override
  String get lyrics_job_error_firestore_write_failed => '歌词已处理完成,但保存失败,请重新尝试。';

  @override
  String get lyrics_job_error_unknown => '无法处理歌词。';

  @override
  String get tab_playlists => '播放列表';

  @override
  String get tab_library => '音频';

  @override
  String get playlist_favorites => '我的收藏';

  @override
  String get playlist_recently_played => '播放记录';

  @override
  String get playlist_with_lyrics => '有歌词';

  @override
  String get library_songs => '歌曲';

  @override
  String get library_folders => '文件夹';

  @override
  String get library_sort_playlists_title => '播放列表排序';

  @override
  String get library_sort_folders_title => '文件夹排序';

  @override
  String get library_sort_name => '名称';

  @override
  String get library_sort_track_count => '歌曲数量';

  @override
  String get playlist_clear_recently_played => '清除播放记录';

  @override
  String get playlist_clear_recently_played_confirm => '确定要清空播放记录吗？';

  @override
  String get playlist_new => '新建播放列表';

  @override
  String get playlist_name_hint => '播放列表名称';

  @override
  String get playlist_rename => '重命名';

  @override
  String get playlist_delete => '删除播放列表';

  @override
  String get playlist_delete_title => '删除播放列表?';

  @override
  String get playlist_delete_message => '确定要删除此播放列表?';

  @override
  String playlist_delete_confirm(String name) {
    return '确定要删除“$name”吗?';
  }

  @override
  String get playlist_add_to => '加入播放列表';

  @override
  String get playlist_add_to_favorites => '加入我的收藏';

  @override
  String get playlist_remove_from_favorites => '从我的收藏移除';

  @override
  String get playlist_add_tracks => '添加歌曲';

  @override
  String get playlist_edit_tracks => '编辑播放列表';

  @override
  String get playlist_all_added => '音乐库的曲目都已加入这个播放列表';

  @override
  String get playlist_select_all => '全选';

  @override
  String playlist_add_tracks_count(int count) {
    return '添加 $count 首歌曲';
  }

  @override
  String get playlist_deselect_all => '取消全选';

  @override
  String get playlist_remove_all => '全部移除';

  @override
  String get playlist_remove_all_confirm => '要从这个播放列表移除列出的所有曲目吗?';

  @override
  String get playlist_edit => '编辑';

  @override
  String playlist_added(String name) {
    return '已加入“$name”';
  }

  @override
  String playlist_removed(String name) {
    return '已从“$name”移除';
  }

  @override
  String get playlist_remove_track => '从列表移除';

  @override
  String get playlist_empty => '这个播放列表还没有歌曲';

  @override
  String get playlists_empty => '暂无播放列表';

  @override
  String get playlist_search_hint => '想听什么?';

  @override
  String get search_tab_field_hint => '搜索歌曲或歌词';

  @override
  String get search_tab_hint => '搜索本机歌曲或在线歌词';

  @override
  String get search_history => '搜索记录';

  @override
  String get search_history_clear => '清除搜索记录';

  @override
  String get search_history_clear_confirm => '确定要删除所有搜索记录吗?';

  @override
  String search_lyrics_for(String keyword) {
    return '搜索“$keyword”的歌词';
  }

  @override
  String get playlist_search_no_result => '没有符合的歌曲';

  @override
  String get playlist_play_all => '全部播放';

  @override
  String get music_folder_all => '全部';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 首',
      zero: '没有歌曲',
    );
    return '$_temp0';
  }

  @override
  String get update_later => '稍后';

  @override
  String get update_ready_message => '重新启动即可应用更新';

  @override
  String get update_ready_title => '更新已就绪';

  @override
  String get update_restart_action => '立即重新启动';

  @override
  String get update_store_action => '更新';

  @override
  String get update_store_message => 'Google Play 已有新版本，欢迎前往更新';

  @override
  String get update_store_title => '有可用的更新';

  @override
  String get output_tasks => '任务';

  @override
  String get output_tasks_empty => '当前没有进行中的任务';

  @override
  String get output_task_generate => '生成中';

  @override
  String get output_task_align => '对时中';

  @override
  String get output_bookmarks => '书签';

  @override
  String get output_bookmarks_empty => '还没有书签，播放时可从“更多”菜单添加';

  @override
  String get bookmark_add => '添加书签';

  @override
  String bookmark_added(String position) {
    return '已添加书签 $position';
  }

  @override
  String get bookmark_delete => '删除书签';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 个书签',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => '备注';

  @override
  String get bookmark_track_list => '这首歌的书签';

  @override
  String get bookmark_track_empty => '这首歌还没有书签';

  @override
  String get bookmark_more => '更多书签';
}

/// The translations for Chinese, as used in Taiwan (`zh_TW`).
class AppLocalizationsZhTw extends AppLocalizationsZh {
  AppLocalizationsZhTw() : super('zh_TW');

  @override
  String get app_title => '歌詞播放器';

  @override
  String get migration_loading_message => '更新後只會執行一次，請勿關閉 App。';

  @override
  String get music_library_refresh_title => '更新音樂庫';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => '音樂';

  @override
  String get tab_player => '播放器';

  @override
  String get tab_profile => '我的';

  @override
  String get tab_more => '更多';

  @override
  String get tab_tools => '工具';

  @override
  String get tools_lyrics => '製作歌詞';

  @override
  String get tools_lyrics_desc => '自動產生或匯入歌詞';

  @override
  String get tools_lyrics_view_edit => '查看 / 編輯歌詞';

  @override
  String get tools_lyrics_edit_desc => '手動輸入或修改歌詞';

  @override
  String get tools_cover_desc => '自訂歌曲封面';

  @override
  String get tools_select_audio => '選擇音訊';

  @override
  String get tools_pick_from_files => '從檔案選擇';

  @override
  String get tools_file_imported => '已匯入音樂庫';

  @override
  String get tools_file_import_failed => '無法將此檔案匯入音樂庫。';

  @override
  String get tools_all_audios => '全部音訊';

  @override
  String get tools_sort_by => '排序方式';

  @override
  String get tools_sort_custom => '清單順序';

  @override
  String get tools_sort_time_added => '加入時間';

  @override
  String get tools_sort_name => '音訊名稱';

  @override
  String get tools_sort_duration => '時長';

  @override
  String get tools_sort_size => '大小';

  @override
  String get tools_sort_play_count => '播放次數';

  @override
  String get tools_sort_last_played => '最近播放';

  @override
  String get tools_sort_new_to_old => '由新到舊';

  @override
  String get tools_sort_old_to_new => '由舊到新';

  @override
  String get tools_sort_a_to_z => '由 A 到 Z';

  @override
  String get tools_sort_z_to_a => '由 Z 到 A';

  @override
  String get tools_sort_large_to_small => '由大到小';

  @override
  String get tools_sort_small_to_large => '由小到大';

  @override
  String get tools_sort_most_to_least => '由多到少';

  @override
  String get tools_sort_least_to_most => '由少到多';

  @override
  String get tools_lyrics_preview => '歌詞預覽';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return '步驟 $current/$total';
  }

  @override
  String get profile_account => '帳戶';

  @override
  String get backup_link => '連結 Google 雲端硬碟';

  @override
  String get backup_unlink => '解除連結';

  @override
  String get backup_relink => '重新連結';

  @override
  String get backup_not_linked => '尚未連結';

  @override
  String get backup_busy => '同步進行中，請稍候。';

  @override
  String backup_linked_as(String email) {
    return '已連結 $email';
  }

  @override
  String get backup_needs_relink => '授權已失效，請重新連結 Google 雲端硬碟。';

  @override
  String get backup_link_failed => '連結失敗，請再試一次。';

  @override
  String get backup_unlink_confirm => '解除連結後將停止備份；Google 雲端硬碟上的備份檔會保留。';

  @override
  String get backup_cloud_found_title => '選擇備份資料';

  @override
  String get backup_cloud_found_message => '發現雲端已有備份，請選擇要使用雲端資料，或保留本機資料。';

  @override
  String get backup_cloud_found_more => '更多';

  @override
  String get backup_cloud_found_includes => '備份包含：';

  @override
  String get backup_item_settings => '設定';

  @override
  String get backup_item_playlists => '播放清單';

  @override
  String get backup_item_statistics => '聆聽統計';

  @override
  String get backup_item_lyrics => '歌詞';

  @override
  String get backup_use_cloud => '使用雲端備份';

  @override
  String get backup_keep_local => '保留本機資料';

  @override
  String get backup_last_backed_up => '上次備份';

  @override
  String get backup_never_backed_up => '尚未同步';

  @override
  String get backup_sync_now => '立即同步';

  @override
  String get backup_description =>
      '備份內容包含設定、播放清單、聆聽統計與歌詞，音樂檔案不會上傳。備份存放在你自己的 Google 雲端硬碟的應用程式資料區，可在雲端硬碟設定 → 管理應用程式 查看或刪除。';

  @override
  String get backup_done => '已同步到雲端';

  @override
  String get backup_restored => '已同步到本地';

  @override
  String get backup_failed => '同步失敗，請檢查網路連線後再試一次。';

  @override
  String get backup_drive_full => 'Google 雲端硬碟空間已滿，請清出空間後再試。';

  @override
  String get profile_statistics => '統計數據';

  @override
  String get profile_settings => '設定';

  @override
  String get profile_about => '關於';

  @override
  String get profile_reset => '重置';

  @override
  String get profile_reset_title => '確定要重置嗎？';

  @override
  String get profile_reset_message => '只會重置應用程式資料，不會刪除本機多媒體檔案。';

  @override
  String get profile_feedback => '意見回饋';

  @override
  String profile_feedback_no_mail_app(String email) {
    return '找不到郵件 App，請直接寄信至 $email。';
  }

  @override
  String get player_play => '播放';

  @override
  String get player_pause => '暫停';

  @override
  String get player_next => '下一首';

  @override
  String get player_previous => '上一首';

  @override
  String get player_shuffle => '隨機播放';

  @override
  String get player_loop => '循環播放';

  @override
  String get player_share => '分享';

  @override
  String get player_mode_sequential => '順序播放';

  @override
  String get player_mode_repeat_one => '單曲循環';

  @override
  String player_forward(int seconds) {
    return '快進$seconds秒';
  }

  @override
  String player_rewind(int seconds) {
    return '快退$seconds秒';
  }

  @override
  String get player_speed => '播放速度';

  @override
  String get player_seek_step => '快進 / 快退秒數';

  @override
  String get common_reset => '重設';

  @override
  String get player_nothing_playing => '目前沒有播放中的曲目';

  @override
  String get music_search => '搜尋';

  @override
  String get music_empty => '尚無音樂，請重新載入裝置音樂。';

  @override
  String get music_remove => '移除';

  @override
  String get music_rescan => '重新掃描';

  @override
  String get music_track_info => '曲目資訊';

  @override
  String get track_info_artist => '演出者';

  @override
  String get track_info_duration => '時長';

  @override
  String get track_info_location => '位置';

  @override
  String get common_unknown => '未知';

  @override
  String get permission_title => '需要儲存權限';

  @override
  String get permission_message => '我們需要存取您的音訊檔案以掃描並播放本機音樂。';

  @override
  String get permission_allow => '允許';

  @override
  String get permission_deny => '暫不';

  @override
  String get permission_open_settings => '前往設定';

  @override
  String get settings_language => '語言';

  @override
  String get settings_language_system => '跟隨系統';

  @override
  String get settings_theme => '主題';

  @override
  String get settings_theme_system => '跟隨系統';

  @override
  String get settings_theme_light => '淺色';

  @override
  String get settings_theme_dark => '深色';

  @override
  String get statistics_total_time => '總聆聽時長';

  @override
  String get statistics_play_count => '總播放次數';

  @override
  String get statistics_top_tracks => '最常聆聽';

  @override
  String get statistics_empty => '尚無統計數據';

  @override
  String get statistics_reset => '重設統計數據';

  @override
  String get statistics_reset_title => '重設統計數據？';

  @override
  String get statistics_reset_message => '將刪除此裝置上的所有聆聽統計，此操作無法復原。';

  @override
  String get statistics_reset_message_cloud => '將刪除此裝置上的所有聆聽統計與雲端備份，此操作無法復原。';

  @override
  String get statistics_reset_confirm => '重設';

  @override
  String get statistics_chart_title => '聆聽時長';

  @override
  String get statistics_chart_week => '週';

  @override
  String get statistics_chart_month => '月';

  @override
  String get statistics_chart_year => '年';

  @override
  String get about_version => '版本';

  @override
  String get about_developer => '開發者';

  @override
  String get about_licenses => '開源授權';

  @override
  String get about_privacy => '隱私權政策';

  @override
  String get about_open_source => '開源套件';

  @override
  String get account_guest => '訪客';

  @override
  String get account_signed_out_message => '登入以在不同裝置間同步你的資料。';

  @override
  String get account_email => '電子郵件';

  @override
  String get account_password => '密碼';

  @override
  String get account_sign_in => '登入';

  @override
  String get account_sign_up => '註冊';

  @override
  String get account_sign_in_google => '使用 Google 登入';

  @override
  String get account_sign_in_facebook => '使用 Facebook 登入';

  @override
  String get account_method_email => '使用 Email 登入';

  @override
  String get account_method_phone => '使用手機號碼登入';

  @override
  String get account_phone => '手機號碼';

  @override
  String get account_send_code => '傳送驗證碼';

  @override
  String get account_sms_code => '驗證碼';

  @override
  String get account_verify_code => '驗證並登入';

  @override
  String get account_code_sent => '已將驗證碼以簡訊傳送到你的手機。';

  @override
  String get account_continue_guest => '以訪客身分繼續';

  @override
  String get account_sign_out => '登出';

  @override
  String get account_delete => '刪除帳號';

  @override
  String get account_delete_confirm => '確定要刪除帳號嗎？此操作無法復原。';

  @override
  String get account_delete_data => '刪除帳號資料';

  @override
  String get account_delete_data_confirm => '確定要刪除你的所有雲端資料但保留帳號嗎？此操作無法復原。';

  @override
  String get account_delete_data_done => '你的帳號資料已刪除。';

  @override
  String get account_forgot_password => '忘記密碼？';

  @override
  String get account_reset_sent => '已寄出密碼重設信';

  @override
  String get account_anonymous => '匿名帳號';

  @override
  String get account_unavailable => '帳戶功能暫時無法使用。';

  @override
  String get account_sign_in_failed => '登入失敗,請稍後再試';

  @override
  String get account_sign_up_failed => '註冊失敗,請再試一次。';

  @override
  String get account_sign_in_success => '登入成功';

  @override
  String get account_invalid_credentials => '帳號或密碼錯誤';

  @override
  String get account_signed_out => '已登出';

  @override
  String get account_sign_out_failed => '登出失敗,請稍後再試';

  @override
  String get account_operation_failed => '操作失敗,請稍後再試。';

  @override
  String get common_cancel => '取消';

  @override
  String get common_confirm => '確定';

  @override
  String get common_ok => '好';

  @override
  String get common_delete => '刪除';

  @override
  String get common_save => '儲存';

  @override
  String get common_undo => '復原';

  @override
  String get common_redo => '重做';

  @override
  String get common_retry => '重試';

  @override
  String get common_network_offline => '請確認網路連線,並再試一次';

  @override
  String get common_today => '今天';

  @override
  String get common_yesterday => '昨天';

  @override
  String get settings_color => '主題顏色';

  @override
  String get settings_gradient => '漸層主題';

  @override
  String get settings_gradient_desc => '在播放頁使用主題色漸層背景';

  @override
  String get settings_gradient_cover => '封面色漸層';

  @override
  String get settings_gradient_cover_desc => '在播放頁改用目前封面顏色的漸層';

  @override
  String get settings_player_tab => '播放頁預設分頁';

  @override
  String get settings_player_tab_desc => '進入播放頁時顯示的分頁';

  @override
  String get settings_player_tab_artwork => '封面';

  @override
  String get settings_player_tab_embedded_lyrics => '歌詞';

  @override
  String get settings_player_tab_full_screen_lyrics => '滿版歌詞';

  @override
  String get settings_player_tab_full_screen_lyrics_desc => '沒有歌詞的曲目退回封面';

  @override
  String get lyrics_import => '匯入歌詞檔';

  @override
  String get lyrics_edit_hint => '在此貼上或輸入歌詞,支援 LRC 時間標記';

  @override
  String get lyrics_import_success => '歌詞已匯入';

  @override
  String get lyrics_import_failed => '無法匯入歌詞';

  @override
  String get lyrics_import_too_large => '歌詞檔案太大';

  @override
  String get lyrics_import_empty => '這個檔案沒有歌詞內容';

  @override
  String get lyrics_search_online => '上網搜尋歌詞';

  @override
  String get lyrics_search_online_searching => '正在搜尋歌詞…';

  @override
  String get lyrics_search_online_no_result => '找不到歌詞，請嘗試其他關鍵字';

  @override
  String get lyrics_search_online_failed => '搜尋歌詞失敗,請檢查網路連線後再試';

  @override
  String get lyrics_search_online_select => '選擇符合的歌詞';

  @override
  String get lyrics_search_online_applied => '已套用歌詞';

  @override
  String get lyrics_empty => '尚未匯入這首歌的歌詞';

  @override
  String get lyrics_empty_hint => '目前沒有歌詞';

  @override
  String get lyrics_empty_import => '匯入歌詞';

  @override
  String get lyrics_download => '下載歌詞';

  @override
  String get lyrics_download_success => '歌詞已儲存';

  @override
  String get lyrics_download_failed => '無法儲存歌詞';

  @override
  String get lyrics_delete => '刪除歌詞';

  @override
  String get lyrics_delete_confirm => '要刪除這首歌的歌詞嗎?';

  @override
  String get lyrics_show => '顯示歌詞';

  @override
  String get lyrics_hide => '退出滿版歌詞';

  @override
  String get cover_edit => '編輯封面';

  @override
  String get lyrics_edit => '編輯歌詞';

  @override
  String get lyrics_edit_export => '匯出歌詞檔';

  @override
  String get lyrics_edit_open_file => '開啟歌詞檔';

  @override
  String get cover_add => '新增封面';

  @override
  String get cover_change => '更換封面';

  @override
  String get cover_remove => '移除封面';

  @override
  String get cover_updated => '封面已更新';

  @override
  String get cover_removed => '封面已移除';

  @override
  String get cover_failed => '無法設定封面';

  @override
  String get cover_too_large => '圖片太大';

  @override
  String get cover_unsupported => '不支援這個圖片格式';

  @override
  String get lyrics_font_size => '字體大小';

  @override
  String get lyrics_text_align => '對齊方式';

  @override
  String get lyrics_text_align_left => '置左';

  @override
  String get lyrics_text_align_center => '置中';

  @override
  String get lyrics_text_align_right => '置右';

  @override
  String get lyrics_scroll_to_current => '同步';

  @override
  String get lyrics_auto_align => '同步歌詞';

  @override
  String get lyrics_auto_resync => '重新同步歌詞';

  @override
  String get lyrics_auto_resync_confirm => '重新同步會覆蓋目前的歌詞時間軸,要繼續嗎?';

  @override
  String get lyrics_auto_align_compressing => '處理音訊中…';

  @override
  String get lyrics_auto_align_uploading => '上傳音訊中…';

  @override
  String get lyrics_auto_align_aligning => '對齊歌詞中…';

  @override
  String get lyrics_auto_align_success => '已同步歌詞';

  @override
  String get lyrics_auto_align_failed => '同步失敗,已保留原歌詞';

  @override
  String get lyrics_auto_align_request_success => '發出請求，同步歌詞中...';

  @override
  String get lyrics_auto_align_request_failed => '請求失敗';

  @override
  String get lyrics_upgrade_required => 'App 版本過舊,請更新到最新版本';

  @override
  String get lyrics_background_busy => '已有其他歌曲正在處理中,請稍後再試';

  @override
  String lyrics_background_busy_named(String title) {
    return '請稍後再試,正在處理《$title》';
  }

  @override
  String get lyrics_ai_generate_running_background => '已在背景產生歌詞';

  @override
  String get lyrics_auto_align_running_background => '已在背景對齊歌詞';

  @override
  String get lyrics_auto_align_need_login => '請先登入才能使用歌詞同步';

  @override
  String get lyrics_auto_align_rate_limited => '今日同步次數已達上限,請明天再試';

  @override
  String get lyrics_auto_align_no_audio => '找不到音訊檔';

  @override
  String get lyrics_auto_align_network => '連線問題,請稍後再試';

  @override
  String get lyrics_ai_generate => 'AI製作歌詞';

  @override
  String get lyrics_ai_generate_compressing => '處理音訊中…';

  @override
  String get lyrics_ai_generate_uploading => '上傳音訊中…';

  @override
  String get lyrics_ai_generate_transcribing => '產生歌詞中…';

  @override
  String get lyrics_ai_generate_success => '已產生歌詞';

  @override
  String get lyrics_ai_generate_failed => '產生歌詞失敗';

  @override
  String get lyrics_ai_generate_request_success => '發出請求，生成歌詞中...';

  @override
  String get lyrics_ai_generate_request_failed => '請求失敗';

  @override
  String get lyrics_ai_generate_need_login => '請先登入才能使用自動產生歌詞';

  @override
  String get lyrics_ai_generate_rate_limited => '今日產生次數已達上限,請明天再試';

  @override
  String get lyrics_ai_generate_no_audio => '找不到音訊檔';

  @override
  String get lyrics_ai_generate_network => '連線問題,請稍後再試';

  @override
  String get lyrics_usage_limit_reached => '本月免費額度已用完,請下個月再試';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return '這段音訊約 $audioMinutes 分鐘,本月免費額度只剩 $remainingMinutes 分鐘。請改用較短的歌曲,或下個月再試';
  }

  @override
  String get lyrics_job_busy => '請等待目前的歌詞任務完成';

  @override
  String get lyrics_job_processing => '歌詞處理中…';

  @override
  String get lyrics_job_cancelled => '已取消歌詞任務';

  @override
  String get playback_load_failed => '無法播放這首歌';

  @override
  String get lyrics_action_running_suffix => '（執行中）';

  @override
  String get lyrics_job_error_invalid_request => '處理請求發生錯誤,請重新嘗試。';

  @override
  String get lyrics_job_error_audio_fetch_failed => '無法下載音訊檔案,請重新嘗試。';

  @override
  String get lyrics_job_error_align_model_unavailable => '對齊服務暫時無法使用,請稍後再試。';

  @override
  String get lyrics_job_error_alignment_failed => '無法將歌詞與音訊對齊。';

  @override
  String get lyrics_job_error_transcription_failed => '無法辨識這首歌的歌詞。';

  @override
  String get lyrics_job_error_internal => '發生未預期的錯誤,請稍後再試。';

  @override
  String get lyrics_job_error_firestore_write_failed => '歌詞已處理完成,但儲存失敗,請重新嘗試。';

  @override
  String get lyrics_job_error_unknown => '無法處理歌詞。';

  @override
  String get tab_playlists => '播放清單';

  @override
  String get tab_library => '音訊';

  @override
  String get playlist_favorites => '我的最愛';

  @override
  String get playlist_recently_played => '播放紀錄';

  @override
  String get playlist_with_lyrics => '有歌詞';

  @override
  String get library_songs => '歌曲';

  @override
  String get library_folders => '資料夾';

  @override
  String get library_sort_playlists_title => '播放清單排序';

  @override
  String get library_sort_folders_title => '資料夾排序';

  @override
  String get library_sort_name => '名稱';

  @override
  String get library_sort_track_count => '歌曲數量';

  @override
  String get playlist_clear_recently_played => '清除播放紀錄';

  @override
  String get playlist_clear_recently_played_confirm => '確定要清空播放紀錄嗎？';

  @override
  String get playlist_new => '新增播放清單';

  @override
  String get playlist_name_hint => '播放清單名稱';

  @override
  String get playlist_rename => '重新命名';

  @override
  String get playlist_delete => '刪除播放清單';

  @override
  String get playlist_delete_title => '刪除播放清單?';

  @override
  String get playlist_delete_message => '確定要刪除此播放清單?';

  @override
  String playlist_delete_confirm(String name) {
    return '確定要刪除「$name」嗎?';
  }

  @override
  String get playlist_add_to => '加入播放清單';

  @override
  String get playlist_add_to_favorites => '加入我的最愛';

  @override
  String get playlist_remove_from_favorites => '從我的最愛移除';

  @override
  String get playlist_add_tracks => '新增歌曲';

  @override
  String get playlist_edit_tracks => '編輯播放清單';

  @override
  String get playlist_all_added => '音樂庫的曲目都已加入這個播放清單';

  @override
  String get playlist_select_all => '全選';

  @override
  String playlist_add_tracks_count(int count) {
    return '加入 $count 首歌曲';
  }

  @override
  String get playlist_deselect_all => '取消全選';

  @override
  String get playlist_remove_all => '全部移除';

  @override
  String get playlist_remove_all_confirm => '要從這個播放清單移除列出的所有曲目嗎?';

  @override
  String get playlist_edit => '編輯';

  @override
  String playlist_added(String name) {
    return '已加入「$name」';
  }

  @override
  String playlist_removed(String name) {
    return '已從「$name」移除';
  }

  @override
  String get playlist_remove_track => '從清單移除';

  @override
  String get playlist_empty => '這個播放清單還沒有歌曲';

  @override
  String get playlists_empty => '尚無播放清單';

  @override
  String get playlist_search_hint => '想聽什麼?';

  @override
  String get search_tab_field_hint => '搜尋歌曲或歌詞';

  @override
  String get search_tab_hint => '搜尋本機歌曲或線上歌詞';

  @override
  String get search_history => '搜尋紀錄';

  @override
  String get search_history_clear => '清除搜尋紀錄';

  @override
  String get search_history_clear_confirm => '確定要刪除所有搜尋紀錄嗎?';

  @override
  String search_lyrics_for(String keyword) {
    return '搜尋「$keyword」的歌詞';
  }

  @override
  String get playlist_search_no_result => '沒有符合的歌曲';

  @override
  String get playlist_play_all => '全部播放';

  @override
  String get music_folder_all => '全部';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 首',
      zero: '沒有歌曲',
    );
    return '$_temp0';
  }

  @override
  String get update_later => '稍後';

  @override
  String get update_ready_message => '重新啟動即可套用更新';

  @override
  String get update_ready_title => '更新已就緒';

  @override
  String get update_restart_action => '立即重新啟動';

  @override
  String get update_store_action => '更新';

  @override
  String get update_store_message => 'Google Play 已有新版本，歡迎前往更新';

  @override
  String get update_store_title => '有可用的更新';

  @override
  String get output_tasks => '任務';

  @override
  String get output_tasks_empty => '目前沒有進行中的任務';

  @override
  String get output_task_generate => '產生中';

  @override
  String get output_task_align => '對時中';

  @override
  String get output_bookmarks => '書籤';

  @override
  String get output_bookmarks_empty => '還沒有書籤，播放時可從「更多」選單加入';

  @override
  String get bookmark_add => '加入書籤';

  @override
  String bookmark_added(String position) {
    return '已加入書籤 $position';
  }

  @override
  String get bookmark_delete => '刪除書籤';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 個書籤',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => '註記';

  @override
  String get bookmark_track_list => '這首歌的書籤';

  @override
  String get bookmark_track_empty => '這首歌還沒有書籤';

  @override
  String get bookmark_more => '更多書籤';
}
