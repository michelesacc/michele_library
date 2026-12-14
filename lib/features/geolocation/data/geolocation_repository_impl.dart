import 'dart:async';

import 'package:geolocator/geolocator.dart' as geo;

import '../domain/entities/geolocation_entity.dart';
import '../domain/exceptions/geolocation_exception.dart';
import '../domain/geolocation_repository.dart';
import 'models/geolocation_model.dart';

class GeolocationRepositoryImpl implements GeolocationRepository {
  final geo.GeolocatorPlatform _geolocator;

  GeolocationRepositoryImpl({geo.GeolocatorPlatform? geolocator})
    : _geolocator = geolocator ?? geo.GeolocatorPlatform.instance;

  @override
  Future<GeolocationEntity> getCurrentLocation() async {
    try {
      // 1. Check if device location services (GPS) are enabled
      final serviceEnabled = await _geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        throw const LocationServiceDisabledException();
      }

      // 2. Check and request runtime permissions
      var permission = await _geolocator.checkPermission();
      if (permission == geo.LocationPermission.denied) {
        permission = await _geolocator.requestPermission();
        // 2a. No permission granted
        if (permission == geo.LocationPermission.denied) {
          throw const LocationPermissionDeniedException();
        }
      }

      // 2b. Optionally prompt the user and call Geolocator.openAppSettings()
      if (permission == geo.LocationPermission.deniedForever) {
        throw const LocationPermissionPermanentlyDeniedException();
      }

      // 3. Fetch the current position with platform-specific settings & timeout
      const locationSettings = geo.LocationSettings(
        accuracy: geo.LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );

      final position = await _geolocator.getCurrentPosition(locationSettings: locationSettings);
      return GeolocationModel.fromPosition(position).toEntity();
    } on GeolocationException {
      rethrow;
    } on geo.LocationServiceDisabledException {
      throw const LocationServiceDisabledException();
    } on geo.PermissionDeniedException {
      throw const LocationPermissionDeniedException();
    } on TimeoutException catch (e) {
      throw LocationFetchException(e.message ?? 'Location request timed out.');
    } catch (e) {
      throw LocationFetchException(e.toString());
    }
  }
}
