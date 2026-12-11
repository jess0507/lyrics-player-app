// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get app_title => 'Pemutar Lirik';

  @override
  String get migration_loading_message =>
      'Ini hanya terjadi sekali setelah pembaruan. Jangan tutup aplikasi.';

  @override
  String get music_library_refresh_title => 'Segarkan pustaka musik';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Musik';

  @override
  String get tab_player => 'Pemutar';

  @override
  String get tab_profile => 'Profil';

  @override
  String get tab_more => 'Lainnya';

  @override
  String get tab_tools => 'Alat';

  @override
  String get tools_lyrics => 'Buat lirik';

  @override
  String get tools_lyrics_desc => 'Buat atau impor lirik';

  @override
  String get tools_lyrics_view_edit => 'Lihat / edit lirik';

  @override
  String get tools_lyrics_edit_desc => 'Tulis atau perbaiki lirik sendiri';

  @override
  String get tools_cover_desc => 'Atur sampul khusus';

  @override
  String get tools_select_audio => 'Pilih audio';

  @override
  String get tools_pick_from_files => 'Pilih dari file';

  @override
  String get tools_file_imported => 'Ditambahkan ke pustaka musik';

  @override
  String get tools_file_import_failed =>
      'Tidak dapat mengimpor file ini ke pustaka musik.';

  @override
  String get tools_all_audios => 'Semua audio';

  @override
  String get tools_sort_by => 'Urutkan menurut';

  @override
  String get tools_sort_custom => 'Urutan playlist';

  @override
  String get tools_sort_time_added => 'Waktu ditambahkan';

  @override
  String get tools_sort_name => 'Nama audio';

  @override
  String get tools_sort_duration => 'Durasi';

  @override
  String get tools_sort_size => 'Ukuran';

  @override
  String get tools_sort_play_count => 'Jumlah pemutaran';

  @override
  String get tools_sort_last_played => 'Terakhir diputar';

  @override
  String get tools_sort_new_to_old => 'Dari terbaru ke terlama';

  @override
  String get tools_sort_old_to_new => 'Dari terlama ke terbaru';

  @override
  String get tools_sort_a_to_z => 'Dari A ke Z';

  @override
  String get tools_sort_z_to_a => 'Dari Z ke A';

  @override
  String get tools_sort_large_to_small => 'Dari besar ke kecil';

  @override
  String get tools_sort_small_to_large => 'Dari kecil ke besar';

  @override
  String get tools_sort_most_to_least => 'Dari terbanyak ke tersedikit';

  @override
  String get tools_sort_least_to_most => 'Dari tersedikit ke terbanyak';

  @override
  String get tools_lyrics_preview => 'Pratinjau lirik';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Langkah $current/$total';
  }

  @override
  String get profile_account => 'Akun';

  @override
  String get backup_link => 'Tautkan Google Drive';

  @override
  String get backup_unlink => 'Putuskan tautan';

  @override
  String get backup_relink => 'Tautkan ulang';

  @override
  String get backup_not_linked => 'Belum ditautkan';

  @override
  String get backup_busy =>
      'Sinkronisasi sedang berjalan. Mohon tunggu sebentar.';

  @override
  String backup_linked_as(String email) {
    return 'Ditautkan sebagai $email';
  }

  @override
  String get backup_needs_relink =>
      'Otorisasi kedaluwarsa. Silakan tautkan ulang Google Drive.';

  @override
  String get backup_link_failed => 'Gagal menautkan. Silakan coba lagi.';

  @override
  String get backup_unlink_confirm =>
      'Pencadangan akan berhenti setelah tautan diputus. File cadangan di Google Drive tetap disimpan.';

  @override
  String get backup_cloud_found_title => 'Pilih data cadangan';

  @override
  String get backup_cloud_found_message =>
      'Sudah ada cadangan di cloud. Pilih untuk menggunakan data cloud atau mempertahankan data perangkat ini.';

  @override
  String get backup_cloud_found_more => 'Selengkapnya';

  @override
  String get backup_cloud_found_includes => 'Cadangan mencakup:';

  @override
  String get backup_item_settings => 'Pengaturan';

  @override
  String get backup_item_playlists => 'Daftar putar';

  @override
  String get backup_item_statistics => 'Statistik pemutaran';

  @override
  String get backup_item_lyrics => 'Lirik';

  @override
  String get backup_use_cloud => 'Gunakan cadangan';

  @override
  String get backup_keep_local => 'Pertahankan data perangkat';

  @override
  String get backup_last_backed_up => 'Cadangan terakhir';

  @override
  String get backup_never_backed_up => 'Belum disinkronkan';

  @override
  String get backup_sync_now => 'Sinkronkan sekarang';

  @override
  String get backup_description =>
      'Cadangan mencakup pengaturan, playlist, statistik mendengarkan, dan lirik. File musik tidak diunggah. Cadangan disimpan di area data aplikasi Google Drive Anda sendiri; Anda dapat melihat atau menghapusnya di Setelan Google Drive → Kelola aplikasi.';

  @override
  String get backup_done => 'Disinkronkan ke cloud';

  @override
  String get backup_restored => 'Disinkronkan ke perangkat ini';

  @override
  String get backup_failed =>
      'Sinkronisasi gagal. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get backup_drive_full =>
      'Google Drive Anda penuh. Kosongkan ruang lalu coba lagi.';

  @override
  String get profile_statistics => 'Statistik';

  @override
  String get profile_settings => 'Pengaturan';

  @override
  String get profile_about => 'Tentang';

  @override
  String get profile_reset => 'Atur ulang';

  @override
  String get profile_reset_title => 'Atur ulang aplikasi?';

  @override
  String get profile_reset_message =>
      'Hanya data aplikasi yang akan diatur ulang. File media di perangkat ini tidak akan dihapus.';

  @override
  String get profile_feedback => 'Masukan';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Aplikasi email tidak ditemukan. Silakan kirim email langsung ke $email.';
  }

  @override
  String get player_play => 'Putar';

  @override
  String get player_pause => 'Jeda';

  @override
  String get player_next => 'Berikutnya';

  @override
  String get player_previous => 'Sebelumnya';

  @override
  String get player_shuffle => 'Acak';

  @override
  String get player_loop => 'Ulangi';

  @override
  String get player_share => 'Bagikan';

  @override
  String get player_mode_sequential => 'Berurutan';

  @override
  String get player_mode_repeat_one => 'Ulangi satu';

  @override
  String player_forward(int seconds) {
    return 'Maju ${seconds}d';
  }

  @override
  String player_rewind(int seconds) {
    return 'Mundur ${seconds}d';
  }

  @override
  String get player_speed => 'Kecepatan pemutaran';

  @override
  String get player_seek_step => 'Interval lompat';

  @override
  String get common_reset => 'Atur ulang';

  @override
  String get player_nothing_playing => 'Tidak ada yang diputar';

  @override
  String get music_search => 'Cari';

  @override
  String get music_empty =>
      'Belum ada musik. Silakan muat ulang lagu dari perangkat.';

  @override
  String get music_remove => 'Hapus';

  @override
  String get music_rescan => 'Pindai ulang';

  @override
  String get music_track_info => 'Info trek';

  @override
  String get track_info_artist => 'Artis';

  @override
  String get track_info_duration => 'Durasi';

  @override
  String get track_info_location => 'Lokasi';

  @override
  String get common_unknown => 'Tidak diketahui';

  @override
  String get permission_title => 'Izin penyimpanan diperlukan';

  @override
  String get permission_message =>
      'Kami memerlukan akses ke file audio Anda untuk memindai dan memutar musik lokal.';

  @override
  String get permission_allow => 'Izinkan';

  @override
  String get permission_deny => 'Nanti saja';

  @override
  String get permission_open_settings => 'Buka pengaturan';

  @override
  String get settings_language => 'Bahasa';

  @override
  String get settings_language_system => 'Default sistem';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_theme_system => 'Sistem';

  @override
  String get settings_theme_light => 'Terang';

  @override
  String get settings_theme_dark => 'Gelap';

  @override
  String get statistics_total_time => 'Total waktu mendengarkan';

  @override
  String get statistics_play_count => 'Total pemutaran';

  @override
  String get statistics_top_tracks => 'Paling sering diputar';

  @override
  String get statistics_empty => 'Belum ada statistik';

  @override
  String get statistics_reset => 'Atur ulang statistik';

  @override
  String get statistics_reset_title => 'Atur ulang statistik?';

  @override
  String get statistics_reset_message =>
      'Semua statistik mendengarkan di perangkat ini akan dihapus. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get statistics_reset_message_cloud =>
      'Semua statistik mendengarkan di perangkat ini dan cadangan cloud Anda akan dihapus. Tindakan ini tidak dapat dibatalkan.';

  @override
  String get statistics_reset_confirm => 'Atur ulang';

  @override
  String get statistics_chart_title => 'Waktu mendengarkan';

  @override
  String get statistics_chart_week => 'Minggu';

  @override
  String get statistics_chart_month => 'Bulan';

  @override
  String get statistics_chart_year => 'Tahun';

  @override
  String get about_version => 'Versi';

  @override
  String get about_developer => 'Pengembang';

  @override
  String get about_licenses => 'Lisensi sumber terbuka';

  @override
  String get about_privacy => 'Kebijakan privasi';

  @override
  String get about_open_source => 'Paket sumber terbuka';

  @override
  String get account_guest => 'Tamu';

  @override
  String get account_signed_out_message =>
      'Masuk untuk menyinkronkan data Anda di seluruh perangkat.';

  @override
  String get account_email => 'Email';

  @override
  String get account_password => 'Kata sandi';

  @override
  String get account_sign_in => 'Masuk';

  @override
  String get account_sign_up => 'Daftar';

  @override
  String get account_sign_in_google => 'Masuk dengan Google';

  @override
  String get account_sign_in_facebook => 'Masuk dengan Facebook';

  @override
  String get account_method_email => 'Masuk dengan email';

  @override
  String get account_method_phone => 'Masuk dengan telepon';

  @override
  String get account_phone => 'Nomor telepon';

  @override
  String get account_send_code => 'Kirim kode';

  @override
  String get account_sms_code => 'Kode verifikasi';

  @override
  String get account_verify_code => 'Verifikasi dan masuk';

  @override
  String get account_code_sent =>
      'Kami telah mengirimi Anda kode verifikasi melalui SMS.';

  @override
  String get account_continue_guest => 'Lanjutkan sebagai tamu';

  @override
  String get account_sign_out => 'Keluar';

  @override
  String get account_delete => 'Hapus akun';

  @override
  String get account_delete_confirm =>
      'Apakah Anda yakin ingin menghapus akun Anda? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get account_delete_data => 'Hapus data akun';

  @override
  String get account_delete_data_confirm =>
      'Hapus semua data cloud Anda sambil mempertahankan akun? Tindakan ini tidak dapat dibatalkan.';

  @override
  String get account_delete_data_done => 'Data akun Anda telah dihapus.';

  @override
  String get account_forgot_password => 'Lupa kata sandi?';

  @override
  String get account_reset_sent =>
      'Email pengaturan ulang kata sandi telah dikirim';

  @override
  String get account_anonymous => 'Akun anonim';

  @override
  String get account_unavailable =>
      'Fitur akun tidak tersedia untuk sementara.';

  @override
  String get account_sign_in_failed => 'Gagal masuk. Coba lagi nanti.';

  @override
  String get account_sign_up_failed => 'Gagal mendaftar. Silakan coba lagi.';

  @override
  String get account_sign_in_success => 'Berhasil masuk';

  @override
  String get account_invalid_credentials => 'Akun atau kata sandi salah';

  @override
  String get account_signed_out => 'Berhasil keluar';

  @override
  String get account_sign_out_failed => 'Gagal keluar. Coba lagi nanti.';

  @override
  String get account_operation_failed =>
      'Operasi gagal. Silakan coba lagi nanti.';

  @override
  String get common_cancel => 'Batal';

  @override
  String get common_confirm => 'Konfirmasi';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Hapus';

  @override
  String get common_save => 'Simpan';

  @override
  String get common_undo => 'Urungkan';

  @override
  String get common_redo => 'Ulangi';

  @override
  String get common_retry => 'Coba lagi';

  @override
  String get common_network_offline =>
      'Periksa koneksi jaringan Anda dan coba lagi.';

  @override
  String get common_today => 'Hari ini';

  @override
  String get common_yesterday => 'Kemarin';

  @override
  String get settings_color => 'Warna tema';

  @override
  String get settings_gradient => 'Tema gradien';

  @override
  String get settings_gradient_desc =>
      'Gunakan latar gradien warna tema di pemutar';

  @override
  String get settings_gradient_cover => 'Gradien warna sampul';

  @override
  String get settings_gradient_cover_desc =>
      'Gunakan warna sampul saat ini untuk gradien pemutar';

  @override
  String get settings_player_tab => 'Tab default pemutar';

  @override
  String get settings_player_tab_desc =>
      'Tab yang ditampilkan saat membuka pemutar';

  @override
  String get settings_player_tab_artwork => 'Sampul';

  @override
  String get settings_player_tab_embedded_lyrics => 'Lirik';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Lirik layar penuh';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Lagu tanpa lirik menampilkan sampul';

  @override
  String get lyrics_import => 'Impor file lirik';

  @override
  String get lyrics_edit_hint =>
      'Tempel atau ketik lirik di sini. Stempel waktu LRC didukung.';

  @override
  String get lyrics_import_success => 'Lirik diimpor';

  @override
  String get lyrics_import_failed => 'Tidak dapat mengimpor lirik';

  @override
  String get lyrics_import_too_large => 'File lirik terlalu besar';

  @override
  String get lyrics_import_empty => 'Tidak ada lirik di file ini';

  @override
  String get lyrics_search_online => 'Cari lirik online';

  @override
  String get lyrics_search_online_searching => 'Mencari lirik…';

  @override
  String get lyrics_search_online_no_result =>
      'Lirik tidak ditemukan. Coba kata kunci lain.';

  @override
  String get lyrics_search_online_failed =>
      'Tidak dapat mencari lirik. Periksa koneksi Anda lalu coba lagi.';

  @override
  String get lyrics_search_online_select => 'Pilih lirik yang cocok';

  @override
  String get lyrics_search_online_applied => 'Lirik diterapkan';

  @override
  String get lyrics_empty => 'Belum ada lirik untuk lagu ini';

  @override
  String get lyrics_empty_hint => 'Belum ada lirik';

  @override
  String get lyrics_empty_import => 'Impor lirik';

  @override
  String get lyrics_download => 'Unduh lirik';

  @override
  String get lyrics_download_success => 'Lirik disimpan';

  @override
  String get lyrics_download_failed => 'Tidak dapat menyimpan lirik';

  @override
  String get lyrics_delete => 'Hapus lirik';

  @override
  String get lyrics_delete_confirm => 'Hapus lirik untuk lagu ini?';

  @override
  String get lyrics_show => 'Tampilkan lirik';

  @override
  String get lyrics_hide => 'Keluar dari lirik layar penuh';

  @override
  String get cover_edit => 'Edit sampul';

  @override
  String get lyrics_edit => 'Edit lirik';

  @override
  String get lyrics_edit_export => 'Ekspor file lirik';

  @override
  String get lyrics_edit_open_file => 'Buka file lirik';

  @override
  String get cover_add => 'Tambah sampul';

  @override
  String get cover_change => 'Ganti sampul';

  @override
  String get cover_remove => 'Hapus sampul';

  @override
  String get cover_updated => 'Sampul diperbarui';

  @override
  String get cover_removed => 'Sampul dihapus';

  @override
  String get cover_failed => 'Tidak dapat menyetel sampul';

  @override
  String get cover_too_large => 'Gambar terlalu besar';

  @override
  String get cover_unsupported => 'Format gambar ini tidak didukung';

  @override
  String get lyrics_font_size => 'Ukuran font';

  @override
  String get lyrics_text_align => 'Perataan teks';

  @override
  String get lyrics_text_align_left => 'Kiri';

  @override
  String get lyrics_text_align_center => 'Tengah';

  @override
  String get lyrics_text_align_right => 'Kanan';

  @override
  String get lyrics_scroll_to_current => 'Sinkronkan';

  @override
  String get lyrics_auto_align => 'Sinkronkan lirik';

  @override
  String get lyrics_auto_resync => 'Sinkronkan ulang lirik';

  @override
  String get lyrics_auto_resync_confirm =>
      'Sinkronisasi ulang akan mengganti waktu lirik saat ini. Lanjutkan?';

  @override
  String get lyrics_auto_align_compressing => 'Menyiapkan audio…';

  @override
  String get lyrics_auto_align_uploading => 'Mengunggah audio…';

  @override
  String get lyrics_auto_align_aligning => 'Menyelaraskan lirik…';

  @override
  String get lyrics_auto_align_success => 'Lirik tersinkron';

  @override
  String get lyrics_auto_align_failed =>
      'Tidak dapat menyinkronkan lirik; teks asli dipertahankan';

  @override
  String get lyrics_auto_align_request_success =>
      'Permintaan sinkronisasi lirik terkirim';

  @override
  String get lyrics_auto_align_request_failed =>
      'Permintaan sinkronisasi lirik gagal';

  @override
  String get lyrics_upgrade_required =>
      'Versi aplikasi ini sudah usang. Perbarui ke versi terbaru.';

  @override
  String get lyrics_background_busy =>
      'Lagu lain sedang diproses. Coba lagi nanti.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Coba lagi nanti. Sedang diproses: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Membuat lirik di latar belakang…';

  @override
  String get lyrics_auto_align_running_background =>
      'Menyelaraskan lirik di latar belakang…';

  @override
  String get lyrics_auto_align_need_login =>
      'Masuk untuk menggunakan sinkronisasi otomatis';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Batas sinkronisasi harian tercapai, coba lagi besok';

  @override
  String get lyrics_auto_align_no_audio => 'File audio tidak ditemukan';

  @override
  String get lyrics_auto_align_network => 'Masalah koneksi, coba lagi nanti';

  @override
  String get lyrics_ai_generate => 'Buat lirik dengan AI';

  @override
  String get lyrics_ai_generate_compressing => 'Menyiapkan audio…';

  @override
  String get lyrics_ai_generate_uploading => 'Mengunggah audio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Membuat lirik…';

  @override
  String get lyrics_ai_generate_success => 'Lirik dibuat';

  @override
  String get lyrics_ai_generate_failed => 'Tidak dapat membuat lirik';

  @override
  String get lyrics_ai_generate_request_success =>
      'Permintaan pembuatan lirik terkirim';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Permintaan pembuatan lirik gagal';

  @override
  String get lyrics_ai_generate_need_login =>
      'Masuk untuk menggunakan pembuatan otomatis';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Batas pembuatan harian tercapai, coba lagi besok';

  @override
  String get lyrics_ai_generate_no_audio => 'File audio tidak ditemukan';

  @override
  String get lyrics_ai_generate_network => 'Masalah koneksi, coba lagi nanti';

  @override
  String get lyrics_usage_limit_reached =>
      'Batas penggunaan gratis bulanan tercapai. Coba lagi bulan depan.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Audio ini sekitar $audioMinutes menit, tetapi sisa penggunaan gratis bulan ini hanya $remainingMinutes menit. Coba lagu yang lebih pendek atau coba lagi bulan depan.';
  }

  @override
  String get lyrics_job_busy =>
      'Harap tunggu hingga tugas lirik saat ini selesai';

  @override
  String get lyrics_job_processing => 'Memproses lirik…';

  @override
  String get lyrics_job_cancelled => 'Tugas lirik dibatalkan';

  @override
  String get playback_load_failed => 'Tidak dapat memutar lagu ini';

  @override
  String get lyrics_action_running_suffix => ' (Sedang berjalan)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Terjadi kesalahan pada permintaan. Silakan coba lagi.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Tidak dapat mengunduh file audio. Silakan coba lagi.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Layanan penyelarasan sedang tidak tersedia. Coba lagi nanti.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Tidak dapat menyelaraskan lirik dengan audio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Tidak dapat mengenali lirik pada lagu ini.';

  @override
  String get lyrics_job_error_internal => 'Terjadi kesalahan. Coba lagi nanti.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Lirik telah diproses, tetapi tidak dapat disimpan. Silakan coba lagi.';

  @override
  String get lyrics_job_error_unknown => 'Tidak dapat memproses lirik.';

  @override
  String get tab_playlists => 'Playlist';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Favorit';

  @override
  String get playlist_recently_played => 'Riwayat';

  @override
  String get playlist_with_lyrics => 'Dengan lirik';

  @override
  String get library_songs => 'Lagu';

  @override
  String get library_folders => 'Folder';

  @override
  String get library_sort_playlists_title => 'Urutkan playlist';

  @override
  String get library_sort_folders_title => 'Urutkan folder';

  @override
  String get library_sort_name => 'Nama';

  @override
  String get library_sort_track_count => 'Jumlah lagu';

  @override
  String get playlist_clear_recently_played => 'Hapus riwayat';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Hapus semua riwayat pemutaran?';

  @override
  String get playlist_new => 'Playlist baru';

  @override
  String get playlist_name_hint => 'Nama playlist';

  @override
  String get playlist_rename => 'Ganti nama';

  @override
  String get playlist_delete => 'Hapus playlist';

  @override
  String get playlist_delete_title => 'Hapus playlist?';

  @override
  String get playlist_delete_message => 'Yakin ingin menghapus playlist ini?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Hapus \"$name\"?';
  }

  @override
  String get playlist_add_to => 'Tambahkan ke playlist';

  @override
  String get playlist_add_to_favorites => 'Tambahkan ke Favorit';

  @override
  String get playlist_remove_from_favorites => 'Hapus dari Favorit';

  @override
  String get playlist_add_tracks => 'Tambah lagu';

  @override
  String get playlist_edit_tracks => 'Edit playlist';

  @override
  String get playlist_all_added => 'Semua lagu sudah ada di playlist ini';

  @override
  String get playlist_select_all => 'Pilih semua';

  @override
  String playlist_add_tracks_count(int count) {
    return 'Tambahkan $count lagu';
  }

  @override
  String get playlist_deselect_all => 'Batalkan semua';

  @override
  String get playlist_remove_all => 'Hapus semua';

  @override
  String get playlist_remove_all_confirm =>
      'Hapus semua lagu yang ditampilkan dari playlist ini?';

  @override
  String get playlist_edit => 'Edit';

  @override
  String playlist_added(String name) {
    return 'Ditambahkan ke \"$name\"';
  }

  @override
  String playlist_removed(String name) {
    return 'Dihapus dari \"$name\"';
  }

  @override
  String get playlist_remove_track => 'Hapus dari playlist';

  @override
  String get playlist_empty => 'Belum ada lagu di playlist ini';

  @override
  String get playlists_empty => 'Belum ada playlist';

  @override
  String get playlist_search_hint => 'Apa yang ingin Anda dengarkan?';

  @override
  String get search_tab_field_hint => 'Cari lagu atau lirik';

  @override
  String get search_tab_hint => 'Cari lagu di perangkat atau lirik online';

  @override
  String get search_history => 'Riwayat pencarian';

  @override
  String get search_history_clear => 'Hapus riwayat pencarian';

  @override
  String get search_history_clear_confirm =>
      'Yakin ingin menghapus semua riwayat pencarian?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Cari lirik untuk “$keyword”';
  }

  @override
  String get playlist_search_no_result => 'Tidak ada lagu yang cocok';

  @override
  String get playlist_play_all => 'Putar semua';

  @override
  String get music_folder_all => 'Semua';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lagu',
      zero: 'Tidak ada lagu',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Nanti';

  @override
  String get update_ready_message => 'Mulai ulang untuk menerapkan pembaruan';

  @override
  String get update_ready_title => 'Pembaruan siap';

  @override
  String get update_restart_action => 'Mulai ulang sekarang';

  @override
  String get update_store_action => 'Perbarui';

  @override
  String get update_store_message => 'Versi baru tersedia di Google Play';

  @override
  String get update_store_title => 'Pembaruan tersedia';

  @override
  String get output_tasks => 'Tugas';

  @override
  String get output_tasks_empty => 'Tidak ada tugas yang sedang berjalan';

  @override
  String get output_task_generate => 'Membuat';

  @override
  String get output_task_align => 'Menyinkronkan';

  @override
  String get output_bookmarks => 'Penanda';

  @override
  String get output_bookmarks_empty =>
      'Belum ada penanda. Saat memutar, tambahkan dari menu Lainnya';

  @override
  String get bookmark_add => 'Tambah penanda';

  @override
  String bookmark_added(String position) {
    return 'Penanda ditambahkan di $position';
  }

  @override
  String get bookmark_delete => 'Hapus penanda';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count penanda',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Catatan';

  @override
  String get bookmark_track_list => 'Penanda lagu ini';

  @override
  String get bookmark_track_empty => 'Lagu ini belum punya penanda';

  @override
  String get bookmark_more => 'Penanda lainnya';
}
