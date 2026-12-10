import 'package:flutter/widgets.dart';

/// Supported languages and where their translation files live.
abstract final class AppLocales {
  static const Locale en = Locale('en');
  static const Locale bn = Locale('bn');

  static const List<Locale> supported = [en, bn];
  static const String path = 'assets/translations';
}
