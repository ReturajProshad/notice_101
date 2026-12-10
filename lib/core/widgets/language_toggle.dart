import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/app_locales.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';

/// App-bar action that switches between English and Bangla.
/// easy_localization saves the choice, so it survives a restart.
class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    final isBangla = context.locale == AppLocales.bn;
    return TextButton(
      onPressed: () =>
          context.setLocale(isBangla ? AppLocales.en : AppLocales.bn),
      child: Tooltip(
        message: context.tr(LocaleKeys.language_switch_tooltip),
        child: Text(context.tr(LocaleKeys.language_short_label)),
      ),
    );
  }
}
