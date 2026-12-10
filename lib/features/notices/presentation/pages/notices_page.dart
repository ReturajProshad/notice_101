import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/core/widgets/language_toggle.dart';

/// The single screen of the app. The list and its states come in later phases.
class NoticesPage extends StatelessWidget {
  const NoticesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(LocaleKeys.notices_title.tr()),
        actions: const [LanguageToggle()],
      ),
      body: const SizedBox.shrink(),
    );
  }
}
