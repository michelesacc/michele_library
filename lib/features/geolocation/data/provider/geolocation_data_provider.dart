import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/geolocation_repository.dart';
import '../geolocation_repository_impl.dart';

part 'geolocation_data_provider.g.dart';

@riverpod
GeolocationRepository geolocationRepository(Ref ref) {
  return GeolocationRepositoryImpl();
}
