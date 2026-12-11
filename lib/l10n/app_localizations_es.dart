// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get app_title => 'Reproductor de letras';

  @override
  String get migration_loading_message =>
      'Solo ocurre una vez tras la actualización. Mantén la app abierta.';

  @override
  String get music_library_refresh_title => 'Actualizar biblioteca musical';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Música';

  @override
  String get tab_player => 'Reproductor';

  @override
  String get tab_profile => 'Perfil';

  @override
  String get tab_more => 'Más';

  @override
  String get tab_tools => 'Herramientas';

  @override
  String get tools_lyrics => 'Crear letra';

  @override
  String get tools_lyrics_desc => 'Genera o importa la letra';

  @override
  String get tools_lyrics_view_edit => 'Ver / editar letra';

  @override
  String get tools_lyrics_edit_desc => 'Escribe o corrige la letra a mano';

  @override
  String get tools_cover_desc => 'Elige una portada propia';

  @override
  String get tools_select_audio => 'Seleccionar audio';

  @override
  String get tools_pick_from_files => 'Elegir de archivos';

  @override
  String get tools_file_imported => 'Añadido a tu biblioteca de música';

  @override
  String get tools_file_import_failed =>
      'No se pudo importar este archivo a tu biblioteca de música.';

  @override
  String get tools_all_audios => 'Todos los audios';

  @override
  String get tools_sort_by => 'Ordenar por';

  @override
  String get tools_sort_custom => 'Orden de la lista';

  @override
  String get tools_sort_time_added => 'Fecha de adición';

  @override
  String get tools_sort_name => 'Nombre del audio';

  @override
  String get tools_sort_duration => 'Duración';

  @override
  String get tools_sort_size => 'Tamaño';

  @override
  String get tools_sort_play_count => 'Reproducciones';

  @override
  String get tools_sort_last_played => 'Reproducido recientemente';

  @override
  String get tools_sort_new_to_old => 'De más reciente a más antiguo';

  @override
  String get tools_sort_old_to_new => 'De más antiguo a más reciente';

  @override
  String get tools_sort_a_to_z => 'De la A a la Z';

  @override
  String get tools_sort_z_to_a => 'De la Z a la A';

  @override
  String get tools_sort_large_to_small => 'De mayor a menor';

  @override
  String get tools_sort_small_to_large => 'De menor a mayor';

  @override
  String get tools_sort_most_to_least => 'De más a menos';

  @override
  String get tools_sort_least_to_most => 'De menos a más';

  @override
  String get tools_lyrics_preview => 'Vista previa de la letra';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Paso $current/$total';
  }

  @override
  String get profile_account => 'Cuenta';

  @override
  String get backup_link => 'Vincular Google Drive';

  @override
  String get backup_unlink => 'Desvincular';

  @override
  String get backup_relink => 'Volver a vincular';

  @override
  String get backup_not_linked => 'No vinculado';

  @override
  String get backup_busy => 'Sincronización en curso. Espera un momento.';

  @override
  String backup_linked_as(String email) {
    return 'Vinculado como $email';
  }

  @override
  String get backup_needs_relink =>
      'La autorización caducó. Vuelve a vincular Google Drive.';

  @override
  String get backup_link_failed => 'No se pudo vincular. Inténtalo de nuevo.';

  @override
  String get backup_unlink_confirm =>
      'Al desvincular se detendrá la copia de seguridad. Los archivos de copia en Google Drive se conservan.';

  @override
  String get backup_cloud_found_title => 'Elegir datos de la copia';

  @override
  String get backup_cloud_found_message =>
      'Ya existe una copia de seguridad en la nube. Elige si usar los datos de la nube o conservar los datos de este dispositivo.';

  @override
  String get backup_cloud_found_more => 'Más';

  @override
  String get backup_cloud_found_includes => 'La copia incluye:';

  @override
  String get backup_item_settings => 'Ajustes';

  @override
  String get backup_item_playlists => 'Listas de reproducción';

  @override
  String get backup_item_statistics => 'Estadísticas de escucha';

  @override
  String get backup_item_lyrics => 'Letras';

  @override
  String get backup_use_cloud => 'Usar la copia';

  @override
  String get backup_keep_local => 'Conservar datos del dispositivo';

  @override
  String get backup_last_backed_up => 'Última copia de seguridad';

  @override
  String get backup_never_backed_up => 'Aún no sincronizado';

  @override
  String get backup_sync_now => 'Sincronizar ahora';

  @override
  String get backup_description =>
      'La copia incluye ajustes, listas de reproducción, estadísticas de escucha y letras. Los archivos de música no se suben. Las copias se guardan en el área de datos de la app de tu propio Google Drive; puedes verlas o eliminarlas en Ajustes de Google Drive → Gestionar aplicaciones.';

  @override
  String get backup_done => 'Sincronizado con la nube';

  @override
  String get backup_restored => 'Sincronizado con este dispositivo';

  @override
  String get backup_failed =>
      'Error de sincronización. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get backup_drive_full =>
      'Tu Google Drive está lleno. Libera espacio e inténtalo de nuevo.';

  @override
  String get profile_statistics => 'Estadísticas';

  @override
  String get profile_settings => 'Ajustes';

  @override
  String get profile_about => 'Acerca de';

  @override
  String get profile_reset => 'Restablecer';

  @override
  String get profile_reset_title => '¿Restablecer la aplicación?';

  @override
  String get profile_reset_message =>
      'Solo se restablecerán los datos de la aplicación. Los archivos multimedia de este dispositivo no se eliminarán.';

  @override
  String get profile_feedback => 'Comentarios';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'No se encontró ninguna app de correo. Escribe directamente a $email.';
  }

  @override
  String get player_play => 'Reproducir';

  @override
  String get player_pause => 'Pausa';

  @override
  String get player_next => 'Siguiente';

  @override
  String get player_previous => 'Anterior';

  @override
  String get player_shuffle => 'Aleatorio';

  @override
  String get player_loop => 'Repetir';

  @override
  String get player_share => 'Compartir';

  @override
  String get player_mode_sequential => 'Secuencial';

  @override
  String get player_mode_repeat_one => 'Repetir una';

  @override
  String player_forward(int seconds) {
    return 'Avanzar ${seconds}s';
  }

  @override
  String player_rewind(int seconds) {
    return 'Retroceder ${seconds}s';
  }

  @override
  String get player_speed => 'Velocidad de reproducción';

  @override
  String get player_seek_step => 'Intervalo de salto';

  @override
  String get common_reset => 'Restablecer';

  @override
  String get player_nothing_playing => 'No se está reproduciendo nada';

  @override
  String get music_search => 'Buscar';

  @override
  String get music_empty =>
      'Aún no hay música. Vuelve a cargar las canciones del dispositivo.';

  @override
  String get music_remove => 'Quitar';

  @override
  String get music_rescan => 'Volver a escanear';

  @override
  String get music_track_info => 'Información de la pista';

  @override
  String get track_info_artist => 'Artista';

  @override
  String get track_info_duration => 'Duración';

  @override
  String get track_info_location => 'Ubicación';

  @override
  String get common_unknown => 'Desconocido';

  @override
  String get permission_title => 'Se requiere permiso de almacenamiento';

  @override
  String get permission_message =>
      'Necesitamos acceso a tus archivos de audio para escanear y reproducir música local.';

  @override
  String get permission_allow => 'Permitir';

  @override
  String get permission_deny => 'Ahora no';

  @override
  String get permission_open_settings => 'Abrir ajustes';

  @override
  String get settings_language => 'Idioma';

  @override
  String get settings_language_system => 'Predeterminado del sistema';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_theme_system => 'Sistema';

  @override
  String get settings_theme_light => 'Claro';

  @override
  String get settings_theme_dark => 'Oscuro';

  @override
  String get statistics_total_time => 'Tiempo total de escucha';

  @override
  String get statistics_play_count => 'Reproducciones totales';

  @override
  String get statistics_top_tracks => 'Más reproducidas';

  @override
  String get statistics_empty => 'Aún no hay estadísticas';

  @override
  String get statistics_reset => 'Restablecer estadísticas';

  @override
  String get statistics_reset_title => '¿Restablecer estadísticas?';

  @override
  String get statistics_reset_message =>
      'Se eliminarán todas las estadísticas de escucha en este dispositivo. Esta acción no se puede deshacer.';

  @override
  String get statistics_reset_message_cloud =>
      'Se eliminarán todas las estadísticas de escucha en este dispositivo y en tu copia de seguridad en la nube. Esta acción no se puede deshacer.';

  @override
  String get statistics_reset_confirm => 'Restablecer';

  @override
  String get statistics_chart_title => 'Tiempo de escucha';

  @override
  String get statistics_chart_week => 'Semana';

  @override
  String get statistics_chart_month => 'Mes';

  @override
  String get statistics_chart_year => 'Año';

  @override
  String get about_version => 'Versión';

  @override
  String get about_developer => 'Desarrollador';

  @override
  String get about_licenses => 'Licencias de código abierto';

  @override
  String get about_privacy => 'Política de privacidad';

  @override
  String get about_open_source => 'Paquetes de código abierto';

  @override
  String get account_guest => 'Invitado';

  @override
  String get account_signed_out_message =>
      'Inicia sesión para sincronizar tus datos entre dispositivos.';

  @override
  String get account_email => 'Correo electrónico';

  @override
  String get account_password => 'Contraseña';

  @override
  String get account_sign_in => 'Iniciar sesión';

  @override
  String get account_sign_up => 'Registrarse';

  @override
  String get account_sign_in_google => 'Iniciar sesión con Google';

  @override
  String get account_sign_in_facebook => 'Iniciar sesión con Facebook';

  @override
  String get account_method_email => 'Iniciar sesión con correo';

  @override
  String get account_method_phone => 'Iniciar sesión con teléfono';

  @override
  String get account_phone => 'Número de teléfono';

  @override
  String get account_send_code => 'Enviar código';

  @override
  String get account_sms_code => 'Código de verificación';

  @override
  String get account_verify_code => 'Verificar e iniciar sesión';

  @override
  String get account_code_sent =>
      'Te hemos enviado un código de verificación por SMS.';

  @override
  String get account_continue_guest => 'Continuar como invitado';

  @override
  String get account_sign_out => 'Cerrar sesión';

  @override
  String get account_delete => 'Eliminar cuenta';

  @override
  String get account_delete_confirm =>
      '¿Seguro que quieres eliminar tu cuenta? Esta acción no se puede deshacer.';

  @override
  String get account_delete_data => 'Eliminar datos de la cuenta';

  @override
  String get account_delete_data_confirm =>
      '¿Eliminar todos tus datos en la nube y conservar tu cuenta? Esta acción no se puede deshacer.';

  @override
  String get account_delete_data_done =>
      'Se han eliminado los datos de tu cuenta.';

  @override
  String get account_forgot_password => '¿Olvidaste tu contraseña?';

  @override
  String get account_reset_sent =>
      'Correo de restablecimiento de contraseña enviado';

  @override
  String get account_anonymous => 'Cuenta anónima';

  @override
  String get account_unavailable =>
      'Las funciones de cuenta no están disponibles temporalmente.';

  @override
  String get account_sign_in_failed =>
      'No se pudo iniciar sesión. Inténtalo de nuevo más tarde.';

  @override
  String get account_sign_up_failed =>
      'No se pudo registrar. Inténtalo de nuevo.';

  @override
  String get account_sign_in_success => 'Sesión iniciada';

  @override
  String get account_invalid_credentials => 'Cuenta o contraseña incorrecta';

  @override
  String get account_signed_out => 'Sesión cerrada';

  @override
  String get account_sign_out_failed =>
      'No se pudo cerrar la sesión. Inténtalo de nuevo más tarde.';

  @override
  String get account_operation_failed =>
      'La operación falló. Inténtalo de nuevo más tarde.';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_ok => 'Aceptar';

  @override
  String get common_delete => 'Eliminar';

  @override
  String get common_save => 'Guardar';

  @override
  String get common_undo => 'Deshacer';

  @override
  String get common_redo => 'Rehacer';

  @override
  String get common_retry => 'Reintentar';

  @override
  String get common_network_offline =>
      'Comprueba tu conexión de red e inténtalo de nuevo.';

  @override
  String get common_today => 'Hoy';

  @override
  String get common_yesterday => 'Ayer';

  @override
  String get settings_color => 'Color del tema';

  @override
  String get settings_gradient => 'Tema degradado';

  @override
  String get settings_gradient_desc =>
      'Usar un fondo degradado con el color del tema en el reproductor';

  @override
  String get settings_gradient_cover => 'Degradado del color de la portada';

  @override
  String get settings_gradient_cover_desc =>
      'Usar el color de la portada actual para el degradado del reproductor';

  @override
  String get settings_player_tab => 'Pestaña predeterminada del reproductor';

  @override
  String get settings_player_tab_desc =>
      'Pestaña mostrada al abrir el reproductor';

  @override
  String get settings_player_tab_artwork => 'Portada';

  @override
  String get settings_player_tab_embedded_lyrics => 'Letra';

  @override
  String get settings_player_tab_full_screen_lyrics =>
      'Letra a pantalla completa';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Las pistas sin letra muestran la portada';

  @override
  String get lyrics_import => 'Importar archivo de letra';

  @override
  String get lyrics_edit_hint =>
      'Pega o escribe la letra aquí. Se admiten marcas de tiempo LRC.';

  @override
  String get lyrics_import_success => 'Letra importada';

  @override
  String get lyrics_import_failed => 'No se pudo importar la letra';

  @override
  String get lyrics_import_too_large =>
      'El archivo de letra es demasiado grande';

  @override
  String get lyrics_import_empty =>
      'No se encontró ninguna letra en este archivo';

  @override
  String get lyrics_search_online => 'Buscar letra en línea';

  @override
  String get lyrics_search_online_searching => 'Buscando letra…';

  @override
  String get lyrics_search_online_no_result =>
      'No se encontró la letra. Prueba con otras palabras clave.';

  @override
  String get lyrics_search_online_failed =>
      'No se pudo buscar la letra. Comprueba tu conexión e inténtalo de nuevo.';

  @override
  String get lyrics_search_online_select =>
      'Selecciona la letra correspondiente';

  @override
  String get lyrics_search_online_applied => 'Letra aplicada';

  @override
  String get lyrics_empty => 'Aún no hay letra para esta pista';

  @override
  String get lyrics_empty_hint => 'Aún no hay letra';

  @override
  String get lyrics_empty_import => 'Importar letra';

  @override
  String get lyrics_download => 'Descargar letra';

  @override
  String get lyrics_download_success => 'Letra guardada';

  @override
  String get lyrics_download_failed => 'No se pudo guardar la letra';

  @override
  String get lyrics_delete => 'Eliminar letra';

  @override
  String get lyrics_delete_confirm => '¿Eliminar la letra de esta pista?';

  @override
  String get lyrics_show => 'Mostrar letra';

  @override
  String get lyrics_hide => 'Salir de la letra a pantalla completa';

  @override
  String get cover_edit => 'Editar portada';

  @override
  String get lyrics_edit => 'Editar letra';

  @override
  String get lyrics_edit_export => 'Exportar archivo de letra';

  @override
  String get lyrics_edit_open_file => 'Abrir archivo de letra';

  @override
  String get cover_add => 'Añadir portada';

  @override
  String get cover_change => 'Cambiar portada';

  @override
  String get cover_remove => 'Quitar portada';

  @override
  String get cover_updated => 'Portada actualizada';

  @override
  String get cover_removed => 'Portada eliminada';

  @override
  String get cover_failed => 'No se pudo establecer la portada';

  @override
  String get cover_too_large => 'La imagen es demasiado grande';

  @override
  String get cover_unsupported => 'Este formato de imagen no es compatible';

  @override
  String get lyrics_font_size => 'Tamaño de fuente';

  @override
  String get lyrics_text_align => 'Alineación del texto';

  @override
  String get lyrics_text_align_left => 'Izquierda';

  @override
  String get lyrics_text_align_center => 'Centro';

  @override
  String get lyrics_text_align_right => 'Derecha';

  @override
  String get lyrics_scroll_to_current => 'Sincronizar';

  @override
  String get lyrics_auto_align => 'Sincronizar letra';

  @override
  String get lyrics_auto_resync => 'Volver a sincronizar letra';

  @override
  String get lyrics_auto_resync_confirm =>
      'Volver a sincronizar reemplazará la sincronización actual de la letra. ¿Continuar?';

  @override
  String get lyrics_auto_align_compressing => 'Preparando audio…';

  @override
  String get lyrics_auto_align_uploading => 'Subiendo audio…';

  @override
  String get lyrics_auto_align_aligning => 'Alineando la letra…';

  @override
  String get lyrics_auto_align_success => 'Letra sincronizada';

  @override
  String get lyrics_auto_align_failed =>
      'No se pudo sincronizar la letra; se conservó el texto original';

  @override
  String get lyrics_auto_align_request_success =>
      'Solicitud de sincronización de letra enviada';

  @override
  String get lyrics_auto_align_request_failed =>
      'Error al enviar la solicitud de sincronización de letra';

  @override
  String get lyrics_upgrade_required =>
      'Esta versión de la app está desactualizada. Actualízala a la última versión.';

  @override
  String get lyrics_background_busy =>
      'Ya se está procesando otra canción. Inténtalo de nuevo más tarde.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Inténtalo de nuevo más tarde. Procesando actualmente: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Generando la letra en segundo plano…';

  @override
  String get lyrics_auto_align_running_background =>
      'Sincronizando la letra en segundo plano…';

  @override
  String get lyrics_auto_align_need_login =>
      'Inicia sesión para usar la sincronización automática';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Has alcanzado el límite diario de sincronización, inténtalo mañana';

  @override
  String get lyrics_auto_align_no_audio => 'No se encontró el archivo de audio';

  @override
  String get lyrics_auto_align_network =>
      'Problema de conexión, inténtalo más tarde';

  @override
  String get lyrics_ai_generate => 'Generar letra con IA';

  @override
  String get lyrics_ai_generate_compressing => 'Preparando audio…';

  @override
  String get lyrics_ai_generate_uploading => 'Subiendo audio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Generando letra…';

  @override
  String get lyrics_ai_generate_success => 'Letra generada';

  @override
  String get lyrics_ai_generate_failed => 'No se pudo generar la letra';

  @override
  String get lyrics_ai_generate_request_success =>
      'Solicitud de generación de letra enviada';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Error al enviar la solicitud de generación de letra';

  @override
  String get lyrics_ai_generate_need_login =>
      'Inicia sesión para usar la generación automática';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Has alcanzado el límite diario de generación, inténtalo mañana';

  @override
  String get lyrics_ai_generate_no_audio =>
      'No se encontró el archivo de audio';

  @override
  String get lyrics_ai_generate_network =>
      'Problema de conexión, inténtalo más tarde';

  @override
  String get lyrics_usage_limit_reached =>
      'Has alcanzado el límite mensual de uso gratuito. Inténtalo el próximo mes.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Este audio dura unos $audioMinutes min, pero solo quedan $remainingMinutes min de uso gratuito este mes. Prueba con una pista más corta o inténtalo el próximo mes.';
  }

  @override
  String get lyrics_job_busy => 'Espera a que termine la tarea de letra actual';

  @override
  String get lyrics_job_processing => 'Procesando la letra…';

  @override
  String get lyrics_job_cancelled => 'Tarea de letra cancelada';

  @override
  String get playback_load_failed => 'No se pudo reproducir esta canción';

  @override
  String get lyrics_action_running_suffix => ' (En curso)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Hubo un problema con la solicitud. Inténtalo de nuevo.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'No se pudo descargar el archivo de audio. Inténtalo de nuevo.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'El servicio de sincronización no está disponible temporalmente. Inténtalo de nuevo más tarde.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'No se pudo sincronizar la letra con el audio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'No se pudo reconocer la letra de esta canción.';

  @override
  String get lyrics_job_error_internal =>
      'Ocurrió un error. Inténtalo de nuevo más tarde.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'La letra se procesó, pero no se pudo guardar. Inténtalo de nuevo.';

  @override
  String get lyrics_job_error_unknown => 'No se pudo procesar la letra.';

  @override
  String get tab_playlists => 'Listas';

  @override
  String get tab_library => 'Audio';

  @override
  String get playlist_favorites => 'Favoritos';

  @override
  String get playlist_recently_played => 'Historial';

  @override
  String get playlist_with_lyrics => 'Con letra';

  @override
  String get library_songs => 'Canciones';

  @override
  String get library_folders => 'Carpetas';

  @override
  String get library_sort_playlists_title => 'Ordenar listas';

  @override
  String get library_sort_folders_title => 'Ordenar carpetas';

  @override
  String get library_sort_name => 'Nombre';

  @override
  String get library_sort_track_count => 'Número de canciones';

  @override
  String get playlist_clear_recently_played => 'Borrar historial';

  @override
  String get playlist_clear_recently_played_confirm =>
      '¿Borrar todo el historial de reproducción?';

  @override
  String get playlist_new => 'Nueva lista';

  @override
  String get playlist_name_hint => 'Nombre de la lista';

  @override
  String get playlist_rename => 'Cambiar nombre';

  @override
  String get playlist_delete => 'Eliminar lista';

  @override
  String get playlist_delete_title => '¿Eliminar lista?';

  @override
  String get playlist_delete_message =>
      '¿Seguro que quieres eliminar esta lista?';

  @override
  String playlist_delete_confirm(String name) {
    return '¿Eliminar «$name»?';
  }

  @override
  String get playlist_add_to => 'Añadir a lista';

  @override
  String get playlist_add_to_favorites => 'Añadir a Favoritos';

  @override
  String get playlist_remove_from_favorites => 'Quitar de Favoritos';

  @override
  String get playlist_add_tracks => 'Añadir canciones';

  @override
  String get playlist_edit_tracks => 'Editar lista';

  @override
  String get playlist_all_added => 'Todas las canciones ya están en esta lista';

  @override
  String get playlist_select_all => 'Seleccionar todo';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Añadir $count canciones',
      one: 'Añadir 1 canción',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Deseleccionar todo';

  @override
  String get playlist_remove_all => 'Quitar todo';

  @override
  String get playlist_remove_all_confirm =>
      '¿Quitar todas las canciones mostradas de esta lista?';

  @override
  String get playlist_edit => 'Editar';

  @override
  String playlist_added(String name) {
    return 'Añadido a «$name»';
  }

  @override
  String playlist_removed(String name) {
    return 'Quitado de «$name»';
  }

  @override
  String get playlist_remove_track => 'Quitar de la lista';

  @override
  String get playlist_empty => 'Aún no hay canciones en esta lista';

  @override
  String get playlists_empty => 'Aún no hay listas';

  @override
  String get playlist_search_hint => '¿Qué quieres escuchar?';

  @override
  String get search_tab_field_hint => 'Buscar canciones o letras';

  @override
  String get search_tab_hint =>
      'Busca canciones en tu dispositivo o letras en línea';

  @override
  String get search_history => 'Historial de búsqueda';

  @override
  String get search_history_clear => 'Borrar historial de búsqueda';

  @override
  String get search_history_clear_confirm =>
      '¿Seguro que quieres eliminar todo el historial de búsqueda?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Buscar la letra de «$keyword»';
  }

  @override
  String get playlist_search_no_result => 'No hay canciones coincidentes';

  @override
  String get playlist_play_all => 'Reproducir todo';

  @override
  String get music_folder_all => 'Todo';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count canciones',
      one: '1 canción',
      zero: 'Sin canciones',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Más tarde';

  @override
  String get update_ready_message => 'Reinicia para aplicar la actualización';

  @override
  String get update_ready_title => 'Actualización lista';

  @override
  String get update_restart_action => 'Reiniciar ahora';

  @override
  String get update_store_action => 'Actualizar';

  @override
  String get update_store_message =>
      'Hay una nueva versión disponible en Google Play';

  @override
  String get update_store_title => 'Actualización disponible';

  @override
  String get output_tasks => 'Tareas';

  @override
  String get output_tasks_empty => 'No hay tareas en curso';

  @override
  String get output_task_generate => 'Generando';

  @override
  String get output_task_align => 'Sincronizando';

  @override
  String get output_bookmarks => 'Marcadores';

  @override
  String get output_bookmarks_empty =>
      'Aún no hay marcadores. Durante la reproducción, añade uno desde el menú Más';

  @override
  String get bookmark_add => 'Añadir marcador';

  @override
  String bookmark_added(String position) {
    return 'Marcador añadido en $position';
  }

  @override
  String get bookmark_delete => 'Eliminar marcador';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count marcadores',
      one: '1 marcador',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Nota';

  @override
  String get bookmark_track_list => 'Marcadores de esta pista';

  @override
  String get bookmark_track_empty => 'Aún no hay marcadores en esta pista';

  @override
  String get bookmark_more => 'Más marcadores';
}
