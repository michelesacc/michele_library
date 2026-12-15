import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import '../../geolocation/domain/entities/geolocation_entity.dart';
import '../domain/net_core_calls_repository.dart';
import 'models/net_core_clock_in_out.dart';

class NetCoreCallsRepositoryImpl extends NetCoreCallsRepository {
  final Dio _dio;

  NetCoreCallsRepositoryImpl({required this._dio});

  @override
  Future<bool> clockInOut(String path, bool clockIn, GeolocationEntity position, String? note) async {
    try {
      await _dio.post<dynamic>(
        path,
        data: NetCoreClockInOut(
          type: clockIn ? "in" : "out",
          latitude: position.latitude,
          longitude: position.longitude,
          accuracyMeters: position.accuracy ?? 0,
          note: note,
        ).toJson(),
      );
      return true;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }
}
