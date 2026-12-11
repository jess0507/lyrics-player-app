// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get app_title => '歌詞プレーヤー';

  @override
  String get migration_loading_message => 'アップデート後に一度だけ実行されます。アプリを閉じないでください。';

  @override
  String get music_library_refresh_title => '音楽ライブラリを更新';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => '音楽';

  @override
  String get tab_player => 'プレイヤー';

  @override
  String get tab_profile => 'マイページ';

  @override
  String get tab_more => 'その他';

  @override
  String get tab_tools => 'ツール';

  @override
  String get tools_lyrics => '歌詞を作成';

  @override
  String get tools_lyrics_desc => '歌詞を自動生成・インポート';

  @override
  String get tools_lyrics_view_edit => '歌詞を表示 / 編集';

  @override
  String get tools_lyrics_edit_desc => '歌詞を手入力・修正';

  @override
  String get tools_cover_desc => 'カバー画像を設定';

  @override
  String get tools_select_audio => '音声を選択';

  @override
  String get tools_pick_from_files => 'ファイルから選択';

  @override
  String get tools_file_imported => 'ミュージックライブラリに追加しました';

  @override
  String get tools_file_import_failed => 'このファイルをミュージックライブラリにインポートできませんでした。';

  @override
  String get tools_all_audios => 'すべてのオーディオ';

  @override
  String get tools_sort_by => '並べ替え';

  @override
  String get tools_sort_custom => 'プレイリストの順番';

  @override
  String get tools_sort_time_added => '追加日時';

  @override
  String get tools_sort_name => 'オーディオ名';

  @override
  String get tools_sort_duration => '再生時間';

  @override
  String get tools_sort_size => 'サイズ';

  @override
  String get tools_sort_play_count => '再生回数';

  @override
  String get tools_sort_last_played => '最近再生した曲';

  @override
  String get tools_sort_new_to_old => '新しい順';

  @override
  String get tools_sort_old_to_new => '古い順';

  @override
  String get tools_sort_a_to_z => 'A→Z';

  @override
  String get tools_sort_z_to_a => 'Z→A';

  @override
  String get tools_sort_large_to_small => '大きい順';

  @override
  String get tools_sort_small_to_large => '小さい順';

  @override
  String get tools_sort_most_to_least => '多い順';

  @override
  String get tools_sort_least_to_most => '少ない順';

  @override
  String get tools_lyrics_preview => '歌詞のプレビュー';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'ステップ $current/$total';
  }

  @override
  String get profile_account => 'アカウント';

  @override
  String get backup_link => 'Google ドライブを連携';

  @override
  String get backup_unlink => '連携を解除';

  @override
  String get backup_relink => '再連携';

  @override
  String get backup_not_linked => '未連携';

  @override
  String get backup_busy => '同期中です。しばらくお待ちください。';

  @override
  String backup_linked_as(String email) {
    return '$email と連携中';
  }

  @override
  String get backup_needs_relink => '認証が失効しました。Google ドライブを再連携してください。';

  @override
  String get backup_link_failed => '連携に失敗しました。もう一度お試しください。';

  @override
  String get backup_unlink_confirm =>
      '連携を解除するとバックアップは停止します。Google ドライブ上のバックアップファイルは保持されます。';

  @override
  String get backup_cloud_found_title => 'バックアップデータを選択';

  @override
  String get backup_cloud_found_message =>
      'クラウドにすでにバックアップがあります。クラウドのデータを使うか、この端末のデータを残すかを選んでください。';

  @override
  String get backup_cloud_found_more => '詳細';

  @override
  String get backup_cloud_found_includes => 'バックアップに含まれるもの：';

  @override
  String get backup_item_settings => '設定';

  @override
  String get backup_item_playlists => 'プレイリスト';

  @override
  String get backup_item_statistics => '再生統計';

  @override
  String get backup_item_lyrics => '歌詞';

  @override
  String get backup_use_cloud => 'バックアップを使う';

  @override
  String get backup_keep_local => 'この端末のデータを残す';

  @override
  String get backup_last_backed_up => '最終バックアップ';

  @override
  String get backup_never_backed_up => '未同期';

  @override
  String get backup_sync_now => '今すぐ同期';

  @override
  String get backup_description =>
      'バックアップには設定・プレイリスト・再生統計・歌詞が含まれます。音楽ファイルはアップロードされません。バックアップはご自身の Google ドライブのアプリデータ領域に保存され、Google ドライブの設定 → アプリの管理 から確認・削除できます。';

  @override
  String get backup_done => 'クラウドへ同期しました';

  @override
  String get backup_restored => 'この端末へ同期しました';

  @override
  String get backup_failed => '同期に失敗しました。ネットワーク接続を確認してもう一度お試しください。';

  @override
  String get backup_drive_full => 'Google ドライブの容量がいっぱいです。空き容量を確保してからお試しください。';

  @override
  String get profile_statistics => '統計';

  @override
  String get profile_settings => '設定';

  @override
  String get profile_about => 'アプリについて';

  @override
  String get profile_reset => 'リセット';

  @override
  String get profile_reset_title => 'リセットしますか？';

  @override
  String get profile_reset_message => 'アプリのデータのみリセットされます。端末内のメディアファイルは削除されません。';

  @override
  String get profile_feedback => 'フィードバック';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'メールアプリが見つかりません。$email 宛に直接メールしてください。';
  }

  @override
  String get player_play => '再生';

  @override
  String get player_pause => '一時停止';

  @override
  String get player_next => '次へ';

  @override
  String get player_previous => '前へ';

  @override
  String get player_shuffle => 'シャッフル';

  @override
  String get player_loop => 'リピート';

  @override
  String get player_share => '共有';

  @override
  String get player_mode_sequential => '順番に再生';

  @override
  String get player_mode_repeat_one => '1曲リピート';

  @override
  String player_forward(int seconds) {
    return '$seconds秒進む';
  }

  @override
  String player_rewind(int seconds) {
    return '$seconds秒戻る';
  }

  @override
  String get player_speed => '再生速度';

  @override
  String get player_seek_step => 'スキップ秒数';

  @override
  String get common_reset => 'リセット';

  @override
  String get player_nothing_playing => '再生中の曲はありません';

  @override
  String get music_search => '検索';

  @override
  String get music_empty => '音楽がありません。端末の曲を再読み込みしてください。';

  @override
  String get music_remove => '削除';

  @override
  String get music_rescan => '再スキャン';

  @override
  String get music_track_info => 'トラック情報';

  @override
  String get track_info_artist => 'アーティスト';

  @override
  String get track_info_duration => '長さ';

  @override
  String get track_info_location => '場所';

  @override
  String get common_unknown => '不明';

  @override
  String get permission_title => 'ストレージへのアクセス許可が必要です';

  @override
  String get permission_message => 'ローカルの音楽をスキャンして再生するためにオーディオファイルへのアクセスが必要です。';

  @override
  String get permission_allow => '許可';

  @override
  String get permission_deny => '後で';

  @override
  String get permission_open_settings => '設定を開く';

  @override
  String get settings_language => '言語';

  @override
  String get settings_language_system => 'システムのデフォルト';

  @override
  String get settings_theme => 'テーマ';

  @override
  String get settings_theme_system => 'システム';

  @override
  String get settings_theme_light => 'ライト';

  @override
  String get settings_theme_dark => 'ダーク';

  @override
  String get statistics_total_time => '総再生時間';

  @override
  String get statistics_play_count => '総再生回数';

  @override
  String get statistics_top_tracks => '再生回数が多い曲';

  @override
  String get statistics_empty => 'まだ統計がありません';

  @override
  String get statistics_reset => '統計をリセット';

  @override
  String get statistics_reset_title => '統計をリセットしますか？';

  @override
  String get statistics_reset_message => 'このデバイスのすべての再生統計が削除されます。この操作は取り消せません。';

  @override
  String get statistics_reset_message_cloud =>
      'このデバイスとクラウドバックアップのすべての再生統計が削除されます。この操作は取り消せません。';

  @override
  String get statistics_reset_confirm => 'リセット';

  @override
  String get statistics_chart_title => '再生時間';

  @override
  String get statistics_chart_week => '週';

  @override
  String get statistics_chart_month => '月';

  @override
  String get statistics_chart_year => '年';

  @override
  String get about_version => 'バージョン';

  @override
  String get about_developer => '開発者';

  @override
  String get about_licenses => 'オープンソースライセンス';

  @override
  String get about_privacy => 'プライバシーポリシー';

  @override
  String get about_open_source => 'オープンソースパッケージ';

  @override
  String get account_guest => 'ゲスト';

  @override
  String get account_signed_out_message => 'サインインしてデバイス間でデータを同期します。';

  @override
  String get account_email => 'メールアドレス';

  @override
  String get account_password => 'パスワード';

  @override
  String get account_sign_in => 'サインイン';

  @override
  String get account_sign_up => '新規登録';

  @override
  String get account_sign_in_google => 'Googleでサインイン';

  @override
  String get account_sign_in_facebook => 'Facebookでサインイン';

  @override
  String get account_method_email => 'メールでサインイン';

  @override
  String get account_method_phone => '電話でサインイン';

  @override
  String get account_phone => '電話番号';

  @override
  String get account_send_code => 'コードを送信';

  @override
  String get account_sms_code => '確認コード';

  @override
  String get account_verify_code => '確認してサインイン';

  @override
  String get account_code_sent => '確認コードをSMSで送信しました。';

  @override
  String get account_continue_guest => 'ゲストとして続行';

  @override
  String get account_sign_out => 'サインアウト';

  @override
  String get account_delete => 'アカウントを削除';

  @override
  String get account_delete_confirm => 'アカウントを削除してもよろしいですか？この操作は取り消せません。';

  @override
  String get account_delete_data => 'アカウントデータを削除';

  @override
  String get account_delete_data_confirm =>
      'アカウントを残したままクラウドデータをすべて削除しますか？この操作は取り消せません。';

  @override
  String get account_delete_data_done => 'アカウントデータを削除しました。';

  @override
  String get account_forgot_password => 'パスワードをお忘れですか？';

  @override
  String get account_reset_sent => 'パスワード再設定メールを送信しました';

  @override
  String get account_anonymous => '匿名アカウント';

  @override
  String get account_unavailable => 'アカウント機能は一時的に利用できません。';

  @override
  String get account_sign_in_failed => 'ログインに失敗しました。後でもう一度お試しください。';

  @override
  String get account_sign_up_failed => '登録に失敗しました。もう一度お試しください。';

  @override
  String get account_sign_in_success => 'ログインしました';

  @override
  String get account_invalid_credentials => 'アカウントまたはパスワードが正しくありません';

  @override
  String get account_signed_out => 'ログアウトしました';

  @override
  String get account_sign_out_failed => 'ログアウトに失敗しました。後でもう一度お試しください。';

  @override
  String get account_operation_failed => '処理に失敗しました。しばらくしてからもう一度お試しください。';

  @override
  String get common_cancel => 'キャンセル';

  @override
  String get common_confirm => '確定';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => '削除';

  @override
  String get common_save => '保存';

  @override
  String get common_undo => '元に戻す';

  @override
  String get common_redo => 'やり直す';

  @override
  String get common_retry => '再試行';

  @override
  String get common_network_offline => 'ネットワーク接続を確認して、もう一度お試しください';

  @override
  String get common_today => '今日';

  @override
  String get common_yesterday => '昨日';

  @override
  String get settings_color => 'テーマカラー';

  @override
  String get settings_gradient => 'グラデーションテーマ';

  @override
  String get settings_gradient_desc => 'プレーヤーでテーマカラーのグラデーション背景を使用します';

  @override
  String get settings_gradient_cover => 'カバー色グラデーション';

  @override
  String get settings_gradient_cover_desc => 'プレーヤーのグラデーションに現在のカバーの色を使用します';

  @override
  String get settings_player_tab => '再生画面の既定タブ';

  @override
  String get settings_player_tab_desc => '再生画面を開いたときに表示するタブ';

  @override
  String get settings_player_tab_artwork => 'ジャケット';

  @override
  String get settings_player_tab_embedded_lyrics => '歌詞';

  @override
  String get settings_player_tab_full_screen_lyrics => '歌詞を全画面表示';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      '歌詞のない曲はジャケットを表示します';

  @override
  String get lyrics_import => '歌詞ファイルをインポート';

  @override
  String get lyrics_edit_hint => 'ここに歌詞を貼り付けるか入力してください。LRC のタイムスタンプに対応しています。';

  @override
  String get lyrics_import_success => '歌詞をインポートしました';

  @override
  String get lyrics_import_failed => '歌詞をインポートできませんでした';

  @override
  String get lyrics_import_too_large => '歌詞ファイルが大きすぎます';

  @override
  String get lyrics_import_empty => 'このファイルに歌詞が見つかりません';

  @override
  String get lyrics_search_online => '歌詞をオンラインで検索';

  @override
  String get lyrics_search_online_searching => '歌詞を検索しています…';

  @override
  String get lyrics_search_online_no_result => '歌詞が見つかりません。別のキーワードをお試しください。';

  @override
  String get lyrics_search_online_failed => '歌詞を検索できませんでした。接続を確認してもう一度お試しください。';

  @override
  String get lyrics_search_online_select => '一致する歌詞を選択';

  @override
  String get lyrics_search_online_applied => '歌詞を適用しました';

  @override
  String get lyrics_empty => 'この曲の歌詞はまだありません';

  @override
  String get lyrics_empty_hint => '歌詞はまだありません';

  @override
  String get lyrics_empty_import => '歌詞をインポート';

  @override
  String get lyrics_download => '歌詞をダウンロード';

  @override
  String get lyrics_download_success => '歌詞を保存しました';

  @override
  String get lyrics_download_failed => '歌詞を保存できませんでした';

  @override
  String get lyrics_delete => '歌詞を削除';

  @override
  String get lyrics_delete_confirm => 'この曲の歌詞を削除しますか？';

  @override
  String get lyrics_show => '歌詞を表示';

  @override
  String get lyrics_hide => '全画面歌詞を終了';

  @override
  String get cover_edit => 'カバーを編集';

  @override
  String get lyrics_edit => '歌詞を編集';

  @override
  String get lyrics_edit_export => '歌詞ファイルを書き出す';

  @override
  String get lyrics_edit_open_file => '歌詞ファイルを開く';

  @override
  String get cover_add => 'カバーを追加';

  @override
  String get cover_change => 'カバーを変更';

  @override
  String get cover_remove => 'カバーを削除';

  @override
  String get cover_updated => 'カバーを更新しました';

  @override
  String get cover_removed => 'カバーを削除しました';

  @override
  String get cover_failed => 'カバーを設定できませんでした';

  @override
  String get cover_too_large => '画像が大きすぎます';

  @override
  String get cover_unsupported => 'この画像形式には対応していません';

  @override
  String get lyrics_font_size => '文字サイズ';

  @override
  String get lyrics_text_align => '文字の配置';

  @override
  String get lyrics_text_align_left => '左揃え';

  @override
  String get lyrics_text_align_center => '中央揃え';

  @override
  String get lyrics_text_align_right => '右揃え';

  @override
  String get lyrics_scroll_to_current => '同期';

  @override
  String get lyrics_auto_align => '歌詞を同期';

  @override
  String get lyrics_auto_resync => '歌詞を再同期';

  @override
  String get lyrics_auto_resync_confirm => '再同期すると現在の歌詞のタイミングが上書きされます。続行しますか?';

  @override
  String get lyrics_auto_align_compressing => '音声を準備中…';

  @override
  String get lyrics_auto_align_uploading => '音声をアップロード中…';

  @override
  String get lyrics_auto_align_aligning => '歌詞を同期中…';

  @override
  String get lyrics_auto_align_success => '歌詞を同期しました';

  @override
  String get lyrics_auto_align_failed => '歌詞を同期できませんでした。元の歌詞を保持します';

  @override
  String get lyrics_auto_align_request_success => '歌詞同期リクエストを送信しました';

  @override
  String get lyrics_auto_align_request_failed => '歌詞同期リクエストの送信に失敗しました';

  @override
  String get lyrics_upgrade_required => 'アプリのバージョンが古くなっています。最新バージョンに更新してください';

  @override
  String get lyrics_background_busy => '別の曲を処理中です。しばらくしてからもう一度お試しください';

  @override
  String lyrics_background_busy_named(String title) {
    return 'しばらくしてからもう一度お試しください。処理中:「$title」';
  }

  @override
  String get lyrics_ai_generate_running_background => 'バックグラウンドで歌詞を生成しています';

  @override
  String get lyrics_auto_align_running_background => 'バックグラウンドで歌詞を同期しています';

  @override
  String get lyrics_auto_align_need_login => '自動同期を使うにはログインしてください';

  @override
  String get lyrics_auto_align_rate_limited => '本日の同期回数の上限に達しました。明日お試しください';

  @override
  String get lyrics_auto_align_no_audio => '音声ファイルが見つかりません';

  @override
  String get lyrics_auto_align_network => '接続に問題があります。後でもう一度お試しください';

  @override
  String get lyrics_ai_generate => 'AIで歌詞を作成';

  @override
  String get lyrics_ai_generate_compressing => '音声を準備中…';

  @override
  String get lyrics_ai_generate_uploading => '音声をアップロード中…';

  @override
  String get lyrics_ai_generate_transcribing => '歌詞を生成中…';

  @override
  String get lyrics_ai_generate_success => '歌詞を生成しました';

  @override
  String get lyrics_ai_generate_failed => '歌詞を生成できませんでした';

  @override
  String get lyrics_ai_generate_request_success => '歌詞生成リクエストを送信しました';

  @override
  String get lyrics_ai_generate_request_failed => '歌詞生成リクエストの送信に失敗しました';

  @override
  String get lyrics_ai_generate_need_login => '自動生成を使うにはログインしてください';

  @override
  String get lyrics_ai_generate_rate_limited => '本日の生成回数の上限に達しました。明日お試しください';

  @override
  String get lyrics_ai_generate_no_audio => '音声ファイルが見つかりません';

  @override
  String get lyrics_ai_generate_network => '接続に問題があります。後でもう一度お試しください';

  @override
  String get lyrics_usage_limit_reached => '今月の無料利用上限に達しました。来月またお試しください';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'この音声は約$audioMinutes分ですが、今月の無料枠は残り$remainingMinutes分です。短い曲を使うか、来月またお試しください';
  }

  @override
  String get lyrics_job_busy => '現在の歌詞処理が完了するまでお待ちください';

  @override
  String get lyrics_job_processing => '歌詞を処理しています…';

  @override
  String get lyrics_job_cancelled => '歌詞処理をキャンセルしました';

  @override
  String get playback_load_failed => 'この曲を再生できませんでした';

  @override
  String get lyrics_action_running_suffix => '（実行中）';

  @override
  String get lyrics_job_error_invalid_request =>
      'リクエストでエラーが発生しました。もう一度お試しください。';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      '音声ファイルをダウンロードできませんでした。もう一度お試しください。';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      '同期サービスが一時的に利用できません。しばらくしてからもう一度お試しください。';

  @override
  String get lyrics_job_error_alignment_failed => '歌詞と音声を同期できませんでした。';

  @override
  String get lyrics_job_error_transcription_failed => 'この曲の歌詞を認識できませんでした。';

  @override
  String get lyrics_job_error_internal => 'エラーが発生しました。しばらくしてからもう一度お試しください。';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      '歌詞の処理は完了しましたが、保存できませんでした。もう一度お試しください。';

  @override
  String get lyrics_job_error_unknown => '歌詞を処理できませんでした。';

  @override
  String get tab_playlists => 'プレイリスト';

  @override
  String get tab_library => 'オーディオ';

  @override
  String get playlist_favorites => 'お気に入り';

  @override
  String get playlist_recently_played => '再生履歴';

  @override
  String get playlist_with_lyrics => '歌詞あり';

  @override
  String get library_songs => '曲';

  @override
  String get library_folders => 'フォルダ';

  @override
  String get library_sort_playlists_title => 'プレイリストの並べ替え';

  @override
  String get library_sort_folders_title => 'フォルダの並べ替え';

  @override
  String get library_sort_name => '名前';

  @override
  String get library_sort_track_count => '曲数';

  @override
  String get playlist_clear_recently_played => '履歴を消去';

  @override
  String get playlist_clear_recently_played_confirm => '再生履歴をすべて消去しますか？';

  @override
  String get playlist_new => '新しいプレイリスト';

  @override
  String get playlist_name_hint => 'プレイリスト名';

  @override
  String get playlist_rename => '名前を変更';

  @override
  String get playlist_delete => 'プレイリストを削除';

  @override
  String get playlist_delete_title => 'プレイリストを削除しますか?';

  @override
  String get playlist_delete_message => 'このプレイリストを削除してもよろしいですか?';

  @override
  String playlist_delete_confirm(String name) {
    return '「$name」を削除しますか?';
  }

  @override
  String get playlist_add_to => 'プレイリストに追加';

  @override
  String get playlist_add_to_favorites => 'お気に入りに追加';

  @override
  String get playlist_remove_from_favorites => 'お気に入りから削除';

  @override
  String get playlist_add_tracks => '曲を追加';

  @override
  String get playlist_edit_tracks => 'プレイリストを編集';

  @override
  String get playlist_all_added => 'すべての曲はすでにこのプレイリストに追加されています';

  @override
  String get playlist_select_all => 'すべて選択';

  @override
  String playlist_add_tracks_count(int count) {
    return '$count 曲を追加';
  }

  @override
  String get playlist_deselect_all => 'すべて選択解除';

  @override
  String get playlist_remove_all => 'すべて削除';

  @override
  String get playlist_remove_all_confirm => '表示中のすべての曲をこのプレイリストから削除しますか?';

  @override
  String get playlist_edit => '編集';

  @override
  String playlist_added(String name) {
    return '「$name」に追加しました';
  }

  @override
  String playlist_removed(String name) {
    return '「$name」から削除しました';
  }

  @override
  String get playlist_remove_track => 'プレイリストから削除';

  @override
  String get playlist_empty => 'このプレイリストにはまだ曲がありません';

  @override
  String get playlists_empty => 'プレイリストがまだありません';

  @override
  String get playlist_search_hint => '何を聴きたいですか?';

  @override
  String get search_tab_field_hint => '曲や歌詞を検索';

  @override
  String get search_tab_hint => '端末内の曲やオンラインの歌詞を検索';

  @override
  String get search_history => '検索履歴';

  @override
  String get search_history_clear => '検索履歴を削除';

  @override
  String get search_history_clear_confirm => 'すべての検索履歴を削除しますか?';

  @override
  String search_lyrics_for(String keyword) {
    return '「$keyword」の歌詞を検索';
  }

  @override
  String get playlist_search_no_result => '一致する曲が見つかりません';

  @override
  String get playlist_play_all => 'すべて再生';

  @override
  String get music_folder_all => 'すべて';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 曲',
      zero: '曲なし',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'あとで';

  @override
  String get update_ready_message => '再起動するとアップデートが適用されます';

  @override
  String get update_ready_title => 'アップデートの準備ができました';

  @override
  String get update_restart_action => '今すぐ再起動';

  @override
  String get update_store_action => '更新';

  @override
  String get update_store_message => 'Google Play で新しいバージョンをご利用いただけます';

  @override
  String get update_store_title => 'アップデートがあります';

  @override
  String get output_tasks => 'タスク';

  @override
  String get output_tasks_empty => '進行中のタスクはありません';

  @override
  String get output_task_generate => '生成中';

  @override
  String get output_task_align => '同期中';

  @override
  String get output_bookmarks => 'ブックマーク';

  @override
  String get output_bookmarks_empty => 'ブックマークはまだありません。再生中に「その他」メニューから追加できます';

  @override
  String get bookmark_add => 'ブックマークに追加';

  @override
  String bookmark_added(String position) {
    return '$position にブックマークを追加しました';
  }

  @override
  String get bookmark_delete => 'ブックマークを削除';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count 件',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'メモ';

  @override
  String get bookmark_track_list => 'この曲のブックマーク';

  @override
  String get bookmark_track_empty => 'この曲のブックマークはまだありません';

  @override
  String get bookmark_more => 'その他のブックマーク';
}
