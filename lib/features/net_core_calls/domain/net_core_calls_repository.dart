import '../../geolocation/domain/entities/geolocation_entity.dart';

abstract class NetCoreCallsRepository {
  Future<bool> clockInOut(String path, bool clockIn, GeolocationEntity position, String? note);
}
