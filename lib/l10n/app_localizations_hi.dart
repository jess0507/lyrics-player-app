// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get app_title => 'लिरिक्स प्लेयर';

  @override
  String get migration_loading_message =>
      'यह अपडेट के बाद केवल एक बार होता है। कृपया ऐप खुला रखें।';

  @override
  String get music_library_refresh_title => 'संगीत लाइब्रेरी रीफ़्रेश करें';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'संगीत';

  @override
  String get tab_player => 'प्लेयर';

  @override
  String get tab_profile => 'प्रोफ़ाइल';

  @override
  String get tab_more => 'अधिक';

  @override
  String get tab_tools => 'टूल';

  @override
  String get tools_lyrics => 'बोल बनाएं';

  @override
  String get tools_lyrics_desc => 'बोल बनाएँ या इंपोर्ट करें';

  @override
  String get tools_lyrics_view_edit => 'बोल देखें / संपादित करें';

  @override
  String get tools_lyrics_edit_desc => 'बोल खुद लिखें या सुधारें';

  @override
  String get tools_cover_desc => 'अपना कवर सेट करें';

  @override
  String get tools_select_audio => 'ऑडियो चुनें';

  @override
  String get tools_pick_from_files => 'फ़ाइलों से चुनें';

  @override
  String get tools_file_imported => 'संगीत लाइब्रेरी में जोड़ा गया';

  @override
  String get tools_file_import_failed =>
      'इस फ़ाइल को संगीत लाइब्रेरी में आयात नहीं किया जा सका।';

  @override
  String get tools_all_audios => 'सभी ऑडियो';

  @override
  String get tools_sort_by => 'इसके अनुसार क्रमबद्ध करें';

  @override
  String get tools_sort_custom => 'प्लेलिस्ट क्रम';

  @override
  String get tools_sort_time_added => 'जोड़ने का समय';

  @override
  String get tools_sort_name => 'ऑडियो नाम';

  @override
  String get tools_sort_duration => 'अवधि';

  @override
  String get tools_sort_size => 'आकार';

  @override
  String get tools_sort_play_count => 'प्ले की संख्या';

  @override
  String get tools_sort_last_played => 'हाल ही में चलाया गया';

  @override
  String get tools_sort_new_to_old => 'नए से पुराने';

  @override
  String get tools_sort_old_to_new => 'पुराने से नए';

  @override
  String get tools_sort_a_to_z => 'A से Z';

  @override
  String get tools_sort_z_to_a => 'Z से A';

  @override
  String get tools_sort_large_to_small => 'बड़े से छोटे';

  @override
  String get tools_sort_small_to_large => 'छोटे से बड़े';

  @override
  String get tools_sort_most_to_least => 'सबसे ज़्यादा से सबसे कम';

  @override
  String get tools_sort_least_to_most => 'सबसे कम से सबसे ज़्यादा';

  @override
  String get tools_lyrics_preview => 'बोल का पूर्वावलोकन';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'चरण $current/$total';
  }

  @override
  String get profile_account => 'खाता';

  @override
  String get backup_link => 'Google Drive लिंक करें';

  @override
  String get backup_unlink => 'लिंक हटाएँ';

  @override
  String get backup_relink => 'फिर से लिंक करें';

  @override
  String get backup_not_linked => 'लिंक नहीं है';

  @override
  String get backup_busy => 'सिंक चल रहा है। कृपया थोड़ी देर प्रतीक्षा करें।';

  @override
  String backup_linked_as(String email) {
    return '$email के रूप में लिंक किया गया';
  }

  @override
  String get backup_needs_relink =>
      'अनुमति समाप्त हो गई है। कृपया Google Drive फिर से लिंक करें।';

  @override
  String get backup_link_failed => 'लिंक नहीं हो सका। कृपया फिर से कोशिश करें।';

  @override
  String get backup_unlink_confirm =>
      'लिंक हटाने के बाद बैकअप रुक जाएगा। Google Drive पर मौजूद बैकअप फ़ाइलें बनी रहेंगी।';

  @override
  String get backup_cloud_found_title => 'बैकअप डेटा चुनें';

  @override
  String get backup_cloud_found_message =>
      'क्लाउड पर पहले से एक बैकअप मौजूद है। चुनें कि क्लाउड डेटा का उपयोग करना है या इस डिवाइस का डेटा रखना है।';

  @override
  String get backup_cloud_found_more => 'अधिक';

  @override
  String get backup_cloud_found_includes => 'बैकअप में शामिल है:';

  @override
  String get backup_item_settings => 'सेटिंग';

  @override
  String get backup_item_playlists => 'प्लेलिस्ट';

  @override
  String get backup_item_statistics => 'सुनने के आँकड़े';

  @override
  String get backup_item_lyrics => 'लिरिक्स';

  @override
  String get backup_use_cloud => 'बैकअप का उपयोग करें';

  @override
  String get backup_keep_local => 'इस डिवाइस का डेटा रखें';

  @override
  String get backup_last_backed_up => 'पिछला बैकअप';

  @override
  String get backup_never_backed_up => 'अभी तक सिंक नहीं हुआ';

  @override
  String get backup_sync_now => 'अभी सिंक करें';

  @override
  String get backup_description =>
      'बैकअप में सेटिंग, प्लेलिस्ट, सुनने के आँकड़े और बोल शामिल हैं। संगीत फ़ाइलें अपलोड नहीं होतीं। बैकअप आपके अपने Google Drive के ऐप डेटा क्षेत्र में रखा जाता है; आप इसे Google Drive सेटिंग → ऐप्स प्रबंधित करें में देख या हटा सकते हैं।';

  @override
  String get backup_done => 'क्लाउड पर सिंक हो गया';

  @override
  String get backup_restored => 'इस डिवाइस पर सिंक हो गया';

  @override
  String get backup_failed =>
      'सिंक नहीं हो सका। कृपया अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get backup_drive_full =>
      'आपका Google Drive भर गया है। जगह खाली करके फिर से कोशिश करें।';

  @override
  String get profile_statistics => 'आँकड़े';

  @override
  String get profile_settings => 'सेटिंग्स';

  @override
  String get profile_about => 'परिचय';

  @override
  String get profile_reset => 'रीसेट करें';

  @override
  String get profile_reset_title => 'ऐप रीसेट करें?';

  @override
  String get profile_reset_message =>
      'केवल ऐप डेटा रीसेट होगा। इस डिवाइस की मीडिया फ़ाइलें नहीं हटाई जाएँगी।';

  @override
  String get profile_feedback => 'प्रतिक्रिया';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'कोई मेल ऐप नहीं मिला। कृपया सीधे $email पर ईमेल करें।';
  }

  @override
  String get player_play => 'चलाएँ';

  @override
  String get player_pause => 'रोकें';

  @override
  String get player_next => 'अगला';

  @override
  String get player_previous => 'पिछला';

  @override
  String get player_shuffle => 'शफ़ल';

  @override
  String get player_loop => 'दोहराएँ';

  @override
  String get player_share => 'साझा करें';

  @override
  String get player_mode_sequential => 'क्रमवार';

  @override
  String get player_mode_repeat_one => 'एक बार दोहराएँ';

  @override
  String player_forward(int seconds) {
    return '$seconds सेकंड आगे';
  }

  @override
  String player_rewind(int seconds) {
    return '$seconds सेकंड पीछे';
  }

  @override
  String get player_speed => 'प्लेबैक गति';

  @override
  String get player_seek_step => 'स्किप अंतराल';

  @override
  String get common_reset => 'रीसेट';

  @override
  String get player_nothing_playing => 'कुछ भी नहीं चल रहा';

  @override
  String get music_search => 'खोजें';

  @override
  String get music_empty =>
      'अभी कोई संगीत नहीं है। कृपया डिवाइस से गाने फिर से लोड करें।';

  @override
  String get music_remove => 'हटाएँ';

  @override
  String get music_rescan => 'फिर से स्कैन करें';

  @override
  String get music_track_info => 'ट्रैक जानकारी';

  @override
  String get track_info_artist => 'कलाकार';

  @override
  String get track_info_duration => 'अवधि';

  @override
  String get track_info_location => 'स्थान';

  @override
  String get common_unknown => 'अज्ञात';

  @override
  String get permission_title => 'स्टोरेज अनुमति आवश्यक है';

  @override
  String get permission_message =>
      'स्थानीय संगीत को स्कैन और चलाने के लिए हमें आपकी ऑडियो फ़ाइलों तक पहुँच की आवश्यकता है।';

  @override
  String get permission_allow => 'अनुमति दें';

  @override
  String get permission_deny => 'अभी नहीं';

  @override
  String get permission_open_settings => 'सेटिंग्स खोलें';

  @override
  String get settings_language => 'भाषा';

  @override
  String get settings_language_system => 'सिस्टम डिफ़ॉल्ट';

  @override
  String get settings_theme => 'थीम';

  @override
  String get settings_theme_system => 'सिस्टम';

  @override
  String get settings_theme_light => 'लाइट';

  @override
  String get settings_theme_dark => 'डार्क';

  @override
  String get statistics_total_time => 'कुल सुनने का समय';

  @override
  String get statistics_play_count => 'कुल प्ले';

  @override
  String get statistics_top_tracks => 'सबसे ज़्यादा चलाए गए';

  @override
  String get statistics_empty => 'अभी कोई आँकड़े नहीं';

  @override
  String get statistics_reset => 'आँकड़े रीसेट करें';

  @override
  String get statistics_reset_title => 'आँकड़े रीसेट करें?';

  @override
  String get statistics_reset_message =>
      'इस डिवाइस पर सुनने के सभी आँकड़े हटा दिए जाएँगे। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get statistics_reset_message_cloud =>
      'इस डिवाइस और आपके क्लाउड बैकअप पर सुनने के सभी आँकड़े हटा दिए जाएँगे। इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get statistics_reset_confirm => 'रीसेट करें';

  @override
  String get statistics_chart_title => 'सुनने का समय';

  @override
  String get statistics_chart_week => 'सप्ताह';

  @override
  String get statistics_chart_month => 'महीना';

  @override
  String get statistics_chart_year => 'वर्ष';

  @override
  String get about_version => 'संस्करण';

  @override
  String get about_developer => 'डेवलपर';

  @override
  String get about_licenses => 'ओपन सोर्स लाइसेंस';

  @override
  String get about_privacy => 'गोपनीयता नीति';

  @override
  String get about_open_source => 'ओपन सोर्स पैकेज';

  @override
  String get account_guest => 'अतिथि';

  @override
  String get account_signed_out_message =>
      'अपने डेटा को डिवाइसों में सिंक करने के लिए साइन इन करें।';

  @override
  String get account_email => 'ईमेल';

  @override
  String get account_password => 'पासवर्ड';

  @override
  String get account_sign_in => 'साइन इन';

  @override
  String get account_sign_up => 'साइन अप';

  @override
  String get account_sign_in_google => 'Google से साइन इन करें';

  @override
  String get account_sign_in_facebook => 'Facebook से साइन इन करें';

  @override
  String get account_method_email => 'ईमेल से साइन इन करें';

  @override
  String get account_method_phone => 'फ़ोन से साइन इन करें';

  @override
  String get account_phone => 'फ़ोन नंबर';

  @override
  String get account_send_code => 'कोड भेजें';

  @override
  String get account_sms_code => 'सत्यापन कोड';

  @override
  String get account_verify_code => 'सत्यापित करें और साइन इन करें';

  @override
  String get account_code_sent =>
      'हमने आपको SMS द्वारा एक सत्यापन कोड भेजा है।';

  @override
  String get account_continue_guest => 'अतिथि के रूप में जारी रखें';

  @override
  String get account_sign_out => 'साइन आउट';

  @override
  String get account_delete => 'खाता हटाएँ';

  @override
  String get account_delete_confirm =>
      'क्या आप वाकई अपना खाता हटाना चाहते हैं? इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get account_delete_data => 'खाता डेटा हटाएँ';

  @override
  String get account_delete_data_confirm =>
      'अपना खाता रखते हुए सभी क्लाउड डेटा हटाएँ? इसे पूर्ववत नहीं किया जा सकता।';

  @override
  String get account_delete_data_done => 'आपका खाता डेटा हटा दिया गया है।';

  @override
  String get account_forgot_password => 'पासवर्ड भूल गए?';

  @override
  String get account_reset_sent => 'पासवर्ड रीसेट ईमेल भेजा गया';

  @override
  String get account_anonymous => 'अनाम खाता';

  @override
  String get account_unavailable =>
      'खाता सुविधाएँ अस्थायी रूप से अनुपलब्ध हैं।';

  @override
  String get account_sign_in_failed =>
      'साइन इन विफल रहा। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get account_sign_up_failed =>
      'साइन अप विफल रहा। कृपया पुनः प्रयास करें।';

  @override
  String get account_sign_in_success => 'साइन इन हो गया';

  @override
  String get account_invalid_credentials => 'खाता या पासवर्ड गलत है';

  @override
  String get account_signed_out => 'साइन आउट हो गया';

  @override
  String get account_sign_out_failed =>
      'साइन आउट विफल रहा। कृपया बाद में फिर से प्रयास करें।';

  @override
  String get account_operation_failed =>
      'कार्रवाई विफल रही। कृपया बाद में पुनः प्रयास करें।';

  @override
  String get common_cancel => 'रद्द करें';

  @override
  String get common_confirm => 'पुष्टि करें';

  @override
  String get common_ok => 'ठीक है';

  @override
  String get common_delete => 'हटाएँ';

  @override
  String get common_save => 'सहेजें';

  @override
  String get common_undo => 'पूर्ववत करें';

  @override
  String get common_redo => 'फिर से करें';

  @override
  String get common_retry => 'पुनः प्रयास करें';

  @override
  String get common_network_offline =>
      'कृपया अपना नेटवर्क कनेक्शन जाँचें और फिर से प्रयास करें।';

  @override
  String get common_today => 'आज';

  @override
  String get common_yesterday => 'कल';

  @override
  String get settings_color => 'थीम रंग';

  @override
  String get settings_gradient => 'ग्रेडिएंट थीम';

  @override
  String get settings_gradient_desc =>
      'प्लेयर में थीम-रंग वाली ग्रेडिएंट पृष्ठभूमि का उपयोग करें';

  @override
  String get settings_gradient_cover => 'कवर रंग ग्रेडिएंट';

  @override
  String get settings_gradient_cover_desc =>
      'प्लेयर ग्रेडिएंट के लिए वर्तमान कवर के रंग का उपयोग करें';

  @override
  String get settings_player_tab => 'प्लेयर का डिफ़ॉल्ट टैब';

  @override
  String get settings_player_tab_desc => 'प्लेयर खोलने पर दिखने वाला टैब';

  @override
  String get settings_player_tab_artwork => 'कवर';

  @override
  String get settings_player_tab_embedded_lyrics => 'गीत';

  @override
  String get settings_player_tab_full_screen_lyrics => 'पूर्ण-स्क्रीन गीत';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'बिना गीत वाले ट्रैक में कवर दिखेगा';

  @override
  String get lyrics_import => 'बोल फ़ाइल आयात करें';

  @override
  String get lyrics_edit_hint =>
      'यहाँ बोल पेस्ट करें या लिखें। LRC टाइमस्टैम्प समर्थित हैं।';

  @override
  String get lyrics_import_success => 'बोल आयात किए गए';

  @override
  String get lyrics_import_failed => 'बोल आयात नहीं किए जा सके';

  @override
  String get lyrics_import_too_large => 'बोल फ़ाइल बहुत बड़ी है';

  @override
  String get lyrics_import_empty => 'इस फ़ाइल में कोई बोल नहीं मिला';

  @override
  String get lyrics_search_online => 'ऑनलाइन बोल खोजें';

  @override
  String get lyrics_search_online_searching => 'बोल खोजे जा रहे हैं…';

  @override
  String get lyrics_search_online_no_result =>
      'बोल नहीं मिले। अन्य कीवर्ड आज़माएँ।';

  @override
  String get lyrics_search_online_failed =>
      'बोल खोजे नहीं जा सके। अपना कनेक्शन जाँचें और फिर से कोशिश करें।';

  @override
  String get lyrics_search_online_select => 'मिलते-जुलते बोल चुनें';

  @override
  String get lyrics_search_online_applied => 'बोल लागू किए गए';

  @override
  String get lyrics_empty => 'इस ट्रैक के लिए अभी कोई बोल नहीं';

  @override
  String get lyrics_empty_hint => 'अभी कोई बोल नहीं';

  @override
  String get lyrics_empty_import => 'बोल आयात करें';

  @override
  String get lyrics_download => 'बोल डाउनलोड करें';

  @override
  String get lyrics_download_success => 'बोल सहेजे गए';

  @override
  String get lyrics_download_failed => 'बोल सहेजे नहीं जा सके';

  @override
  String get lyrics_delete => 'बोल हटाएँ';

  @override
  String get lyrics_delete_confirm => 'इस ट्रैक के बोल हटाएँ?';

  @override
  String get lyrics_show => 'बोल दिखाएँ';

  @override
  String get lyrics_hide => 'फ़ुल-स्क्रीन लिरिक्स से बाहर निकलें';

  @override
  String get cover_edit => 'कवर संपादित करें';

  @override
  String get lyrics_edit => 'बोल संपादित करें';

  @override
  String get lyrics_edit_export => 'लिरिक्स फ़ाइल एक्सपोर्ट करें';

  @override
  String get lyrics_edit_open_file => 'लिरिक्स फ़ाइल खोलें';

  @override
  String get cover_add => 'कवर जोड़ें';

  @override
  String get cover_change => 'कवर बदलें';

  @override
  String get cover_remove => 'कवर हटाएं';

  @override
  String get cover_updated => 'कवर अपडेट किया गया';

  @override
  String get cover_removed => 'कवर हटाया गया';

  @override
  String get cover_failed => 'कवर सेट नहीं हो सका';

  @override
  String get cover_too_large => 'छवि बहुत बड़ी है';

  @override
  String get cover_unsupported => 'यह इमेज फ़ॉर्मैट समर्थित नहीं है';

  @override
  String get lyrics_font_size => 'फ़ॉन्ट आकार';

  @override
  String get lyrics_text_align => 'टेक्स्ट संरेखण';

  @override
  String get lyrics_text_align_left => 'बाएँ';

  @override
  String get lyrics_text_align_center => 'मध्य';

  @override
  String get lyrics_text_align_right => 'दाएँ';

  @override
  String get lyrics_scroll_to_current => 'सिंक करें';

  @override
  String get lyrics_auto_align => 'बोल सिंक करें';

  @override
  String get lyrics_auto_resync => 'बोल फिर से सिंक करें';

  @override
  String get lyrics_auto_resync_confirm =>
      'फिर से सिंक करने पर बोल की मौजूदा टाइमिंग बदल जाएगी। जारी रखें?';

  @override
  String get lyrics_auto_align_compressing => 'ऑडियो तैयार किया जा रहा है…';

  @override
  String get lyrics_auto_align_uploading => 'ऑडियो अपलोड हो रहा है…';

  @override
  String get lyrics_auto_align_aligning => 'बोल संरेखित किए जा रहे हैं…';

  @override
  String get lyrics_auto_align_success => 'बोल सिंक हो गए';

  @override
  String get lyrics_auto_align_failed =>
      'बोल सिंक नहीं हो सके; मूल टेक्स्ट रखा गया';

  @override
  String get lyrics_auto_align_request_success =>
      'बोल सिंक करने का अनुरोध भेजा गया';

  @override
  String get lyrics_auto_align_request_failed =>
      'बोल सिंक करने का अनुरोध भेजने में विफल';

  @override
  String get lyrics_upgrade_required =>
      'ऐप का यह वर्शन पुराना है। कृपया नवीनतम वर्शन पर अपडेट करें।';

  @override
  String get lyrics_background_busy =>
      'दूसरा गाना पहले से प्रोसेस हो रहा है। कृपया बाद में फिर से कोशिश करें।';

  @override
  String lyrics_background_busy_named(String title) {
    return 'कृपया बाद में फिर से कोशिश करें। अभी प्रोसेस हो रहा है: \"$title\"';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'बैकग्राउंड में लिरिक्स बनाए जा रहे हैं…';

  @override
  String get lyrics_auto_align_running_background =>
      'बैकग्राउंड में लिरिक्स संरेखित किए जा रहे हैं…';

  @override
  String get lyrics_auto_align_need_login =>
      'स्वतः सिंक उपयोग करने के लिए साइन इन करें';

  @override
  String get lyrics_auto_align_rate_limited =>
      'आज की सिंक सीमा पूरी हो गई, कल पुनः प्रयास करें';

  @override
  String get lyrics_auto_align_no_audio => 'ऑडियो फ़ाइल नहीं मिली';

  @override
  String get lyrics_auto_align_network =>
      'कनेक्शन समस्या, बाद में पुनः प्रयास करें';

  @override
  String get lyrics_ai_generate => 'AI से बोल बनाएं';

  @override
  String get lyrics_ai_generate_compressing => 'ऑडियो तैयार हो रहा है…';

  @override
  String get lyrics_ai_generate_uploading => 'ऑडियो अपलोड हो रहा है…';

  @override
  String get lyrics_ai_generate_transcribing => 'बोल बन रहे हैं…';

  @override
  String get lyrics_ai_generate_success => 'बोल बन गए';

  @override
  String get lyrics_ai_generate_failed => 'बोल नहीं बन सके';

  @override
  String get lyrics_ai_generate_request_success =>
      'बोल बनाने का अनुरोध भेजा गया';

  @override
  String get lyrics_ai_generate_request_failed =>
      'बोल बनाने का अनुरोध भेजने में विफल';

  @override
  String get lyrics_ai_generate_need_login =>
      'स्वतः निर्माण उपयोग करने के लिए साइन इन करें';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'आज की निर्माण सीमा पूरी हो गई, कल पुनः प्रयास करें';

  @override
  String get lyrics_ai_generate_no_audio => 'ऑडियो फ़ाइल नहीं मिली';

  @override
  String get lyrics_ai_generate_network =>
      'कनेक्शन समस्या, बाद में पुनः प्रयास करें';

  @override
  String get lyrics_usage_limit_reached =>
      'इस महीने की मुफ़्त उपयोग सीमा पूरी हो गई है। अगले महीने पुनः प्रयास करें।';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'यह ऑडियो लगभग $audioMinutes मिनट का है, लेकिन इस महीने केवल $remainingMinutes मिनट का मुफ़्त उपयोग बचा है। छोटा ट्रैक आज़माएँ या अगले महीने पुनः प्रयास करें।';
  }

  @override
  String get lyrics_job_busy =>
      'कृपया वर्तमान बोल कार्य पूरा होने तक प्रतीक्षा करें';

  @override
  String get lyrics_job_processing => 'बोल प्रोसेस हो रहे हैं…';

  @override
  String get lyrics_job_cancelled => 'बोल कार्य रद्द किया गया';

  @override
  String get playback_load_failed => 'यह गाना नहीं चलाया जा सका';

  @override
  String get lyrics_action_running_suffix => ' (चल रहा है)';

  @override
  String get lyrics_job_error_invalid_request =>
      'अनुरोध में कुछ गड़बड़ी हुई। कृपया फिर से कोशिश करें।';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'ऑडियो फ़ाइल डाउनलोड नहीं हो सकी। कृपया फिर से कोशिश करें।';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'सिंक सेवा अस्थायी रूप से अनुपलब्ध है। कृपया बाद में फिर से कोशिश करें।';

  @override
  String get lyrics_job_error_alignment_failed =>
      'बोल को ऑडियो के साथ सिंक नहीं किया जा सका।';

  @override
  String get lyrics_job_error_transcription_failed =>
      'इस गाने के बोल पहचाने नहीं जा सके।';

  @override
  String get lyrics_job_error_internal =>
      'कुछ गड़बड़ी हुई। कृपया बाद में फिर से कोशिश करें।';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'बोल प्रोसेस हो गए, लेकिन सेव नहीं हो सके। कृपया फिर से कोशिश करें।';

  @override
  String get lyrics_job_error_unknown => 'बोल प्रोसेस नहीं हो सके।';

  @override
  String get tab_playlists => 'प्लेलिस्ट';

  @override
  String get tab_library => 'ऑडियो';

  @override
  String get playlist_favorites => 'पसंदीदा';

  @override
  String get playlist_recently_played => 'इतिहास';

  @override
  String get playlist_with_lyrics => 'लिरिक्स के साथ';

  @override
  String get library_songs => 'गाने';

  @override
  String get library_folders => 'फ़ोल्डर';

  @override
  String get library_sort_playlists_title => 'प्लेलिस्ट क्रमबद्ध करें';

  @override
  String get library_sort_folders_title => 'फ़ोल्डर क्रमबद्ध करें';

  @override
  String get library_sort_name => 'नाम';

  @override
  String get library_sort_track_count => 'गानों की संख्या';

  @override
  String get playlist_clear_recently_played => 'इतिहास साफ़ करें';

  @override
  String get playlist_clear_recently_played_confirm =>
      'क्या सारा प्लेबैक इतिहास साफ़ करें?';

  @override
  String get playlist_new => 'नई प्लेलिस्ट';

  @override
  String get playlist_name_hint => 'प्लेलिस्ट का नाम';

  @override
  String get playlist_rename => 'नाम बदलें';

  @override
  String get playlist_delete => 'प्लेलिस्ट हटाएं';

  @override
  String get playlist_delete_title => 'प्लेलिस्ट हटाएं?';

  @override
  String get playlist_delete_message =>
      'क्या आप वाकई इस प्लेलिस्ट को हटाना चाहते हैं?';

  @override
  String playlist_delete_confirm(String name) {
    return '\"$name\" हटाएं?';
  }

  @override
  String get playlist_add_to => 'प्लेलिस्ट में जोड़ें';

  @override
  String get playlist_add_to_favorites => 'पसंदीदा में जोड़ें';

  @override
  String get playlist_remove_from_favorites => 'पसंदीदा से हटाएं';

  @override
  String get playlist_add_tracks => 'गाने जोड़ें';

  @override
  String get playlist_edit_tracks => 'प्लेलिस्ट संपादित करें';

  @override
  String get playlist_all_added => 'सभी गाने पहले से ही इस प्लेलिस्ट में हैं';

  @override
  String get playlist_select_all => 'सभी चुनें';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गाने जोड़ें',
      one: '1 गाना जोड़ें',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'सभी का चयन हटाएं';

  @override
  String get playlist_remove_all => 'सभी हटाएं';

  @override
  String get playlist_remove_all_confirm =>
      'इस प्लेलिस्ट से दिखाए गए सभी गाने हटाएं?';

  @override
  String get playlist_edit => 'संपादित करें';

  @override
  String playlist_added(String name) {
    return '\"$name\" में जोड़ा गया';
  }

  @override
  String playlist_removed(String name) {
    return '\"$name\" से हटाया गया';
  }

  @override
  String get playlist_remove_track => 'प्लेलिस्ट से हटाएं';

  @override
  String get playlist_empty => 'इस प्लेलिस्ट में अभी कोई गाना नहीं है';

  @override
  String get playlists_empty => 'अभी कोई प्लेलिस्ट नहीं है';

  @override
  String get playlist_search_hint => 'आप क्या सुनना चाहते हैं?';

  @override
  String get search_tab_field_hint => 'गाने या लिरिक्स खोजें';

  @override
  String get search_tab_hint => 'डिवाइस के गाने या ऑनलाइन लिरिक्स खोजें';

  @override
  String get search_history => 'खोज इतिहास';

  @override
  String get search_history_clear => 'खोज इतिहास मिटाएँ';

  @override
  String get search_history_clear_confirm =>
      'क्या आप वाकई पूरा खोज इतिहास हटाना चाहते हैं?';

  @override
  String search_lyrics_for(String keyword) {
    return '“$keyword” के लिरिक्स खोजें';
  }

  @override
  String get playlist_search_no_result => 'कोई मेल खाता गाना नहीं मिला';

  @override
  String get playlist_play_all => 'सभी चलाएं';

  @override
  String get music_folder_all => 'सभी';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count गाने',
      one: '1 गाना',
      zero: 'कोई गाना नहीं',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'बाद में';

  @override
  String get update_ready_message => 'अपडेट लागू करने के लिए पुनः आरंभ करें';

  @override
  String get update_ready_title => 'अपडेट तैयार है';

  @override
  String get update_restart_action => 'अभी पुनः आरंभ करें';

  @override
  String get update_store_action => 'अपडेट करें';

  @override
  String get update_store_message => 'Google Play पर नया संस्करण उपलब्ध है';

  @override
  String get update_store_title => 'अपडेट उपलब्ध है';

  @override
  String get output_tasks => 'कार्य';

  @override
  String get output_tasks_empty => 'कोई कार्य प्रगति में नहीं है';

  @override
  String get output_task_generate => 'बन रहे हैं';

  @override
  String get output_task_align => 'सिंक हो रहे हैं';

  @override
  String get output_bookmarks => 'बुकमार्क';

  @override
  String get output_bookmarks_empty =>
      'अभी कोई बुकमार्क नहीं है। चलाते समय \'और\' मेनू से जोड़ें';

  @override
  String get bookmark_add => 'बुकमार्क जोड़ें';

  @override
  String bookmark_added(String position) {
    return '$position पर बुकमार्क जोड़ा गया';
  }

  @override
  String get bookmark_delete => 'बुकमार्क हटाएँ';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बुकमार्क',
      one: '1 बुकमार्क',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'नोट';

  @override
  String get bookmark_track_list => 'इस ट्रैक के बुकमार्क';

  @override
  String get bookmark_track_empty => 'इस ट्रैक में अभी कोई बुकमार्क नहीं है';

  @override
  String get bookmark_more => 'और बुकमार्क';
}
