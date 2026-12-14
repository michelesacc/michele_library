import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:geolocator/geolocator.dart' as geo;
import 'package:michele_library/features/geolocation/data/geolocation_repository_impl.dart';
import 'package:michele_library/features/geolocation/data/models/geolocation_model.dart';
import 'package:michele_library/features/geolocation/domain/entities/geolocation_entity.dart';
import 'package:michele_library/features/geolocation/domain/exceptions/geolocation_exception.dart';
import 'package:michele_library/features/geolocation/domain/geolocation_repository.dart';
import 'package:michele_library/features/geolocation/domain/usecases/geolocation_use_cases.dart';
import 'package:michele_library/features/geolocation/presentation/provider/geolocation_provider.dart';

class _FakeGeolocatorPlatform extends geo.GeolocatorPlatform {
  bool serviceEnabled = true;
  geo.LocationPermission checkPermissionResult = geo.LocationPermission.whileInUse;
  geo.LocationPermission requestPermissionResult = geo.LocationPermission.whileInUse;
  geo.Position? positionToReturn;
  Object? errorToThrow;

  @override
  Future<bool> isLocationServiceEnabled() async => serviceEnabled;

  @override
  Future<geo.LocationPermission> checkPermission() async => checkPermissionResult;

  @override
  Future<geo.LocationPermission> requestPermission() async => requestPermissionResult;

  @override
  Future<geo.Position> getCurrentPosition({geo.LocationSettings? locationSettings}) async {
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    return positionToReturn!;
  }
}

class _FakeGeolocationRepository implements GeolocationRepository {
  GeolocationEntity? entityToReturn;
  Object? errorToThrow;

  @override
  Future<GeolocationEntity> getCurrentLocation() async {
    if (errorToThrow != null) {
      throw errorToThrow!;
    }
    return entityToReturn!;
  }
}

geo.Position _samplePosition() {
  return geo.Position(
    longitude: 9.1900,
    latitude: 45.4642,
    timestamp: DateTime.utc(2026, 12, 14, 10, 0),
    accuracy: 5.0,
    altitude: 120.0,
    altitudeAccuracy: 2.0,
    heading: 90.0,
    headingAccuracy: 1.0,
    speed: 0.0,
    speedAccuracy: 0.5,
    floor: 1,
    isMocked: false,
  );
}

void main() {
  group('GeolocationModel', () {
    test('maps Position to GeolocationEntity accurately', () {
      final position = _samplePosition();
      final entity = GeolocationModel.fromPosition(position).toEntity();

      expect(entity.latitude, 45.4642);
      expect(entity.longitude, 9.1900);
      expect(entity.timestamp, DateTime.utc(2026, 12, 14, 10, 0));
      expect(entity.accuracy, 5.0);
      expect(entity.altitude, 120.0);
      expect(entity.altitudeAccuracy, 2.0);
      expect(entity.heading, 90.0);
      expect(entity.headingAccuracy, 1.0);
      expect(entity.speed, 0.0);
      expect(entity.speedAccuracy, 0.5);
      expect(entity.floor, 1);
      expect(entity.isMocked, false);
    });
  });

  group('GeolocationRepositoryImpl', () {
    late _FakeGeolocatorPlatform fakeGeolocator;
    late GeolocationRepositoryImpl repository;

    setUp(() {
      fakeGeolocator = _FakeGeolocatorPlatform();
      repository = GeolocationRepositoryImpl(geolocator: fakeGeolocator);
    });

    test('returns GeolocationEntity when service is enabled and permission granted', () async {
      fakeGeolocator.positionToReturn = _samplePosition();

      final result = await repository.getCurrentLocation();

      expect(result, isA<GeolocationEntity>());
      expect(result.latitude, 45.4642);
      expect(result.longitude, 9.1900);
    });

    test('throws LocationServiceDisabledException when GPS is disabled', () async {
      fakeGeolocator.serviceEnabled = false;

      expect(
        () => repository.getCurrentLocation(),
        throwsA(isA<LocationServiceDisabledException>()),
      );
    });

    test('requests permission when initially denied and succeeds if granted', () async {
      fakeGeolocator.checkPermissionResult = geo.LocationPermission.denied;
      fakeGeolocator.requestPermissionResult = geo.LocationPermission.always;
      fakeGeolocator.positionToReturn = _samplePosition();

      final result = await repository.getCurrentLocation();

      expect(result.latitude, 45.4642);
    });

    test('throws LocationPermissionDeniedException when permission request is denied', () async {
      fakeGeolocator.checkPermissionResult = geo.LocationPermission.denied;
      fakeGeolocator.requestPermissionResult = geo.LocationPermission.denied;

      expect(
        () => repository.getCurrentLocation(),
        throwsA(isA<LocationPermissionDeniedException>()),
      );
    });

    test('throws LocationPermissionPermanentlyDeniedException when deniedForever', () async {
      fakeGeolocator.checkPermissionResult = geo.LocationPermission.deniedForever;

      expect(
        () => repository.getCurrentLocation(),
        throwsA(isA<LocationPermissionPermanentlyDeniedException>()),
      );
    });

    test('maps TimeoutException to LocationFetchException', () async {
      fakeGeolocator.errorToThrow = TimeoutException('Timed out');

      expect(
        () => repository.getCurrentLocation(),
        throwsA(isA<LocationFetchException>()),
      );
    });
  });

  group('GetCurrentLocationUseCase & GeolocationNotifier', () {
    test('use case delegates to repository', () async {
      final fakeRepo = _FakeGeolocationRepository()
        ..entityToReturn = const GeolocationEntity(latitude: 41.9028, longitude: 12.4964);
      final useCase = GetCurrentLocationUseCase(fakeRepo);

      final result = await useCase();

      expect(result, const GeolocationEntity(latitude: 41.9028, longitude: 12.4964));
    });

    test('notifier updates state with GeolocationEntity on success', () async {
      final fakeRepo = _FakeGeolocationRepository()
        ..entityToReturn = const GeolocationEntity(latitude: 41.9028, longitude: 12.4964);
      final container = ProviderContainer(
        overrides: [geolocationProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      await container.read(geolocationNotifierProvider.future);
      final result = await container.read(geolocationNotifierProvider.notifier).getCurrentLocation();

      expect(result, const GeolocationEntity(latitude: 41.9028, longitude: 12.4964));
      expect(
        container.read(geolocationNotifierProvider).value,
        const GeolocationEntity(latitude: 41.9028, longitude: 12.4964),
      );
    });

    test('notifier sets AsyncError on GeolocationException and rethrows exception', () async {
      final fakeRepo = _FakeGeolocationRepository()
        ..errorToThrow = const LocationPermissionDeniedException();
      final container = ProviderContainer(
        overrides: [geolocationProvider.overrideWithValue(fakeRepo)],
      );
      addTearDown(container.dispose);

      await container.read(geolocationNotifierProvider.future);
      await expectLater(
        container.read(geolocationNotifierProvider.notifier).getCurrentLocation(),
        throwsA(isA<LocationPermissionDeniedException>()),
      );
      final state = container.read(geolocationNotifierProvider);
      expect(state.hasError, isTrue);
      expect(state.error, isA<LocationPermissionDeniedException>());
    });
  });
}
