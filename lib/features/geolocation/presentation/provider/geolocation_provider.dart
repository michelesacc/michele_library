import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/provider/geolocation_data_provider.dart';
import '../../domain/entities/geolocation_entity.dart';
import '../../domain/geolocation_repository.dart';
import '../../domain/usecases/geolocation_use_cases.dart';

part 'geolocation_provider.g.dart';

@riverpod
GeolocationRepository geolocation(Ref ref) {
  return ref.watch(geolocationRepositoryProvider);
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
    try {
      final location = await ref.read(getCurrentLocationUseCaseProvider)();
      state = AsyncData(location);
      return location;
    } catch (e, st) {
      debugPrint(e.toString());
      state = AsyncError(e, st);
      rethrow;
    }
  }
}
