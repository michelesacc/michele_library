import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth_net_core/presentation/provider/net_core_auth_provider.dart';
import '../../geolocation/domain/entities/geolocation_entity.dart';
import '../data/net_core_calls_repository_impl.dart';
import '../domain/entities/net_core_attendance_result_entity.dart';
import '../domain/net_core_calls_repository.dart';
import '../domain/usecases/net_core_calls_use_cases.dart';

part 'net_core_calls_provider.g.dart';

@riverpod
NetCoreCallsRepository netCoreCalls(Ref ref) {
  final dio = ref.watch(netCoreDioProvider);

  return NetCoreCallsRepositoryImpl(dio: dio);
}

@riverpod
NetCoreClockInOutUseCase netCoreClockInOutUseCase(Ref ref) {
  return NetCoreClockInOutUseCase(ref.watch(netCoreCallsProvider));
}

@Riverpod(keepAlive: true, name: 'netCoreClockInOutNotifierProvider')
class NetCoreClockInOutNotifier extends _$NetCoreClockInOutNotifier {
  @override
  FutureOr<bool> build() => false;

  Future<bool> clockInOut(bool clockIn, GeolocationEntity position, String? note) async {
    final netCoreConfig = ref.read(netCoreConfigProvider);

    state = const AsyncLoading();
    final result = await ref.read(netCoreClockInOutUseCaseProvider)(
      netCoreConfig.netCoreClockInOutUrl,
      clockIn,
      position,
      note,
    );
    state = AsyncData(result);
    return result;
  }
}

@riverpod
NetCoreGetAttendanceUseCase netCoreGetAttendanceUseCase(Ref ref) {
  return NetCoreGetAttendanceUseCase(ref.watch(netCoreCallsProvider));
}

@Riverpod(keepAlive: true, name: 'netCoreAttendanceNotifierProvider')
class NetCoreAttendanceNotifier extends _$NetCoreAttendanceNotifier {
  @override
  FutureOr<NetCoreAttendanceResultEntity?> build() => null;

  Future<NetCoreAttendanceResultEntity?> getAttendance({DateTime? from, DateTime? to}) async {
    final netCoreConfig = ref.read(netCoreConfigProvider);

    state = const AsyncLoading();
    final result = await ref.read(netCoreGetAttendanceUseCaseProvider)(netCoreConfig.netCoreAttendance, from, to);
    state = AsyncData(result);
    return result;
  }
}
