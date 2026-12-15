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
}
