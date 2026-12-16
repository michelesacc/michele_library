import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart' hide DateUtils;

import '../../../generic/date_utils.dart';

class GeolocationEntity {
  final double latitude;
  final double longitude;
  final DateTime? timestamp;
  final double? accuracy;
  final double? altitude;
  final double? altitudeAccuracy;
  final double? heading;
  final double? headingAccuracy;
  final double? speed;
  final double? speedAccuracy;
  final int? floor;
  final bool isMocked;

  const GeolocationEntity({
    required this.latitude,
    required this.longitude,
    this.timestamp,
    this.accuracy,
    this.altitude,
    this.altitudeAccuracy,
    this.heading,
    this.headingAccuracy,
    this.speed,
    this.speedAccuracy,
    this.floor,
    this.isMocked = false,
  });

  GeolocationEntity copyWith({
    double? latitude,
    double? longitude,
    DateTime? timestamp,
    double? accuracy,
    double? altitude,
    double? altitudeAccuracy,
    double? heading,
    double? headingAccuracy,
    double? speed,
    double? speedAccuracy,
    int? floor,
    bool? isMocked,
  }) {
    return GeolocationEntity(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      timestamp: timestamp ?? this.timestamp,
      accuracy: accuracy ?? this.accuracy,
      altitude: altitude ?? this.altitude,
      altitudeAccuracy: altitudeAccuracy ?? this.altitudeAccuracy,
      heading: heading ?? this.heading,
      headingAccuracy: headingAccuracy ?? this.headingAccuracy,
      speed: speed ?? this.speed,
      speedAccuracy: speedAccuracy ?? this.speedAccuracy,
      floor: floor ?? this.floor,
      isMocked: isMocked ?? this.isMocked,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is GeolocationEntity &&
          runtimeType == other.runtimeType &&
          latitude == other.latitude &&
          longitude == other.longitude &&
          timestamp == other.timestamp &&
          accuracy == other.accuracy &&
          altitude == other.altitude &&
          altitudeAccuracy == other.altitudeAccuracy &&
          heading == other.heading &&
          headingAccuracy == other.headingAccuracy &&
          speed == other.speed &&
          speedAccuracy == other.speedAccuracy &&
          floor == other.floor &&
          isMocked == other.isMocked;

  @override
  int get hashCode => Object.hash(
    latitude,
    longitude,
    timestamp,
    accuracy,
    altitude,
    altitudeAccuracy,
    heading,
    headingAccuracy,
    speed,
    speedAccuracy,
    floor,
    isMocked,
  );

  String? get geolocationTime {
    try {
      if (timestamp != null) {
        DateTime? clockInStartingHoursD = DateUtils.toItalianTime(timestamp!);
        if (clockInStartingHoursD != null) {
          return DateFormat('HH:mm:ss', 'it').format(clockInStartingHoursD);
        }
      }
      return null;
    } catch (e) {
      debugPrint(e.toString());
    }
    return null;
  }
}
