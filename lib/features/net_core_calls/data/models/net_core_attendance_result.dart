import '../../domain/entities/net_core_attendance_result_entity.dart';

class NetCoreAttendanceResult {
  final bool success;
  final NetCoreAttendanceStatus status;
  final List<NetCoreAttendance> attendance;

  const NetCoreAttendanceResult({
    this.success = false,
    this.status = const NetCoreAttendanceStatus(),
    required this.attendance,
  });

  factory NetCoreAttendanceResult.fromJson(Map<String, dynamic> json) {
    return NetCoreAttendanceResult(
      success: json['success'] as bool? ?? false,
      status: json['status'] != null && json['status'] is Map<String, dynamic>
          ? NetCoreAttendanceStatus.fromJson(json['status'] as Map<String, dynamic>)
          : const NetCoreAttendanceStatus(),
      attendance: (json['attendance'] as List<dynamic>?)
              ?.map((e) => NetCoreAttendance.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'success': success,
      'status': status.toJson(),
      'attendance': attendance.map((e) => e.toJson()).toList(),
    };
  }

  NetCoreAttendanceResult copyWith({
    bool? success,
    NetCoreAttendanceStatus? status,
    List<NetCoreAttendance>? attendance,
  }) {
    return NetCoreAttendanceResult(
      success: success ?? this.success,
      status: status ?? this.status,
      attendance: attendance ?? this.attendance,
    );
  }

  NetCoreAttendanceResultEntity toEntity() {
    return NetCoreAttendanceResultEntity(
      success: success,
      status: status.toEntity(),
      attendance: attendance.map((e) => e.toEntity()).toList(),
    );
  }

  factory NetCoreAttendanceResult.fromEntity(NetCoreAttendanceResultEntity entity) {
    return NetCoreAttendanceResult(
      success: entity.success,
      status: NetCoreAttendanceStatus.fromEntity(entity.status),
      attendance: entity.attendance.map((e) => NetCoreAttendance.fromEntity(e)).toList(),
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreAttendanceResult &&
          runtimeType == other.runtimeType &&
          success == other.success &&
          status == other.status &&
          attendance == other.attendance;

  @override
  int get hashCode => Object.hash(success, status, attendance);
}

class NetCoreAttendanceStatus {
  final bool isClockedIn;
  final bool hasOvernightOpenRecord;

  const NetCoreAttendanceStatus({
    this.isClockedIn = false,
    this.hasOvernightOpenRecord = false,
  });

  factory NetCoreAttendanceStatus.fromJson(Map<String, dynamic> json) {
    return NetCoreAttendanceStatus(
      isClockedIn: json['isClockedIn'] as bool? ?? false,
      hasOvernightOpenRecord: json['hasOvernightOpenRecord'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'isClockedIn': isClockedIn,
      'hasOvernightOpenRecord': hasOvernightOpenRecord,
    };
  }

  NetCoreAttendanceStatus copyWith({
    bool? isClockedIn,
    bool? hasOvernightOpenRecord,
  }) {
    return NetCoreAttendanceStatus(
      isClockedIn: isClockedIn ?? this.isClockedIn,
      hasOvernightOpenRecord: hasOvernightOpenRecord ?? this.hasOvernightOpenRecord,
    );
  }

  NetCoreAttendanceStatusEntity toEntity() {
    return NetCoreAttendanceStatusEntity(
      isClockedIn: isClockedIn,
      hasOvernightOpenRecord: hasOvernightOpenRecord,
    );
  }

  factory NetCoreAttendanceStatus.fromEntity(NetCoreAttendanceStatusEntity entity) {
    return NetCoreAttendanceStatus(
      isClockedIn: entity.isClockedIn,
      hasOvernightOpenRecord: entity.hasOvernightOpenRecord,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreAttendanceStatus &&
          runtimeType == other.runtimeType &&
          isClockedIn == other.isClockedIn &&
          hasOvernightOpenRecord == other.hasOvernightOpenRecord;

  @override
  int get hashCode => Object.hash(isClockedIn, hasOvernightOpenRecord);
}

class NetCoreAttendance {
  final double id;
  final String entryAt;
  final String? exitAt;
  final double? durationMinutes;
  final String? entryNote;
  final String? exitNote;

  const NetCoreAttendance({
    required this.id,
    required this.entryAt,
    this.exitAt,
    this.durationMinutes,
    this.entryNote,
    this.exitNote,
  });

  factory NetCoreAttendance.fromJson(Map<String, dynamic> json) {
    return NetCoreAttendance(
      id: (json['id'] as num?)?.toDouble() ?? 0.0,
      entryAt: json['entryAt'] as String? ?? '',
      exitAt: json['exitAt'] as String?,
      durationMinutes: (json['durationMinutes'] as num?)?.toDouble(),
      entryNote: json['entryNote'] as String?,
      exitNote: json['exitNote'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'entryAt': entryAt,
      if (exitAt != null) 'exitAt': exitAt,
      if (durationMinutes != null) 'durationMinutes': durationMinutes,
      if (entryNote != null) 'entryNote': entryNote,
      if (exitNote != null) 'exitNote': exitNote,
    };
  }

  NetCoreAttendance copyWith({
    double? id,
    String? entryAt,
    String? exitAt,
    double? durationMinutes,
    String? entryNote,
    String? exitNote,
  }) {
    return NetCoreAttendance(
      id: id ?? this.id,
      entryAt: entryAt ?? this.entryAt,
      exitAt: exitAt ?? this.exitAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      entryNote: entryNote ?? this.entryNote,
      exitNote: exitNote ?? this.exitNote,
    );
  }

  NetCoreAttendanceEntity toEntity() {
    return NetCoreAttendanceEntity(
      id: id,
      entryAt: entryAt,
      exitAt: exitAt,
      durationMinutes: durationMinutes,
      entryNote: entryNote,
      exitNote: exitNote,
    );
  }

  factory NetCoreAttendance.fromEntity(NetCoreAttendanceEntity entity) {
    return NetCoreAttendance(
      id: entity.id,
      entryAt: entity.entryAt,
      exitAt: entity.exitAt,
      durationMinutes: entity.durationMinutes,
      entryNote: entity.entryNote,
      exitNote: entity.exitNote,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreAttendance &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          entryAt == other.entryAt &&
          exitAt == other.exitAt &&
          durationMinutes == other.durationMinutes &&
          entryNote == other.entryNote &&
          exitNote == other.exitNote;

  @override
  int get hashCode => Object.hash(
        id,
        entryAt,
        exitAt,
        durationMinutes,
        entryNote,
        exitNote,
      );
}
