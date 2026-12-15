import '../../domain/entities/net_core_clock_in_out_entity.dart';

/// Response model for ASP.NET Core Clock In/Out.
class NetCoreClockInOut {
  final String type;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final String? note;

  const NetCoreClockInOut({
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    this.note,
  });

  factory NetCoreClockInOut.fromJson(Map<String, dynamic> json) {
    return NetCoreClockInOut(
      type: json['type'] as String,
      latitude: json['latitude'] as double,
      longitude: json['longitude'] as double,
      accuracyMeters: json['accuracyMeters'] as double,
      note: json['note'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'type': type,
      'latitude': latitude,
      'longitude': longitude,
      'accuracyMeters': accuracyMeters,
      if (note != null) 'note': note,
    };
  }

  NetCoreClockInOut copyWith({
    String? type,
    double? latitude,
    double? longitude,
    double? accuracyMeters,
    String? note,
  }) {
    return NetCoreClockInOut(
      type: type ?? this.type,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      note: note ?? this.note,
    );
  }

  NetCoreClockInOutEntity toEntity() {
    return NetCoreClockInOutEntity(
      type: type,
      latitude: latitude,
      longitude: longitude,
      accuracyMeters: accuracyMeters,
      note: note,
    );
  }

  factory NetCoreClockInOut.fromEntity(NetCoreClockInOutEntity entity) {
    return NetCoreClockInOut(
      type: entity.type,
      latitude: entity.latitude,
      longitude: entity.longitude,
      accuracyMeters: entity.accuracyMeters,
      note: entity.note,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreClockInOut &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          accuracyMeters == other.accuracyMeters &&
          note == other.note;

  @override
  int get hashCode => Object.hash(type, latitude, longitude, accuracyMeters, note);
}
