/// How long ago a notice was published, before it becomes text.
/// Kept free of localisation so the rules are easy to unit test.
sealed class RelativeTime {
  const RelativeTime();

  /// [now] is the server clock; calendar days use the device's time zone.
  factory RelativeTime.between(DateTime published, DateTime now) {
    final age = now.difference(published);
    if (age < const Duration(minutes: 1)) return const JustNow();
    if (age < const Duration(hours: 1)) return MinutesAgo(age.inMinutes);

    final localNow = now.toLocal();
    final localPublished = published.toLocal();
    final days = _dateOnly(localNow).difference(_dateOnly(localPublished));

    if (days.inDays == 0) return HoursAgo(age.inHours);
    if (days.inDays == 1) return const Yesterday();
    if (days.inDays < 7) return OnWeekday(localPublished);
    return OnDate(localPublished);
  }

  static DateTime _dateOnly(DateTime t) => DateTime.utc(t.year, t.month, t.day);
}

final class JustNow extends RelativeTime {
  const JustNow();
}

final class MinutesAgo extends RelativeTime {
  const MinutesAgo(this.minutes);
  final int minutes;
}

final class HoursAgo extends RelativeTime {
  const HoursAgo(this.hours);
  final int hours;
}

final class Yesterday extends RelativeTime {
  const Yesterday();
}

final class OnWeekday extends RelativeTime {
  const OnWeekday(this.date);
  final DateTime date;
}

final class OnDate extends RelativeTime {
  const OnDate(this.date);
  final DateTime date;
}
