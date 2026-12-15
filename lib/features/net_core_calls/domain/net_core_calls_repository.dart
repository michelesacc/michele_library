import '../../geolocation/domain/entities/geolocation_entity.dart';
import 'entities/net_core_attendance_result_entity.dart';

abstract class NetCoreCallsRepository {
  Future<bool> clockInOut(String path, bool clockIn, GeolocationEntity position, String? note);

  Future<NetCoreAttendanceResultEntity?> getAttendance(String path, DateTime? from, DateTime? to);
}
