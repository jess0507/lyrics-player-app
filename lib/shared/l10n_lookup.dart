import 'dart:ui';

import 'package:seek_player/l10n/app_localizations.dart';

/// 不經 BuildContext 取 [locale] 的在地化字串(provider 等非 widget 處用);
/// 不支援的語系回退英文。
AppLocalizations lookupL10n(Locale locale) {
  try {
    return lookupAppLocalizations(locale);
  } catch (_) {
    return lookupAppLocalizations(const Locale('en'));
  }
}
