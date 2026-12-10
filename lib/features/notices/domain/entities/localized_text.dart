import 'package:freezed_annotation/freezed_annotation.dart';

part 'localized_text.freezed.dart';

/// Text that the server sends in both English and Bangla.
@freezed
abstract class LocalizedText with _$LocalizedText {
  const factory LocalizedText({required String en, required String bn}) =
      _LocalizedText;

  const LocalizedText._();

  /// Returns the text for [languageCode], falling back to English when the
  /// Bangla copy is missing.
  String resolve(String languageCode) =>
      languageCode == 'bn' && bn.isNotEmpty ? bn : en;
}
