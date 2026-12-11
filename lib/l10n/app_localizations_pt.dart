// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get app_title => 'Reprodutor de letras';

  @override
  String get migration_loading_message =>
      'Isso acontece só uma vez após a atualização. Mantenha o app aberto.';

  @override
  String get music_library_refresh_title => 'Atualizar biblioteca de músicas';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Música';

  @override
  String get tab_player => 'Reprodutor';

  @override
  String get tab_profile => 'Perfil';

  @override
  String get tab_more => 'Mais';

  @override
  String get tab_tools => 'Ferramentas';

  @override
  String get tools_lyrics => 'Criar letra';

  @override
  String get tools_lyrics_desc => 'Gere ou importe a letra';

  @override
  String get tools_lyrics_view_edit => 'Ver / editar letra';

  @override
  String get tools_lyrics_edit_desc => 'Escreva ou corrija a letra à mão';

  @override
  String get tools_cover_desc => 'Defina uma capa personalizada';

  @override
  String get tools_select_audio => 'Selecionar áudio';

  @override
  String get tools_pick_from_files => 'Escolher dos arquivos';

  @override
  String get tools_file_imported => 'Adicionado à sua biblioteca de músicas';

  @override
  String get tools_file_import_failed =>
      'Não foi possível importar este arquivo para a sua biblioteca de músicas.';

  @override
  String get tools_all_audios => 'Todos os áudios';

  @override
  String get tools_sort_by => 'Ordenar por';

  @override
  String get tools_sort_custom => 'Ordem da playlist';

  @override
  String get tools_sort_time_added => 'Data de adição';

  @override
  String get tools_sort_name => 'Nome do áudio';

  @override
  String get tools_sort_duration => 'Duração';

  @override
  String get tools_sort_size => 'Tamanho';

  @override
  String get tools_sort_play_count => 'Número de reproduções';

  @override
  String get tools_sort_last_played => 'Reproduzido recentemente';

  @override
  String get tools_sort_new_to_old => 'Do mais novo ao mais antigo';

  @override
  String get tools_sort_old_to_new => 'Do mais antigo ao mais novo';

  @override
  String get tools_sort_a_to_z => 'De A a Z';

  @override
  String get tools_sort_z_to_a => 'De Z a A';

  @override
  String get tools_sort_large_to_small => 'Do maior ao menor';

  @override
  String get tools_sort_small_to_large => 'Do menor ao maior';

  @override
  String get tools_sort_most_to_least => 'Do maior para o menor';

  @override
  String get tools_sort_least_to_most => 'Do menor para o maior';

  @override
  String get tools_lyrics_preview => 'Pré-visualização da letra';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Etapa $current/$total';
  }

  @override
  String get profile_account => 'Conta';

  @override
  String get backup_link => 'Vincular Google Drive';

  @override
  String get backup_unlink => 'Desvincular';

  @override
  String get backup_relink => 'Vincular novamente';

  @override
  String get backup_not_linked => 'Não vinculado';

  @override
  String get backup_busy => 'Sincronização em andamento. Aguarde um momento.';

  @override
  String backup_linked_as(String email) {
    return 'Vinculado como $email';
  }

  @override
  String get backup_needs_relink =>
      'A autorização expirou. Vincule o Google Drive novamente.';

  @override
  String get backup_link_failed => 'Falha ao vincular. Tente novamente.';

  @override
  String get backup_unlink_confirm =>
      'O backup será interrompido após desvincular. Os arquivos de backup no Google Drive são mantidos.';

  @override
  String get backup_cloud_found_title => 'Escolher dados do backup';

  @override
  String get backup_cloud_found_message =>
      'Já existe um backup na nuvem. Escolha usar os dados da nuvem ou manter os dados deste dispositivo.';

  @override
  String get backup_cloud_found_more => 'Mais';

  @override
  String get backup_cloud_found_includes => 'O backup inclui:';

  @override
  String get backup_item_settings => 'Configurações';

  @override
  String get backup_item_playlists => 'Playlists';

  @override
  String get backup_item_statistics => 'Estatísticas de reprodução';

  @override
  String get backup_item_lyrics => 'Letras';

  @override
  String get backup_use_cloud => 'Usar o backup';

  @override
  String get backup_keep_local => 'Manter dados do dispositivo';

  @override
  String get backup_last_backed_up => 'Último backup';

  @override
  String get backup_never_backed_up => 'Ainda não sincronizado';

  @override
  String get backup_sync_now => 'Sincronizar agora';

  @override
  String get backup_description =>
      'O backup inclui configurações, playlists, estatísticas de audição e letras. Arquivos de música não são enviados. Os backups ficam na área de dados do app do seu próprio Google Drive; você pode vê-los ou excluí-los em Configurações do Google Drive → Gerenciar apps.';

  @override
  String get backup_done => 'Sincronizado com a nuvem';

  @override
  String get backup_restored => 'Sincronizado com este dispositivo';

  @override
  String get backup_failed =>
      'Falha na sincronização. Verifique sua conexão e tente novamente.';

  @override
  String get backup_drive_full =>
      'Seu Google Drive está cheio. Libere espaço e tente novamente.';

  @override
  String get profile_statistics => 'Estatísticas';

  @override
  String get profile_settings => 'Configurações';

  @override
  String get profile_about => 'Sobre';

  @override
  String get profile_reset => 'Redefinir';

  @override
  String get profile_reset_title => 'Redefinir o aplicativo?';

  @override
  String get profile_reset_message =>
      'Apenas os dados do aplicativo serão redefinidos. Os arquivos de mídia neste dispositivo não serão excluídos.';

  @override
  String get profile_feedback => 'Feedback';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Nenhum app de e-mail encontrado. Envie um e-mail diretamente para $email.';
  }

  @override
  String get player_play => 'Reproduzir';

  @override
  String get player_pause => 'Pausar';

  @override
  String get player_next => 'Próxima';

  @override
  String get player_previous => 'Anterior';

  @override
  String get player_shuffle => 'Aleatório';

  @override
  String get player_loop => 'Repetir';

  @override
  String get player_share => 'Compartilhar';

  @override
  String get player_mode_sequential => 'Sequencial';

  @override
  String get player_mode_repeat_one => 'Repetir uma';

  @override
  String player_forward(int seconds) {
    return 'Avançar ${seconds}s';
  }

  @override
  String player_rewind(int seconds) {
    return 'Retroceder ${seconds}s';
  }

  @override
  String get player_speed => 'Velocidade de reprodução';

  @override
  String get player_seek_step => 'Intervalo de salto';

  @override
  String get common_reset => 'Redefinir';

  @override
  String get player_nothing_playing => 'Nada em reprodução';

  @override
  String get music_search => 'Pesquisar';

  @override
  String get music_empty =>
      'Ainda não há músicas. Recarregue as músicas do dispositivo.';

  @override
  String get music_remove => 'Remover';

  @override
  String get music_rescan => 'Verificar novamente';

  @override
  String get music_track_info => 'Informações da faixa';

  @override
  String get track_info_artist => 'Artista';

  @override
  String get track_info_duration => 'Duração';

  @override
  String get track_info_location => 'Localização';

  @override
  String get common_unknown => 'Desconhecido';

  @override
  String get permission_title => 'Permissão de armazenamento necessária';

  @override
  String get permission_message =>
      'Precisamos de acesso aos seus arquivos de áudio para verificar e reproduzir músicas locais.';

  @override
  String get permission_allow => 'Permitir';

  @override
  String get permission_deny => 'Agora não';

  @override
  String get permission_open_settings => 'Abrir configurações';

  @override
  String get settings_language => 'Idioma';

  @override
  String get settings_language_system => 'Padrão do sistema';

  @override
  String get settings_theme => 'Tema';

  @override
  String get settings_theme_system => 'Sistema';

  @override
  String get settings_theme_light => 'Claro';

  @override
  String get settings_theme_dark => 'Escuro';

  @override
  String get statistics_total_time => 'Tempo total de audição';

  @override
  String get statistics_play_count => 'Total de reproduções';

  @override
  String get statistics_top_tracks => 'Mais reproduzidas';

  @override
  String get statistics_empty => 'Ainda sem estatísticas';

  @override
  String get statistics_reset => 'Redefinir estatísticas';

  @override
  String get statistics_reset_title => 'Redefinir estatísticas?';

  @override
  String get statistics_reset_message =>
      'Todas as estatísticas de audição neste dispositivo serão excluídas. Esta ação não pode ser desfeita.';

  @override
  String get statistics_reset_message_cloud =>
      'Todas as estatísticas de audição neste dispositivo e no seu backup na nuvem serão excluídas. Esta ação não pode ser desfeita.';

  @override
  String get statistics_reset_confirm => 'Redefinir';

  @override
  String get statistics_chart_title => 'Tempo de audição';

  @override
  String get statistics_chart_week => 'Semana';

  @override
  String get statistics_chart_month => 'Mês';

  @override
  String get statistics_chart_year => 'Ano';

  @override
  String get about_version => 'Versão';

  @override
  String get about_developer => 'Desenvolvedor';

  @override
  String get about_licenses => 'Licenças de código aberto';

  @override
  String get about_privacy => 'Política de privacidade';

  @override
  String get about_open_source => 'Pacotes de código aberto';

  @override
  String get account_guest => 'Convidado';

  @override
  String get account_signed_out_message =>
      'Faça login para sincronizar seus dados entre dispositivos.';

  @override
  String get account_email => 'E-mail';

  @override
  String get account_password => 'Senha';

  @override
  String get account_sign_in => 'Entrar';

  @override
  String get account_sign_up => 'Cadastrar-se';

  @override
  String get account_sign_in_google => 'Entrar com o Google';

  @override
  String get account_sign_in_facebook => 'Entrar com o Facebook';

  @override
  String get account_method_email => 'Entrar com e-mail';

  @override
  String get account_method_phone => 'Entrar com telefone';

  @override
  String get account_phone => 'Número de telefone';

  @override
  String get account_send_code => 'Enviar código';

  @override
  String get account_sms_code => 'Código de verificação';

  @override
  String get account_verify_code => 'Verificar e entrar';

  @override
  String get account_code_sent => 'Enviamos um código de verificação por SMS.';

  @override
  String get account_continue_guest => 'Continuar como convidado';

  @override
  String get account_sign_out => 'Sair';

  @override
  String get account_delete => 'Excluir conta';

  @override
  String get account_delete_confirm =>
      'Tem certeza de que deseja excluir sua conta? Esta ação não pode ser desfeita.';

  @override
  String get account_delete_data => 'Excluir dados da conta';

  @override
  String get account_delete_data_confirm =>
      'Excluir todos os seus dados na nuvem e manter a conta? Esta ação não pode ser desfeita.';

  @override
  String get account_delete_data_done =>
      'Os dados da sua conta foram excluídos.';

  @override
  String get account_forgot_password => 'Esqueceu a senha?';

  @override
  String get account_reset_sent => 'E-mail de redefinição de senha enviado';

  @override
  String get account_anonymous => 'Conta anônima';

  @override
  String get account_unavailable =>
      'Os recursos da conta estão temporariamente indisponíveis.';

  @override
  String get account_sign_in_failed =>
      'Falha ao entrar. Tente novamente mais tarde.';

  @override
  String get account_sign_up_failed => 'Falha ao cadastrar. Tente novamente.';

  @override
  String get account_sign_in_success => 'Sessão iniciada';

  @override
  String get account_invalid_credentials => 'Conta ou senha incorreta';

  @override
  String get account_signed_out => 'Sessão encerrada';

  @override
  String get account_sign_out_failed =>
      'Falha ao sair. Tente novamente mais tarde.';

  @override
  String get account_operation_failed =>
      'A operação falhou. Tente novamente mais tarde.';

  @override
  String get common_cancel => 'Cancelar';

  @override
  String get common_confirm => 'Confirmar';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Excluir';

  @override
  String get common_save => 'Salvar';

  @override
  String get common_undo => 'Desfazer';

  @override
  String get common_redo => 'Refazer';

  @override
  String get common_retry => 'Tentar novamente';

  @override
  String get common_network_offline =>
      'Verifique sua conexão de rede e tente novamente.';

  @override
  String get common_today => 'Hoje';

  @override
  String get common_yesterday => 'Ontem';

  @override
  String get settings_color => 'Cor do tema';

  @override
  String get settings_gradient => 'Tema gradiente';

  @override
  String get settings_gradient_desc =>
      'Usar um fundo gradiente com a cor do tema no player';

  @override
  String get settings_gradient_cover => 'Gradiente da cor da capa';

  @override
  String get settings_gradient_cover_desc =>
      'Usar a cor da capa atual no gradiente do player';

  @override
  String get settings_player_tab => 'Aba padrão do player';

  @override
  String get settings_player_tab_desc => 'Aba exibida ao abrir o player';

  @override
  String get settings_player_tab_artwork => 'Capa';

  @override
  String get settings_player_tab_embedded_lyrics => 'Letra';

  @override
  String get settings_player_tab_full_screen_lyrics => 'Letra em tela cheia';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Faixas sem letra mostram a capa';

  @override
  String get lyrics_import => 'Importar arquivo de letra';

  @override
  String get lyrics_edit_hint =>
      'Cole ou digite a letra aqui. Marcações de tempo LRC são suportadas.';

  @override
  String get lyrics_import_success => 'Letra importada';

  @override
  String get lyrics_import_failed => 'Não foi possível importar a letra';

  @override
  String get lyrics_import_too_large => 'O arquivo de letra é muito grande';

  @override
  String get lyrics_import_empty => 'Nenhuma letra encontrada neste arquivo';

  @override
  String get lyrics_search_online => 'Buscar letra online';

  @override
  String get lyrics_search_online_searching => 'Buscando letra…';

  @override
  String get lyrics_search_online_no_result =>
      'Nenhuma letra encontrada. Tente outras palavras-chave.';

  @override
  String get lyrics_search_online_failed =>
      'Não foi possível buscar a letra. Verifique sua conexão e tente novamente.';

  @override
  String get lyrics_search_online_select => 'Selecione a letra correspondente';

  @override
  String get lyrics_search_online_applied => 'Letra aplicada';

  @override
  String get lyrics_empty => 'Ainda sem letra para esta faixa';

  @override
  String get lyrics_empty_hint => 'Ainda sem letra';

  @override
  String get lyrics_empty_import => 'Importar letra';

  @override
  String get lyrics_download => 'Baixar letra';

  @override
  String get lyrics_download_success => 'Letra salva';

  @override
  String get lyrics_download_failed => 'Não foi possível salvar a letra';

  @override
  String get lyrics_delete => 'Excluir letra';

  @override
  String get lyrics_delete_confirm => 'Excluir a letra desta faixa?';

  @override
  String get lyrics_show => 'Mostrar letra';

  @override
  String get lyrics_hide => 'Sair da letra em tela cheia';

  @override
  String get cover_edit => 'Editar capa';

  @override
  String get lyrics_edit => 'Editar letra';

  @override
  String get lyrics_edit_export => 'Exportar arquivo de letra';

  @override
  String get lyrics_edit_open_file => 'Abrir arquivo de letra';

  @override
  String get cover_add => 'Adicionar capa';

  @override
  String get cover_change => 'Alterar capa';

  @override
  String get cover_remove => 'Remover capa';

  @override
  String get cover_updated => 'Capa atualizada';

  @override
  String get cover_removed => 'Capa removida';

  @override
  String get cover_failed => 'Não foi possível definir a capa';

  @override
  String get cover_too_large => 'A imagem é muito grande';

  @override
  String get cover_unsupported => 'Este formato de imagem não é suportado';

  @override
  String get lyrics_font_size => 'Tamanho da fonte';

  @override
  String get lyrics_text_align => 'Alinhamento do texto';

  @override
  String get lyrics_text_align_left => 'Esquerda';

  @override
  String get lyrics_text_align_center => 'Centro';

  @override
  String get lyrics_text_align_right => 'Direita';

  @override
  String get lyrics_scroll_to_current => 'Sincronizar';

  @override
  String get lyrics_auto_align => 'Sincronizar letra';

  @override
  String get lyrics_auto_resync => 'Ressincronizar letra';

  @override
  String get lyrics_auto_resync_confirm =>
      'Ressincronizar substituirá o tempo atual da letra. Continuar?';

  @override
  String get lyrics_auto_align_compressing => 'Preparando áudio…';

  @override
  String get lyrics_auto_align_uploading => 'Enviando áudio…';

  @override
  String get lyrics_auto_align_aligning => 'Alinhando a letra…';

  @override
  String get lyrics_auto_align_success => 'Letra sincronizada';

  @override
  String get lyrics_auto_align_failed =>
      'Não foi possível sincronizar a letra; texto original mantido';

  @override
  String get lyrics_auto_align_request_success =>
      'Solicitação de sincronização de letra enviada';

  @override
  String get lyrics_auto_align_request_failed =>
      'Falha ao enviar solicitação de sincronização de letra';

  @override
  String get lyrics_upgrade_required =>
      'Esta versão do app está desatualizada. Atualize para a versão mais recente.';

  @override
  String get lyrics_background_busy =>
      'Outra música já está sendo processada. Tente novamente mais tarde.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Tente novamente mais tarde. Processando no momento: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Gerando a letra em segundo plano…';

  @override
  String get lyrics_auto_align_running_background =>
      'Sincronizando a letra em segundo plano…';

  @override
  String get lyrics_auto_align_need_login =>
      'Faça login para usar a sincronização automática';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Limite diário de sincronização atingido, tente amanhã';

  @override
  String get lyrics_auto_align_no_audio => 'Arquivo de áudio não encontrado';

  @override
  String get lyrics_auto_align_network =>
      'Problema de conexão, tente novamente mais tarde';

  @override
  String get lyrics_ai_generate => 'Gerar letra com IA';

  @override
  String get lyrics_ai_generate_compressing => 'Preparando áudio…';

  @override
  String get lyrics_ai_generate_uploading => 'Enviando áudio…';

  @override
  String get lyrics_ai_generate_transcribing => 'Gerando letra…';

  @override
  String get lyrics_ai_generate_success => 'Letra gerada';

  @override
  String get lyrics_ai_generate_failed => 'Não foi possível gerar a letra';

  @override
  String get lyrics_ai_generate_request_success =>
      'Solicitação de geração de letra enviada';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Falha ao enviar solicitação de geração de letra';

  @override
  String get lyrics_ai_generate_need_login =>
      'Faça login para usar a geração automática';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Limite diário de geração atingido, tente amanhã';

  @override
  String get lyrics_ai_generate_no_audio => 'Arquivo de áudio não encontrado';

  @override
  String get lyrics_ai_generate_network =>
      'Problema de conexão, tente novamente mais tarde';

  @override
  String get lyrics_usage_limit_reached =>
      'Limite mensal de uso gratuito atingido. Tente novamente no próximo mês.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Este áudio tem cerca de $audioMinutes min, mas restam apenas $remainingMinutes min de uso gratuito este mês. Use uma faixa mais curta ou tente novamente no próximo mês.';
  }

  @override
  String get lyrics_job_busy => 'Aguarde a conclusão da tarefa de letra atual';

  @override
  String get lyrics_job_processing => 'Processando a letra…';

  @override
  String get lyrics_job_cancelled => 'Tarefa de letra cancelada';

  @override
  String get playback_load_failed => 'Não foi possível reproduzir esta faixa';

  @override
  String get lyrics_action_running_suffix => ' (Em execução)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Ocorreu um erro na solicitação. Tente novamente.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Não foi possível baixar o arquivo de áudio. Tente novamente.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'O serviço de sincronização está temporariamente indisponível. Tente novamente mais tarde.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Não foi possível sincronizar a letra com o áudio.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Não foi possível reconhecer a letra desta música.';

  @override
  String get lyrics_job_error_internal =>
      'Ocorreu um erro. Tente novamente mais tarde.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'A letra foi processada, mas não foi possível salvá-la. Tente novamente.';

  @override
  String get lyrics_job_error_unknown => 'Não foi possível processar a letra.';

  @override
  String get tab_playlists => 'Playlists';

  @override
  String get tab_library => 'Áudio';

  @override
  String get playlist_favorites => 'Favoritos';

  @override
  String get playlist_recently_played => 'Histórico';

  @override
  String get playlist_with_lyrics => 'Com letra';

  @override
  String get library_songs => 'Músicas';

  @override
  String get library_folders => 'Pastas';

  @override
  String get library_sort_playlists_title => 'Ordenar playlists';

  @override
  String get library_sort_folders_title => 'Ordenar pastas';

  @override
  String get library_sort_name => 'Nome';

  @override
  String get library_sort_track_count => 'Número de músicas';

  @override
  String get playlist_clear_recently_played => 'Limpar histórico';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Limpar todo o histórico de reprodução?';

  @override
  String get playlist_new => 'Nova playlist';

  @override
  String get playlist_name_hint => 'Nome da playlist';

  @override
  String get playlist_rename => 'Renomear';

  @override
  String get playlist_delete => 'Excluir playlist';

  @override
  String get playlist_delete_title => 'Excluir playlist?';

  @override
  String get playlist_delete_message =>
      'Tem certeza de que deseja excluir esta playlist?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Excluir \"$name\"?';
  }

  @override
  String get playlist_add_to => 'Adicionar à playlist';

  @override
  String get playlist_add_to_favorites => 'Adicionar aos Favoritos';

  @override
  String get playlist_remove_from_favorites => 'Remover dos Favoritos';

  @override
  String get playlist_add_tracks => 'Adicionar músicas';

  @override
  String get playlist_edit_tracks => 'Editar playlist';

  @override
  String get playlist_all_added => 'Todas as músicas já estão nesta playlist';

  @override
  String get playlist_select_all => 'Selecionar tudo';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Adicionar $count músicas',
      one: 'Adicionar 1 música',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'Desmarcar tudo';

  @override
  String get playlist_remove_all => 'Remover tudo';

  @override
  String get playlist_remove_all_confirm =>
      'Remover todas as músicas exibidas desta playlist?';

  @override
  String get playlist_edit => 'Editar';

  @override
  String playlist_added(String name) {
    return 'Adicionado a \"$name\"';
  }

  @override
  String playlist_removed(String name) {
    return 'Removido de \"$name\"';
  }

  @override
  String get playlist_remove_track => 'Remover da playlist';

  @override
  String get playlist_empty => 'Ainda não há músicas nesta playlist';

  @override
  String get playlists_empty => 'Ainda não há playlists';

  @override
  String get playlist_search_hint => 'O que você quer ouvir?';

  @override
  String get search_tab_field_hint => 'Pesquisar músicas ou letras';

  @override
  String get search_tab_hint =>
      'Pesquise músicas no dispositivo ou letras online';

  @override
  String get search_history => 'Histórico de pesquisa';

  @override
  String get search_history_clear => 'Limpar histórico de pesquisa';

  @override
  String get search_history_clear_confirm =>
      'Tem certeza de que deseja excluir todo o histórico de pesquisa?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Pesquisar a letra de “$keyword”';
  }

  @override
  String get playlist_search_no_result => 'Nenhuma música correspondente';

  @override
  String get playlist_play_all => 'Reproduzir tudo';

  @override
  String get music_folder_all => 'Tudo';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count músicas',
      one: '1 música',
      zero: 'Nenhuma música',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Mais tarde';

  @override
  String get update_ready_message => 'Reinicie para aplicar a atualização';

  @override
  String get update_ready_title => 'Atualização pronta';

  @override
  String get update_restart_action => 'Reiniciar agora';

  @override
  String get update_store_action => 'Atualizar';

  @override
  String get update_store_message =>
      'Uma nova versão está disponível no Google Play';

  @override
  String get update_store_title => 'Atualização disponível';

  @override
  String get output_tasks => 'Tarefas';

  @override
  String get output_tasks_empty => 'Nenhuma tarefa em andamento';

  @override
  String get output_task_generate => 'Gerando';

  @override
  String get output_task_align => 'Sincronizando';

  @override
  String get output_bookmarks => 'Marcadores';

  @override
  String get output_bookmarks_empty =>
      'Ainda não há marcadores. Durante a reprodução, adicione um pelo menu Mais';

  @override
  String get bookmark_add => 'Adicionar marcador';

  @override
  String bookmark_added(String position) {
    return 'Marcador adicionado em $position';
  }

  @override
  String get bookmark_delete => 'Excluir marcador';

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
  String get bookmark_track_list => 'Marcadores desta faixa';

  @override
  String get bookmark_track_empty => 'Ainda não há marcadores nesta faixa';

  @override
  String get bookmark_more => 'Mais marcadores';
}
