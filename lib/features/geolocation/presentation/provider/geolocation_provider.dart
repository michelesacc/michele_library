import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/geolocation_repository_impl.dart';
import '../../domain/entities/geolocation_entity.dart';
import '../../domain/geolocation_repository.dart';
import '../../domain/usecases/geolocation_use_cases.dart';

part 'geolocation_provider.g.dart';

@riverpod
GeolocationRepository geolocation(Ref ref) {
  return GeolocationRepositoryImpl();
}

@riverpod
GetCurrentLocationUseCase getCurrentLocationUseCase(Ref ref) {
  return GetCurrentLocationUseCase(ref.watch(geolocationProvider));
}

@Riverpod(keepAlive: true, name: 'geolocationNotifierProvider')
class GeolocationNotifier extends _$GeolocationNotifier {
  @override
  FutureOr<GeolocationEntity?> build() => null;

  Future<GeolocationEntity?> getCurrentLocation() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(getCurrentLocationUseCaseProvider)());
    return state.value;
  }
}
