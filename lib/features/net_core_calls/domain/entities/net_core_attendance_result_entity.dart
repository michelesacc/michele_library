import '../../../generic/date_utils.dart' show DateUtils;

class NetCoreAttendanceResultEntity {
  final bool success;
  final NetCoreAttendanceStatusEntity status;
  final List<NetCoreAttendanceEntity> attendance;

  const NetCoreAttendanceResultEntity({
    this.success = false,
    this.status = const NetCoreAttendanceStatusEntity(),
    required this.attendance,
  });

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

class NetCoreAttendanceStatusEntity {
  final bool isClockedIn;
  final bool hasOvernightOpenRecord;

  const NetCoreAttendanceStatusEntity({this.isClockedIn = false, this.hasOvernightOpenRecord = false});
}

class NetCoreAttendanceEntity {
  final double id;
  final String entryAt;
  final String? exitAt;
  final double? durationMinutes;
  final String? entryNote;
  final String? exitNote;

  const NetCoreAttendanceEntity({
    required this.id,
    required this.entryAt,
    this.exitAt,
    this.durationMinutes,
    this.entryNote,
    this.exitNote,
  });
}
