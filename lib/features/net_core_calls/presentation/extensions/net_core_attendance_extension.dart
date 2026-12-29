import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/net_core_attendance_result_entity.dart';

extension NetCoreAttendanceResultEntityFormatting on NetCoreAttendanceResultEntity {
  String? get clockInStartingHours => DateUtils.formatDateTimeString(attendance.firstOrNull?.entryAt);

  String? get totalHoursToday {
    if (attendance.isNotEmpty) {
      double total = 0;
      for (NetCoreAttendanceEntity att in attendance) {
        if (att.durationMinutes != null) {
          total += att.durationMinutes!;
        } else if (att.entryAt.trim().isNotEmpty) {
          int? currentMinutes = DateUtils.getDifferenceInMinutesWithFormat(att.entryAt);
          if (currentMinutes != null) {
            total += currentMinutes;
          }
        }
      }
      return DateUtils.formatMinutesToHours(total);
    }
    return null;
  }
}
