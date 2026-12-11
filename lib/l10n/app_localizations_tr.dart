// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get app_title => 'Şarkı Sözü Oynatıcı';

  @override
  String get migration_loading_message =>
      'Bu, güncellemeden sonra yalnızca bir kez yapılır. Lütfen uygulamayı kapatma.';

  @override
  String get music_library_refresh_title => 'Müzik kitaplığını yenile';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Müzik';

  @override
  String get tab_player => 'Oynatıcı';

  @override
  String get tab_profile => 'Profil';

  @override
  String get tab_more => 'Daha Fazla';

  @override
  String get tab_tools => 'Araçlar';

  @override
  String get tools_lyrics => 'Şarkı sözü oluştur';

  @override
  String get tools_lyrics_desc => 'Şarkı sözü oluştur veya içe aktar';

  @override
  String get tools_lyrics_view_edit => 'Şarkı sözlerini görüntüle / düzenle';

  @override
  String get tools_lyrics_edit_desc => 'Sözleri elle yaz veya düzelt';

  @override
  String get tools_cover_desc => 'Özel kapak ayarla';

  @override
  String get tools_select_audio => 'Ses seç';

  @override
  String get tools_pick_from_files => 'Dosyalardan seç';

  @override
  String get tools_file_imported => 'Müzik kitaplığınıza eklendi';

  @override
  String get tools_file_import_failed =>
      'Bu dosya müzik kitaplığınıza aktarılamadı.';

  @override
  String get tools_all_audios => 'Tüm sesler';

  @override
  String get tools_sort_by => 'Sırala';

  @override
  String get tools_sort_custom => 'Çalma listesi sırası';

  @override
  String get tools_sort_time_added => 'Eklenme zamanı';

  @override
  String get tools_sort_name => 'Ses adı';

  @override
  String get tools_sort_duration => 'Süre';

  @override
  String get tools_sort_size => 'Boyut';

  @override
  String get tools_sort_play_count => 'Çalma sayısı';

  @override
  String get tools_sort_last_played => 'Son çalınanlar';

  @override
  String get tools_sort_new_to_old => 'Yeniden eskiye';

  @override
  String get tools_sort_old_to_new => 'Eskiden yeniye';

  @override
  String get tools_sort_a_to_z => 'A\'dan Z\'ye';

  @override
  String get tools_sort_z_to_a => 'Z\'den A\'ya';

  @override
  String get tools_sort_large_to_small => 'Büyükten küçüğe';

  @override
  String get tools_sort_small_to_large => 'Küçükten büyüğe';

  @override
  String get tools_sort_most_to_least => 'Çoktan aza';

  @override
  String get tools_sort_least_to_most => 'Azdan çoğa';

  @override
  String get tools_lyrics_preview => 'Şarkı sözü önizlemesi';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Adım $current/$total';
  }

  @override
  String get profile_account => 'Hesap';

  @override
  String get backup_link => 'Google Drive\'ı bağla';

  @override
  String get backup_unlink => 'Bağlantıyı kaldır';

  @override
  String get backup_relink => 'Yeniden bağla';

  @override
  String get backup_not_linked => 'Bağlı değil';

  @override
  String get backup_busy => 'Eşitleme devam ediyor. Lütfen biraz bekleyin.';

  @override
  String backup_linked_as(String email) {
    return '$email olarak bağlı';
  }

  @override
  String get backup_needs_relink =>
      'Yetkilendirme süresi doldu. Lütfen Google Drive\'ı yeniden bağlayın.';

  @override
  String get backup_link_failed =>
      'Bağlantı başarısız oldu. Lütfen tekrar deneyin.';

  @override
  String get backup_unlink_confirm =>
      'Bağlantı kaldırıldıktan sonra yedekleme durur. Google Drive\'daki yedek dosyaları korunur.';

  @override
  String get backup_cloud_found_title => 'Yedek verisini seçin';

  @override
  String get backup_cloud_found_message =>
      'Bulutta zaten bir yedek var. Bulut verisini kullanmayı veya bu cihazın verilerini korumayı seçin.';

  @override
  String get backup_cloud_found_more => 'Daha fazla';

  @override
  String get backup_cloud_found_includes => 'Yedek şunları içerir:';

  @override
  String get backup_item_settings => 'Ayarlar';

  @override
  String get backup_item_playlists => 'Çalma listeleri';

  @override
  String get backup_item_statistics => 'Dinleme istatistikleri';

  @override
  String get backup_item_lyrics => 'Şarkı sözleri';

  @override
  String get backup_use_cloud => 'Yedeği kullan';

  @override
  String get backup_keep_local => 'Cihaz verilerini koru';

  @override
  String get backup_last_backed_up => 'Son yedekleme';

  @override
  String get backup_never_backed_up => 'Henüz eşitlenmedi';

  @override
  String get backup_sync_now => 'Şimdi eşitle';

  @override
  String get backup_description =>
      'Yedek; ayarları, çalma listelerini, dinleme istatistiklerini ve şarkı sözlerini içerir. Müzik dosyaları yüklenmez. Yedekler kendi Google Drive\'ınızın uygulama verileri alanında saklanır; Google Drive ayarları → Uygulamaları yönet bölümünden görüntüleyebilir veya silebilirsiniz.';

  @override
  String get backup_done => 'Buluta eşitlendi';

  @override
  String get backup_restored => 'Bu cihaza eşitlendi';

  @override
  String get backup_failed =>
      'Eşitleme başarısız oldu. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get backup_drive_full =>
      'Google Drive\'ınız dolu. Yer açıp tekrar deneyin.';

  @override
  String get profile_statistics => 'İstatistikler';

  @override
  String get profile_settings => 'Ayarlar';

  @override
  String get profile_about => 'Hakkında';

  @override
  String get profile_reset => 'Sıfırla';

  @override
  String get profile_reset_title => 'Uygulama sıfırlansın mı?';

  @override
  String get profile_reset_message =>
      'Yalnızca uygulama verileri sıfırlanır. Bu cihazdaki medya dosyaları silinmez.';

  @override
  String get profile_feedback => 'Geri bildirim';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Posta uygulaması bulunamadı. Lütfen doğrudan $email adresine yazın.';
  }

  @override
  String get player_play => 'Oynat';

  @override
  String get player_pause => 'Duraklat';

  @override
  String get player_next => 'Sonraki';

  @override
  String get player_previous => 'Önceki';

  @override
  String get player_shuffle => 'Karışık';

  @override
  String get player_loop => 'Tekrarla';

  @override
  String get player_share => 'Paylaş';

  @override
  String get player_mode_sequential => 'Sırayla';

  @override
  String get player_mode_repeat_one => 'Tekli tekrar';

  @override
  String player_forward(int seconds) {
    return '${seconds}sn ileri';
  }

  @override
  String player_rewind(int seconds) {
    return '${seconds}sn geri';
  }

  @override
  String get player_speed => 'Oynatma hızı';

  @override
  String get player_seek_step => 'Atlama aralığı';

  @override
  String get common_reset => 'Sıfırla';

  @override
  String get player_nothing_playing => 'Çalan bir şey yok';

  @override
  String get music_search => 'Ara';

  @override
  String get music_empty =>
      'Henüz müzik yok. Lütfen cihazınızdaki şarkıları yeniden yükleyin.';

  @override
  String get music_remove => 'Kaldır';

  @override
  String get music_rescan => 'Yeniden tara';

  @override
  String get music_track_info => 'Parça bilgisi';

  @override
  String get track_info_artist => 'Sanatçı';

  @override
  String get track_info_duration => 'Süre';

  @override
  String get track_info_location => 'Konum';

  @override
  String get common_unknown => 'Bilinmiyor';

  @override
  String get permission_title => 'Depolama izni gerekli';

  @override
  String get permission_message =>
      'Yerel müzikleri taramak ve çalmak için ses dosyalarınıza erişmemiz gerekiyor.';

  @override
  String get permission_allow => 'İzin ver';

  @override
  String get permission_deny => 'Şimdi değil';

  @override
  String get permission_open_settings => 'Ayarları aç';

  @override
  String get settings_language => 'Dil';

  @override
  String get settings_language_system => 'Sistem varsayılanı';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_theme_system => 'Sistem';

  @override
  String get settings_theme_light => 'Açık';

  @override
  String get settings_theme_dark => 'Koyu';

  @override
  String get statistics_total_time => 'Toplam dinleme süresi';

  @override
  String get statistics_play_count => 'Toplam çalma';

  @override
  String get statistics_top_tracks => 'En çok çalınanlar';

  @override
  String get statistics_empty => 'Henüz istatistik yok';

  @override
  String get statistics_reset => 'İstatistikleri sıfırla';

  @override
  String get statistics_reset_title => 'İstatistikler sıfırlansın mı?';

  @override
  String get statistics_reset_message =>
      'Bu cihazdaki tüm dinleme istatistikleri silinecek. Bu işlem geri alınamaz.';

  @override
  String get statistics_reset_message_cloud =>
      'Bu cihazdaki ve bulut yedeğinizdeki tüm dinleme istatistikleri silinecek. Bu işlem geri alınamaz.';

  @override
  String get statistics_reset_confirm => 'Sıfırla';

  @override
  String get statistics_chart_title => 'Dinleme süresi';

  @override
  String get statistics_chart_week => 'Hafta';

  @override
  String get statistics_chart_month => 'Ay';

  @override
  String get statistics_chart_year => 'Yıl';

  @override
  String get about_version => 'Sürüm';

  @override
  String get about_developer => 'Geliştirici';

  @override
  String get about_licenses => 'Açık kaynak lisansları';

  @override
  String get about_privacy => 'Gizlilik politikası';

  @override
  String get about_open_source => 'Açık kaynak paketleri';

  @override
  String get account_guest => 'Misafir';

  @override
  String get account_signed_out_message =>
      'Verilerinizi cihazlar arasında senkronize etmek için oturum açın.';

  @override
  String get account_email => 'E-posta';

  @override
  String get account_password => 'Parola';

  @override
  String get account_sign_in => 'Oturum aç';

  @override
  String get account_sign_up => 'Kaydol';

  @override
  String get account_sign_in_google => 'Google ile oturum aç';

  @override
  String get account_sign_in_facebook => 'Facebook ile oturum aç';

  @override
  String get account_method_email => 'E-posta ile oturum aç';

  @override
  String get account_method_phone => 'Telefon ile oturum aç';

  @override
  String get account_phone => 'Telefon numarası';

  @override
  String get account_send_code => 'Kod gönder';

  @override
  String get account_sms_code => 'Doğrulama kodu';

  @override
  String get account_verify_code => 'Doğrula ve oturum aç';

  @override
  String get account_code_sent => 'Size SMS ile bir doğrulama kodu gönderdik.';

  @override
  String get account_continue_guest => 'Misafir olarak devam et';

  @override
  String get account_sign_out => 'Oturumu kapat';

  @override
  String get account_delete => 'Hesabı sil';

  @override
  String get account_delete_confirm =>
      'Hesabınızı silmek istediğinizden emin misiniz? Bu işlem geri alınamaz.';

  @override
  String get account_delete_data => 'Hesap verilerini sil';

  @override
  String get account_delete_data_confirm =>
      'Hesabınızı koruyarak tüm bulut verilerinizi silmek istiyor musunuz? Bu işlem geri alınamaz.';

  @override
  String get account_delete_data_done => 'Hesap verileriniz silindi.';

  @override
  String get account_forgot_password => 'Parolanızı mı unuttunuz?';

  @override
  String get account_reset_sent => 'Parola sıfırlama e-postası gönderildi';

  @override
  String get account_anonymous => 'Anonim hesap';

  @override
  String get account_unavailable =>
      'Hesap özellikleri geçici olarak kullanılamıyor.';

  @override
  String get account_sign_in_failed =>
      'Giriş yapılamadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get account_sign_up_failed =>
      'Kayıt olunamadı. Lütfen tekrar deneyin.';

  @override
  String get account_sign_in_success => 'Giriş yapıldı';

  @override
  String get account_invalid_credentials => 'Hesap veya şifre hatalı';

  @override
  String get account_signed_out => 'Çıkış yapıldı';

  @override
  String get account_sign_out_failed =>
      'Çıkış yapılamadı. Lütfen daha sonra tekrar deneyin.';

  @override
  String get account_operation_failed =>
      'İşlem başarısız oldu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get common_cancel => 'İptal';

  @override
  String get common_confirm => 'Onayla';

  @override
  String get common_ok => 'Tamam';

  @override
  String get common_delete => 'Sil';

  @override
  String get common_save => 'Kaydet';

  @override
  String get common_undo => 'Geri al';

  @override
  String get common_redo => 'Yinele';

  @override
  String get common_retry => 'Yeniden dene';

  @override
  String get common_network_offline =>
      'Lütfen ağ bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get common_today => 'Bugün';

  @override
  String get common_yesterday => 'Dün';

  @override
  String get settings_color => 'Tema rengi';

  @override
  String get settings_gradient => 'Gradyan tema';

  @override
  String get settings_gradient_desc =>
      'Oynatıcıda tema renkli gradyan arka plan kullan';

  @override
  String get settings_gradient_cover => 'Kapak rengi gradyanı';

  @override
  String get settings_gradient_cover_desc =>
      'Oynatıcı gradyanında geçerli kapağın rengini kullan';

  @override
  String get settings_player_tab => 'Oynatıcı varsayılan sekmesi';

  @override
  String get settings_player_tab_desc =>
      'Oynatıcı açıldığında gösterilen sekme';

  @override
  String get settings_player_tab_artwork => 'Kapak';

  @override
  String get settings_player_tab_embedded_lyrics => 'Şarkı sözü';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Tam ekran şarkı sözü';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Sözü olmayan parçalarda kapak gösterilir';

  @override
  String get lyrics_import => 'Şarkı sözü dosyası içe aktar';

  @override
  String get lyrics_edit_hint =>
      'Şarkı sözlerini buraya yapıştırın veya yazın. LRC zaman damgaları desteklenir.';

  @override
  String get lyrics_import_success => 'Şarkı sözü içe aktarıldı';

  @override
  String get lyrics_import_failed => 'Şarkı sözü içe aktarılamadı';

  @override
  String get lyrics_import_too_large => 'Şarkı sözü dosyası çok büyük';

  @override
  String get lyrics_import_empty => 'Bu dosyada şarkı sözü bulunamadı';

  @override
  String get lyrics_search_online => 'Şarkı sözünü çevrimiçi ara';

  @override
  String get lyrics_search_online_searching => 'Şarkı sözü aranıyor…';

  @override
  String get lyrics_search_online_no_result =>
      'Şarkı sözü bulunamadı. Başka anahtar kelimeler deneyin.';

  @override
  String get lyrics_search_online_failed =>
      'Şarkı sözü aranamadı. Bağlantınızı kontrol edip tekrar deneyin.';

  @override
  String get lyrics_search_online_select => 'Eşleşen şarkı sözünü seçin';

  @override
  String get lyrics_search_online_applied => 'Şarkı sözü uygulandı';

  @override
  String get lyrics_empty => 'Bu parça için henüz şarkı sözü yok';

  @override
  String get lyrics_empty_hint => 'Henüz şarkı sözü yok';

  @override
  String get lyrics_empty_import => 'Şarkı sözü içe aktar';

  @override
  String get lyrics_download => 'Şarkı sözünü indir';

  @override
  String get lyrics_download_success => 'Şarkı sözü kaydedildi';

  @override
  String get lyrics_download_failed => 'Şarkı sözü kaydedilemedi';

  @override
  String get lyrics_delete => 'Şarkı sözünü sil';

  @override
  String get lyrics_delete_confirm => 'Bu parçanın şarkı sözü silinsin mi?';

  @override
  String get lyrics_show => 'Şarkı sözünü göster';

  @override
  String get lyrics_hide => 'Tam ekran şarkı sözlerinden çık';

  @override
  String get cover_edit => 'Kapağı düzenle';

  @override
  String get lyrics_edit => 'Şarkı sözlerini düzenle';

  @override
  String get lyrics_edit_export => 'Şarkı sözü dosyasını dışa aktar';

  @override
  String get lyrics_edit_open_file => 'Şarkı sözü dosyası aç';

  @override
  String get cover_add => 'Kapak ekle';

  @override
  String get cover_change => 'Kapağı değiştir';

  @override
  String get cover_remove => 'Kapağı kaldır';

  @override
  String get cover_updated => 'Kapak güncellendi';

  @override
  String get cover_removed => 'Kapak kaldırıldı';

  @override
  String get cover_failed => 'Kapak ayarlanamadı';

  @override
  String get cover_too_large => 'Görsel çok büyük';

  @override
  String get cover_unsupported => 'Bu görsel biçimi desteklenmiyor';

  @override
  String get lyrics_font_size => 'Yazı tipi boyutu';

  @override
  String get lyrics_text_align => 'Metin hizalama';

  @override
  String get lyrics_text_align_left => 'Sola';

  @override
  String get lyrics_text_align_center => 'Ortala';

  @override
  String get lyrics_text_align_right => 'Sağa';

  @override
  String get lyrics_scroll_to_current => 'Senkronize et';

  @override
  String get lyrics_auto_align => 'Şarkı sözlerini eşitle';

  @override
  String get lyrics_auto_resync => 'Şarkı sözlerini yeniden senkronize et';

  @override
  String get lyrics_auto_resync_confirm =>
      'Yeniden senkronizasyon mevcut söz zamanlamasının yerini alacak. Devam edilsin mi?';

  @override
  String get lyrics_auto_align_compressing => 'Ses hazırlanıyor…';

  @override
  String get lyrics_auto_align_uploading => 'Ses yükleniyor…';

  @override
  String get lyrics_auto_align_aligning => 'Sözler hizalanıyor…';

  @override
  String get lyrics_auto_align_success => 'Sözler eşitlendi';

  @override
  String get lyrics_auto_align_failed =>
      'Sözler eşitlenemedi; özgün metin korundu';

  @override
  String get lyrics_auto_align_request_success =>
      'Şarkı sözü senkronizasyon isteği gönderildi';

  @override
  String get lyrics_auto_align_request_failed =>
      'Şarkı sözü senkronizasyon isteği gönderilemedi';

  @override
  String get lyrics_upgrade_required =>
      'Uygulamanın bu sürümü eski. Lütfen en son sürüme güncelleyin.';

  @override
  String get lyrics_background_busy =>
      'Başka bir şarkı zaten işleniyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Lütfen daha sonra tekrar deneyin. Şu anda işleniyor: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Şarkı sözleri arka planda oluşturuluyor…';

  @override
  String get lyrics_auto_align_running_background =>
      'Şarkı sözleri arka planda hizalanıyor…';

  @override
  String get lyrics_auto_align_need_login =>
      'Otomatik eşitlemeyi kullanmak için giriş yapın';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Günlük eşitleme sınırına ulaşıldı, yarın tekrar deneyin';

  @override
  String get lyrics_auto_align_no_audio => 'Ses dosyası bulunamadı';

  @override
  String get lyrics_auto_align_network =>
      'Bağlantı sorunu, daha sonra tekrar deneyin';

  @override
  String get lyrics_ai_generate => 'Sözleri yapay zekâ ile oluştur';

  @override
  String get lyrics_ai_generate_compressing => 'Ses hazırlanıyor…';

  @override
  String get lyrics_ai_generate_uploading => 'Ses yükleniyor…';

  @override
  String get lyrics_ai_generate_transcribing => 'Sözler oluşturuluyor…';

  @override
  String get lyrics_ai_generate_success => 'Sözler oluşturuldu';

  @override
  String get lyrics_ai_generate_failed => 'Sözler oluşturulamadı';

  @override
  String get lyrics_ai_generate_request_success =>
      'Şarkı sözü oluşturma isteği gönderildi';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Şarkı sözü oluşturma isteği gönderilemedi';

  @override
  String get lyrics_ai_generate_need_login =>
      'Otomatik oluşturmayı kullanmak için giriş yapın';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Günlük oluşturma sınırına ulaşıldı, yarın tekrar deneyin';

  @override
  String get lyrics_ai_generate_no_audio => 'Ses dosyası bulunamadı';

  @override
  String get lyrics_ai_generate_network =>
      'Bağlantı sorunu, daha sonra tekrar deneyin';

  @override
  String get lyrics_usage_limit_reached =>
      'Aylık ücretsiz kullanım sınırına ulaşıldı. Gelecek ay tekrar deneyin.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Bu ses yaklaşık $audioMinutes dk, ancak bu ay yalnızca $remainingMinutes dk ücretsiz kullanım hakkınız kaldı. Daha kısa bir parça deneyin veya gelecek ay tekrar deneyin.';
  }

  @override
  String get lyrics_job_busy =>
      'Lütfen mevcut sözler görevinin bitmesini bekleyin';

  @override
  String get lyrics_job_processing => 'Sözler işleniyor…';

  @override
  String get lyrics_job_cancelled => 'Sözler görevi iptal edildi';

  @override
  String get playback_load_failed => 'Bu parça çalınamadı';

  @override
  String get lyrics_action_running_suffix => ' (Çalışıyor)';

  @override
  String get lyrics_job_error_invalid_request =>
      'İstekte bir sorun oluştu. Lütfen tekrar deneyin.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Ses dosyası indirilemedi. Lütfen tekrar deneyin.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Eşitleme hizmeti geçici olarak kullanılamıyor. Lütfen daha sonra tekrar deneyin.';

  @override
  String get lyrics_job_error_alignment_failed => 'Sözler sesle eşitlenemedi.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Bu şarkının sözleri tanınamadı.';

  @override
  String get lyrics_job_error_internal =>
      'Bir sorun oluştu. Lütfen daha sonra tekrar deneyin.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Sözler işlendi ancak kaydedilemedi. Lütfen tekrar deneyin.';

  @override
  String get lyrics_job_error_unknown => 'Sözler işlenemedi.';

  @override
  String get tab_playlists => 'Çalma listeleri';

  @override
  String get tab_library => 'Ses';

  @override
  String get playlist_favorites => 'Favoriler';

  @override
  String get playlist_recently_played => 'Geçmiş';

  @override
  String get playlist_with_lyrics => 'Şarkı sözlü';

  @override
  String get library_songs => 'Şarkılar';

  @override
  String get library_folders => 'Klasörler';

  @override
  String get library_sort_playlists_title => 'Çalma listelerini sırala';

  @override
  String get library_sort_folders_title => 'Klasörleri sırala';

  @override
  String get library_sort_name => 'Ad';

  @override
  String get library_sort_track_count => 'Şarkı sayısı';

  @override
  String get playlist_clear_recently_played => 'Geçmişi temizle';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Tüm çalma geçmişi temizlensin mi?';

  @override
  String get playlist_new => 'Yeni çalma listesi';

  @override
  String get playlist_name_hint => 'Çalma listesi adı';

  @override
  String get playlist_rename => 'Yeniden adlandır';

  @override
  String get playlist_delete => 'Çalma listesini sil';

  @override
  String get playlist_delete_title => 'Çalma listesi silinsin mi?';

  @override
  String get playlist_delete_message =>
      'Bu çalma listesini silmek istediğinizden emin misiniz?';

  @override
  String playlist_delete_confirm(String name) {
    return '\"$name\" silinsin mi?';
  }

  @override
  String get playlist_add_to => 'Çalma listesine ekle';

  @override
  String get playlist_add_to_favorites => 'Favorilere ekle';

  @override
  String get playlist_remove_from_favorites => 'Favorilerden kaldır';

  @override
  String get playlist_add_tracks => 'Şarkı ekle';

  @override
  String get playlist_edit_tracks => 'Çalma listesini düzenle';

  @override
  String get playlist_all_added => 'Tüm şarkılar zaten bu çalma listesinde';

  @override
  String get playlist_select_all => 'Tümünü seç';

  @override
  String playlist_add_tracks_count(int count) {
    return '$count şarkı ekle';
  }

  @override
  String get playlist_deselect_all => 'Tüm seçimi kaldır';

  @override
  String get playlist_remove_all => 'Tümünü kaldır';

  @override
  String get playlist_remove_all_confirm =>
      'Listelenen tüm şarkılar bu çalma listesinden kaldırılsın mı?';

  @override
  String get playlist_edit => 'Düzenle';

  @override
  String playlist_added(String name) {
    return '\"$name\" listesine eklendi';
  }

  @override
  String playlist_removed(String name) {
    return '\"$name\" listesinden kaldırıldı';
  }

  @override
  String get playlist_remove_track => 'Çalma listesinden kaldır';

  @override
  String get playlist_empty => 'Bu çalma listesinde henüz şarkı yok';

  @override
  String get playlists_empty => 'Henüz çalma listesi yok';

  @override
  String get playlist_search_hint => 'Ne dinlemek istersiniz?';

  @override
  String get search_tab_field_hint => 'Şarkı veya söz ara';

  @override
  String get search_tab_hint =>
      'Cihazdaki şarkıları veya çevrimiçi sözleri arayın';

  @override
  String get search_history => 'Arama geçmişi';

  @override
  String get search_history_clear => 'Arama geçmişini temizle';

  @override
  String get search_history_clear_confirm =>
      'Tüm arama geçmişini silmek istediğinizden emin misiniz?';

  @override
  String search_lyrics_for(String keyword) {
    return '“$keyword” için şarkı sözü ara';
  }

  @override
  String get playlist_search_no_result => 'Eşleşen şarkı bulunamadı';

  @override
  String get playlist_play_all => 'Tümünü çal';

  @override
  String get music_folder_all => 'Tümü';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şarkı',
      one: '1 şarkı',
      zero: 'Şarkı yok',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Daha sonra';

  @override
  String get update_ready_message =>
      'Güncellemeyi uygulamak için yeniden başlatın';

  @override
  String get update_ready_title => 'Güncelleme hazır';

  @override
  String get update_restart_action => 'Şimdi yeniden başlat';

  @override
  String get update_store_action => 'Güncelle';

  @override
  String get update_store_message => 'Google Play\'de yeni bir sürüm mevcut';

  @override
  String get update_store_title => 'Güncelleme mevcut';

  @override
  String get output_tasks => 'Görevler';

  @override
  String get output_tasks_empty => 'Devam eden görev yok';

  @override
  String get output_task_generate => 'Oluşturuluyor';

  @override
  String get output_task_align => 'Senkronize ediliyor';

  @override
  String get output_bookmarks => 'Yer imleri';

  @override
  String get output_bookmarks_empty =>
      'Henüz yer imi yok. Çalarken Diğer menüsünden ekleyebilirsiniz';

  @override
  String get bookmark_add => 'Yer imi ekle';

  @override
  String bookmark_added(String position) {
    return '$position konumuna yer imi eklendi';
  }

  @override
  String get bookmark_delete => 'Yer imini sil';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yer imi',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Not';

  @override
  String get bookmark_track_list => 'Bu parçanın yer imleri';

  @override
  String get bookmark_track_empty => 'Bu parçada henüz yer imi yok';

  @override
  String get bookmark_more => 'Diğer yer imleri';
}
