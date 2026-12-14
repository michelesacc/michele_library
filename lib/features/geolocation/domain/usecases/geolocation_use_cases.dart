import '../entities/geolocation_entity.dart';
import '../geolocation_repository.dart';

class GetCurrentLocationUseCase {
  final GeolocationRepository _repository;

  GetCurrentLocationUseCase(this._repository);

  Future<GeolocationEntity> call() => _repository.getCurrentLocation();
}
