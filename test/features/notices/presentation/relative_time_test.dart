import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/features/notices/presentation/formatters/relative_time.dart';

void main() {
  // Midday local time, so "same day" and "yesterday" are unambiguous.
  final now = DateTime(2026, 12, 10, 12);

  RelativeTime ago(Duration age) =>
      RelativeTime.between(now.subtract(age), now);

  test('under a minute is just now', () {
    expect(ago(const Duration(seconds: 30)), isA<JustNow>());
  });

  test('under an hour counts minutes', () {
    expect((ago(const Duration(minutes: 42)) as MinutesAgo).minutes, 42);
  });

  test('earlier today counts hours', () {
    expect((ago(const Duration(hours: 2)) as HoursAgo).hours, 2);
  });

  test('previous calendar day is yesterday', () {
    expect(ago(const Duration(hours: 20)), isA<Yesterday>());
  });

  test('within a week shows the weekday', () {
    expect(ago(const Duration(days: 3)), isA<OnWeekday>());
  });

  test('older than a week shows the date', () {
    expect(ago(const Duration(days: 10)), isA<OnDate>());
  });

  test('a future timestamp from clock skew is just now', () {
    expect(ago(const Duration(minutes: -5)), isA<JustNow>());
  });
}
