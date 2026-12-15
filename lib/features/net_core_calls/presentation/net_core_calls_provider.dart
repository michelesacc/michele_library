import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../auth_net_core/presentation/provider/net_core_auth_provider.dart';
import '../../geolocation/domain/entities/geolocation_entity.dart';
import '../data/net_core_calls_repository_impl.dart';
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

@Riverpod(keepAlive: true, name: 'netCoreCallsNotifierProvider')
class NetCoreCallsNotifier extends _$NetCoreCallsNotifier {
  @override
  FutureOr<void> build() => null;

  Future<void> clockInOut(bool clockIn, GeolocationEntity position, String? note) async {
    final netCoreConfig = ref.watch(netCoreConfigProvider);

    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(netCoreClockInOutUseCaseProvider)(netCoreConfig.netCoreClockInOutUrl, clockIn, position, note),
    );
    return state.value;
  }
}
