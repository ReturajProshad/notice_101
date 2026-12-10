// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'debug_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// One shared settings object, so the debug menu and the mock API
/// see the same switches.

@ProviderFor(mockApiSettings)
final mockApiSettingsProvider = MockApiSettingsProvider._();

/// One shared settings object, so the debug menu and the mock API
/// see the same switches.

final class MockApiSettingsProvider
    extends
        $FunctionalProvider<MockApiSettings, MockApiSettings, MockApiSettings>
    with $Provider<MockApiSettings> {
  /// One shared settings object, so the debug menu and the mock API
  /// see the same switches.
  MockApiSettingsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'mockApiSettingsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$mockApiSettingsHash();

  @$internal
  @override
  $ProviderElement<MockApiSettings> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  MockApiSettings create(Ref ref) {
    return mockApiSettings(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MockApiSettings value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MockApiSettings>(value),
    );
  }
}

String _$mockApiSettingsHash() => r'e26b76e006a3f7e0f9e85650bd46b6ef7ec77b1d';
