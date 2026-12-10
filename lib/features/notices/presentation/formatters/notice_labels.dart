import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/l10n/locale_keys.g.dart';
import 'package:notice_101/features/notices/domain/entities/notice_category.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/presentation/formatters/relative_time.dart';

/// Turns domain values into localised, user-facing text.
/// Numbers use the locale's digits, so Bangla shows ২, not 2.
extension NoticeLabels on BuildContext {
  String relativeTime(DateTime published, DateTime now) {
    final code = locale.languageCode;
    String number(int n) => NumberFormat.decimalPattern(code).format(n);

    return switch (RelativeTime.between(published, now)) {
      JustNow() => tr(LocaleKeys.time_just_now),
      MinutesAgo(:final minutes) => tr(
        LocaleKeys.time_minutes_ago,
        args: [number(minutes)],
      ),
      HoursAgo(:final hours) => tr(
        LocaleKeys.time_hours_ago,
        args: [number(hours)],
      ),
      Yesterday() => tr(LocaleKeys.time_yesterday),
      OnWeekday(:final date) => DateFormat.E(code).format(date),
      OnDate(:final date) => DateFormat.MMMd(code).format(date),
    };
  }

  String categoryLabel(NoticeCategory category) => switch (category) {
    NoticeCategory.exams => tr(LocaleKeys.category_exams),
    NoticeCategory.classes => tr(LocaleKeys.category_classes),
    NoticeCategory.general => tr(LocaleKeys.category_general),
  };

  String failureMessage(Object error) => switch (error) {
    NoticeNetworkFailure() => tr(LocaleKeys.notices_error_network),
    _ => tr(LocaleKeys.notices_error_generic),
  };
}
