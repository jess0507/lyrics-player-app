// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get app_title => 'Lecteur de paroles';

  @override
  String get migration_loading_message =>
      'Cela n’a lieu qu’une fois après la mise à jour. Veuillez garder l’app ouverte.';

  @override
  String get music_library_refresh_title =>
      'Actualiser la bibliothèque musicale';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Musique';

  @override
  String get tab_player => 'Lecteur';

  @override
  String get tab_profile => 'Profil';

  @override
  String get tab_more => 'Plus';

  @override
  String get tab_tools => 'Outils';

  @override
  String get tools_lyrics => 'Créer des paroles';

  @override
  String get tools_lyrics_desc => 'Générer ou importer des paroles';

  @override
  String get tools_lyrics_view_edit => 'Afficher / modifier les paroles';

  @override
  String get tools_lyrics_edit_desc => 'Saisir ou corriger les paroles';

  @override
  String get tools_cover_desc => 'Définir une pochette personnalisée';

  @override
  String get tools_select_audio => 'Sélectionner un audio';

  @override
  String get tools_pick_from_files => 'Choisir dans les fichiers';

  @override
  String get tools_file_imported => 'Ajouté à votre bibliothèque musicale';

  @override
  String get tools_file_import_failed =>
      'Impossible d\'importer ce fichier dans votre bibliothèque musicale.';

  @override
  String get tools_all_audios => 'Tous les audios';

  @override
  String get tools_sort_by => 'Trier par';

  @override
  String get tools_sort_custom => 'Ordre de la playlist';

  @override
  String get tools_sort_time_added => 'Date d\'ajout';

  @override
  String get tools_sort_name => 'Nom de l\'audio';

  @override
  String get tools_sort_duration => 'Durée';

  @override
  String get tools_sort_size => 'Taille';

  @override
  String get tools_sort_play_count => 'Nombre de lectures';

  @override
  String get tools_sort_last_played => 'Lu récemment';

  @override
  String get tools_sort_new_to_old => 'Du plus récent au plus ancien';

  @override
  String get tools_sort_old_to_new => 'Du plus ancien au plus récent';

  @override
  String get tools_sort_a_to_z => 'De A à Z';

  @override
  String get tools_sort_z_to_a => 'De Z à A';

  @override
  String get tools_sort_large_to_small => 'Du plus grand au plus petit';

  @override
  String get tools_sort_small_to_large => 'Du plus petit au plus grand';

  @override
  String get tools_sort_most_to_least => 'Du plus au moins';

  @override
  String get tools_sort_least_to_most => 'Du moins au plus';

  @override
  String get tools_lyrics_preview => 'Aperçu des paroles';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Étape $current/$total';
  }

  @override
  String get profile_account => 'Compte';

  @override
  String get backup_link => 'Associer Google Drive';

  @override
  String get backup_unlink => 'Dissocier';

  @override
  String get backup_relink => 'Réassocier';

  @override
  String get backup_not_linked => 'Non associé';

  @override
  String get backup_busy => 'Synchronisation en cours. Veuillez patienter.';

  @override
  String backup_linked_as(String email) {
    return 'Associé en tant que $email';
  }

  @override
  String get backup_needs_relink =>
      'L\'autorisation a expiré. Veuillez réassocier Google Drive.';

  @override
  String get backup_link_failed =>
      'Échec de l\'association. Veuillez réessayer.';

  @override
  String get backup_unlink_confirm =>
      'La sauvegarde s\'arrêtera après la dissociation. Les fichiers de sauvegarde sur Google Drive sont conservés.';

  @override
  String get backup_cloud_found_title => 'Choisir les données de sauvegarde';

  @override
  String get backup_cloud_found_message =>
      'Une sauvegarde existe déjà dans le cloud. Choisissez d\'utiliser les données du cloud ou de conserver les données de cet appareil.';

  @override
  String get backup_cloud_found_more => 'Plus';

  @override
  String get backup_cloud_found_includes => 'La sauvegarde comprend :';

  @override
  String get backup_item_settings => 'Réglages';

  @override
  String get backup_item_playlists => 'Playlists';

  @override
  String get backup_item_statistics => 'Statistiques d\'écoute';

  @override
  String get backup_item_lyrics => 'Paroles';

  @override
  String get backup_use_cloud => 'Utiliser la sauvegarde';

  @override
  String get backup_keep_local => 'Garder les données de l\'appareil';

  @override
  String get backup_last_backed_up => 'Dernière sauvegarde';

  @override
  String get backup_never_backed_up => 'Pas encore synchronisé';

  @override
  String get backup_sync_now => 'Synchroniser maintenant';

  @override
  String get backup_description =>
      'La sauvegarde comprend les réglages, playlists, statistiques d\'écoute et paroles. Les fichiers musicaux ne sont pas envoyés. Les sauvegardes sont stockées dans l\'espace de données d\'application de votre propre Google Drive ; vous pouvez les consulter ou les supprimer dans Paramètres Google Drive → Gérer les applications.';

  @override
  String get backup_done => 'Synchronisé vers le cloud';

  @override
  String get backup_restored => 'Synchronisé vers cet appareil';

  @override
  String get backup_failed =>
      'Échec de la synchronisation. Vérifiez votre connexion et réessayez.';

  @override
  String get backup_drive_full =>
      'Votre Google Drive est plein. Libérez de l\'espace et réessayez.';

  @override
  String get profile_statistics => 'Statistiques';

  @override
  String get profile_settings => 'Paramètres';

  @override
  String get profile_about => 'À propos';

  @override
  String get profile_reset => 'Réinitialiser';

  @override
  String get profile_reset_title => 'Réinitialiser l\'application ?';

  @override
  String get profile_reset_message =>
      'Seules les données de l\'application seront réinitialisées. Les fichiers multimédias de cet appareil ne seront pas supprimés.';

  @override
  String get profile_feedback => 'Commentaires';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Aucune application de messagerie trouvée. Écrivez directement à $email.';
  }

  @override
  String get player_play => 'Lire';

  @override
  String get player_pause => 'Pause';

  @override
  String get player_next => 'Suivant';

  @override
  String get player_previous => 'Précédent';

  @override
  String get player_shuffle => 'Aléatoire';

  @override
  String get player_loop => 'Répéter';

  @override
  String get player_share => 'Partager';

  @override
  String get player_mode_sequential => 'Séquentiel';

  @override
  String get player_mode_repeat_one => 'Répéter un titre';

  @override
  String player_forward(int seconds) {
    return 'Avancer ${seconds}s';
  }

  @override
  String player_rewind(int seconds) {
    return 'Reculer ${seconds}s';
  }

  @override
  String get player_speed => 'Vitesse de lecture';

  @override
  String get player_seek_step => 'Intervalle de saut';

  @override
  String get common_reset => 'Réinitialiser';

  @override
  String get player_nothing_playing => 'Aucune lecture en cours';

  @override
  String get music_search => 'Rechercher';

  @override
  String get music_empty =>
      'Aucune musique. Veuillez recharger les chansons de votre appareil.';

  @override
  String get music_remove => 'Retirer';

  @override
  String get music_rescan => 'Réanalyser';

  @override
  String get music_track_info => 'Infos du morceau';

  @override
  String get track_info_artist => 'Artiste';

  @override
  String get track_info_duration => 'Durée';

  @override
  String get track_info_location => 'Emplacement';

  @override
  String get common_unknown => 'Inconnu';

  @override
  String get permission_title => 'Autorisation de stockage requise';

  @override
  String get permission_message =>
      'Nous avons besoin d\'accéder à vos fichiers audio pour analyser et lire la musique locale.';

  @override
  String get permission_allow => 'Autoriser';

  @override
  String get permission_deny => 'Pas maintenant';

  @override
  String get permission_open_settings => 'Ouvrir les paramètres';

  @override
  String get settings_language => 'Langue';

  @override
  String get settings_language_system => 'Par défaut du système';

  @override
  String get settings_theme => 'Thème';

  @override
  String get settings_theme_system => 'Système';

  @override
  String get settings_theme_light => 'Clair';

  @override
  String get settings_theme_dark => 'Sombre';

  @override
  String get statistics_total_time => 'Temps d\'écoute total';

  @override
  String get statistics_play_count => 'Lectures totales';

  @override
  String get statistics_top_tracks => 'Les plus écoutées';

  @override
  String get statistics_empty => 'Pas encore de statistiques';

  @override
  String get statistics_reset => 'Réinitialiser les statistiques';

  @override
  String get statistics_reset_title => 'Réinitialiser les statistiques ?';

  @override
  String get statistics_reset_message =>
      'Toutes les statistiques d\'écoute sur cet appareil seront supprimées. Cette action est irréversible.';

  @override
  String get statistics_reset_message_cloud =>
      'Toutes les statistiques d\'écoute sur cet appareil et dans votre sauvegarde cloud seront supprimées. Cette action est irréversible.';

  @override
  String get statistics_reset_confirm => 'Réinitialiser';

  @override
  String get statistics_chart_title => 'Temps d\'écoute';

  @override
  String get statistics_chart_week => 'Semaine';

  @override
  String get statistics_chart_month => 'Mois';

  @override
  String get statistics_chart_year => 'Année';

  @override
  String get about_version => 'Version';

  @override
  String get about_developer => 'Développeur';

  @override
  String get about_licenses => 'Licences open source';

  @override
  String get about_privacy => 'Politique de confidentialité';

  @override
  String get about_open_source => 'Paquets open source';

  @override
  String get account_guest => 'Invité';

  @override
  String get account_signed_out_message =>
      'Connectez-vous pour synchroniser vos données sur tous vos appareils.';

  @override
  String get account_email => 'E-mail';

  @override
  String get account_password => 'Mot de passe';

  @override
  String get account_sign_in => 'Se connecter';

  @override
  String get account_sign_up => 'S\'inscrire';

  @override
  String get account_sign_in_google => 'Se connecter avec Google';

  @override
  String get account_sign_in_facebook => 'Se connecter avec Facebook';

  @override
  String get account_method_email => 'Se connecter par e-mail';

  @override
  String get account_method_phone => 'Se connecter par téléphone';

  @override
  String get account_phone => 'Numéro de téléphone';

  @override
  String get account_send_code => 'Envoyer le code';

  @override
  String get account_sms_code => 'Code de vérification';

  @override
  String get account_verify_code => 'Vérifier et se connecter';

  @override
  String get account_code_sent =>
      'Nous vous avons envoyé un code de vérification par SMS.';

  @override
  String get account_continue_guest => 'Continuer en tant qu\'invité';

  @override
  String get account_sign_out => 'Se déconnecter';

  @override
  String get account_delete => 'Supprimer le compte';

  @override
  String get account_delete_confirm =>
      'Voulez-vous vraiment supprimer votre compte ? Cette action est irréversible.';

  @override
  String get account_delete_data => 'Supprimer les données du compte';

  @override
  String get account_delete_data_confirm =>
      'Supprimer toutes vos données cloud tout en conservant votre compte ? Cette action est irréversible.';

  @override
  String get account_delete_data_done =>
      'Les données de votre compte ont été supprimées.';

  @override
  String get account_forgot_password => 'Mot de passe oublié ?';

  @override
  String get account_reset_sent =>
      'E-mail de réinitialisation du mot de passe envoyé';

  @override
  String get account_anonymous => 'Compte anonyme';

  @override
  String get account_unavailable =>
      'Les fonctionnalités du compte sont temporairement indisponibles.';

  @override
  String get account_sign_in_failed =>
      'Échec de la connexion. Réessayez plus tard.';

  @override
  String get account_sign_up_failed =>
      'Échec de l\'inscription. Veuillez réessayer.';

  @override
  String get account_sign_in_success => 'Connecté';

  @override
  String get account_invalid_credentials => 'Compte ou mot de passe incorrect';

  @override
  String get account_signed_out => 'Déconnecté';

  @override
  String get account_sign_out_failed =>
      'Échec de la déconnexion. Réessayez plus tard.';

  @override
  String get account_operation_failed =>
      'L\'opération a échoué. Veuillez réessayer plus tard.';

  @override
  String get common_cancel => 'Annuler';

  @override
  String get common_confirm => 'Confirmer';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Supprimer';

  @override
  String get common_save => 'Enregistrer';

  @override
  String get common_undo => 'Annuler';

  @override
  String get common_redo => 'Rétablir';

  @override
  String get common_retry => 'Réessayer';

  @override
  String get common_network_offline =>
      'Vérifiez votre connexion réseau et réessayez.';

  @override
  String get common_today => 'Aujourd\'hui';

  @override
  String get common_yesterday => 'Hier';

  @override
  String get settings_color => 'Couleur du thème';

  @override
  String get settings_gradient => 'Thème dégradé';

  @override
  String get settings_gradient_desc =>
      'Utiliser un fond dégradé aux couleurs du thème dans le lecteur';

  @override
  String get settings_gradient_cover => 'Dégradé selon la pochette';

  @override
  String get settings_gradient_cover_desc =>
      'Utiliser la couleur de la pochette actuelle pour le dégradé du lecteur';

  @override
  String get settings_player_tab => 'Onglet par défaut du lecteur';

  @override
  String get settings_player_tab_desc =>
      'Onglet affiché à l\'ouverture du lecteur';

  @override
  String get settings_player_tab_artwork => 'Pochette';

  @override
  String get settings_player_tab_embedded_lyrics => 'Paroles';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Paroles plein écran';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Les titres sans paroles affichent la pochette';

  @override
  String get lyrics_import => 'Importer un fichier de paroles';

  @override
  String get lyrics_edit_hint =>
      'Collez ou saisissez les paroles ici. Les horodatages LRC sont pris en charge.';

  @override
  String get lyrics_import_success => 'Paroles importées';

  @override
  String get lyrics_import_failed => 'Impossible d\'importer les paroles';

  @override
  String get lyrics_import_too_large =>
      'Le fichier de paroles est trop volumineux';

  @override
  String get lyrics_import_empty => 'Aucune parole trouvée dans ce fichier';

  @override
  String get lyrics_search_online => 'Rechercher les paroles en ligne';

  @override
  String get lyrics_search_online_searching => 'Recherche des paroles…';

  @override
  String get lyrics_search_online_no_result =>
      'Paroles introuvables. Essayez d\'autres mots-clés.';

  @override
  String get lyrics_search_online_failed =>
      'Impossible de rechercher les paroles. Vérifiez votre connexion et réessayez.';

  @override
  String get lyrics_search_online_select =>
      'Sélectionnez les paroles correspondantes';

  @override
  String get lyrics_search_online_applied => 'Paroles appliquées';

  @override
  String get lyrics_empty => 'Pas encore de paroles pour ce titre';

  @override
  String get lyrics_empty_hint => 'Pas encore de paroles';

  @override
  String get lyrics_empty_import => 'Importer des paroles';

  @override
  String get lyrics_download => 'Télécharger les paroles';

  @override
  String get lyrics_download_success => 'Paroles enregistrées';

  @override
  String get lyrics_download_failed => 'Impossible d\'enregistrer les paroles';

  @override
  String get lyrics_delete => 'Supprimer les paroles';

  @override
  String get lyrics_delete_confirm => 'Supprimer les paroles de ce titre ?';

  @override
  String get lyrics_show => 'Afficher les paroles';

  @override
  String get lyrics_hide => 'Quitter les paroles plein écran';

  @override
  String get cover_edit => 'Modifier la pochette';

  @override
  String get lyrics_edit => 'Modifier les paroles';

  @override
  String get lyrics_edit_export => 'Exporter le fichier de paroles';

  @override
  String get lyrics_edit_open_file => 'Ouvrir un fichier de paroles';

  @override
  String get cover_add => 'Ajouter une pochette';

  @override
  String get cover_change => 'Changer la pochette';

  @override
  String get cover_remove => 'Supprimer la pochette';

  @override
  String get cover_updated => 'Pochette mise à jour';

  @override
  String get cover_removed => 'Pochette supprimée';

  @override
  String get cover_failed => 'Impossible de définir la pochette';

  @override
  String get cover_too_large => 'L’image est trop grande';

  @override
  String get cover_unsupported =>
      'Ce format d\'image n\'est pas pris en charge';

  @override
  String get lyrics_font_size => 'Taille de police';

  @override
  String get lyrics_text_align => 'Alignement du texte';

  @override
  String get lyrics_text_align_left => 'Gauche';

  @override
  String get lyrics_text_align_center => 'Centre';

  @override
  String get lyrics_text_align_right => 'Droite';

  @override
  String get lyrics_scroll_to_current => 'Synchroniser';

  @override
  String get lyrics_auto_align => 'Synchroniser les paroles';

  @override
  String get lyrics_auto_resync => 'Resynchroniser les paroles';

  @override
  String get lyrics_auto_resync_confirm =>
      'La resynchronisation remplacera le minutage actuel des paroles. Continuer ?';

  @override
  String get lyrics_auto_align_compressing => 'Préparation de l’audio…';

  @override
  String get lyrics_auto_align_uploading => 'Envoi de l’audio…';

  @override
  String get lyrics_auto_align_aligning => 'Alignement des paroles…';

  @override
  String get lyrics_auto_align_success => 'Paroles synchronisées';

  @override
  String get lyrics_auto_align_failed =>
      'Impossible de synchroniser les paroles ; texte d’origine conservé';

  @override
  String get lyrics_auto_align_request_success =>
      'Demande de synchronisation des paroles envoyée';

  @override
  String get lyrics_auto_align_request_failed =>
      'Échec de l\'envoi de la demande de synchronisation des paroles';

  @override
  String get lyrics_upgrade_required =>
      'Cette version de l\'app est obsolète. Veuillez la mettre à jour vers la dernière version.';

  @override
  String get lyrics_background_busy =>
      'Une autre chanson est déjà en cours de traitement. Veuillez réessayer plus tard.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Veuillez réessayer plus tard. En cours de traitement : « $title ».';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Génération des paroles en arrière-plan…';

  @override
  String get lyrics_auto_align_running_background =>
      'Synchronisation des paroles en arrière-plan…';

  @override
  String get lyrics_auto_align_need_login =>
      'Connectez-vous pour utiliser la synchronisation automatique';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Limite quotidienne de synchronisation atteinte, réessayez demain';

  @override
  String get lyrics_auto_align_no_audio => 'Fichier audio introuvable';

  @override
  String get lyrics_auto_align_network =>
      'Problème de connexion, réessayez plus tard';

  @override
  String get lyrics_ai_generate => 'Générer les paroles avec l\'IA';

  @override
  String get lyrics_ai_generate_compressing => 'Préparation de l’audio…';

  @override
  String get lyrics_ai_generate_uploading => 'Téléversement de l’audio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Génération des paroles…';

  @override
  String get lyrics_ai_generate_success => 'Paroles générées';

  @override
  String get lyrics_ai_generate_failed => 'Impossible de générer les paroles';

  @override
  String get lyrics_ai_generate_request_success =>
      'Demande de génération des paroles envoyée';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Échec de l\'envoi de la demande de génération des paroles';

  @override
  String get lyrics_ai_generate_need_login =>
      'Connectez-vous pour utiliser la génération automatique';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Limite quotidienne de génération atteinte, réessayez demain';

  @override
  String get lyrics_ai_generate_no_audio => 'Fichier audio introuvable';

  @override
  String get lyrics_ai_generate_network =>
      'Problème de connexion, réessayez plus tard';

  @override
  String get lyrics_usage_limit_reached =>
      'Limite mensuelle d\'utilisation gratuite atteinte. Réessayez le mois prochain.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Cet audio dure environ $audioMinutes min, mais il ne reste que $remainingMinutes min d\'utilisation gratuite ce mois-ci. Choisissez un morceau plus court ou réessayez le mois prochain.';
  }

  @override
  String get lyrics_job_busy =>
      'Veuillez attendre la fin de la tâche de paroles en cours';

  @override
  String get lyrics_job_processing => 'Traitement des paroles…';

  @override
  String get lyrics_job_cancelled => 'Tâche de paroles annulée';

  @override
  String get playback_load_failed => 'Impossible de lire ce titre';

  @override
  String get lyrics_action_running_suffix => ' (En cours)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Une erreur est survenue avec la requête. Veuillez réessayer.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Impossible de télécharger le fichier audio. Veuillez réessayer.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Le service de synchronisation est temporairement indisponible. Veuillez réessayer plus tard.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Impossible de synchroniser les paroles avec l\'audio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Impossible de reconnaître les paroles de ce titre.';

  @override
  String get lyrics_job_error_internal =>
      'Une erreur est survenue. Veuillez réessayer plus tard.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Les paroles ont été traitées mais n\'ont pas pu être enregistrées. Veuillez réessayer.';

  @override
  String get lyrics_job_error_unknown => 'Impossible de traiter les paroles.';

  @override
  String get tab_playlists => 'Playlists';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Favoris';

  @override
  String get playlist_recently_played => 'Historique';

  @override
  String get playlist_with_lyrics => 'Avec paroles';

  @override
  String get library_songs => 'Titres';

  @override
  String get library_folders => 'Dossiers';

  @override
  String get library_sort_playlists_title => 'Trier les playlists';

  @override
  String get library_sort_folders_title => 'Trier les dossiers';

  @override
  String get library_sort_name => 'Nom';

  @override
  String get library_sort_track_count => 'Nombre de titres';

  @override
  String get playlist_clear_recently_played => 'Effacer l\'historique';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Effacer tout l\'historique d\'écoute ?';

  @override
  String get playlist_new => 'Nouvelle playlist';

  @override
  String get playlist_name_hint => 'Nom de la playlist';

  @override
  String get playlist_rename => 'Renommer';

  @override
  String get playlist_delete => 'Supprimer la playlist';

  @override
  String get playlist_delete_title => 'Supprimer la playlist ?';

  @override
  String get playlist_delete_message =>
      'Voulez-vous vraiment supprimer cette playlist ?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Supprimer « $name » ?';
  }

  @override
  String get playlist_add_to => 'Ajouter à la playlist';

  @override
  String get playlist_add_to_favorites => 'Ajouter aux favoris';

  @override
  String get playlist_remove_from_favorites => 'Retirer des favoris';

  @override
  String get playlist_add_tracks => 'Ajouter des titres';

  @override
  String get playlist_edit_tracks => 'Modifier la playlist';

  @override
  String get playlist_all_added =>
      'Tous les titres sont déjà dans cette playlist';

  @override
  String get playlist_select_all => 'Tout sélectionner';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ajouter $count titres',
      one: 'Ajouter 1 titre',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Tout désélectionner';

  @override
  String get playlist_remove_all => 'Tout retirer';

  @override
  String get playlist_remove_all_confirm =>
      'Retirer tous les titres affichés de cette playlist ?';

  @override
  String get playlist_edit => 'Modifier';

  @override
  String playlist_added(String name) {
    return 'Ajouté à « $name »';
  }

  @override
  String playlist_removed(String name) {
    return 'Retiré de « $name »';
  }

  @override
  String get playlist_remove_track => 'Retirer de la playlist';

  @override
  String get playlist_empty =>
      'Aucune chanson dans cette playlist pour l’instant';

  @override
  String get playlists_empty => 'Aucune playlist pour l’instant';

  @override
  String get playlist_search_hint => 'Que voulez-vous écouter ?';

  @override
  String get search_tab_field_hint => 'Rechercher des titres ou des paroles';

  @override
  String get search_tab_hint =>
      'Rechercher des titres sur l\'appareil ou des paroles en ligne';

  @override
  String get search_history => 'Historique de recherche';

  @override
  String get search_history_clear => 'Effacer l\'historique de recherche';

  @override
  String get search_history_clear_confirm =>
      'Voulez-vous vraiment supprimer tout l\'historique de recherche ?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Rechercher les paroles de « $keyword »';
  }

  @override
  String get playlist_search_no_result => 'Aucune chanson correspondante';

  @override
  String get playlist_play_all => 'Tout lire';

  @override
  String get music_folder_all => 'Tout';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chansons',
      one: '1 chanson',
      zero: 'Aucune chanson',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Plus tard';

  @override
  String get update_ready_message => 'Redémarrez pour appliquer la mise à jour';

  @override
  String get update_ready_title => 'Mise à jour prête';

  @override
  String get update_restart_action => 'Redémarrer maintenant';

  @override
  String get update_store_action => 'Mettre à jour';

  @override
  String get update_store_message =>
      'Une nouvelle version est disponible sur Google Play';

  @override
  String get update_store_title => 'Mise à jour disponible';

  @override
  String get output_tasks => 'Tâches';

  @override
  String get output_tasks_empty => 'Aucune tâche en cours';

  @override
  String get output_task_generate => 'Génération…';

  @override
  String get output_task_align => 'Synchronisation…';

  @override
  String get output_bookmarks => 'Signets';

  @override
  String get output_bookmarks_empty =>
      'Aucun signet pour l\'instant. Pendant la lecture, ajoutez-en un depuis le menu Plus';

  @override
  String get bookmark_add => 'Ajouter un signet';

  @override
  String bookmark_added(String position) {
    return 'Signet ajouté à $position';
  }

  @override
  String get bookmark_delete => 'Supprimer le signet';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count signets',
      one: '1 signet',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Note';

  @override
  String get bookmark_track_list => 'Signets de ce titre';

  @override
  String get bookmark_track_empty => 'Pas encore de signets pour ce titre';

  @override
  String get bookmark_more => 'Plus de signets';
}
