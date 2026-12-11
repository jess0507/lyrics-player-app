// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_title => 'Lyrics Player';

  @override
  String get migration_loading_message =>
      'This only happens once after the update. Please keep the app open.';

  @override
  String get music_library_refresh_title => 'Refresh Music Library';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Music';

  @override
  String get tab_player => 'Player';

  @override
  String get tab_profile => 'Profile';

  @override
  String get tab_more => 'More';

  @override
  String get tab_tools => 'Tools';

  @override
  String get tools_lyrics => 'Make lyrics';

  @override
  String get tools_lyrics_desc => 'Generate or import lyrics';

  @override
  String get tools_lyrics_view_edit => 'View / edit lyrics';

  @override
  String get tools_lyrics_edit_desc => 'Write or fix lyrics by hand';

  @override
  String get tools_cover_desc => 'Set a custom cover';

  @override
  String get tools_select_audio => 'Select audio';

  @override
  String get tools_pick_from_files => 'Choose from files';

  @override
  String get tools_file_imported => 'Added to your music library';

  @override
  String get tools_file_import_failed =>
      'Couldn\'t import this file into your music library.';

  @override
  String get tools_all_audios => 'All audios';

  @override
  String get tools_sort_by => 'Sort by';

  @override
  String get tools_sort_custom => 'Playlist order';

  @override
  String get tools_sort_time_added => 'Time added';

  @override
  String get tools_sort_name => 'Audio name';

  @override
  String get tools_sort_duration => 'Duration';

  @override
  String get tools_sort_size => 'Size';

  @override
  String get tools_sort_play_count => 'Play count';

  @override
  String get tools_sort_last_played => 'Recently played';

  @override
  String get tools_sort_new_to_old => 'From new to old';

  @override
  String get tools_sort_old_to_new => 'From old to new';

  @override
  String get tools_sort_a_to_z => 'From A to Z';

  @override
  String get tools_sort_z_to_a => 'From Z to A';

  @override
  String get tools_sort_large_to_small => 'From large to small';

  @override
  String get tools_sort_small_to_large => 'From small to large';

  @override
  String get tools_sort_most_to_least => 'From most to least';

  @override
  String get tools_sort_least_to_most => 'From least to most';

  @override
  String get tools_lyrics_preview => 'Lyrics preview';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Step $current/$total';
  }

  @override
  String get profile_account => 'Account';

  @override
  String get backup_link => 'Link Google Drive';

  @override
  String get backup_unlink => 'Unlink';

  @override
  String get backup_relink => 'Relink';

  @override
  String get backup_not_linked => 'Not linked';

  @override
  String get backup_busy => 'Sync in progress. Please wait a moment.';

  @override
  String backup_linked_as(String email) {
    return 'Linked as $email';
  }

  @override
  String get backup_needs_relink =>
      'Authorization expired. Please relink Google Drive.';

  @override
  String get backup_link_failed => 'Linking failed. Please try again.';

  @override
  String get backup_unlink_confirm =>
      'Backup will stop after unlinking. Backup files on Google Drive are kept.';

  @override
  String get backup_cloud_found_title => 'Choose backup data';

  @override
  String get backup_cloud_found_message =>
      'A backup already exists in the cloud. Choose whether to use the cloud data or keep this device\'s data.';

  @override
  String get backup_cloud_found_more => 'More';

  @override
  String get backup_cloud_found_includes => 'Backup includes:';

  @override
  String get backup_item_settings => 'Settings';

  @override
  String get backup_item_playlists => 'Playlists';

  @override
  String get backup_item_statistics => 'Listening statistics';

  @override
  String get backup_item_lyrics => 'Lyrics';

  @override
  String get backup_use_cloud => 'Use cloud backup';

  @override
  String get backup_keep_local => 'Keep this device\'s data';

  @override
  String get backup_last_backed_up => 'Last backup';

  @override
  String get backup_never_backed_up => 'Not synced yet';

  @override
  String get backup_sync_now => 'Sync now';

  @override
  String get backup_description =>
      'Backup includes settings, playlists, listening statistics and lyrics. Music files are not uploaded. Backups are stored in the app data area of your own Google Drive; you can view or delete them in Google Drive settings → Manage apps.';

  @override
  String get backup_done => 'Synced to cloud';

  @override
  String get backup_restored => 'Synced to this device';

  @override
  String get backup_failed =>
      'Sync failed. Please check your connection and try again.';

  @override
  String get backup_drive_full =>
      'Your Google Drive is full. Free up space and try again.';

  @override
  String get profile_statistics => 'Statistics';

  @override
  String get profile_settings => 'Settings';

  @override
  String get profile_about => 'About';

  @override
  String get profile_reset => 'Reset';

  @override
  String get profile_reset_title => 'Reset the app?';

  @override
  String get profile_reset_message =>
      'Only app data will be reset. Media files on this device will not be deleted.';

  @override
  String get profile_feedback => 'Feedback';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'No mail app found. Please email $email directly.';
  }

  @override
  String get player_play => 'Play';

  @override
  String get player_pause => 'Pause';

  @override
  String get player_next => 'Next';

  @override
  String get player_previous => 'Previous';

  @override
  String get player_shuffle => 'Shuffle';

  @override
  String get player_loop => 'Repeat';

  @override
  String get player_share => 'Share';

  @override
  String get player_mode_sequential => 'Sequential';

  @override
  String get player_mode_repeat_one => 'Repeat one';

  @override
  String player_forward(int seconds) {
    return 'Forward ${seconds}s';
  }

  @override
  String player_rewind(int seconds) {
    return 'Rewind ${seconds}s';
  }

  @override
  String get player_speed => 'Playback speed';

  @override
  String get player_seek_step => 'Skip interval';

  @override
  String get common_reset => 'Reset';

  @override
  String get player_nothing_playing => 'Nothing playing';

  @override
  String get music_search => 'Search';

  @override
  String get music_empty =>
      'No music yet. Please reload songs from your device.';

  @override
  String get music_remove => 'Remove';

  @override
  String get music_rescan => 'Rescan';

  @override
  String get music_track_info => 'Track info';

  @override
  String get track_info_artist => 'Artist';

  @override
  String get track_info_duration => 'Duration';

  @override
  String get track_info_location => 'Location';

  @override
  String get common_unknown => 'Unknown';

  @override
  String get permission_title => 'Storage permission required';

  @override
  String get permission_message =>
      'We need access to your audio files to scan and play local music.';

  @override
  String get permission_allow => 'Allow';

  @override
  String get permission_deny => 'Not now';

  @override
  String get permission_open_settings => 'Open settings';

  @override
  String get settings_language => 'Language';

  @override
  String get settings_language_system => 'System default';

  @override
  String get settings_theme => 'Theme';

  @override
  String get settings_theme_system => 'System';

  @override
  String get settings_theme_light => 'Light';

  @override
  String get settings_theme_dark => 'Dark';

  @override
  String get statistics_total_time => 'Total listening time';

  @override
  String get statistics_play_count => 'Total plays';

  @override
  String get statistics_top_tracks => 'Most played';

  @override
  String get statistics_empty => 'No statistics yet';

  @override
  String get statistics_reset => 'Reset statistics';

  @override
  String get statistics_reset_title => 'Reset statistics?';

  @override
  String get statistics_reset_message =>
      'All listening statistics on this device will be deleted. This cannot be undone.';

  @override
  String get statistics_reset_message_cloud =>
      'All listening statistics on this device and your cloud backup will be deleted. This cannot be undone.';

  @override
  String get statistics_reset_confirm => 'Reset';

  @override
  String get statistics_chart_title => 'Listening time';

  @override
  String get statistics_chart_week => 'Week';

  @override
  String get statistics_chart_month => 'Month';

  @override
  String get statistics_chart_year => 'Year';

  @override
  String get about_version => 'Version';

  @override
  String get about_developer => 'Developer';

  @override
  String get about_licenses => 'Open source licenses';

  @override
  String get about_privacy => 'Privacy policy';

  @override
  String get about_open_source => 'Open source packages';

  @override
  String get account_guest => 'Guest';

  @override
  String get account_signed_out_message =>
      'Sign in to sync your data across devices.';

  @override
  String get account_email => 'Email';

  @override
  String get account_password => 'Password';

  @override
  String get account_sign_in => 'Sign in';

  @override
  String get account_sign_up => 'Sign up';

  @override
  String get account_sign_in_google => 'Sign in with Google';

  @override
  String get account_sign_in_facebook => 'Sign in with Facebook';

  @override
  String get account_method_email => 'Sign in with email';

  @override
  String get account_method_phone => 'Sign in with phone';

  @override
  String get account_phone => 'Phone number';

  @override
  String get account_send_code => 'Send code';

  @override
  String get account_sms_code => 'Verification code';

  @override
  String get account_verify_code => 'Verify and sign in';

  @override
  String get account_code_sent => 'We\'ve texted you a verification code.';

  @override
  String get account_continue_guest => 'Continue as guest';

  @override
  String get account_sign_out => 'Sign out';

  @override
  String get account_delete => 'Delete account';

  @override
  String get account_delete_confirm =>
      'Are you sure you want to delete your account? This cannot be undone.';

  @override
  String get account_delete_data => 'Delete account data';

  @override
  String get account_delete_data_confirm =>
      'Delete all your cloud data while keeping your account? This cannot be undone.';

  @override
  String get account_delete_data_done => 'Your account data has been deleted.';

  @override
  String get account_forgot_password => 'Forgot password?';

  @override
  String get account_reset_sent => 'Password reset email sent';

  @override
  String get account_anonymous => 'Anonymous account';

  @override
  String get account_unavailable =>
      'Account features are temporarily unavailable.';

  @override
  String get account_sign_in_failed =>
      'Sign-in failed. Please try again later.';

  @override
  String get account_sign_up_failed => 'Sign-up failed. Please try again.';

  @override
  String get account_sign_in_success => 'Signed in';

  @override
  String get account_invalid_credentials => 'Incorrect account or password';

  @override
  String get account_signed_out => 'Signed out';

  @override
  String get account_sign_out_failed =>
      'Sign-out failed. Please try again later.';

  @override
  String get account_operation_failed =>
      'The operation failed. Please try again later.';

  @override
  String get common_cancel => 'Cancel';

  @override
  String get common_confirm => 'Confirm';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Delete';

  @override
  String get common_save => 'Save';

  @override
  String get common_undo => 'Undo';

  @override
  String get common_redo => 'Redo';

  @override
  String get common_retry => 'Retry';

  @override
  String get common_network_offline =>
      'Please check your network connection and try again.';

  @override
  String get common_today => 'Today';

  @override
  String get common_yesterday => 'Yesterday';

  @override
  String get settings_color => 'Theme color';

  @override
  String get settings_gradient => 'Gradient theme';

  @override
  String get settings_gradient_desc =>
      'Use a theme-colored gradient background on the player';

  @override
  String get settings_gradient_cover => 'Cover color gradient';

  @override
  String get settings_gradient_cover_desc =>
      'Use the current cover\'s color for the player gradient';

  @override
  String get settings_player_tab => 'Player default tab';

  @override
  String get settings_player_tab_desc => 'Tab shown when opening the player';

  @override
  String get settings_player_tab_artwork => 'Cover';

  @override
  String get settings_player_tab_embedded_lyrics => 'Lyrics';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Full-screen lyrics';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Falls back to the cover for tracks without lyrics';

  @override
  String get lyrics_import => 'Import lyrics file';

  @override
  String get lyrics_edit_hint =>
      'Paste or type lyrics here. LRC timestamps are supported.';

  @override
  String get lyrics_import_success => 'Lyrics imported';

  @override
  String get lyrics_import_failed => 'Couldn\'t import lyrics';

  @override
  String get lyrics_import_too_large => 'Lyrics file is too large';

  @override
  String get lyrics_import_empty => 'No lyrics found in this file';

  @override
  String get lyrics_search_online => 'Search lyrics online';

  @override
  String get lyrics_search_online_searching => 'Searching for lyrics…';

  @override
  String get lyrics_search_online_no_result =>
      'No lyrics found. Try different keywords.';

  @override
  String get lyrics_search_online_failed =>
      'Couldn\'t search for lyrics. Check your connection and try again.';

  @override
  String get lyrics_search_online_select => 'Select matching lyrics';

  @override
  String get lyrics_search_online_applied => 'Lyrics applied';

  @override
  String get lyrics_empty => 'No lyrics for this track yet';

  @override
  String get lyrics_empty_hint => 'No lyrics yet';

  @override
  String get lyrics_empty_import => 'Import lyrics';

  @override
  String get lyrics_download => 'Download lyrics';

  @override
  String get lyrics_download_success => 'Lyrics saved';

  @override
  String get lyrics_download_failed => 'Couldn\'t save lyrics';

  @override
  String get lyrics_delete => 'Delete lyrics';

  @override
  String get lyrics_delete_confirm => 'Delete lyrics for this track?';

  @override
  String get lyrics_show => 'Show lyrics';

  @override
  String get lyrics_hide => 'Exit full-screen lyrics';

  @override
  String get cover_edit => 'Edit cover';

  @override
  String get lyrics_edit => 'Edit lyrics';

  @override
  String get lyrics_edit_export => 'Export lyrics file';

  @override
  String get lyrics_edit_open_file => 'Open lyrics file';

  @override
  String get cover_add => 'Add cover';

  @override
  String get cover_change => 'Change cover';

  @override
  String get cover_remove => 'Remove cover';

  @override
  String get cover_updated => 'Cover updated';

  @override
  String get cover_removed => 'Cover removed';

  @override
  String get cover_failed => 'Couldn\'t set cover';

  @override
  String get cover_too_large => 'Image is too large';

  @override
  String get cover_unsupported => 'This image format isn\'t supported';

  @override
  String get lyrics_font_size => 'Font size';

  @override
  String get lyrics_text_align => 'Text alignment';

  @override
  String get lyrics_text_align_left => 'Left';

  @override
  String get lyrics_text_align_center => 'Center';

  @override
  String get lyrics_text_align_right => 'Right';

  @override
  String get lyrics_scroll_to_current => 'Sync';

  @override
  String get lyrics_auto_align => 'Sync lyrics';

  @override
  String get lyrics_auto_resync => 'Re-sync lyrics';

  @override
  String get lyrics_auto_resync_confirm =>
      'Re-syncing will replace the current lyrics timing. Continue?';

  @override
  String get lyrics_auto_align_compressing => 'Preparing audio…';

  @override
  String get lyrics_auto_align_uploading => 'Uploading audio…';

  @override
  String get lyrics_auto_align_aligning => 'Aligning lyrics…';

  @override
  String get lyrics_auto_align_success => 'Lyrics synced';

  @override
  String get lyrics_auto_align_failed =>
      'Couldn\'t sync lyrics; kept original text';

  @override
  String get lyrics_auto_align_request_success => 'Sync lyrics request sent';

  @override
  String get lyrics_auto_align_request_failed => 'Sync lyrics request failed';

  @override
  String get lyrics_upgrade_required =>
      'This app version is out of date. Please update to the latest version.';

  @override
  String get lyrics_background_busy =>
      'Another song is already being processed. Please try again later.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Please try again later. Currently processing \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Generating lyrics in the background…';

  @override
  String get lyrics_auto_align_running_background =>
      'Aligning lyrics in the background…';

  @override
  String get lyrics_auto_align_need_login => 'Sign in to use auto-sync';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Daily auto-sync limit reached, try tomorrow';

  @override
  String get lyrics_auto_align_no_audio => 'Audio file not found';

  @override
  String get lyrics_auto_align_network => 'Connection problem, try again later';

  @override
  String get lyrics_ai_generate => 'Generate lyrics with AI';

  @override
  String get lyrics_ai_generate_compressing => 'Preparing audio…';

  @override
  String get lyrics_ai_generate_uploading => 'Uploading audio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Generating lyrics…';

  @override
  String get lyrics_ai_generate_success => 'Lyrics generated';

  @override
  String get lyrics_ai_generate_failed => 'Couldn\'t generate lyrics';

  @override
  String get lyrics_ai_generate_request_success =>
      'Generate lyrics request sent';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Generate lyrics request failed';

  @override
  String get lyrics_ai_generate_need_login => 'Sign in to use auto-generate';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Daily auto-generate limit reached, try tomorrow';

  @override
  String get lyrics_ai_generate_no_audio => 'Audio file not found';

  @override
  String get lyrics_ai_generate_network =>
      'Connection problem, try again later';

  @override
  String get lyrics_usage_limit_reached =>
      'Monthly free usage limit reached. Try again next month.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'This audio is about $audioMinutes min, but only $remainingMinutes min of free usage is left this month. Try a shorter track or wait until next month.';
  }

  @override
  String get lyrics_job_busy =>
      'Please wait for the current lyrics task to finish';

  @override
  String get lyrics_job_processing => 'Processing lyrics…';

  @override
  String get lyrics_job_cancelled => 'Lyrics task cancelled';

  @override
  String get playback_load_failed => 'Couldn\'t play this track';

  @override
  String get lyrics_action_running_suffix => ' (Running)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Something went wrong with the request. Please try again.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Couldn\'t download the audio file. Please try again.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'The alignment service is temporarily unavailable. Please try again later.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Couldn\'t align the lyrics with the audio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Couldn\'t recognize lyrics in this track.';

  @override
  String get lyrics_job_error_internal =>
      'Something went wrong. Please try again later.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Lyrics were processed but couldn\'t be saved. Please try again.';

  @override
  String get lyrics_job_error_unknown => 'Couldn\'t process lyrics.';

  @override
  String get tab_playlists => 'Playlists';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Favorites';

  @override
  String get playlist_recently_played => 'History';

  @override
  String get playlist_with_lyrics => 'With lyrics';

  @override
  String get library_songs => 'Songs';

  @override
  String get library_folders => 'Folders';

  @override
  String get library_sort_playlists_title => 'Sort playlists';

  @override
  String get library_sort_folders_title => 'Sort folders';

  @override
  String get library_sort_name => 'Name';

  @override
  String get library_sort_track_count => 'Song count';

  @override
  String get playlist_clear_recently_played => 'Clear history';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Clear all playback history?';

  @override
  String get playlist_new => 'New playlist';

  @override
  String get playlist_name_hint => 'Playlist name';

  @override
  String get playlist_rename => 'Rename';

  @override
  String get playlist_delete => 'Delete playlist';

  @override
  String get playlist_delete_title => 'Delete playlist?';

  @override
  String get playlist_delete_message =>
      'Are you sure you want to delete this playlist?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Delete \"$name\"?';
  }

  @override
  String get playlist_add_to => 'Add to playlist';

  @override
  String get playlist_add_to_favorites => 'Add to Favorites';

  @override
  String get playlist_remove_from_favorites => 'Remove from Favorites';

  @override
  String get playlist_add_tracks => 'Add songs';

  @override
  String get playlist_edit_tracks => 'Edit playlist';

  @override
  String get playlist_all_added => 'All songs are already in this playlist';

  @override
  String get playlist_select_all => 'Select all';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Add $count songs',
      one: 'Add 1 song',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Deselect all';

  @override
  String get playlist_remove_all => 'Remove all';

  @override
  String get playlist_remove_all_confirm =>
      'Remove all listed songs from this playlist?';

  @override
  String get playlist_edit => 'Edit';

  @override
  String playlist_added(String name) {
    return 'Added to \"$name\"';
  }

  @override
  String playlist_removed(String name) {
    return 'Removed from \"$name\"';
  }

  @override
  String get playlist_remove_track => 'Remove from playlist';

  @override
  String get playlist_empty => 'No songs in this playlist yet';

  @override
  String get playlists_empty => 'No playlists yet';

  @override
  String get playlist_search_hint => 'What do you want to listen to?';

  @override
  String get search_tab_field_hint => 'Search songs or lyrics';

  @override
  String get search_tab_hint => 'Search songs on your device or lyrics online';

  @override
  String get search_history => 'Search history';

  @override
  String get search_history_clear => 'Clear search history';

  @override
  String get search_history_clear_confirm =>
      'Are you sure you want to delete all search history?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Search lyrics for “$keyword”';
  }

  @override
  String get playlist_search_no_result => 'No matching songs';

  @override
  String get playlist_play_all => 'Play all';

  @override
  String get music_folder_all => 'All';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count songs',
      one: '1 song',
      zero: 'No songs',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Later';

  @override
  String get update_ready_message => 'Restart to apply the update';

  @override
  String get update_ready_title => 'Update Ready';

  @override
  String get update_restart_action => 'Restart Now';

  @override
  String get update_store_action => 'Update';

  @override
  String get update_store_message =>
      'A new version is available on Google Play';

  @override
  String get update_store_title => 'Update Available';

  @override
  String get output_tasks => 'Tasks';

  @override
  String get output_tasks_empty => 'No tasks in progress';

  @override
  String get output_task_generate => 'Generating';

  @override
  String get output_task_align => 'Syncing';

  @override
  String get output_bookmarks => 'Bookmarks';

  @override
  String get output_bookmarks_empty =>
      'No bookmarks yet. While playing, add one from the More menu';

  @override
  String get bookmark_add => 'Add bookmark';

  @override
  String bookmark_added(String position) {
    return 'Bookmark added at $position';
  }

  @override
  String get bookmark_delete => 'Delete bookmark';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bookmarks',
      one: '1 bookmark',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Note';

  @override
  String get bookmark_track_list => 'Bookmarks in this track';

  @override
  String get bookmark_track_empty => 'No bookmarks in this track yet';

  @override
  String get bookmark_more => 'More bookmarks';
}
