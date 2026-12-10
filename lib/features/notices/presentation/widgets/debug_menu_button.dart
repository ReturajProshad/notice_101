import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/debug/debug_providers.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/features/notices/presentation/controllers/notices_controller.dart';

enum _DebugAction { failLoad, failSave }

/// Debug-only switches to demo the error state and the rollback.
/// Each failure fires once; there are no random errors.
class DebugMenuButton extends ConsumerWidget {
  const DebugMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PopupMenuButton<_DebugAction>(
      icon: const Icon(Icons.bug_report_outlined),
      tooltip: context.tr(LocaleKeys.debug_menu),
      onSelected: (action) {
        final settings = ref.read(mockApiSettingsProvider);
        switch (action) {
          case _DebugAction.failLoad:
            settings.failNextLoad();
            unawaited(ref.read(noticesControllerProvider.notifier).refresh());
          case _DebugAction.failSave:
            settings.failNextSave();
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                SnackBar(
                  content: Text(context.tr(LocaleKeys.debug_save_armed)),
                ),
              );
        }
      },
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _DebugAction.failLoad,
          child: Text(context.tr(LocaleKeys.debug_fail_load)),
        ),
        PopupMenuItem(
          value: _DebugAction.failSave,
          child: Text(context.tr(LocaleKeys.debug_fail_save)),
        ),
      ],
    );
  }
}
