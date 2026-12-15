class NetCoreAttendanceResultEntity {
  final bool success;
  final NetCoreAttendanceStatusEntity status;
  final List<NetCoreAttendanceEntity> attendance;

  const NetCoreAttendanceResultEntity({
    this.success = false,
    this.status = const NetCoreAttendanceStatusEntity(),
    required this.attendance,
  });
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
