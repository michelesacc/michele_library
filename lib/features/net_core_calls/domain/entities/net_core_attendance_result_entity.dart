import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart' hide DateUtils;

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

  String? get clockInStartingHours {
    try {
      String? clockInStartingHoursS = attendance.firstOrNull?.entryAt;
      if (clockInStartingHoursS != null) {
        DateTime? clockInStartingHoursD = DateFormat("yyyy-MM-ddThh:mm:ss").tryParse(clockInStartingHoursS);
        if (clockInStartingHoursD != null) {
          DateTime? clockInStartingHoursDIT = DateUtils.toItalianTime(clockInStartingHoursD);
          if (clockInStartingHoursDIT != null) {
            return DateFormat("hh:mm", "it").format(clockInStartingHoursDIT);
          }
        }
      }
    } catch (e) {
      debugPrint(e.toString());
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
