import '../../../geolocation/domain/entities/geolocation_entity.dart';
import '../net_core_calls_repository.dart';

class NetCoreClockInOutUseCase {
  final NetCoreCallsRepository _repository;

  NetCoreClockInOutUseCase(this._repository);

  Future<bool> call(String path, bool clockIn, GeolocationEntity position, String? note) =>
      _repository.clockInOut(path, clockIn, position, note);
}
