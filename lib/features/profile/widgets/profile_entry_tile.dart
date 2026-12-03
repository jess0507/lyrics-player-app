import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:seek_player/core/auth/auth_state_provider.dart';
import 'package:seek_player/core/firebase_available_provider.dart';
import 'package:seek_player/features/profile/about/providers/app_version_provider.dart';
import 'package:seek_player/features/profile/statistics/services/statistics_service.dart';
import 'package:seek_player/features/profile/widgets/profile_entry.dart';
import 'package:seek_player/features/profile/widgets/profile_tile.dart';
import 'package:seek_player/l10n/app_localizations.dart';
import 'package:seek_player/shared/format.dart';

/// 把一個 [ProfileEntry] 畫成 [ProfileTile],並補上右側的目前值
/// (登入狀態、總聆聽時長、版本號)。
class ProfileEntryTile extends ConsumerWidget {
  const ProfileEntryTile({super.key, required this.entry});

  final ProfileEntry entry;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;

    return ProfileTile(
      icon: entry.icon,
      label: entry.label(l10n),
      value: _value(ref, l10n),
      showChevron: entry.navigates,
      onTap: () => entry.onTap(context, ref),
    );
  }

  String? _value(WidgetRef ref, AppLocalizations l10n) {
    switch (entry) {
      case ProfileEntry.account:
        // Firebase 不可用時不可讀取 authStateProvider。
        if (!ref.watch(firebaseAvailableProvider)) return null;
        final auth = ref.watch(authStateProvider);
        if (!auth.hasValue) return null;
        final user = auth.value;
        if (user == null) return l10n.account_sign_in;
        if (user.isAnonymous) return l10n.account_anonymous;
        return _firstNonEmpty([
          user.displayName,
          user.email,
          user.phoneNumber,
        ]);
      case ProfileEntry.statistics:
        final total = ref.watch(
          statisticsControllerProvider.select((s) => s.totalListenTime),
        );
        return total > Duration.zero ? formatDuration(total) : null;
      case ProfileEntry.about:
        return ref.watch(appVersionProvider).valueOrNull;
      case ProfileEntry.settings || ProfileEntry.feedback || ProfileEntry.reset:
        return null;
    }
  }

  static String? _firstNonEmpty(List<String?> candidates) {
    for (final c in candidates) {
      if (c != null && c.isNotEmpty) return c;
    }
    return null;
  }
}
