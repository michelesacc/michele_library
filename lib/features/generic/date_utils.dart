import 'package:material_ui/material_ui.dart';

class DateUtils {
  static DateTime? toItalianTime(DateTime utcTime) {
    try {
      final utc = utcTime.isUtc ? utcTime : utcTime.toUtc();
      final year = utc.year;
      final dstStart = _getLastSunday(year, 3);
      final dstEnd = _getLastSunday(year, 10);
      final isDst =
          utc.isAfter(dstStart.add(const Duration(hours: 1))) && utc.isBefore(dstEnd.add(const Duration(hours: 1)));
      return utc.add(Duration(hours: isDst ? 2 : 1));
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }

  static DateTime _getLastSunday(int year, int month) {
    final lastDay = month == 12 ? DateTime(year + 1, 1, 0) : DateTime(year, month + 1, 0);
    final lastSunday = lastDay.subtract(Duration(days: lastDay.weekday % 7));
    return DateTime.utc(year, month, lastSunday.day, 1, 0);
  }
}
