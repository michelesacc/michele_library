import '../../../geolocation/domain/entities/geolocation_entity.dart';
import '../entities/net_core_attendance_result_entity.dart';
import '../net_core_calls_repository.dart';

class NetCoreClockInOutUseCase {
  final NetCoreCallsRepository _repository;

  NetCoreClockInOutUseCase(this._repository);

  Future<bool> call(String path, bool clockIn, GeolocationEntity position, String? note) =>
      _repository.clockInOut(path, clockIn, position, note);
}

class NetCoreGetAttendanceUseCase {
  final NetCoreCallsRepository _repository;

  NetCoreGetAttendanceUseCase(this._repository);

  Future<NetCoreAttendanceResultEntity?> call(String path, DateTime? from, DateTime? to) =>
      _repository.getAttendance(path, from, to);
}
