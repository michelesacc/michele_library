class NetCoreClockInOutEntity {
  final String type;
  final double latitude;
  final double longitude;
  final double accuracyMeters;
  final String? note;

  const NetCoreClockInOutEntity({
    required this.type,
    required this.latitude,
    required this.longitude,
    required this.accuracyMeters,
    this.note,
  });

  NetCoreClockInOutEntity copyWith({
    String? type,
    double? latitude,
    double? longitude,
    double? accuracyMeters,
    String? note,
  }) {
    return NetCoreClockInOutEntity(
      type: type ?? this.type,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      accuracyMeters: accuracyMeters ?? this.accuracyMeters,
      note: note ?? this.note,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is NetCoreClockInOutEntity &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          accuracyMeters == other.accuracyMeters &&
          note == other.note;

  @override
  int get hashCode => Object.hash(
    type,
    latitude,
    longitude,
    accuracyMeters,
    note
  );
}