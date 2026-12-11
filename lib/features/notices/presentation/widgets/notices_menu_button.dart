import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/debug/debug_flags.dart';
import '../../../../core/theme/theme_mode_controller.dart';
import '../../../../core/utils/localized_format.dart';
import '../controllers/notices_controller.dart';

enum _MenuAction {
  switchLanguage,
  themeSystem,
  themeLight,
  themeDark,
  failNextLoad,
  failNextSave,
  emptyResponse,
  reload,
}

/// Overflow menu: language, theme and (in debug builds only) the mock API
/// switches used to demo the error state and the rollback.
class NoticesMenuButton extends ConsumerWidget {
  const NoticesMenuButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeControllerProvider);
    final flags = ref.watch(debugFlagsProvider);

    return PopupMenuButton<_MenuAction>(
      tooltip: context.tr('menu.more'),
      onSelected: (action) => _onSelected(context, ref, action),
      // Built every time the menu opens, so the debug checkmarks are fresh.
      itemBuilder: (context) => [
        PopupMenuItem(
          value: _MenuAction.switchLanguage,
          child: Text(context.tr('menu.switch_language')),
        ),
        const PopupMenuDivider(),
        _themeItem(
          context,
          _MenuAction.themeSystem,
          'menu.theme_system',
          isActive: themeMode == ThemeMode.system,
        ),
        _themeItem(
          context,
          _MenuAction.themeLight,
          'menu.theme_light',
          isActive: themeMode == ThemeMode.light,
        ),
        _themeItem(
          context,
          _MenuAction.themeDark,
          'menu.theme_dark',
          isActive: themeMode == ThemeMode.dark,
        ),
        if (kDebugMode) ...[
          const PopupMenuDivider(),
          PopupMenuItem(
            enabled: false,
            child: Text(context.tr('menu.debug_title')),
          ),
          CheckedPopupMenuItem(
            value: _MenuAction.failNextLoad,
            checked: flags.failNextLoad,
            child: Text(context.tr('menu.fail_next_load')),
          ),
          CheckedPopupMenuItem(
            value: _MenuAction.failNextSave,
            checked: flags.failNextSave,
            child: Text(context.tr('menu.fail_next_save')),
          ),
          CheckedPopupMenuItem(
            value: _MenuAction.emptyResponse,
            checked: flags.emptyResponse,
            child: Text(context.tr('menu.empty_response')),
          ),
          PopupMenuItem(
            value: _MenuAction.reload,
            child: Text(context.tr('menu.reload')),
          ),
        ],
      ],
    );
  }

  PopupMenuEntry<_MenuAction> _themeItem(
    BuildContext context,
    _MenuAction action,
    String labelKey, {
    required bool isActive,
  }) {
    return CheckedPopupMenuItem(
      value: action,
      checked: isActive,
      child: Text(context.tr(labelKey)),
    );
  }

  void _onSelected(BuildContext context, WidgetRef ref, _MenuAction action) {
    final themeController = ref.read(themeModeControllerProvider.notifier);
    final flags = ref.read(debugFlagsProvider);

    switch (action) {
      case _MenuAction.switchLanguage:
        context.setLocale(Locale(context.isBangla ? 'en' : 'bn'));
      case _MenuAction.themeSystem:
        themeController.setMode(ThemeMode.system);
      case _MenuAction.themeLight:
        themeController.setMode(ThemeMode.light);
      case _MenuAction.themeDark:
        themeController.setMode(ThemeMode.dark);
      case _MenuAction.failNextLoad:
        flags.failNextLoad = !flags.failNextLoad;
      case _MenuAction.failNextSave:
        flags.failNextSave = !flags.failNextSave;
      case _MenuAction.emptyResponse:
        flags.emptyResponse = !flags.emptyResponse;
      case _MenuAction.reload:
        // Full reload with skeleton, so "Fail next load" shows the error view.
        ref.read(noticesControllerProvider.notifier).reload();
    }
  }
}
