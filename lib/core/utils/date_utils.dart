import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

class DateUtils {
  static String formatMinutesToHours(double totalMinutes) {
    try {
      int hours = (totalMinutes ~/ 60);
      int minutes = (totalMinutes % 60).round();

      // padLeft ensures minutes are always 2 digits (e.g., 08 instead of 8)
      return '$hours:${minutes.toString().padLeft(2, '0')}';
    } catch (e) {
      debugPrint(e.toString());
      return totalMinutes.toString();
    }
  }

  static String? formatDateTimeString(
    String? dateTime, [
    String? originalPattern = "yyyy-MM-ddTHH:mm:ss",
    String? newPattern = 'HH:mm',
  ]) {
    try {
      if (dateTime != null) {
        DateTime? originalPatternDateTime = DateFormat(originalPattern).tryParse(dateTime);
        if (originalPatternDateTime != null) {
          return DateFormat(newPattern).format(originalPatternDateTime);
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static String? formatDateTime(DateTime? dateTime, [String? newPattern = 'HH:mm:ss']) {
    try {
      if (dateTime != null) {
        return DateFormat(newPattern).format(dateTime);
      }
      return null;
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static int? getDifferenceInMinutesWithFormat(String? dateTime, [String? originalPattern = "yyyy-MM-ddTHH:mm:ss"]) {
    try {
      if (dateTime != null) {
        DateTime? dateTimeParsed = DateFormat(originalPattern).tryParse(dateTime);

        if (dateTimeParsed != null) {
          return DateTime.now().difference(dateTimeParsed).inMinutes;
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static DateTime? _toItalianTime(DateTime utcTime) {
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

  static String? toItalianDate(
    String? dateTime, [
    String? originalPattern = "yyyy-MM-ddTHH:mm:ss",
    String? newPattern = 'HH:mm',
  ]) {
    try {
      if (dateTime != null) {
        DateTime? originalPatternDateTime = DateFormat(originalPattern).tryParse(dateTime);
        if (originalPatternDateTime != null) {
          DateTime? originalPatternDateTimeIt = _toItalianTime(originalPatternDateTime);
          if (originalPatternDateTimeIt != null) {
            return DateFormat(newPattern, "it").format(originalPatternDateTimeIt);
          }
        }
      }
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }

  static String? toItalianHours(DateTime? dateTime, [String? newPattern = 'HH:mm:ss']) {
    try {
      if (dateTime != null) {
        DateTime? italianDateTime = _toItalianTime(dateTime);
        if (italianDateTime != null) {
          return DateFormat(newPattern, 'it').format(italianDateTime);
        }
      }
      return null;
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }
}
