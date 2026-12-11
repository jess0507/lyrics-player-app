// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get app_title => 'Lettore di testi';

  @override
  String get migration_loading_message =>
      'Avviene solo una volta dopo l’aggiornamento. Tieni l’app aperta.';

  @override
  String get music_library_refresh_title => 'Aggiorna libreria musicale';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Musica';

  @override
  String get tab_player => 'Lettore';

  @override
  String get tab_profile => 'Profilo';

  @override
  String get tab_more => 'Altro';

  @override
  String get tab_tools => 'Strumenti';

  @override
  String get tools_lyrics => 'Crea testo';

  @override
  String get tools_lyrics_desc => 'Genera o importa il testo';

  @override
  String get tools_lyrics_view_edit => 'Visualizza / modifica testo';

  @override
  String get tools_lyrics_edit_desc => 'Scrivi o correggi il testo a mano';

  @override
  String get tools_cover_desc => 'Imposta una copertina personalizzata';

  @override
  String get tools_select_audio => 'Seleziona audio';

  @override
  String get tools_pick_from_files => 'Scegli dai file';

  @override
  String get tools_file_imported => 'Aggiunto alla libreria musicale';

  @override
  String get tools_file_import_failed =>
      'Impossibile importare questo file nella libreria musicale.';

  @override
  String get tools_all_audios => 'Tutti gli audio';

  @override
  String get tools_sort_by => 'Ordina per';

  @override
  String get tools_sort_custom => 'Ordine della playlist';

  @override
  String get tools_sort_time_added => 'Data di aggiunta';

  @override
  String get tools_sort_name => 'Nome audio';

  @override
  String get tools_sort_duration => 'Durata';

  @override
  String get tools_sort_size => 'Dimensione';

  @override
  String get tools_sort_play_count => 'Numero di riproduzioni';

  @override
  String get tools_sort_last_played => 'Riprodotti di recente';

  @override
  String get tools_sort_new_to_old => 'Dal più recente al meno recente';

  @override
  String get tools_sort_old_to_new => 'Dal meno recente al più recente';

  @override
  String get tools_sort_a_to_z => 'Dalla A alla Z';

  @override
  String get tools_sort_z_to_a => 'Dalla Z alla A';

  @override
  String get tools_sort_large_to_small => 'Dal più grande al più piccolo';

  @override
  String get tools_sort_small_to_large => 'Dal più piccolo al più grande';

  @override
  String get tools_sort_most_to_least => 'Dal più al meno';

  @override
  String get tools_sort_least_to_most => 'Dal meno al più';

  @override
  String get tools_lyrics_preview => 'Anteprima del testo';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Passaggio $current/$total';
  }

  @override
  String get profile_account => 'Account';

  @override
  String get backup_link => 'Collega Google Drive';

  @override
  String get backup_unlink => 'Scollega';

  @override
  String get backup_relink => 'Ricollega';

  @override
  String get backup_not_linked => 'Non collegato';

  @override
  String get backup_busy => 'Sincronizzazione in corso. Attendi un momento.';

  @override
  String backup_linked_as(String email) {
    return 'Collegato come $email';
  }

  @override
  String get backup_needs_relink =>
      'Autorizzazione scaduta. Ricollega Google Drive.';

  @override
  String get backup_link_failed => 'Collegamento non riuscito. Riprova.';

  @override
  String get backup_unlink_confirm =>
      'Dopo lo scollegamento il backup si interrompe. I file di backup su Google Drive vengono conservati.';

  @override
  String get backup_cloud_found_title => 'Scegli i dati del backup';

  @override
  String get backup_cloud_found_message =>
      'Esiste già un backup nel cloud. Scegli se usare i dati del cloud o conservare i dati di questo dispositivo.';

  @override
  String get backup_cloud_found_more => 'Altro';

  @override
  String get backup_cloud_found_includes => 'Il backup include:';

  @override
  String get backup_item_settings => 'Impostazioni';

  @override
  String get backup_item_playlists => 'Playlist';

  @override
  String get backup_item_statistics => 'Statistiche di ascolto';

  @override
  String get backup_item_lyrics => 'Testi';

  @override
  String get backup_use_cloud => 'Usa il backup';

  @override
  String get backup_keep_local => 'Mantieni i dati del dispositivo';

  @override
  String get backup_last_backed_up => 'Ultimo backup';

  @override
  String get backup_never_backed_up => 'Non ancora sincronizzato';

  @override
  String get backup_sync_now => 'Sincronizza ora';

  @override
  String get backup_description =>
      'Il backup include impostazioni, playlist, statistiche di ascolto e testi. I file musicali non vengono caricati. I backup sono salvati nell\'area dati dell\'app del tuo Google Drive; puoi visualizzarli o eliminarli in Impostazioni di Google Drive → Gestisci app.';

  @override
  String get backup_done => 'Sincronizzato sul cloud';

  @override
  String get backup_restored => 'Sincronizzato su questo dispositivo';

  @override
  String get backup_failed =>
      'Sincronizzazione non riuscita. Controlla la connessione e riprova.';

  @override
  String get backup_drive_full =>
      'Il tuo Google Drive è pieno. Libera spazio e riprova.';

  @override
  String get profile_statistics => 'Statistiche';

  @override
  String get profile_settings => 'Impostazioni';

  @override
  String get profile_about => 'Informazioni';

  @override
  String get profile_reset => 'Ripristina';

  @override
  String get profile_reset_title => 'Ripristinare l\'app?';

  @override
  String get profile_reset_message =>
      'Verranno ripristinati solo i dati dell\'app. I file multimediali su questo dispositivo non verranno eliminati.';

  @override
  String get profile_feedback => 'Feedback';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Nessuna app di posta trovata. Scrivi direttamente a $email.';
  }

  @override
  String get player_play => 'Riproduci';

  @override
  String get player_pause => 'Pausa';

  @override
  String get player_next => 'Successivo';

  @override
  String get player_previous => 'Precedente';

  @override
  String get player_shuffle => 'Casuale';

  @override
  String get player_loop => 'Ripeti';

  @override
  String get player_share => 'Condividi';

  @override
  String get player_mode_sequential => 'In sequenza';

  @override
  String get player_mode_repeat_one => 'Ripeti brano';

  @override
  String player_forward(int seconds) {
    return 'Avanti ${seconds}s';
  }

  @override
  String player_rewind(int seconds) {
    return 'Indietro ${seconds}s';
  }

  @override
  String get player_speed => 'Velocità di riproduzione';

  @override
  String get player_seek_step => 'Intervallo di salto';

  @override
  String get common_reset => 'Reimposta';

  @override
  String get player_nothing_playing => 'Nessuna riproduzione in corso';

  @override
  String get music_search => 'Cerca';

  @override
  String get music_empty => 'Nessuna musica. Ricarica i brani dal dispositivo.';

  @override
  String get music_remove => 'Rimuovi';

  @override
  String get music_rescan => 'Ripeti scansione';

  @override
  String get music_track_info => 'Informazioni brano';

  @override
  String get track_info_artist => 'Artista';

  @override
  String get track_info_duration => 'Durata';

  @override
  String get track_info_location => 'Posizione';

  @override
  String get common_unknown => 'Sconosciuto';

  @override
  String get permission_title => 'Autorizzazione di archiviazione richiesta';

  @override
  String get permission_message =>
      'Abbiamo bisogno di accedere ai tuoi file audio per cercare e riprodurre la musica locale.';

  @override
  String get permission_allow => 'Consenti';

  @override
  String get permission_deny => 'Non ora';

  @override
  String get permission_open_settings => 'Apri impostazioni';

  @override
  String get settings_language => 'Lingua';

  @override
  String get settings_language_system => 'Predefinito di sistema';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_theme_system => 'Sistema';

  @override
  String get settings_theme_light => 'Chiaro';

  @override
  String get settings_theme_dark => 'Scuro';

  @override
  String get statistics_total_time => 'Tempo di ascolto totale';

  @override
  String get statistics_play_count => 'Riproduzioni totali';

  @override
  String get statistics_top_tracks => 'Più riprodotte';

  @override
  String get statistics_empty => 'Ancora nessuna statistica';

  @override
  String get statistics_reset => 'Reimposta statistiche';

  @override
  String get statistics_reset_title => 'Reimpostare le statistiche?';

  @override
  String get statistics_reset_message =>
      'Tutte le statistiche di ascolto su questo dispositivo verranno eliminate. L\'azione non può essere annullata.';

  @override
  String get statistics_reset_message_cloud =>
      'Tutte le statistiche di ascolto su questo dispositivo e nel backup cloud verranno eliminate. L\'azione non può essere annullata.';

  @override
  String get statistics_reset_confirm => 'Reimposta';

  @override
  String get statistics_chart_title => 'Tempo di ascolto';

  @override
  String get statistics_chart_week => 'Settimana';

  @override
  String get statistics_chart_month => 'Mese';

  @override
  String get statistics_chart_year => 'Anno';

  @override
  String get about_version => 'Versione';

  @override
  String get about_developer => 'Sviluppatore';

  @override
  String get about_licenses => 'Licenze open source';

  @override
  String get about_privacy => 'Informativa sulla privacy';

  @override
  String get about_open_source => 'Pacchetti open source';

  @override
  String get account_guest => 'Ospite';

  @override
  String get account_signed_out_message =>
      'Accedi per sincronizzare i tuoi dati su tutti i dispositivi.';

  @override
  String get account_email => 'Email';

  @override
  String get account_password => 'Password';

  @override
  String get account_sign_in => 'Accedi';

  @override
  String get account_sign_up => 'Registrati';

  @override
  String get account_sign_in_google => 'Accedi con Google';

  @override
  String get account_sign_in_facebook => 'Accedi con Facebook';

  @override
  String get account_method_email => 'Accedi con email';

  @override
  String get account_method_phone => 'Accedi con telefono';

  @override
  String get account_phone => 'Numero di telefono';

  @override
  String get account_send_code => 'Invia codice';

  @override
  String get account_sms_code => 'Codice di verifica';

  @override
  String get account_verify_code => 'Verifica e accedi';

  @override
  String get account_code_sent =>
      'Ti abbiamo inviato un codice di verifica via SMS.';

  @override
  String get account_continue_guest => 'Continua come ospite';

  @override
  String get account_sign_out => 'Esci';

  @override
  String get account_delete => 'Elimina account';

  @override
  String get account_delete_confirm =>
      'Vuoi davvero eliminare il tuo account? L\'azione non può essere annullata.';

  @override
  String get account_delete_data => 'Elimina dati dell\'account';

  @override
  String get account_delete_data_confirm =>
      'Eliminare tutti i tuoi dati cloud mantenendo l\'account? L\'azione non può essere annullata.';

  @override
  String get account_delete_data_done =>
      'I dati del tuo account sono stati eliminati.';

  @override
  String get account_forgot_password => 'Password dimenticata?';

  @override
  String get account_reset_sent =>
      'Email per la reimpostazione della password inviata';

  @override
  String get account_anonymous => 'Account anonimo';

  @override
  String get account_unavailable =>
      'Le funzioni dell\'account non sono temporaneamente disponibili.';

  @override
  String get account_sign_in_failed =>
      'Accesso non riuscito. Riprova più tardi.';

  @override
  String get account_sign_up_failed => 'Registrazione non riuscita. Riprova.';

  @override
  String get account_sign_in_success => 'Accesso effettuato';

  @override
  String get account_invalid_credentials => 'Account o password errati';

  @override
  String get account_signed_out => 'Disconnesso';

  @override
  String get account_sign_out_failed =>
      'Disconnessione non riuscita. Riprova più tardi.';

  @override
  String get account_operation_failed =>
      'Operazione non riuscita. Riprova più tardi.';

  @override
  String get common_cancel => 'Annulla';

  @override
  String get common_confirm => 'Conferma';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Elimina';

  @override
  String get common_save => 'Salva';

  @override
  String get common_undo => 'Annulla';

  @override
  String get common_redo => 'Ripeti';

  @override
  String get common_retry => 'Riprova';

  @override
  String get common_network_offline =>
      'Controlla la connessione di rete e riprova.';

  @override
  String get common_today => 'Oggi';

  @override
  String get common_yesterday => 'Ieri';

  @override
  String get settings_color => 'Colore del tema';

  @override
  String get settings_gradient => 'Tema sfumato';

  @override
  String get settings_gradient_desc =>
      'Usa uno sfondo sfumato con il colore del tema nel lettore';

  @override
  String get settings_gradient_cover => 'Sfumatura colore copertina';

  @override
  String get settings_gradient_cover_desc =>
      'Usa il colore della copertina attuale per la sfumatura del lettore';

  @override
  String get settings_player_tab => 'Scheda predefinita del lettore';

  @override
  String get settings_player_tab_desc =>
      'Scheda mostrata all\'apertura del lettore';

  @override
  String get settings_player_tab_artwork => 'Copertina';

  @override
  String get settings_player_tab_embedded_lyrics => 'Testo';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Testo a schermo intero';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'I brani senza testo mostrano la copertina';

  @override
  String get lyrics_import => 'Importa file di testo';

  @override
  String get lyrics_edit_hint =>
      'Incolla o digita qui il testo. I timestamp LRC sono supportati.';

  @override
  String get lyrics_import_success => 'Testo importato';

  @override
  String get lyrics_import_failed => 'Impossibile importare il testo';

  @override
  String get lyrics_import_too_large => 'Il file del testo è troppo grande';

  @override
  String get lyrics_import_empty => 'Nessun testo trovato in questo file';

  @override
  String get lyrics_search_online => 'Cerca testo online';

  @override
  String get lyrics_search_online_searching => 'Ricerca del testo…';

  @override
  String get lyrics_search_online_no_result =>
      'Nessun testo trovato. Prova con altre parole chiave.';

  @override
  String get lyrics_search_online_failed =>
      'Impossibile cercare il testo. Controlla la connessione e riprova.';

  @override
  String get lyrics_search_online_select => 'Seleziona il testo corrispondente';

  @override
  String get lyrics_search_online_applied => 'Testo applicato';

  @override
  String get lyrics_empty => 'Ancora nessun testo per questo brano';

  @override
  String get lyrics_empty_hint => 'Ancora nessun testo';

  @override
  String get lyrics_empty_import => 'Importa testo';

  @override
  String get lyrics_download => 'Scarica testo';

  @override
  String get lyrics_download_success => 'Testo salvato';

  @override
  String get lyrics_download_failed => 'Impossibile salvare il testo';

  @override
  String get lyrics_delete => 'Elimina testo';

  @override
  String get lyrics_delete_confirm => 'Eliminare il testo di questo brano?';

  @override
  String get lyrics_show => 'Mostra testo';

  @override
  String get lyrics_hide => 'Esci dal testo a schermo intero';

  @override
  String get cover_edit => 'Modifica copertina';

  @override
  String get lyrics_edit => 'Modifica testo';

  @override
  String get lyrics_edit_export => 'Esporta file del testo';

  @override
  String get lyrics_edit_open_file => 'Apri file del testo';

  @override
  String get cover_add => 'Aggiungi copertina';

  @override
  String get cover_change => 'Cambia copertina';

  @override
  String get cover_remove => 'Rimuovi copertina';

  @override
  String get cover_updated => 'Copertina aggiornata';

  @override
  String get cover_removed => 'Copertina rimossa';

  @override
  String get cover_failed => 'Impossibile impostare la copertina';

  @override
  String get cover_too_large => 'L’immagine è troppo grande';

  @override
  String get cover_unsupported => 'Questo formato immagine non è supportato';

  @override
  String get lyrics_font_size => 'Dimensione del carattere';

  @override
  String get lyrics_text_align => 'Allineamento del testo';

  @override
  String get lyrics_text_align_left => 'Sinistra';

  @override
  String get lyrics_text_align_center => 'Centro';

  @override
  String get lyrics_text_align_right => 'Destra';

  @override
  String get lyrics_scroll_to_current => 'Sincronizza';

  @override
  String get lyrics_auto_align => 'Sincronizza testo';

  @override
  String get lyrics_auto_resync => 'Risincronizza testo';

  @override
  String get lyrics_auto_resync_confirm =>
      'La risincronizzazione sostituirà la sincronizzazione attuale del testo. Continuare?';

  @override
  String get lyrics_auto_align_compressing => 'Preparazione audio…';

  @override
  String get lyrics_auto_align_uploading => 'Caricamento audio…';

  @override
  String get lyrics_auto_align_aligning => 'Allineamento testo…';

  @override
  String get lyrics_auto_align_success => 'Testo sincronizzato';

  @override
  String get lyrics_auto_align_failed =>
      'Impossibile sincronizzare il testo; testo originale mantenuto';

  @override
  String get lyrics_auto_align_request_success =>
      'Richiesta di sincronizzazione del testo inviata';

  @override
  String get lyrics_auto_align_request_failed =>
      'Invio della richiesta di sincronizzazione del testo non riuscito';

  @override
  String get lyrics_upgrade_required =>
      'Questa versione dell\'app è obsoleta. Aggiorna all\'ultima versione.';

  @override
  String get lyrics_background_busy =>
      'Un altro brano è già in elaborazione. Riprova più tardi.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Riprova più tardi. In elaborazione: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Generazione del testo in background…';

  @override
  String get lyrics_auto_align_running_background =>
      'Sincronizzazione del testo in background…';

  @override
  String get lyrics_auto_align_need_login =>
      'Accedi per usare la sincronizzazione automatica';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Limite giornaliero di sincronizzazione raggiunto, riprova domani';

  @override
  String get lyrics_auto_align_no_audio => 'File audio non trovato';

  @override
  String get lyrics_auto_align_network =>
      'Problema di connessione, riprova più tardi';

  @override
  String get lyrics_ai_generate => 'Genera testo con l\'IA';

  @override
  String get lyrics_ai_generate_compressing => 'Preparazione audio…';

  @override
  String get lyrics_ai_generate_uploading => 'Caricamento audio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Generazione testo…';

  @override
  String get lyrics_ai_generate_success => 'Testo generato';

  @override
  String get lyrics_ai_generate_failed => 'Impossibile generare il testo';

  @override
  String get lyrics_ai_generate_request_success =>
      'Richiesta di generazione del testo inviata';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Invio della richiesta di generazione del testo non riuscito';

  @override
  String get lyrics_ai_generate_need_login =>
      'Accedi per usare la generazione automatica';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Limite giornaliero di generazione raggiunto, riprova domani';

  @override
  String get lyrics_ai_generate_no_audio => 'File audio non trovato';

  @override
  String get lyrics_ai_generate_network =>
      'Problema di connessione, riprova più tardi';

  @override
  String get lyrics_usage_limit_reached =>
      'Limite mensile di utilizzo gratuito raggiunto. Riprova il mese prossimo.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Questo audio dura circa $audioMinutes min, ma questo mese restano solo $remainingMinutes min di utilizzo gratuito. Prova un brano più breve o riprova il mese prossimo.';
  }

  @override
  String get lyrics_job_busy =>
      'Attendi il completamento dell’attività sul testo in corso';

  @override
  String get lyrics_job_processing => 'Elaborazione del testo…';

  @override
  String get lyrics_job_cancelled => 'Attività sul testo annullata';

  @override
  String get playback_load_failed => 'Impossibile riprodurre questo brano';

  @override
  String get lyrics_action_running_suffix => ' (In esecuzione)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Si è verificato un errore con la richiesta. Riprova.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Impossibile scaricare il file audio. Riprova.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Il servizio di sincronizzazione non è temporaneamente disponibile. Riprova più tardi.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Impossibile sincronizzare il testo con l\'audio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Impossibile riconoscere il testo di questo brano.';

  @override
  String get lyrics_job_error_internal =>
      'Si è verificato un errore. Riprova più tardi.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Il testo è stato elaborato ma non è stato possibile salvarlo. Riprova.';

  @override
  String get lyrics_job_error_unknown => 'Impossibile elaborare il testo.';

  @override
  String get tab_playlists => 'Playlist';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Preferiti';

  @override
  String get playlist_recently_played => 'Cronologia';

  @override
  String get playlist_with_lyrics => 'Con testo';

  @override
  String get library_songs => 'Brani';

  @override
  String get library_folders => 'Cartelle';

  @override
  String get library_sort_playlists_title => 'Ordina playlist';

  @override
  String get library_sort_folders_title => 'Ordina cartelle';

  @override
  String get library_sort_name => 'Nome';

  @override
  String get library_sort_track_count => 'Numero di brani';

  @override
  String get playlist_clear_recently_played => 'Cancella cronologia';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Cancellare tutta la cronologia di riproduzione?';

  @override
  String get playlist_new => 'Nuova playlist';

  @override
  String get playlist_name_hint => 'Nome playlist';

  @override
  String get playlist_rename => 'Rinomina';

  @override
  String get playlist_delete => 'Elimina playlist';

  @override
  String get playlist_delete_title => 'Eliminare la playlist?';

  @override
  String get playlist_delete_message =>
      'Vuoi davvero eliminare questa playlist?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Eliminare «$name»?';
  }

  @override
  String get playlist_add_to => 'Aggiungi alla playlist';

  @override
  String get playlist_add_to_favorites => 'Aggiungi ai Preferiti';

  @override
  String get playlist_remove_from_favorites => 'Rimuovi dai Preferiti';

  @override
  String get playlist_add_tracks => 'Aggiungi brani';

  @override
  String get playlist_edit_tracks => 'Modifica playlist';

  @override
  String get playlist_all_added => 'Tutti i brani sono già in questa playlist';

  @override
  String get playlist_select_all => 'Seleziona tutto';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Aggiungi $count brani',
      one: 'Aggiungi 1 brano',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Deseleziona tutto';

  @override
  String get playlist_remove_all => 'Rimuovi tutto';

  @override
  String get playlist_remove_all_confirm =>
      'Rimuovere tutti i brani mostrati da questa playlist?';

  @override
  String get playlist_edit => 'Modifica';

  @override
  String playlist_added(String name) {
    return 'Aggiunto a «$name»';
  }

  @override
  String playlist_removed(String name) {
    return 'Rimosso da «$name»';
  }

  @override
  String get playlist_remove_track => 'Rimuovi dalla playlist';

  @override
  String get playlist_empty => 'Ancora nessun brano in questa playlist';

  @override
  String get playlists_empty => 'Ancora nessuna playlist';

  @override
  String get playlist_search_hint => 'Cosa vuoi ascoltare?';

  @override
  String get search_tab_field_hint => 'Cerca brani o testi';

  @override
  String get search_tab_hint => 'Cerca brani sul dispositivo o testi online';

  @override
  String get search_history => 'Cronologia ricerche';

  @override
  String get search_history_clear => 'Cancella cronologia ricerche';

  @override
  String get search_history_clear_confirm =>
      'Vuoi davvero eliminare tutta la cronologia delle ricerche?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Cerca il testo di «$keyword»';
  }

  @override
  String get playlist_search_no_result => 'Nessun brano corrispondente';

  @override
  String get playlist_play_all => 'Riproduci tutto';

  @override
  String get music_folder_all => 'Tutti';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count brani',
      one: '1 brano',
      zero: 'Nessun brano',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Più tardi';

  @override
  String get update_ready_message => 'Riavvia per applicare l\'aggiornamento';

  @override
  String get update_ready_title => 'Aggiornamento pronto';

  @override
  String get update_restart_action => 'Riavvia ora';

  @override
  String get update_store_action => 'Aggiorna';

  @override
  String get update_store_message =>
      'È disponibile una nuova versione su Google Play';

  @override
  String get update_store_title => 'Aggiornamento disponibile';

  @override
  String get output_tasks => 'Attività';

  @override
  String get output_tasks_empty => 'Nessuna attività in corso';

  @override
  String get output_task_generate => 'Generazione';

  @override
  String get output_task_align => 'Sincronizzazione';

  @override
  String get output_bookmarks => 'Segnalibri';

  @override
  String get output_bookmarks_empty =>
      'Ancora nessun segnalibro. Durante la riproduzione, aggiungine uno dal menu Altro';

  @override
  String get bookmark_add => 'Aggiungi segnalibro';

  @override
  String bookmark_added(String position) {
    return 'Segnalibro aggiunto a $position';
  }

  @override
  String get bookmark_delete => 'Elimina segnalibro';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count segnalibri',
      one: '1 segnalibro',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Nota';

  @override
  String get bookmark_track_list => 'Segnalibri di questo brano';

  @override
  String get bookmark_track_empty => 'Ancora nessun segnalibro in questo brano';

  @override
  String get bookmark_more => 'Altri segnalibri';
}
