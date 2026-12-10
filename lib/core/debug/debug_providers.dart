import 'package:notice_101/core/debug/mock_api_settings.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'debug_providers.g.dart';

/// One shared settings object, so the debug menu and the mock API
/// see the same switches.
@Riverpod(keepAlive: true)
MockApiSettings mockApiSettings(Ref ref) => MockApiSettings();
