import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/library_config.dart';
import '../../../firebase/data/provider/firebase_providers.dart';
import '../../domain/entities/net_core_config_entity.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/token_storage_repository.dart';
import '../auth_interceptor_impl.dart';
import '../net_core_auth_repository_impl.dart';
import '../token_storage_repository_impl.dart';

part 'net_core_auth_data_provider.g.dart';

@riverpod
TokenStorageRepository tokenStorageRepository(Ref ref) {
  return TokenStorageRepositoryImpl();
}

@riverpod
NetCoreConfigEntity netCoreConfigData(Ref ref) {
  if (LibraryConfig.netCoreConfig != null) {
    return LibraryConfig.netCoreConfig!;
  }
  throw UnimplementedError(
    'netCoreConfigData must be overridden in ProviderScope or initialized via LibraryConfig.',
  );
}

@riverpod
Dio netCoreDioClient(Ref ref) {
  final netCoreConfig = ref.watch(netCoreConfigDataProvider);
  final tokenStorage = ref.watch(tokenStorageRepositoryProvider);

  final dio = Dio(
    BaseOptions(
      baseUrl: netCoreConfig.netCoreBaseUrl,
      connectTimeout: ((netCoreConfig.connectTimeoutSeconds ?? 0) <= 0)
          ? null
          : Duration(seconds: netCoreConfig.connectTimeoutSeconds!),
      receiveTimeout: ((netCoreConfig.receiveTimeoutSeconds ?? 0) <= 0)
          ? null
          : Duration(seconds: netCoreConfig.receiveTimeoutSeconds!),
      sendTimeout: ((netCoreConfig.sendTimeoutSeconds ?? 0) <= 0)
          ? null
          : Duration(seconds: netCoreConfig.sendTimeoutSeconds!),
      headers: const <String, String>{'Accept': 'application/json', 'Content-Type': 'application/json'},
    ),
  );

  dio.interceptors.add(
    AuthInterceptorImpl(tokenStorage: tokenStorage, dio: dio, refreshUrl: netCoreConfig.netCoreAuthRefreshUrl),
  );

  if (kDebugMode) {
    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: true,
        requestBody: true,
        responseHeader: true,
        responseBody: true,
        error: true,
        logPrint: (obj) => debugPrint('DIO LOG: $obj'),
      ),
    );
  }

  return dio;
}

@riverpod
NetCoreAuthRepository netCoreAuthRepository(Ref ref) {
  FirebaseFirestore? firestore;
  if (LibraryConfig.useFirebase) {
    firestore = ref.watch(firestoreProvider);
  }

  final dio = ref.watch(netCoreDioClientProvider);
  final netCoreConfig = ref.watch(netCoreConfigDataProvider);
  final tokenStorage = ref.watch(tokenStorageRepositoryProvider);

  return NetCoreAuthRepositoryImpl(
    firestore: firestore,
    tokenStorage: tokenStorage,
    dio: dio,
    authUrl: netCoreConfig.netCoreAuthUrl,
  );
}
