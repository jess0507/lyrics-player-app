// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get app_title => 'Liedtext-Player';

  @override
  String get migration_loading_message =>
      'Dies geschieht nur einmal nach dem Update. Bitte lass die App geöffnet.';

  @override
  String get music_library_refresh_title => 'Musikbibliothek aktualisieren';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Musik';

  @override
  String get tab_player => 'Player';

  @override
  String get tab_profile => 'Profil';

  @override
  String get tab_more => 'Mehr';

  @override
  String get tab_tools => 'Werkzeuge';

  @override
  String get tools_lyrics => 'Liedtext erstellen';

  @override
  String get tools_lyrics_desc => 'Songtext erzeugen oder importieren';

  @override
  String get tools_lyrics_view_edit => 'Songtext ansehen / bearbeiten';

  @override
  String get tools_lyrics_edit_desc =>
      'Songtext selbst schreiben oder korrigieren';

  @override
  String get tools_cover_desc => 'Eigenes Cover festlegen';

  @override
  String get tools_select_audio => 'Audio auswählen';

  @override
  String get tools_pick_from_files => 'Aus Dateien wählen';

  @override
  String get tools_file_imported => 'Zur Musikbibliothek hinzugefügt';

  @override
  String get tools_file_import_failed =>
      'Diese Datei konnte nicht in die Musikbibliothek importiert werden.';

  @override
  String get tools_all_audios => 'Alle Audios';

  @override
  String get tools_sort_by => 'Sortieren nach';

  @override
  String get tools_sort_custom => 'Playlist-Reihenfolge';

  @override
  String get tools_sort_time_added => 'Hinzugefügt am';

  @override
  String get tools_sort_name => 'Audioname';

  @override
  String get tools_sort_duration => 'Dauer';

  @override
  String get tools_sort_size => 'Größe';

  @override
  String get tools_sort_play_count => 'Wiedergaben';

  @override
  String get tools_sort_last_played => 'Zuletzt gespielt';

  @override
  String get tools_sort_new_to_old => 'Neueste zuerst';

  @override
  String get tools_sort_old_to_new => 'Älteste zuerst';

  @override
  String get tools_sort_a_to_z => 'Von A bis Z';

  @override
  String get tools_sort_z_to_a => 'Von Z bis A';

  @override
  String get tools_sort_large_to_small => 'Größte zuerst';

  @override
  String get tools_sort_small_to_large => 'Kleinste zuerst';

  @override
  String get tools_sort_most_to_least => 'Meiste zuerst';

  @override
  String get tools_sort_least_to_most => 'Wenigste zuerst';

  @override
  String get tools_lyrics_preview => 'Liedtext-Vorschau';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Schritt $current/$total';
  }

  @override
  String get profile_account => 'Konto';

  @override
  String get backup_link => 'Google Drive verknüpfen';

  @override
  String get backup_unlink => 'Verknüpfung aufheben';

  @override
  String get backup_relink => 'Erneut verknüpfen';

  @override
  String get backup_not_linked => 'Nicht verknüpft';

  @override
  String get backup_busy =>
      'Synchronisierung läuft. Bitte einen Moment warten.';

  @override
  String backup_linked_as(String email) {
    return 'Verknüpft als $email';
  }

  @override
  String get backup_needs_relink =>
      'Autorisierung abgelaufen. Bitte Google Drive erneut verknüpfen.';

  @override
  String get backup_link_failed =>
      'Verknüpfung fehlgeschlagen. Bitte erneut versuchen.';

  @override
  String get backup_unlink_confirm =>
      'Nach dem Aufheben der Verknüpfung wird nicht mehr gesichert. Sicherungsdateien auf Google Drive bleiben erhalten.';

  @override
  String get backup_cloud_found_title => 'Sicherungsdaten wählen';

  @override
  String get backup_cloud_found_message =>
      'In der Cloud ist bereits eine Sicherung vorhanden. Wähle, ob du die Cloud-Daten verwenden oder die Daten dieses Geräts behalten möchtest.';

  @override
  String get backup_cloud_found_more => 'Mehr';

  @override
  String get backup_cloud_found_includes => 'Die Sicherung umfasst:';

  @override
  String get backup_item_settings => 'Einstellungen';

  @override
  String get backup_item_playlists => 'Wiedergabelisten';

  @override
  String get backup_item_statistics => 'Hörstatistiken';

  @override
  String get backup_item_lyrics => 'Songtexte';

  @override
  String get backup_use_cloud => 'Sicherung verwenden';

  @override
  String get backup_keep_local => 'Gerätedaten behalten';

  @override
  String get backup_last_backed_up => 'Letzte Sicherung';

  @override
  String get backup_never_backed_up => 'Noch nicht synchronisiert';

  @override
  String get backup_sync_now => 'Jetzt synchronisieren';

  @override
  String get backup_description =>
      'Die Sicherung umfasst Einstellungen, Playlists, Hörstatistiken und Songtexte. Musikdateien werden nicht hochgeladen. Sicherungen werden im App-Datenbereich deines eigenen Google Drive gespeichert; du kannst sie unter Google Drive Einstellungen → Apps verwalten einsehen oder löschen.';

  @override
  String get backup_done => 'In die Cloud synchronisiert';

  @override
  String get backup_restored => 'Auf dieses Gerät synchronisiert';

  @override
  String get backup_failed =>
      'Synchronisierung fehlgeschlagen. Bitte Verbindung prüfen und erneut versuchen.';

  @override
  String get backup_drive_full =>
      'Dein Google Drive ist voll. Bitte Speicherplatz freigeben und erneut versuchen.';

  @override
  String get profile_statistics => 'Statistiken';

  @override
  String get profile_settings => 'Einstellungen';

  @override
  String get profile_about => 'Über';

  @override
  String get profile_reset => 'Zurücksetzen';

  @override
  String get profile_reset_title => 'App zurücksetzen?';

  @override
  String get profile_reset_message =>
      'Nur die App-Daten werden zurückgesetzt. Mediendateien auf diesem Gerät werden nicht gelöscht.';

  @override
  String get profile_feedback => 'Feedback';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Keine Mail-App gefunden. Bitte schreibe direkt an $email.';
  }

  @override
  String get player_play => 'Wiedergabe';

  @override
  String get player_pause => 'Pause';

  @override
  String get player_next => 'Weiter';

  @override
  String get player_previous => 'Zurück';

  @override
  String get player_shuffle => 'Zufallswiedergabe';

  @override
  String get player_loop => 'Wiederholen';

  @override
  String get player_share => 'Teilen';

  @override
  String get player_mode_sequential => 'Der Reihe nach';

  @override
  String get player_mode_repeat_one => 'Einzeltitel wiederholen';

  @override
  String player_forward(int seconds) {
    return '${seconds}s vor';
  }

  @override
  String player_rewind(int seconds) {
    return '${seconds}s zurück';
  }

  @override
  String get player_speed => 'Wiedergabegeschwindigkeit';

  @override
  String get player_seek_step => 'Sprungintervall';

  @override
  String get common_reset => 'Zurücksetzen';

  @override
  String get player_nothing_playing => 'Nichts wird abgespielt';

  @override
  String get music_search => 'Suchen';

  @override
  String get music_empty =>
      'Noch keine Musik. Bitte lade die Songs vom Gerät neu.';

  @override
  String get music_remove => 'Entfernen';

  @override
  String get music_rescan => 'Erneut scannen';

  @override
  String get music_track_info => 'Titelinfo';

  @override
  String get track_info_artist => 'Interpret';

  @override
  String get track_info_duration => 'Dauer';

  @override
  String get track_info_location => 'Speicherort';

  @override
  String get common_unknown => 'Unbekannt';

  @override
  String get permission_title => 'Speicherberechtigung erforderlich';

  @override
  String get permission_message =>
      'Wir benötigen Zugriff auf deine Audiodateien um lokale Musik zu scannen und abzuspielen.';

  @override
  String get permission_allow => 'Zulassen';

  @override
  String get permission_deny => 'Nicht jetzt';

  @override
  String get permission_open_settings => 'Einstellungen öffnen';

  @override
  String get settings_language => 'Sprache';

  @override
  String get settings_language_system => 'Systemstandard';

  @override
  String get settings_theme => 'Design';

  @override
  String get settings_theme_system => 'System';

  @override
  String get settings_theme_light => 'Hell';

  @override
  String get settings_theme_dark => 'Dunkel';

  @override
  String get statistics_total_time => 'Gesamte Hörzeit';

  @override
  String get statistics_play_count => 'Wiedergaben insgesamt';

  @override
  String get statistics_top_tracks => 'Meistgespielt';

  @override
  String get statistics_empty => 'Noch keine Statistiken';

  @override
  String get statistics_reset => 'Statistiken zurücksetzen';

  @override
  String get statistics_reset_title => 'Statistiken zurücksetzen?';

  @override
  String get statistics_reset_message =>
      'Alle Hörstatistiken auf diesem Gerät werden gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get statistics_reset_message_cloud =>
      'Alle Hörstatistiken auf diesem Gerät und in deinem Cloud-Backup werden gelöscht. Dies kann nicht rückgängig gemacht werden.';

  @override
  String get statistics_reset_confirm => 'Zurücksetzen';

  @override
  String get statistics_chart_title => 'Hörzeit';

  @override
  String get statistics_chart_week => 'Woche';

  @override
  String get statistics_chart_month => 'Monat';

  @override
  String get statistics_chart_year => 'Jahr';

  @override
  String get about_version => 'Version';

  @override
  String get about_developer => 'Entwickler';

  @override
  String get about_licenses => 'Open-Source-Lizenzen';

  @override
  String get about_privacy => 'Datenschutzrichtlinie';

  @override
  String get about_open_source => 'Open-Source-Pakete';

  @override
  String get account_guest => 'Gast';

  @override
  String get account_signed_out_message =>
      'Melde dich an, um deine Daten geräteübergreifend zu synchronisieren.';

  @override
  String get account_email => 'E-Mail';

  @override
  String get account_password => 'Passwort';

  @override
  String get account_sign_in => 'Anmelden';

  @override
  String get account_sign_up => 'Registrieren';

  @override
  String get account_sign_in_google => 'Mit Google anmelden';

  @override
  String get account_sign_in_facebook => 'Mit Facebook anmelden';

  @override
  String get account_method_email => 'Mit E-Mail anmelden';

  @override
  String get account_method_phone => 'Mit Telefon anmelden';

  @override
  String get account_phone => 'Telefonnummer';

  @override
  String get account_send_code => 'Code senden';

  @override
  String get account_sms_code => 'Bestätigungscode';

  @override
  String get account_verify_code => 'Bestätigen und anmelden';

  @override
  String get account_code_sent =>
      'Wir haben dir einen Bestätigungscode per SMS gesendet.';

  @override
  String get account_continue_guest => 'Als Gast fortfahren';

  @override
  String get account_sign_out => 'Abmelden';

  @override
  String get account_delete => 'Konto löschen';

  @override
  String get account_delete_confirm =>
      'Möchtest du dein Konto wirklich löschen? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get account_delete_data => 'Kontodaten löschen';

  @override
  String get account_delete_data_confirm =>
      'Alle Cloud-Daten löschen, aber das Konto behalten? Dies kann nicht rückgängig gemacht werden.';

  @override
  String get account_delete_data_done => 'Deine Kontodaten wurden gelöscht.';

  @override
  String get account_forgot_password => 'Passwort vergessen?';

  @override
  String get account_reset_sent =>
      'E-Mail zum Zurücksetzen des Passworts gesendet';

  @override
  String get account_anonymous => 'Anonymes Konto';

  @override
  String get account_unavailable =>
      'Kontofunktionen sind vorübergehend nicht verfügbar.';

  @override
  String get account_sign_in_failed =>
      'Anmeldung fehlgeschlagen. Bitte versuche es später erneut.';

  @override
  String get account_sign_up_failed =>
      'Registrierung fehlgeschlagen. Bitte versuche es erneut.';

  @override
  String get account_sign_in_success => 'Erfolgreich angemeldet';

  @override
  String get account_invalid_credentials => 'Konto oder Passwort falsch';

  @override
  String get account_signed_out => 'Abgemeldet';

  @override
  String get account_sign_out_failed =>
      'Abmeldung fehlgeschlagen. Bitte versuche es später erneut.';

  @override
  String get account_operation_failed =>
      'Vorgang fehlgeschlagen. Bitte versuche es später erneut.';

  @override
  String get common_cancel => 'Abbrechen';

  @override
  String get common_confirm => 'Bestätigen';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Löschen';

  @override
  String get common_save => 'Speichern';

  @override
  String get common_undo => 'Rückgängig';

  @override
  String get common_redo => 'Wiederholen';

  @override
  String get common_retry => 'Erneut versuchen';

  @override
  String get common_network_offline =>
      'Bitte überprüfe deine Netzwerkverbindung und versuche es erneut.';

  @override
  String get common_today => 'Heute';

  @override
  String get common_yesterday => 'Gestern';

  @override
  String get settings_color => 'Designfarbe';

  @override
  String get settings_gradient => 'Verlaufsdesign';

  @override
  String get settings_gradient_desc =>
      'Farbverlauf in Designfarbe im Player verwenden';

  @override
  String get settings_gradient_cover => 'Cover-Farbverlauf';

  @override
  String get settings_gradient_cover_desc =>
      'Farbe des aktuellen Covers für den Player-Farbverlauf verwenden';

  @override
  String get settings_player_tab => 'Standard-Tab des Players';

  @override
  String get settings_player_tab_desc =>
      'Tab, der beim Öffnen des Players angezeigt wird';

  @override
  String get settings_player_tab_artwork => 'Cover';

  @override
  String get settings_player_tab_embedded_lyrics => 'Songtext';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Songtext im Vollbild';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Titel ohne Songtext zeigen das Cover';

  @override
  String get lyrics_import => 'Liedtextdatei importieren';

  @override
  String get lyrics_edit_hint =>
      'Liedtext hier einfügen oder eingeben. LRC-Zeitstempel werden unterstützt.';

  @override
  String get lyrics_import_success => 'Liedtext importiert';

  @override
  String get lyrics_import_failed => 'Liedtext konnte nicht importiert werden';

  @override
  String get lyrics_import_too_large => 'Die Liedtextdatei ist zu groß';

  @override
  String get lyrics_import_empty => 'Kein Liedtext in dieser Datei gefunden';

  @override
  String get lyrics_search_online => 'Liedtext online suchen';

  @override
  String get lyrics_search_online_searching => 'Liedtext wird gesucht…';

  @override
  String get lyrics_search_online_no_result =>
      'Kein Liedtext gefunden. Versuche es mit anderen Suchbegriffen.';

  @override
  String get lyrics_search_online_failed =>
      'Liedtextsuche fehlgeschlagen. Überprüfe deine Verbindung und versuche es erneut.';

  @override
  String get lyrics_search_online_select => 'Passenden Liedtext auswählen';

  @override
  String get lyrics_search_online_applied => 'Liedtext übernommen';

  @override
  String get lyrics_empty => 'Noch kein Liedtext für diesen Titel';

  @override
  String get lyrics_empty_hint => 'Noch kein Liedtext';

  @override
  String get lyrics_empty_import => 'Liedtext importieren';

  @override
  String get lyrics_download => 'Liedtext herunterladen';

  @override
  String get lyrics_download_success => 'Liedtext gespeichert';

  @override
  String get lyrics_download_failed =>
      'Liedtext konnte nicht gespeichert werden';

  @override
  String get lyrics_delete => 'Liedtext löschen';

  @override
  String get lyrics_delete_confirm => 'Liedtext für diesen Titel löschen?';

  @override
  String get lyrics_show => 'Liedtext anzeigen';

  @override
  String get lyrics_hide => 'Vollbild-Songtext beenden';

  @override
  String get cover_edit => 'Cover bearbeiten';

  @override
  String get lyrics_edit => 'Songtext bearbeiten';

  @override
  String get lyrics_edit_export => 'Songtextdatei exportieren';

  @override
  String get lyrics_edit_open_file => 'Songtextdatei öffnen';

  @override
  String get cover_add => 'Cover hinzufügen';

  @override
  String get cover_change => 'Cover ändern';

  @override
  String get cover_remove => 'Cover entfernen';

  @override
  String get cover_updated => 'Cover aktualisiert';

  @override
  String get cover_removed => 'Cover entfernt';

  @override
  String get cover_failed => 'Cover konnte nicht festgelegt werden';

  @override
  String get cover_too_large => 'Bild ist zu groß';

  @override
  String get cover_unsupported => 'Dieses Bildformat wird nicht unterstützt';

  @override
  String get lyrics_font_size => 'Schriftgröße';

  @override
  String get lyrics_text_align => 'Textausrichtung';

  @override
  String get lyrics_text_align_left => 'Links';

  @override
  String get lyrics_text_align_center => 'Mitte';

  @override
  String get lyrics_text_align_right => 'Rechts';

  @override
  String get lyrics_scroll_to_current => 'Synchronisieren';

  @override
  String get lyrics_auto_align => 'Liedtext synchronisieren';

  @override
  String get lyrics_auto_resync => 'Songtext neu synchronisieren';

  @override
  String get lyrics_auto_resync_confirm =>
      'Beim erneuten Synchronisieren wird das aktuelle Timing ersetzt. Fortfahren?';

  @override
  String get lyrics_auto_align_compressing => 'Audio wird vorbereitet…';

  @override
  String get lyrics_auto_align_uploading => 'Audio wird hochgeladen…';

  @override
  String get lyrics_auto_align_aligning => 'Songtext wird ausgerichtet…';

  @override
  String get lyrics_auto_align_success => 'Songtext synchronisiert';

  @override
  String get lyrics_auto_align_failed =>
      'Songtext konnte nicht synchronisiert werden; Originaltext beibehalten';

  @override
  String get lyrics_auto_align_request_success =>
      'Anfrage zum Synchronisieren des Songtexts gesendet';

  @override
  String get lyrics_auto_align_request_failed =>
      'Anfrage zum Synchronisieren des Songtexts fehlgeschlagen';

  @override
  String get lyrics_upgrade_required =>
      'Diese App-Version ist veraltet. Bitte auf die neueste Version aktualisieren.';

  @override
  String get lyrics_background_busy =>
      'Ein anderer Titel wird bereits verarbeitet. Bitte später erneut versuchen.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Bitte später erneut versuchen. Wird gerade verarbeitet: „$title“.';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Songtext wird im Hintergrund erstellt…';

  @override
  String get lyrics_auto_align_running_background =>
      'Songtext wird im Hintergrund synchronisiert…';

  @override
  String get lyrics_auto_align_need_login =>
      'Melde dich an, um die automatische Synchronisierung zu nutzen';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Tageslimit für automatische Synchronisierung erreicht, versuche es morgen';

  @override
  String get lyrics_auto_align_no_audio => 'Audiodatei nicht gefunden';

  @override
  String get lyrics_auto_align_network =>
      'Verbindungsproblem, versuche es später erneut';

  @override
  String get lyrics_ai_generate => 'Songtext mit KI erstellen';

  @override
  String get lyrics_ai_generate_compressing => 'Audio wird vorbereitet…';

  @override
  String get lyrics_ai_generate_uploading => 'Audio wird hochgeladen…';

  @override
  String get lyrics_ai_generate_transcribing => 'Songtext wird erstellt…';

  @override
  String get lyrics_ai_generate_success => 'Songtext erstellt';

  @override
  String get lyrics_ai_generate_failed =>
      'Songtext konnte nicht erstellt werden';

  @override
  String get lyrics_ai_generate_request_success =>
      'Anfrage zum Erstellen des Songtexts gesendet';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Anfrage zum Erstellen des Songtexts fehlgeschlagen';

  @override
  String get lyrics_ai_generate_need_login =>
      'Melde dich an, um die automatische Erstellung zu nutzen';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Tageslimit für automatische Erstellung erreicht, versuche es morgen';

  @override
  String get lyrics_ai_generate_no_audio => 'Audiodatei nicht gefunden';

  @override
  String get lyrics_ai_generate_network =>
      'Verbindungsproblem, versuche es später erneut';

  @override
  String get lyrics_usage_limit_reached =>
      'Monatliches kostenloses Nutzungslimit erreicht. Versuche es nächsten Monat erneut.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Diese Audiodatei ist etwa $audioMinutes Min. lang, diesen Monat sind aber nur noch $remainingMinutes Min. kostenlose Nutzung übrig. Wähle einen kürzeren Titel oder versuche es nächsten Monat erneut.';
  }

  @override
  String get lyrics_job_busy =>
      'Bitte warte, bis die aktuelle Songtext-Aufgabe abgeschlossen ist';

  @override
  String get lyrics_job_processing => 'Songtext wird verarbeitet…';

  @override
  String get lyrics_job_cancelled => 'Songtext-Aufgabe abgebrochen';

  @override
  String get playback_load_failed =>
      'Dieser Titel kann nicht abgespielt werden';

  @override
  String get lyrics_action_running_suffix => ' (Wird ausgeführt)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Bei der Anfrage ist ein Fehler aufgetreten. Bitte versuche es erneut.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Audiodatei konnte nicht heruntergeladen werden. Bitte versuche es erneut.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Der Synchronisierungsdienst ist vorübergehend nicht verfügbar. Bitte versuche es später erneut.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Songtext konnte nicht mit dem Audio synchronisiert werden.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Songtext für diesen Titel konnte nicht erkannt werden.';

  @override
  String get lyrics_job_error_internal =>
      'Etwas ist schiefgelaufen. Bitte versuche es später erneut.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Songtext wurde verarbeitet, konnte aber nicht gespeichert werden. Bitte versuche es erneut.';

  @override
  String get lyrics_job_error_unknown =>
      'Songtext konnte nicht verarbeitet werden.';

  @override
  String get tab_playlists => 'Playlists';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Favoriten';

  @override
  String get playlist_recently_played => 'Verlauf';

  @override
  String get playlist_with_lyrics => 'Mit Songtext';

  @override
  String get library_songs => 'Songs';

  @override
  String get library_folders => 'Ordner';

  @override
  String get library_sort_playlists_title => 'Playlists sortieren';

  @override
  String get library_sort_folders_title => 'Ordner sortieren';

  @override
  String get library_sort_name => 'Name';

  @override
  String get library_sort_track_count => 'Anzahl der Songs';

  @override
  String get playlist_clear_recently_played => 'Verlauf löschen';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Den gesamten Wiedergabeverlauf löschen?';

  @override
  String get playlist_new => 'Neue Playlist';

  @override
  String get playlist_name_hint => 'Playlist-Name';

  @override
  String get playlist_rename => 'Umbenennen';

  @override
  String get playlist_delete => 'Playlist löschen';

  @override
  String get playlist_delete_title => 'Playlist löschen?';

  @override
  String get playlist_delete_message =>
      'Möchtest du diese Playlist wirklich löschen?';

  @override
  String playlist_delete_confirm(String name) {
    return '„$name\" löschen?';
  }

  @override
  String get playlist_add_to => 'Zur Playlist hinzufügen';

  @override
  String get playlist_add_to_favorites => 'Zu Favoriten hinzufügen';

  @override
  String get playlist_remove_from_favorites => 'Aus Favoriten entfernen';

  @override
  String get playlist_add_tracks => 'Songs hinzufügen';

  @override
  String get playlist_edit_tracks => 'Playlist bearbeiten';

  @override
  String get playlist_all_added => 'Alle Titel sind bereits in dieser Playlist';

  @override
  String get playlist_select_all => 'Alle auswählen';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Songs hinzufügen',
      one: '1 Song hinzufügen',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Auswahl aufheben';

  @override
  String get playlist_remove_all => 'Alle entfernen';

  @override
  String get playlist_remove_all_confirm =>
      'Alle angezeigten Titel aus dieser Playlist entfernen?';

  @override
  String get playlist_edit => 'Bearbeiten';

  @override
  String playlist_added(String name) {
    return 'Zu „$name\" hinzugefügt';
  }

  @override
  String playlist_removed(String name) {
    return 'Aus „$name\" entfernt';
  }

  @override
  String get playlist_remove_track => 'Aus Playlist entfernen';

  @override
  String get playlist_empty => 'Noch keine Songs in dieser Playlist';

  @override
  String get playlists_empty => 'Noch keine Playlists';

  @override
  String get playlist_search_hint => 'Was möchtest du hören?';

  @override
  String get search_tab_field_hint => 'Songs oder Liedtexte suchen';

  @override
  String get search_tab_hint =>
      'Songs auf dem Gerät oder Liedtexte online suchen';

  @override
  String get search_history => 'Suchverlauf';

  @override
  String get search_history_clear => 'Suchverlauf löschen';

  @override
  String get search_history_clear_confirm =>
      'Möchtest du den gesamten Suchverlauf löschen?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Liedtext zu „$keyword“ suchen';
  }

  @override
  String get playlist_search_no_result => 'Keine passenden Songs';

  @override
  String get playlist_play_all => 'Alle abspielen';

  @override
  String get music_folder_all => 'Alle';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Songs',
      one: '1 Song',
      zero: 'Keine Songs',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Später';

  @override
  String get update_ready_message => 'Neu starten, um das Update anzuwenden';

  @override
  String get update_ready_title => 'Update bereit';

  @override
  String get update_restart_action => 'Jetzt neu starten';

  @override
  String get update_store_action => 'Aktualisieren';

  @override
  String get update_store_message =>
      'Eine neue Version ist bei Google Play verfügbar';

  @override
  String get update_store_title => 'Update verfügbar';

  @override
  String get output_tasks => 'Aufgaben';

  @override
  String get output_tasks_empty => 'Keine laufenden Aufgaben';

  @override
  String get output_task_generate => 'Wird erstellt';

  @override
  String get output_task_align => 'Wird synchronisiert';

  @override
  String get output_bookmarks => 'Lesezeichen';

  @override
  String get output_bookmarks_empty =>
      'Noch keine Lesezeichen. Beim Abspielen über das Mehr-Menü hinzufügen';

  @override
  String get bookmark_add => 'Lesezeichen hinzufügen';

  @override
  String bookmark_added(String position) {
    return 'Lesezeichen bei $position hinzugefügt';
  }

  @override
  String get bookmark_delete => 'Lesezeichen löschen';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Lesezeichen',
      one: '1 Lesezeichen',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Notiz';

  @override
  String get bookmark_track_list => 'Lesezeichen dieses Titels';

  @override
  String get bookmark_track_empty => 'Noch keine Lesezeichen für diesen Titel';

  @override
  String get bookmark_more => 'Weitere Lesezeichen';
}
