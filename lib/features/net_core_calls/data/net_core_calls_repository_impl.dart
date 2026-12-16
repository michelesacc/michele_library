import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';

import '../../generic/date_utils.dart';
import '../../geolocation/domain/entities/geolocation_entity.dart';
import '../domain/entities/net_core_attendance_result_entity.dart';
import '../domain/net_core_calls_repository.dart';
import 'models/net_core_attendance_result.dart';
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

  @override
  Future<NetCoreAttendanceResultEntity?> getAttendance(String path, DateTime? from, DateTime? to) async {
    try {
      Map<String, dynamic> queryParameters = {};
      from ??= DateTime.now();
      String parsedFrom = DateFormat('yyyy-MM-dd').format(DateUtils.toItalianTime(from)!);
      queryParameters["from"] = parsedFrom;

      to ??= DateTime.now().add(Duration(days: 1));
      String parsedTo = DateFormat('yyyy-MM-dd').format(DateUtils.toItalianTime(to)!);
      queryParameters["to"] = parsedTo;

      final response = await _dio.get<dynamic>(path, queryParameters: queryParameters);
      final result = NetCoreAttendanceResult.fromJson(response.data);
      return result.toEntity();
    } catch (e) {
      debugPrint(e.toString());
      return null;
    }
  }
}
