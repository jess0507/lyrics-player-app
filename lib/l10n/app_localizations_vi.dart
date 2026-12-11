// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Vietnamese (`vi`).
class AppLocalizationsVi extends AppLocalizations {
  AppLocalizationsVi([String locale = 'vi']) : super(locale);

  @override
  String get app_title => 'Trình phát lời bài hát';

  @override
  String get migration_loading_message =>
      'Việc này chỉ diễn ra một lần sau khi cập nhật. Vui lòng không đóng ứng dụng.';

  @override
  String get music_library_refresh_title => 'Làm mới thư viện nhạc';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'Nhạc';

  @override
  String get tab_player => 'Trình phát';

  @override
  String get tab_profile => 'Cá nhân';

  @override
  String get tab_more => 'Thêm';

  @override
  String get tab_tools => 'Công cụ';

  @override
  String get tools_lyrics => 'Tạo lời bài hát';

  @override
  String get tools_lyrics_desc => 'Tạo hoặc nhập lời bài hát';

  @override
  String get tools_lyrics_view_edit => 'Xem / chỉnh sửa lời bài hát';

  @override
  String get tools_lyrics_edit_desc => 'Tự nhập hoặc sửa lời bài hát';

  @override
  String get tools_cover_desc => 'Đặt ảnh bìa tùy chỉnh';

  @override
  String get tools_select_audio => 'Chọn âm thanh';

  @override
  String get tools_pick_from_files => 'Chọn từ tệp';

  @override
  String get tools_file_imported => 'Đã thêm vào thư viện nhạc';

  @override
  String get tools_file_import_failed =>
      'Không thể nhập tệp này vào thư viện nhạc.';

  @override
  String get tools_all_audios => 'Tất cả âm thanh';

  @override
  String get tools_sort_by => 'Sắp xếp theo';

  @override
  String get tools_sort_custom => 'Thứ tự danh sách phát';

  @override
  String get tools_sort_time_added => 'Thời gian thêm';

  @override
  String get tools_sort_name => 'Tên âm thanh';

  @override
  String get tools_sort_duration => 'Thời lượng';

  @override
  String get tools_sort_size => 'Kích thước';

  @override
  String get tools_sort_play_count => 'Số lượt phát';

  @override
  String get tools_sort_last_played => 'Phát gần đây';

  @override
  String get tools_sort_new_to_old => 'Từ mới đến cũ';

  @override
  String get tools_sort_old_to_new => 'Từ cũ đến mới';

  @override
  String get tools_sort_a_to_z => 'Từ A đến Z';

  @override
  String get tools_sort_z_to_a => 'Từ Z đến A';

  @override
  String get tools_sort_large_to_small => 'Từ lớn đến nhỏ';

  @override
  String get tools_sort_small_to_large => 'Từ nhỏ đến lớn';

  @override
  String get tools_sort_most_to_least => 'Từ nhiều đến ít';

  @override
  String get tools_sort_least_to_most => 'Từ ít đến nhiều';

  @override
  String get tools_lyrics_preview => 'Xem trước lời bài hát';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'Bước $current/$total';
  }

  @override
  String get profile_account => 'Tài khoản';

  @override
  String get backup_link => 'Liên kết Google Drive';

  @override
  String get backup_unlink => 'Hủy liên kết';

  @override
  String get backup_relink => 'Liên kết lại';

  @override
  String get backup_not_linked => 'Chưa liên kết';

  @override
  String get backup_busy => 'Đang đồng bộ. Vui lòng đợi một chút.';

  @override
  String backup_linked_as(String email) {
    return 'Đã liên kết với $email';
  }

  @override
  String get backup_needs_relink =>
      'Ủy quyền đã hết hạn. Vui lòng liên kết lại Google Drive.';

  @override
  String get backup_link_failed => 'Liên kết thất bại. Vui lòng thử lại.';

  @override
  String get backup_unlink_confirm =>
      'Sau khi hủy liên kết, sao lưu sẽ dừng. Các tệp sao lưu trên Google Drive vẫn được giữ lại.';

  @override
  String get backup_cloud_found_title => 'Chọn dữ liệu sao lưu';

  @override
  String get backup_cloud_found_message =>
      'Đã có bản sao lưu trên đám mây. Hãy chọn dùng dữ liệu đám mây hoặc giữ dữ liệu của thiết bị này.';

  @override
  String get backup_cloud_found_more => 'Thêm';

  @override
  String get backup_cloud_found_includes => 'Bản sao lưu bao gồm:';

  @override
  String get backup_item_settings => 'Cài đặt';

  @override
  String get backup_item_playlists => 'Danh sách phát';

  @override
  String get backup_item_statistics => 'Thống kê nghe';

  @override
  String get backup_item_lyrics => 'Lời bài hát';

  @override
  String get backup_use_cloud => 'Dùng bản sao lưu';

  @override
  String get backup_keep_local => 'Giữ dữ liệu thiết bị';

  @override
  String get backup_last_backed_up => 'Sao lưu gần nhất';

  @override
  String get backup_never_backed_up => 'Chưa đồng bộ';

  @override
  String get backup_sync_now => 'Đồng bộ ngay';

  @override
  String get backup_description =>
      'Bản sao lưu gồm cài đặt, danh sách phát, thống kê nghe và lời bài hát. Tệp nhạc không được tải lên. Bản sao lưu được lưu trong vùng dữ liệu ứng dụng của Google Drive của chính bạn; bạn có thể xem hoặc xóa trong Cài đặt Google Drive → Quản lý ứng dụng.';

  @override
  String get backup_done => 'Đã đồng bộ lên đám mây';

  @override
  String get backup_restored => 'Đã đồng bộ về thiết bị này';

  @override
  String get backup_failed =>
      'Đồng bộ thất bại. Vui lòng kiểm tra kết nối mạng rồi thử lại.';

  @override
  String get backup_drive_full =>
      'Google Drive của bạn đã đầy. Hãy giải phóng dung lượng rồi thử lại.';

  @override
  String get profile_statistics => 'Thống kê';

  @override
  String get profile_settings => 'Cài đặt';

  @override
  String get profile_about => 'Giới thiệu';

  @override
  String get profile_reset => 'Đặt lại';

  @override
  String get profile_reset_title => 'Đặt lại ứng dụng?';

  @override
  String get profile_reset_message =>
      'Chỉ dữ liệu ứng dụng được đặt lại. Các tệp phương tiện trên thiết bị này sẽ không bị xóa.';

  @override
  String get profile_feedback => 'Góp ý';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'Không tìm thấy ứng dụng thư. Vui lòng gửi email trực tiếp đến $email.';
  }

  @override
  String get player_play => 'Phát';

  @override
  String get player_pause => 'Tạm dừng';

  @override
  String get player_next => 'Tiếp theo';

  @override
  String get player_previous => 'Trước đó';

  @override
  String get player_shuffle => 'Phát ngẫu nhiên';

  @override
  String get player_loop => 'Lặp lại';

  @override
  String get player_share => 'Chia sẻ';

  @override
  String get player_mode_sequential => 'Tuần tự';

  @override
  String get player_mode_repeat_one => 'Lặp lại một bài';

  @override
  String player_forward(int seconds) {
    return 'Tua tới $seconds giây';
  }

  @override
  String player_rewind(int seconds) {
    return 'Tua lại $seconds giây';
  }

  @override
  String get player_speed => 'Tốc độ phát';

  @override
  String get player_seek_step => 'Khoảng tua';

  @override
  String get common_reset => 'Đặt lại';

  @override
  String get player_nothing_playing => 'Không có gì đang phát';

  @override
  String get music_search => 'Tìm kiếm';

  @override
  String get music_empty =>
      'Chưa có nhạc. Vui lòng tải lại bài hát từ thiết bị.';

  @override
  String get music_remove => 'Xóa';

  @override
  String get music_rescan => 'Quét lại';

  @override
  String get music_track_info => 'Thông tin bản nhạc';

  @override
  String get track_info_artist => 'Nghệ sĩ';

  @override
  String get track_info_duration => 'Thời lượng';

  @override
  String get track_info_location => 'Vị trí';

  @override
  String get common_unknown => 'Không rõ';

  @override
  String get permission_title => 'Cần quyền truy cập bộ nhớ';

  @override
  String get permission_message =>
      'Chúng tôi cần quyền truy cập tệp âm thanh để quét và phát nhạc cục bộ.';

  @override
  String get permission_allow => 'Cho phép';

  @override
  String get permission_deny => 'Để sau';

  @override
  String get permission_open_settings => 'Mở cài đặt';

  @override
  String get settings_language => 'Ngôn ngữ';

  @override
  String get settings_language_system => 'Mặc định hệ thống';

  @override
  String get settings_theme => 'Giao diện';

  @override
  String get settings_theme_system => 'Hệ thống';

  @override
  String get settings_theme_light => 'Sáng';

  @override
  String get settings_theme_dark => 'Tối';

  @override
  String get statistics_total_time => 'Tổng thời gian nghe';

  @override
  String get statistics_play_count => 'Tổng lượt phát';

  @override
  String get statistics_top_tracks => 'Nghe nhiều nhất';

  @override
  String get statistics_empty => 'Chưa có thống kê';

  @override
  String get statistics_reset => 'Đặt lại thống kê';

  @override
  String get statistics_reset_title => 'Đặt lại thống kê?';

  @override
  String get statistics_reset_message =>
      'Tất cả thống kê nghe trên thiết bị này sẽ bị xóa. Không thể hoàn tác.';

  @override
  String get statistics_reset_message_cloud =>
      'Tất cả thống kê nghe trên thiết bị này và bản sao lưu đám mây của bạn sẽ bị xóa. Không thể hoàn tác.';

  @override
  String get statistics_reset_confirm => 'Đặt lại';

  @override
  String get statistics_chart_title => 'Thời gian nghe';

  @override
  String get statistics_chart_week => 'Tuần';

  @override
  String get statistics_chart_month => 'Tháng';

  @override
  String get statistics_chart_year => 'Năm';

  @override
  String get about_version => 'Phiên bản';

  @override
  String get about_developer => 'Nhà phát triển';

  @override
  String get about_licenses => 'Giấy phép mã nguồn mở';

  @override
  String get about_privacy => 'Chính sách quyền riêng tư';

  @override
  String get about_open_source => 'Gói mã nguồn mở';

  @override
  String get account_guest => 'Khách';

  @override
  String get account_signed_out_message =>
      'Đăng nhập để đồng bộ dữ liệu trên các thiết bị.';

  @override
  String get account_email => 'Email';

  @override
  String get account_password => 'Mật khẩu';

  @override
  String get account_sign_in => 'Đăng nhập';

  @override
  String get account_sign_up => 'Đăng ký';

  @override
  String get account_sign_in_google => 'Đăng nhập bằng Google';

  @override
  String get account_sign_in_facebook => 'Đăng nhập bằng Facebook';

  @override
  String get account_method_email => 'Đăng nhập bằng email';

  @override
  String get account_method_phone => 'Đăng nhập bằng số điện thoại';

  @override
  String get account_phone => 'Số điện thoại';

  @override
  String get account_send_code => 'Gửi mã';

  @override
  String get account_sms_code => 'Mã xác minh';

  @override
  String get account_verify_code => 'Xác minh và đăng nhập';

  @override
  String get account_code_sent =>
      'Chúng tôi đã gửi mã xác minh cho bạn qua SMS.';

  @override
  String get account_continue_guest => 'Tiếp tục với tư cách khách';

  @override
  String get account_sign_out => 'Đăng xuất';

  @override
  String get account_delete => 'Xóa tài khoản';

  @override
  String get account_delete_confirm =>
      'Bạn có chắc chắn muốn xóa tài khoản không? Không thể hoàn tác.';

  @override
  String get account_delete_data => 'Xóa dữ liệu tài khoản';

  @override
  String get account_delete_data_confirm =>
      'Xóa tất cả dữ liệu đám mây nhưng vẫn giữ tài khoản? Không thể hoàn tác.';

  @override
  String get account_delete_data_done =>
      'Dữ liệu tài khoản của bạn đã được xóa.';

  @override
  String get account_forgot_password => 'Quên mật khẩu?';

  @override
  String get account_reset_sent => 'Đã gửi email đặt lại mật khẩu';

  @override
  String get account_anonymous => 'Tài khoản ẩn danh';

  @override
  String get account_unavailable =>
      'Tính năng tài khoản tạm thời không khả dụng.';

  @override
  String get account_sign_in_failed =>
      'Đăng nhập thất bại. Vui lòng thử lại sau.';

  @override
  String get account_sign_up_failed =>
      'Đăng ký không thành công. Vui lòng thử lại.';

  @override
  String get account_sign_in_success => 'Đã đăng nhập';

  @override
  String get account_invalid_credentials =>
      'Tài khoản hoặc mật khẩu không đúng';

  @override
  String get account_signed_out => 'Đã đăng xuất';

  @override
  String get account_sign_out_failed =>
      'Đăng xuất thất bại. Vui lòng thử lại sau.';

  @override
  String get account_operation_failed =>
      'Thao tác không thành công. Vui lòng thử lại sau.';

  @override
  String get common_cancel => 'Hủy';

  @override
  String get common_confirm => 'Xác nhận';

  @override
  String get common_ok => 'OK';

  @override
  String get common_delete => 'Xóa';

  @override
  String get common_save => 'Lưu';

  @override
  String get common_undo => 'Hoàn tác';

  @override
  String get common_redo => 'Làm lại';

  @override
  String get common_retry => 'Thử lại';

  @override
  String get common_network_offline =>
      'Vui lòng kiểm tra kết nối mạng và thử lại.';

  @override
  String get common_today => 'Hôm nay';

  @override
  String get common_yesterday => 'Hôm qua';

  @override
  String get settings_color => 'Màu giao diện';

  @override
  String get settings_gradient => 'Chủ đề chuyển sắc';

  @override
  String get settings_gradient_desc =>
      'Dùng nền chuyển sắc theo màu chủ đề trong trình phát';

  @override
  String get settings_gradient_cover => 'Chuyển sắc theo ảnh bìa';

  @override
  String get settings_gradient_cover_desc =>
      'Dùng màu ảnh bìa hiện tại cho nền chuyển sắc của trình phát';

  @override
  String get settings_player_tab => 'Tab mặc định của trình phát';

  @override
  String get settings_player_tab_desc => 'Tab hiển thị khi mở trình phát';

  @override
  String get settings_player_tab_artwork => 'Ảnh bìa';

  @override
  String get settings_player_tab_embedded_lyrics => 'Lời bài hát';

  @override
  String get settings_player_tab_full_screen_lyrics =>
      'Lời bài hát toàn màn hình';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'Bài hát không có lời sẽ hiển thị ảnh bìa';

  @override
  String get lyrics_import => 'Nhập tệp lời bài hát';

  @override
  String get lyrics_edit_hint =>
      'Dán hoặc nhập lời bài hát tại đây. Hỗ trợ dấu thời gian LRC.';

  @override
  String get lyrics_import_success => 'Đã nhập lời bài hát';

  @override
  String get lyrics_import_failed => 'Không thể nhập lời bài hát';

  @override
  String get lyrics_import_too_large => 'Tệp lời bài hát quá lớn';

  @override
  String get lyrics_import_empty => 'Không tìm thấy lời bài hát trong tệp này';

  @override
  String get lyrics_search_online => 'Tìm lời bài hát trực tuyến';

  @override
  String get lyrics_search_online_searching => 'Đang tìm lời bài hát…';

  @override
  String get lyrics_search_online_no_result =>
      'Không tìm thấy lời bài hát. Hãy thử từ khóa khác.';

  @override
  String get lyrics_search_online_failed =>
      'Không thể tìm lời bài hát. Kiểm tra kết nối rồi thử lại.';

  @override
  String get lyrics_search_online_select => 'Chọn lời bài hát phù hợp';

  @override
  String get lyrics_search_online_applied => 'Đã áp dụng lời bài hát';

  @override
  String get lyrics_empty => 'Chưa có lời cho bài hát này';

  @override
  String get lyrics_empty_hint => 'Chưa có lời bài hát';

  @override
  String get lyrics_empty_import => 'Nhập lời bài hát';

  @override
  String get lyrics_download => 'Tải lời bài hát xuống';

  @override
  String get lyrics_download_success => 'Đã lưu lời bài hát';

  @override
  String get lyrics_download_failed => 'Không thể lưu lời bài hát';

  @override
  String get lyrics_delete => 'Xóa lời bài hát';

  @override
  String get lyrics_delete_confirm => 'Xóa lời của bài hát này?';

  @override
  String get lyrics_show => 'Hiện lời bài hát';

  @override
  String get lyrics_hide => 'Thoát lời bài hát toàn màn hình';

  @override
  String get cover_edit => 'Chỉnh sửa ảnh bìa';

  @override
  String get lyrics_edit => 'Chỉnh sửa lời bài hát';

  @override
  String get lyrics_edit_export => 'Xuất tệp lời bài hát';

  @override
  String get lyrics_edit_open_file => 'Mở tệp lời bài hát';

  @override
  String get cover_add => 'Thêm ảnh bìa';

  @override
  String get cover_change => 'Đổi ảnh bìa';

  @override
  String get cover_remove => 'Xóa ảnh bìa';

  @override
  String get cover_updated => 'Đã cập nhật ảnh bìa';

  @override
  String get cover_removed => 'Đã xóa ảnh bìa';

  @override
  String get cover_failed => 'Không thể đặt ảnh bìa';

  @override
  String get cover_too_large => 'Ảnh quá lớn';

  @override
  String get cover_unsupported => 'Định dạng ảnh này không được hỗ trợ';

  @override
  String get lyrics_font_size => 'Cỡ chữ';

  @override
  String get lyrics_text_align => 'Căn chỉnh văn bản';

  @override
  String get lyrics_text_align_left => 'Trái';

  @override
  String get lyrics_text_align_center => 'Giữa';

  @override
  String get lyrics_text_align_right => 'Phải';

  @override
  String get lyrics_scroll_to_current => 'Đồng bộ';

  @override
  String get lyrics_auto_align => 'Đồng bộ lời bài hát';

  @override
  String get lyrics_auto_resync => 'Đồng bộ lại lời bài hát';

  @override
  String get lyrics_auto_resync_confirm =>
      'Đồng bộ lại sẽ thay thế thời gian hiện tại của lời bài hát. Tiếp tục?';

  @override
  String get lyrics_auto_align_compressing => 'Đang chuẩn bị âm thanh…';

  @override
  String get lyrics_auto_align_uploading => 'Đang tải âm thanh lên…';

  @override
  String get lyrics_auto_align_aligning => 'Đang căn chỉnh lời…';

  @override
  String get lyrics_auto_align_success => 'Đã đồng bộ lời';

  @override
  String get lyrics_auto_align_failed =>
      'Không thể đồng bộ lời; đã giữ lời gốc';

  @override
  String get lyrics_auto_align_request_success =>
      'Đã gửi yêu cầu đồng bộ lời bài hát';

  @override
  String get lyrics_auto_align_request_failed =>
      'Gửi yêu cầu đồng bộ lời bài hát không thành công';

  @override
  String get lyrics_upgrade_required =>
      'Phiên bản ứng dụng đã cũ. Vui lòng cập nhật lên phiên bản mới nhất.';

  @override
  String get lyrics_background_busy =>
      'Một bài hát khác đang được xử lý. Vui lòng thử lại sau.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'Vui lòng thử lại sau. Đang xử lý: \"$title\".';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'Đang tạo lời bài hát trong nền…';

  @override
  String get lyrics_auto_align_running_background =>
      'Đang đồng bộ lời bài hát trong nền…';

  @override
  String get lyrics_auto_align_need_login =>
      'Đăng nhập để dùng tự động đồng bộ';

  @override
  String get lyrics_auto_align_rate_limited =>
      'Đã đạt giới hạn đồng bộ trong ngày, thử lại vào ngày mai';

  @override
  String get lyrics_auto_align_no_audio => 'Không tìm thấy tệp âm thanh';

  @override
  String get lyrics_auto_align_network => 'Sự cố kết nối, thử lại sau';

  @override
  String get lyrics_ai_generate => 'Tạo lời bài hát bằng AI';

  @override
  String get lyrics_ai_generate_compressing => 'Đang chuẩn bị âm thanh…';

  @override
  String get lyrics_ai_generate_uploading => 'Đang tải âm thanh lên…';

  @override
  String get lyrics_ai_generate_transcribing => 'Đang tạo lời…';

  @override
  String get lyrics_ai_generate_success => 'Đã tạo lời';

  @override
  String get lyrics_ai_generate_failed => 'Không thể tạo lời';

  @override
  String get lyrics_ai_generate_request_success =>
      'Đã gửi yêu cầu tạo lời bài hát';

  @override
  String get lyrics_ai_generate_request_failed =>
      'Gửi yêu cầu tạo lời bài hát không thành công';

  @override
  String get lyrics_ai_generate_need_login =>
      'Đăng nhập để dùng tự động tạo lời';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'Đã đạt giới hạn tạo lời trong ngày, thử lại vào ngày mai';

  @override
  String get lyrics_ai_generate_no_audio => 'Không tìm thấy tệp âm thanh';

  @override
  String get lyrics_ai_generate_network => 'Sự cố kết nối, thử lại sau';

  @override
  String get lyrics_usage_limit_reached =>
      'Đã đạt giới hạn sử dụng miễn phí trong tháng. Vui lòng thử lại vào tháng sau.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'Âm thanh này dài khoảng $audioMinutes phút, nhưng tháng này chỉ còn $remainingMinutes phút sử dụng miễn phí. Hãy thử bài ngắn hơn hoặc thử lại vào tháng sau.';
  }

  @override
  String get lyrics_job_busy => 'Vui lòng đợi tác vụ lời hiện tại hoàn tất';

  @override
  String get lyrics_job_processing => 'Đang xử lý lời bài hát…';

  @override
  String get lyrics_job_cancelled => 'Đã hủy tác vụ lời bài hát';

  @override
  String get playback_load_failed => 'Không thể phát bài hát này';

  @override
  String get lyrics_action_running_suffix => ' (Đang chạy)';

  @override
  String get lyrics_job_error_invalid_request =>
      'Đã xảy ra lỗi với yêu cầu. Vui lòng thử lại.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'Không thể tải xuống tệp âm thanh. Vui lòng thử lại.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'Dịch vụ đồng bộ tạm thời không khả dụng. Vui lòng thử lại sau.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'Không thể đồng bộ lời với âm thanh.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'Không thể nhận dạng lời của bài hát này.';

  @override
  String get lyrics_job_error_internal =>
      'Đã xảy ra lỗi. Vui lòng thử lại sau.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'Lời đã được xử lý nhưng không thể lưu. Vui lòng thử lại.';

  @override
  String get lyrics_job_error_unknown => 'Không thể xử lý lời bài hát.';

  @override
  String get tab_playlists => 'Danh sách phát';

  @override
  String get tab_library => 'Âm thanh';

  @override
  String get playlist_favorites => 'Yêu thích';

  @override
  String get playlist_recently_played => 'Lịch sử phát';

  @override
  String get playlist_with_lyrics => 'Có lời bài hát';

  @override
  String get library_songs => 'Bài hát';

  @override
  String get library_folders => 'Thư mục';

  @override
  String get library_sort_playlists_title => 'Sắp xếp danh sách phát';

  @override
  String get library_sort_folders_title => 'Sắp xếp thư mục';

  @override
  String get library_sort_name => 'Tên';

  @override
  String get library_sort_track_count => 'Số bài hát';

  @override
  String get playlist_clear_recently_played => 'Xóa lịch sử';

  @override
  String get playlist_clear_recently_played_confirm =>
      'Xóa toàn bộ lịch sử phát?';

  @override
  String get playlist_new => 'Danh sách phát mới';

  @override
  String get playlist_name_hint => 'Tên danh sách phát';

  @override
  String get playlist_rename => 'Đổi tên';

  @override
  String get playlist_delete => 'Xóa danh sách phát';

  @override
  String get playlist_delete_title => 'Xóa danh sách phát?';

  @override
  String get playlist_delete_message =>
      'Bạn có chắc muốn xóa danh sách phát này không?';

  @override
  String playlist_delete_confirm(String name) {
    return 'Xóa \"$name\"?';
  }

  @override
  String get playlist_add_to => 'Thêm vào danh sách phát';

  @override
  String get playlist_add_to_favorites => 'Thêm vào Yêu thích';

  @override
  String get playlist_remove_from_favorites => 'Xóa khỏi Yêu thích';

  @override
  String get playlist_add_tracks => 'Thêm bài hát';

  @override
  String get playlist_edit_tracks => 'Chỉnh sửa danh sách phát';

  @override
  String get playlist_all_added =>
      'Tất cả bài hát đã có trong danh sách phát này';

  @override
  String get playlist_select_all => 'Chọn tất cả';

  @override
  String playlist_add_tracks_count(int count) {
    return 'Thêm $count bài hát';
  }

  @override
  String get playlist_deselect_all => 'Bỏ chọn tất cả';

  @override
  String get playlist_remove_all => 'Xóa tất cả';

  @override
  String get playlist_remove_all_confirm =>
      'Xóa tất cả bài hát đang hiển thị khỏi danh sách phát này?';

  @override
  String get playlist_edit => 'Sửa';

  @override
  String playlist_added(String name) {
    return 'Đã thêm vào \"$name\"';
  }

  @override
  String playlist_removed(String name) {
    return 'Đã xóa khỏi \"$name\"';
  }

  @override
  String get playlist_remove_track => 'Xóa khỏi danh sách phát';

  @override
  String get playlist_empty => 'Danh sách phát này chưa có bài hát nào';

  @override
  String get playlists_empty => 'Chưa có danh sách phát nào';

  @override
  String get playlist_search_hint => 'Bạn muốn nghe gì?';

  @override
  String get search_tab_field_hint => 'Tìm bài hát hoặc lời bài hát';

  @override
  String get search_tab_hint =>
      'Tìm bài hát trên thiết bị hoặc lời bài hát trực tuyến';

  @override
  String get search_history => 'Lịch sử tìm kiếm';

  @override
  String get search_history_clear => 'Xóa lịch sử tìm kiếm';

  @override
  String get search_history_clear_confirm =>
      'Bạn có chắc muốn xóa toàn bộ lịch sử tìm kiếm không?';

  @override
  String search_lyrics_for(String keyword) {
    return 'Tìm lời bài hát cho “$keyword”';
  }

  @override
  String get playlist_search_no_result => 'Không có bài hát phù hợp';

  @override
  String get playlist_play_all => 'Phát tất cả';

  @override
  String get music_folder_all => 'Tất cả';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count bài hát',
      zero: 'Không có bài hát',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'Để sau';

  @override
  String get update_ready_message => 'Khởi động lại để áp dụng bản cập nhật';

  @override
  String get update_ready_title => 'Bản cập nhật đã sẵn sàng';

  @override
  String get update_restart_action => 'Khởi động lại ngay';

  @override
  String get update_store_action => 'Cập nhật';

  @override
  String get update_store_message => 'Đã có phiên bản mới trên Google Play';

  @override
  String get update_store_title => 'Có bản cập nhật';

  @override
  String get output_tasks => 'Tác vụ';

  @override
  String get output_tasks_empty => 'Không có tác vụ nào đang chạy';

  @override
  String get output_task_generate => 'Đang tạo';

  @override
  String get output_task_align => 'Đang đồng bộ';

  @override
  String get output_bookmarks => 'Dấu trang';

  @override
  String get output_bookmarks_empty =>
      'Chưa có dấu trang. Khi đang phát, hãy thêm từ menu Thêm';

  @override
  String get bookmark_add => 'Thêm dấu trang';

  @override
  String bookmark_added(String position) {
    return 'Đã thêm dấu trang tại $position';
  }

  @override
  String get bookmark_delete => 'Xóa dấu trang';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dấu trang',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'Ghi chú';

  @override
  String get bookmark_track_list => 'Dấu trang của bài hát này';

  @override
  String get bookmark_track_empty => 'Bài hát này chưa có dấu trang';

  @override
  String get bookmark_more => 'Xem thêm dấu trang';
}
