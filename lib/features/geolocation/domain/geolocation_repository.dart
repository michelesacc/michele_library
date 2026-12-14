import 'entities/geolocation_entity.dart';

abstract class GeolocationRepository {
  Future<GeolocationEntity> getCurrentLocation();
}
