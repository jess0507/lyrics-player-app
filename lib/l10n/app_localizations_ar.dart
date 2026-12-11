// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get app_title => 'مشغّل الكلمات';

  @override
  String get migration_loading_message =>
      'يحدث هذا مرة واحدة فقط بعد التحديث. يُرجى إبقاء التطبيق مفتوحًا.';

  @override
  String get music_library_refresh_title => 'تحديث مكتبة الموسيقى';

  @override
  String music_library_refresh_progress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get tab_music_list => 'الموسيقى';

  @override
  String get tab_player => 'المشغل';

  @override
  String get tab_profile => 'حسابي';

  @override
  String get tab_more => 'المزيد';

  @override
  String get tab_tools => 'الأدوات';

  @override
  String get tools_lyrics => 'إنشاء الكلمات';

  @override
  String get tools_lyrics_desc => 'إنشاء كلمات الأغنية أو استيرادها';

  @override
  String get tools_lyrics_view_edit => 'عرض / تعديل كلمات الأغنية';

  @override
  String get tools_lyrics_edit_desc => 'كتابة الكلمات أو تصحيحها يدويًا';

  @override
  String get tools_cover_desc => 'تعيين غلاف مخصص';

  @override
  String get tools_select_audio => 'اختيار ملف صوتي';

  @override
  String get tools_pick_from_files => 'اختيار من الملفات';

  @override
  String get tools_file_imported => 'تمت الإضافة إلى مكتبة الموسيقى';

  @override
  String get tools_file_import_failed =>
      'تعذّر استيراد هذا الملف إلى مكتبة الموسيقى.';

  @override
  String get tools_all_audios => 'كل الملفات الصوتية';

  @override
  String get tools_sort_by => 'ترتيب حسب';

  @override
  String get tools_sort_custom => 'ترتيب القائمة';

  @override
  String get tools_sort_time_added => 'وقت الإضافة';

  @override
  String get tools_sort_name => 'اسم الملف الصوتي';

  @override
  String get tools_sort_duration => 'المدة';

  @override
  String get tools_sort_size => 'الحجم';

  @override
  String get tools_sort_play_count => 'عدد مرات التشغيل';

  @override
  String get tools_sort_last_played => 'آخر تشغيل';

  @override
  String get tools_sort_new_to_old => 'من الأحدث إلى الأقدم';

  @override
  String get tools_sort_old_to_new => 'من الأقدم إلى الأحدث';

  @override
  String get tools_sort_a_to_z => 'من A إلى Z';

  @override
  String get tools_sort_z_to_a => 'من Z إلى A';

  @override
  String get tools_sort_large_to_small => 'من الأكبر إلى الأصغر';

  @override
  String get tools_sort_small_to_large => 'من الأصغر إلى الأكبر';

  @override
  String get tools_sort_most_to_least => 'من الأكثر إلى الأقل';

  @override
  String get tools_sort_least_to_most => 'من الأقل إلى الأكثر';

  @override
  String get tools_lyrics_preview => 'معاينة كلمات الأغنية';

  @override
  String tools_lyrics_job_step(int current, int total) {
    return 'الخطوة $current/$total';
  }

  @override
  String get profile_account => 'الحساب';

  @override
  String get backup_link => 'ربط Google Drive';

  @override
  String get backup_unlink => 'إلغاء الربط';

  @override
  String get backup_relink => 'إعادة الربط';

  @override
  String get backup_not_linked => 'غير مرتبط';

  @override
  String get backup_busy => 'المزامنة جارية. يرجى الانتظار قليلاً.';

  @override
  String backup_linked_as(String email) {
    return 'مرتبط بحساب $email';
  }

  @override
  String get backup_needs_relink =>
      'انتهت صلاحية التفويض. يرجى إعادة ربط Google Drive.';

  @override
  String get backup_link_failed => 'فشل الربط. يرجى المحاولة مرة أخرى.';

  @override
  String get backup_unlink_confirm =>
      'سيتوقف النسخ الاحتياطي بعد إلغاء الربط. سيتم الاحتفاظ بملفات النسخ الاحتياطي على Google Drive.';

  @override
  String get backup_cloud_found_title => 'اختيار بيانات النسخة الاحتياطية';

  @override
  String get backup_cloud_found_message =>
      'توجد نسخة احتياطية في السحابة بالفعل. اختر استخدام بيانات السحابة أو الاحتفاظ ببيانات هذا الجهاز.';

  @override
  String get backup_cloud_found_more => 'المزيد';

  @override
  String get backup_cloud_found_includes => 'تتضمن النسخة الاحتياطية:';

  @override
  String get backup_item_settings => 'الإعدادات';

  @override
  String get backup_item_playlists => 'قوائم التشغيل';

  @override
  String get backup_item_statistics => 'إحصاءات الاستماع';

  @override
  String get backup_item_lyrics => 'كلمات الأغاني';

  @override
  String get backup_use_cloud => 'استخدام النسخة الاحتياطية';

  @override
  String get backup_keep_local => 'الاحتفاظ ببيانات الجهاز';

  @override
  String get backup_last_backed_up => 'آخر نسخة احتياطية';

  @override
  String get backup_never_backed_up => 'لم تتم المزامنة بعد';

  @override
  String get backup_sync_now => 'المزامنة الآن';

  @override
  String get backup_description =>
      'تشمل النسخة الاحتياطية الإعدادات وقوائم التشغيل وإحصاءات الاستماع وكلمات الأغاني. لا يتم رفع ملفات الموسيقى. تُحفظ النسخ الاحتياطية في منطقة بيانات التطبيق ضمن Google Drive الخاص بك؛ يمكنك عرضها أو حذفها من إعدادات Google Drive ← إدارة التطبيقات.';

  @override
  String get backup_done => 'تمت المزامنة إلى السحابة';

  @override
  String get backup_restored => 'تمت المزامنة إلى هذا الجهاز';

  @override
  String get backup_failed => 'فشلت المزامنة. تحقق من اتصالك وحاول مرة أخرى.';

  @override
  String get backup_drive_full =>
      'مساحة Google Drive ممتلئة. حرّر بعض المساحة وحاول مرة أخرى.';

  @override
  String get profile_statistics => 'الإحصائيات';

  @override
  String get profile_settings => 'الإعدادات';

  @override
  String get profile_about => 'حول';

  @override
  String get profile_reset => 'إعادة تعيين';

  @override
  String get profile_reset_title => 'هل تريد إعادة تعيين التطبيق؟';

  @override
  String get profile_reset_message =>
      'سيتم إعادة تعيين بيانات التطبيق فقط. لن يتم حذف ملفات الوسائط على هذا الجهاز.';

  @override
  String get profile_feedback => 'ملاحظات';

  @override
  String profile_feedback_no_mail_app(String email) {
    return 'لم يتم العثور على تطبيق بريد. يرجى مراسلة $email مباشرةً.';
  }

  @override
  String get player_play => 'تشغيل';

  @override
  String get player_pause => 'إيقاف مؤقت';

  @override
  String get player_next => 'التالي';

  @override
  String get player_previous => 'السابق';

  @override
  String get player_shuffle => 'تشغيل عشوائي';

  @override
  String get player_loop => 'تكرار';

  @override
  String get player_share => 'مشاركة';

  @override
  String get player_mode_sequential => 'التشغيل بالترتيب';

  @override
  String get player_mode_repeat_one => 'تكرار واحد';

  @override
  String player_forward(int seconds) {
    return 'تقديم $seconds ثوانٍ';
  }

  @override
  String player_rewind(int seconds) {
    return 'ترجيع $seconds ثوانٍ';
  }

  @override
  String get player_speed => 'سرعة التشغيل';

  @override
  String get player_seek_step => 'فاصل التخطي';

  @override
  String get common_reset => 'إعادة تعيين';

  @override
  String get player_nothing_playing => 'لا يوجد تشغيل حالي';

  @override
  String get music_search => 'بحث';

  @override
  String get music_empty =>
      'لا توجد موسيقى بعد. يرجى إعادة تحميل الأغاني من جهازك.';

  @override
  String get music_remove => 'إزالة';

  @override
  String get music_rescan => 'إعادة الفحص';

  @override
  String get music_track_info => 'معلومات المقطع';

  @override
  String get track_info_artist => 'الفنان';

  @override
  String get track_info_duration => 'المدة';

  @override
  String get track_info_location => 'الموقع';

  @override
  String get common_unknown => 'غير معروف';

  @override
  String get permission_title => 'مطلوب إذن التخزين';

  @override
  String get permission_message =>
      'نحتاج إلى الوصول إلى ملفاتك الصوتية لفحص الموسيقى المحلية وتشغيلها.';

  @override
  String get permission_allow => 'السماح';

  @override
  String get permission_deny => 'ليس الآن';

  @override
  String get permission_open_settings => 'فتح الإعدادات';

  @override
  String get settings_language => 'اللغة';

  @override
  String get settings_language_system => 'إعداد النظام الافتراضي';

  @override
  String get settings_theme => 'السمة';

  @override
  String get settings_theme_system => 'النظام';

  @override
  String get settings_theme_light => 'فاتح';

  @override
  String get settings_theme_dark => 'داكن';

  @override
  String get statistics_total_time => 'إجمالي وقت الاستماع';

  @override
  String get statistics_play_count => 'إجمالي مرات التشغيل';

  @override
  String get statistics_top_tracks => 'الأكثر تشغيلاً';

  @override
  String get statistics_empty => 'لا توجد إحصائيات بعد';

  @override
  String get statistics_reset => 'إعادة تعيين الإحصائيات';

  @override
  String get statistics_reset_title => 'إعادة تعيين الإحصائيات؟';

  @override
  String get statistics_reset_message =>
      'سيتم حذف جميع إحصائيات الاستماع على هذا الجهاز. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get statistics_reset_message_cloud =>
      'سيتم حذف جميع إحصائيات الاستماع على هذا الجهاز وفي نسختك الاحتياطية السحابية. لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get statistics_reset_confirm => 'إعادة تعيين';

  @override
  String get statistics_chart_title => 'وقت الاستماع';

  @override
  String get statistics_chart_week => 'أسبوع';

  @override
  String get statistics_chart_month => 'شهر';

  @override
  String get statistics_chart_year => 'سنة';

  @override
  String get about_version => 'الإصدار';

  @override
  String get about_developer => 'المطور';

  @override
  String get about_licenses => 'تراخيص المصادر المفتوحة';

  @override
  String get about_privacy => 'سياسة الخصوصية';

  @override
  String get about_open_source => 'حزم المصادر المفتوحة';

  @override
  String get account_guest => 'ضيف';

  @override
  String get account_signed_out_message =>
      'سجّل الدخول لمزامنة بياناتك عبر الأجهزة.';

  @override
  String get account_email => 'البريد الإلكتروني';

  @override
  String get account_password => 'كلمة المرور';

  @override
  String get account_sign_in => 'تسجيل الدخول';

  @override
  String get account_sign_up => 'إنشاء حساب';

  @override
  String get account_sign_in_google => 'تسجيل الدخول بحساب Google';

  @override
  String get account_sign_in_facebook => 'تسجيل الدخول بحساب Facebook';

  @override
  String get account_method_email => 'تسجيل الدخول بالبريد الإلكتروني';

  @override
  String get account_method_phone => 'تسجيل الدخول بالهاتف';

  @override
  String get account_phone => 'رقم الهاتف';

  @override
  String get account_send_code => 'إرسال الرمز';

  @override
  String get account_sms_code => 'رمز التحقق';

  @override
  String get account_verify_code => 'تحقق وسجّل الدخول';

  @override
  String get account_code_sent => 'لقد أرسلنا إليك رمز تحقق عبر رسالة نصية.';

  @override
  String get account_continue_guest => 'المتابعة كضيف';

  @override
  String get account_sign_out => 'تسجيل الخروج';

  @override
  String get account_delete => 'حذف الحساب';

  @override
  String get account_delete_confirm =>
      'هل أنت متأكد أنك تريد حذف حسابك؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get account_delete_data => 'حذف بيانات الحساب';

  @override
  String get account_delete_data_confirm =>
      'حذف جميع بياناتك السحابية مع الاحتفاظ بحسابك؟ لا يمكن التراجع عن هذا الإجراء.';

  @override
  String get account_delete_data_done => 'تم حذف بيانات حسابك.';

  @override
  String get account_forgot_password => 'هل نسيت كلمة المرور؟';

  @override
  String get account_reset_sent => 'تم إرسال بريد إعادة تعيين كلمة المرور';

  @override
  String get account_anonymous => 'حساب مجهول';

  @override
  String get account_unavailable => 'ميزات الحساب غير متاحة مؤقتاً.';

  @override
  String get account_sign_in_failed =>
      'فشل تسجيل الدخول. يرجى المحاولة لاحقًا.';

  @override
  String get account_sign_up_failed =>
      'فشل إنشاء الحساب. يرجى المحاولة مرة أخرى.';

  @override
  String get account_sign_in_success => 'تم تسجيل الدخول';

  @override
  String get account_invalid_credentials => 'الحساب أو كلمة المرور غير صحيحة';

  @override
  String get account_signed_out => 'تم تسجيل الخروج';

  @override
  String get account_sign_out_failed =>
      'فشل تسجيل الخروج. يرجى المحاولة لاحقًا.';

  @override
  String get account_operation_failed => 'فشلت العملية. يرجى المحاولة لاحقًا.';

  @override
  String get common_cancel => 'إلغاء';

  @override
  String get common_confirm => 'تأكيد';

  @override
  String get common_ok => 'موافق';

  @override
  String get common_delete => 'حذف';

  @override
  String get common_save => 'حفظ';

  @override
  String get common_undo => 'تراجع';

  @override
  String get common_redo => 'إعادة';

  @override
  String get common_retry => 'إعادة المحاولة';

  @override
  String get common_network_offline =>
      'يرجى التحقق من اتصال الشبكة والمحاولة مرة أخرى.';

  @override
  String get common_today => 'اليوم';

  @override
  String get common_yesterday => 'أمس';

  @override
  String get settings_color => 'لون السمة';

  @override
  String get settings_gradient => 'سمة متدرجة';

  @override
  String get settings_gradient_desc =>
      'استخدام خلفية متدرجة بلون السمة في المشغل';

  @override
  String get settings_gradient_cover => 'تدرج لون الغلاف';

  @override
  String get settings_gradient_cover_desc =>
      'استخدام لون الغلاف الحالي لتدرج المشغل';

  @override
  String get settings_player_tab => 'التبويب الافتراضي للمشغّل';

  @override
  String get settings_player_tab_desc => 'التبويب المعروض عند فتح المشغّل';

  @override
  String get settings_player_tab_artwork => 'الغلاف';

  @override
  String get settings_player_tab_embedded_lyrics => 'الكلمات';

  @override
  String get settings_player_tab_full_screen_lyrics => 'الكلمات بملء الشاشة';

  @override
  String get settings_player_tab_full_screen_lyrics_desc =>
      'المقاطع بلا كلمات تعرض الغلاف';

  @override
  String get lyrics_import => 'استيراد ملف كلمات الأغنية';

  @override
  String get lyrics_edit_hint =>
      'الصق كلمات الأغنية أو اكتبها هنا. يدعم الطوابع الزمنية بتنسيق LRC.';

  @override
  String get lyrics_import_success => 'تم استيراد كلمات الأغنية';

  @override
  String get lyrics_import_failed => 'تعذّر استيراد كلمات الأغنية';

  @override
  String get lyrics_import_too_large => 'ملف كلمات الأغنية كبير جداً';

  @override
  String get lyrics_import_empty => 'لم يتم العثور على كلمات في هذا الملف';

  @override
  String get lyrics_search_online => 'البحث عن كلمات الأغنية عبر الإنترنت';

  @override
  String get lyrics_search_online_searching => 'جارٍ البحث عن كلمات الأغنية…';

  @override
  String get lyrics_search_online_no_result =>
      'لم يتم العثور على كلمات الأغنية، جرّب كلمات مفتاحية أخرى.';

  @override
  String get lyrics_search_online_failed =>
      'تعذّر البحث عن كلمات الأغنية، تحقّق من اتصالك بالإنترنت ثم أعد المحاولة.';

  @override
  String get lyrics_search_online_select => 'اختر كلمات الأغنية المطابقة';

  @override
  String get lyrics_search_online_applied => 'تم تطبيق كلمات الأغنية';

  @override
  String get lyrics_empty => 'لا توجد كلمات لهذا المقطع بعد';

  @override
  String get lyrics_empty_hint => 'لا توجد كلمات حاليًا';

  @override
  String get lyrics_empty_import => 'استيراد الكلمات';

  @override
  String get lyrics_download => 'تنزيل كلمات الأغنية';

  @override
  String get lyrics_download_success => 'تم حفظ كلمات الأغنية';

  @override
  String get lyrics_download_failed => 'تعذّر حفظ كلمات الأغنية';

  @override
  String get lyrics_delete => 'حذف كلمات الأغنية';

  @override
  String get lyrics_delete_confirm => 'حذف كلمات هذا المقطع؟';

  @override
  String get lyrics_show => 'عرض كلمات الأغنية';

  @override
  String get lyrics_hide => 'إنهاء كلمات الأغنية بملء الشاشة';

  @override
  String get cover_edit => 'تعديل الغلاف';

  @override
  String get lyrics_edit => 'تعديل كلمات الأغنية';

  @override
  String get lyrics_edit_export => 'تصدير ملف الكلمات';

  @override
  String get lyrics_edit_open_file => 'فتح ملف كلمات';

  @override
  String get cover_add => 'إضافة غلاف';

  @override
  String get cover_change => 'تغيير الغلاف';

  @override
  String get cover_remove => 'إزالة الغلاف';

  @override
  String get cover_updated => 'تم تحديث الغلاف';

  @override
  String get cover_removed => 'تمت إزالة الغلاف';

  @override
  String get cover_failed => 'تعذّر تعيين الغلاف';

  @override
  String get cover_too_large => 'الصورة كبيرة جدًا';

  @override
  String get cover_unsupported => 'تنسيق الصورة هذا غير مدعوم';

  @override
  String get lyrics_font_size => 'حجم الخط';

  @override
  String get lyrics_text_align => 'محاذاة النص';

  @override
  String get lyrics_text_align_left => 'يسار';

  @override
  String get lyrics_text_align_center => 'وسط';

  @override
  String get lyrics_text_align_right => 'يمين';

  @override
  String get lyrics_scroll_to_current => 'مزامنة';

  @override
  String get lyrics_auto_align => 'مزامنة الكلمات';

  @override
  String get lyrics_auto_resync => 'إعادة مزامنة الكلمات';

  @override
  String get lyrics_auto_resync_confirm =>
      'ستؤدي إعادة المزامنة إلى استبدال التوقيت الحالي للكلمات. هل تريد المتابعة؟';

  @override
  String get lyrics_auto_align_compressing => 'جارٍ تجهيز الصوت…';

  @override
  String get lyrics_auto_align_uploading => 'جارٍ رفع الصوت…';

  @override
  String get lyrics_auto_align_aligning => 'جارٍ محاذاة الكلمات…';

  @override
  String get lyrics_auto_align_success => 'تمت مزامنة الكلمات';

  @override
  String get lyrics_auto_align_failed =>
      'تعذّرت مزامنة الكلمات؛ تم الإبقاء على النص الأصلي';

  @override
  String get lyrics_auto_align_request_success =>
      'تم إرسال طلب مزامنة كلمات الأغنية';

  @override
  String get lyrics_auto_align_request_failed =>
      'فشل إرسال طلب مزامنة كلمات الأغنية';

  @override
  String get lyrics_upgrade_required =>
      'إصدار التطبيق قديم. يُرجى التحديث إلى أحدث إصدار.';

  @override
  String get lyrics_background_busy =>
      'تجري معالجة أغنية أخرى بالفعل. يُرجى المحاولة لاحقًا.';

  @override
  String lyrics_background_busy_named(String title) {
    return 'يُرجى المحاولة لاحقًا. جارٍ معالجة \"$title\" حاليًا.';
  }

  @override
  String get lyrics_ai_generate_running_background =>
      'يتم إنشاء الكلمات في الخلفية…';

  @override
  String get lyrics_auto_align_running_background =>
      'تتم مزامنة الكلمات في الخلفية…';

  @override
  String get lyrics_auto_align_need_login =>
      'سجّل الدخول لاستخدام المزامنة التلقائية';

  @override
  String get lyrics_auto_align_rate_limited =>
      'تم بلوغ الحد اليومي للمزامنة، حاول غدًا';

  @override
  String get lyrics_auto_align_no_audio => 'لم يتم العثور على ملف الصوت';

  @override
  String get lyrics_auto_align_network => 'مشكلة في الاتصال، حاول لاحقًا';

  @override
  String get lyrics_ai_generate => 'إنشاء كلمات الأغنية بالذكاء الاصطناعي';

  @override
  String get lyrics_ai_generate_compressing => 'تجهيز الصوت…';

  @override
  String get lyrics_ai_generate_uploading => 'جارٍ رفع الصوت…';

  @override
  String get lyrics_ai_generate_transcribing => 'جارٍ إنشاء الكلمات…';

  @override
  String get lyrics_ai_generate_success => 'تم إنشاء الكلمات';

  @override
  String get lyrics_ai_generate_failed => 'تعذّر إنشاء الكلمات';

  @override
  String get lyrics_ai_generate_request_success =>
      'تم إرسال طلب إنشاء كلمات الأغنية';

  @override
  String get lyrics_ai_generate_request_failed =>
      'فشل إرسال طلب إنشاء كلمات الأغنية';

  @override
  String get lyrics_ai_generate_need_login =>
      'سجّل الدخول لاستخدام الإنشاء التلقائي';

  @override
  String get lyrics_ai_generate_rate_limited =>
      'تم بلوغ الحد اليومي للإنشاء التلقائي، حاول غدًا';

  @override
  String get lyrics_ai_generate_no_audio => 'لم يتم العثور على ملف الصوت';

  @override
  String get lyrics_ai_generate_network => 'مشكلة في الاتصال، حاول لاحقًا';

  @override
  String get lyrics_usage_limit_reached =>
      'تم بلوغ الحد الشهري للاستخدام المجاني. حاول مرة أخرى الشهر المقبل.';

  @override
  String lyrics_usage_insufficient_for_audio(
    int audioMinutes,
    int remainingMinutes,
  ) {
    return 'مدة هذا الصوت حوالي $audioMinutes دقيقة، لكن المتبقي من الاستخدام المجاني هذا الشهر $remainingMinutes دقيقة فقط. جرّب مقطعًا أقصر أو حاول مرة أخرى الشهر المقبل.';
  }

  @override
  String get lyrics_job_busy => 'يرجى الانتظار حتى تنتهي مهمة الكلمات الحالية';

  @override
  String get lyrics_job_processing => 'جارٍ معالجة كلمات الأغنية…';

  @override
  String get lyrics_job_cancelled => 'تم إلغاء مهمة الكلمات';

  @override
  String get playback_load_failed => 'تعذّر تشغيل هذا المقطع';

  @override
  String get lyrics_action_running_suffix => ' (قيد التشغيل)';

  @override
  String get lyrics_job_error_invalid_request =>
      'حدث خطأ في الطلب. يُرجى المحاولة مرة أخرى.';

  @override
  String get lyrics_job_error_audio_fetch_failed =>
      'تعذّر تنزيل الملف الصوتي. يُرجى المحاولة مرة أخرى.';

  @override
  String get lyrics_job_error_align_model_unavailable =>
      'خدمة المزامنة غير متاحة مؤقتًا. يُرجى المحاولة لاحقًا.';

  @override
  String get lyrics_job_error_alignment_failed =>
      'تعذّرت مزامنة الكلمات مع الصوت.';

  @override
  String get lyrics_job_error_transcription_failed =>
      'تعذّر التعرّف على كلمات هذه الأغنية.';

  @override
  String get lyrics_job_error_internal => 'حدث خطأ ما. يُرجى المحاولة لاحقًا.';

  @override
  String get lyrics_job_error_firestore_write_failed =>
      'تمت معالجة الكلمات لكن تعذّر حفظها. يُرجى المحاولة مرة أخرى.';

  @override
  String get lyrics_job_error_unknown => 'تعذّرت معالجة كلمات الأغنية.';

  @override
  String get tab_playlists => 'قوائم التشغيل';

  @override
  String get tab_library => 'الصوت';

  @override
  String get playlist_favorites => 'المفضلة';

  @override
  String get playlist_recently_played => 'سجل التشغيل';

  @override
  String get playlist_with_lyrics => 'مع كلمات الأغاني';

  @override
  String get library_songs => 'الأغاني';

  @override
  String get library_folders => 'المجلدات';

  @override
  String get library_sort_playlists_title => 'ترتيب قوائم التشغيل';

  @override
  String get library_sort_folders_title => 'ترتيب المجلدات';

  @override
  String get library_sort_name => 'الاسم';

  @override
  String get library_sort_track_count => 'عدد الأغاني';

  @override
  String get playlist_clear_recently_played => 'مسح السجل';

  @override
  String get playlist_clear_recently_played_confirm =>
      'هل تريد مسح كل سجل التشغيل؟';

  @override
  String get playlist_new => 'قائمة تشغيل جديدة';

  @override
  String get playlist_name_hint => 'اسم قائمة التشغيل';

  @override
  String get playlist_rename => 'إعادة تسمية';

  @override
  String get playlist_delete => 'حذف قائمة التشغيل';

  @override
  String get playlist_delete_title => 'حذف قائمة التشغيل؟';

  @override
  String get playlist_delete_message =>
      'هل أنت متأكد أنك تريد حذف قائمة التشغيل هذه؟';

  @override
  String playlist_delete_confirm(String name) {
    return 'حذف \"$name\"؟';
  }

  @override
  String get playlist_add_to => 'إضافة إلى قائمة التشغيل';

  @override
  String get playlist_add_to_favorites => 'إضافة إلى المفضلة';

  @override
  String get playlist_remove_from_favorites => 'إزالة من المفضلة';

  @override
  String get playlist_add_tracks => 'إضافة أغانٍ';

  @override
  String get playlist_edit_tracks => 'تعديل قائمة التشغيل';

  @override
  String get playlist_all_added =>
      'جميع الأغاني موجودة بالفعل في قائمة التشغيل هذه';

  @override
  String get playlist_select_all => 'تحديد الكل';

  @override
  String playlist_add_tracks_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'إضافة $count أغنية',
      few: 'إضافة $count أغانٍ',
      two: 'إضافة أغنيتين',
      one: 'إضافة أغنية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get playlist_deselect_all => 'إلغاء تحديد الكل';

  @override
  String get playlist_remove_all => 'إزالة الكل';

  @override
  String get playlist_remove_all_confirm =>
      'هل تريد إزالة جميع الأغاني المعروضة من قائمة التشغيل هذه؟';

  @override
  String get playlist_edit => 'تعديل';

  @override
  String playlist_added(String name) {
    return 'تمت الإضافة إلى \"$name\"';
  }

  @override
  String playlist_removed(String name) {
    return 'تمت الإزالة من \"$name\"';
  }

  @override
  String get playlist_remove_track => 'إزالة من قائمة التشغيل';

  @override
  String get playlist_empty => 'لا توجد أغانٍ في قائمة التشغيل هذه بعد';

  @override
  String get playlists_empty => 'لا توجد قوائم تشغيل بعد';

  @override
  String get playlist_search_hint => 'ماذا تريد أن تسمع؟';

  @override
  String get search_tab_field_hint => 'ابحث عن أغانٍ أو كلمات';

  @override
  String get search_tab_hint =>
      'ابحث عن الأغاني على جهازك أو عن الكلمات عبر الإنترنت';

  @override
  String get search_history => 'سجل البحث';

  @override
  String get search_history_clear => 'مسح سجل البحث';

  @override
  String get search_history_clear_confirm =>
      'هل تريد بالتأكيد حذف سجل البحث بالكامل؟';

  @override
  String search_lyrics_for(String keyword) {
    return 'ابحث عن كلمات «$keyword»';
  }

  @override
  String get playlist_search_no_result => 'لا توجد أغانٍ مطابقة';

  @override
  String get playlist_play_all => 'تشغيل الكل';

  @override
  String get music_folder_all => 'الكل';

  @override
  String playlist_track_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أغنية',
      many: '$count أغنية',
      few: '$count أغانٍ',
      two: 'أغنيتان',
      one: 'أغنية واحدة',
      zero: 'لا أغاني',
    );
    return '$_temp0';
  }

  @override
  String get update_later => 'لاحقًا';

  @override
  String get update_ready_message => 'أعد التشغيل لتطبيق التحديث';

  @override
  String get update_ready_title => 'التحديث جاهز';

  @override
  String get update_restart_action => 'إعادة التشغيل الآن';

  @override
  String get update_store_action => 'تحديث';

  @override
  String get update_store_message => 'يتوفر إصدار جديد على Google Play';

  @override
  String get update_store_title => 'يتوفر تحديث';

  @override
  String get output_tasks => 'المهام';

  @override
  String get output_tasks_empty => 'لا توجد مهام قيد التنفيذ';

  @override
  String get output_task_generate => 'جارٍ الإنشاء';

  @override
  String get output_task_align => 'جارٍ المزامنة';

  @override
  String get output_bookmarks => 'الإشارات المرجعية';

  @override
  String get output_bookmarks_empty =>
      'لا توجد إشارات مرجعية بعد. أثناء التشغيل، أضف واحدة من قائمة المزيد';

  @override
  String get bookmark_add => 'إضافة إشارة مرجعية';

  @override
  String bookmark_added(String position) {
    return 'تمت إضافة إشارة مرجعية عند $position';
  }

  @override
  String get bookmark_delete => 'حذف الإشارة المرجعية';

  @override
  String bookmark_count(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إشارة',
      many: '$count إشارة',
      few: '$count إشارات',
      two: 'إشارتان',
      one: 'إشارة واحدة',
      zero: 'لا إشارات',
    );
    return '$_temp0';
  }

  @override
  String get bookmark_note => 'ملاحظة';

  @override
  String get bookmark_track_list => 'إشارات هذا المقطع';

  @override
  String get bookmark_track_empty => 'لا توجد إشارات مرجعية في هذا المقطع بعد';

  @override
  String get bookmark_more => 'المزيد من الإشارات المرجعية';
}
