import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/app/app.dart';
import 'package:notice_101/core/l10n/app_locales.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    EasyLocalization(
      supportedLocales: AppLocales.supported,
      path: AppLocales.path,
      fallbackLocale: AppLocales.en,
      child: const ProviderScope(retry: _noAutoRetry, child: NoticeApp()),
    ),
  );
}

/// Riverpod 3 retries failed providers by default. We want the error
/// screen and its Retry button instead, so retries stay user-driven.
Duration? _noAutoRetry(int retryCount, Object error) => null;
