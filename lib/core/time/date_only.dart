/// Timezone-neutral storage for calendar dates.
///
/// A date is stored as the unix seconds of UTC midnight of its year/month/day,
/// and read back as local midnight of the same year/month/day, so the calendar
/// day never shifts when the device timezone changes.
class DateOnly {
  const DateOnly._();

  static int toStorage(DateTime date) =>
      DateTime.utc(date.year, date.month, date.day).millisecondsSinceEpoch ~/
      1000;

  static DateTime fromStorage(int seconds) {
    final utc = DateTime.fromMillisecondsSinceEpoch(
      seconds * 1000,
      isUtc: true,
    );
    return DateTime(utc.year, utc.month, utc.day);
  }
}
