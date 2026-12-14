import 'package:geolocator/geolocator.dart' as geo;

import '../../domain/entities/geolocation_entity.dart';

class GeolocationModel {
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

  const GeolocationModel({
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

  factory GeolocationModel.fromPosition(geo.Position position) {
    return GeolocationModel(
      latitude: position.latitude,
      longitude: position.longitude,
      timestamp: position.timestamp,
      accuracy: position.accuracy,
      altitude: position.altitude,
      altitudeAccuracy: position.altitudeAccuracy,
      heading: position.heading,
      headingAccuracy: position.headingAccuracy,
      speed: position.speed,
      speedAccuracy: position.speedAccuracy,
      floor: position.floor,
      isMocked: position.isMocked,
    );
  }

  GeolocationEntity toEntity() {
    return GeolocationEntity(
      latitude: latitude,
      longitude: longitude,
      timestamp: timestamp,
      accuracy: accuracy,
      altitude: altitude,
      altitudeAccuracy: altitudeAccuracy,
      heading: heading,
      headingAccuracy: headingAccuracy,
      speed: speed,
      speedAccuracy: speedAccuracy,
      floor: floor,
      isMocked: isMocked,
    );
  }

  factory GeolocationModel.fromEntity(GeolocationEntity entity) {
    return GeolocationModel(
      latitude: entity.latitude,
      longitude: entity.longitude,
      timestamp: entity.timestamp,
      accuracy: entity.accuracy,
      altitude: entity.altitude,
      altitudeAccuracy: entity.altitudeAccuracy,
      heading: entity.heading,
      headingAccuracy: entity.headingAccuracy,
      speed: entity.speed,
      speedAccuracy: entity.speedAccuracy,
      floor: entity.floor,
      isMocked: entity.isMocked,
    );
  }
}
