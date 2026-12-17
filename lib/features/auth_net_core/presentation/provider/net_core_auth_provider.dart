import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/utils/library_config.dart';
import '../../../firebase/data/provider/firebase_providers.dart';
import '../../data/auth_interceptor_impl.dart';
import '../../data/models/net_core_config.dart';
import '../../data/net_core_auth_repository_impl.dart';
import '../../data/token_storage_repository_impl.dart';
import '../../domain/entities/login_result_entity.dart';
import '../../domain/entities/net_core_config_entity.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/token_storage_repository.dart';
import '../../domain/usecases/net_core_auth_use_cases.dart';
import '../../domain/usecases/token_storage_use_cases.dart';

part 'net_core_auth_provider.g.dart';

/// Provider for the .NET Core Auth API Base URL.
/// Defaults to [LibraryConfig.netCoreBaseUrl] if configured, or throws if missing.
@riverpod
NetCoreConfig netCoreConfig(Ref ref) {
  if (LibraryConfig.netCoreConfig != null) {
    return LibraryConfig.netCoreConfig!;
  }
  throw UnimplementedError(
    'netCoreBaseUrlProvider must be overridden in ProviderScope or initialized via LibraryConfig.',
  );
}

@riverpod
TokenStorageRepository tokenStorage(Ref ref) {
  // Override this in main.dart after initializing or return instance
  return TokenStorageRepositoryImpl();
}

/// Dedicated provider for the Dio HTTP client instance.
@riverpod
Dio netCoreDio(Ref ref) {
  final netCoreConfig = ref.watch(netCoreConfigProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);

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

  // Attach interceptor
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
NetCoreAuthRepository netCoreAuth(Ref ref) {
  FirebaseFirestore? firestore;
  if (LibraryConfig.useFirebase) {
    firestore = ref.watch(firestoreProvider);
  }

  final dio = ref.watch(netCoreDioProvider);
  final netCoreConfig = ref.watch(netCoreConfigProvider);
  final tokenStorage = ref.watch(tokenStorageProvider);

  return NetCoreAuthRepositoryImpl(
    firestore: firestore,
    tokenStorage: tokenStorage,
    dio: dio,
    authUrl: netCoreConfig.netCoreAuthUrl,
  );
}

@riverpod
ReadConfigUseCase readNetCoreConfigUseCase(Ref ref) {
  return ReadConfigUseCase(ref.watch(netCoreAuthProvider));
}

@riverpod
NetCoreLoginWithCredentialsUseCase loginWithCredentialsUseCase(Ref ref) {
  return NetCoreLoginWithCredentialsUseCase(ref.watch(netCoreAuthProvider));
}

@riverpod
IsAuthenticatedUseCase isAuthenticatedUseCase(Ref ref) {
  return IsAuthenticatedUseCase(ref.watch(tokenStorageProvider));
}

@riverpod
DisplayNameUseCase displayNameUseCase(Ref ref) {
  return DisplayNameUseCase(ref.watch(tokenStorageProvider));
}

@riverpod
LogoutUseCase logoutUseCase(Ref ref) {
  return LogoutUseCase(ref.watch(tokenStorageProvider));
}

  @Riverpod(keepAlive: true, name: 'readNetCoreConfigNotifierProvider')
class ReadNetCoreConfigNotifier extends _$ReadNetCoreConfigNotifier {
  @override
  FutureOr<NetCoreConfigEntity?> build() => null;

  Future<NetCoreConfigEntity?> readNetCoreConfig(String path, String doc) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(readNetCoreConfigUseCaseProvider)(path, doc));
    return state.value;
  }
}

@Riverpod(keepAlive: true, name: 'netCoreAuthNotifierProvider')
class NetCoreAuthNotifier extends _$NetCoreAuthNotifier {
  @override
  FutureOr<LoginResultEntity?> build() => null;

  Future<LoginResultEntity?> loginWithCredentials(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(loginWithCredentialsUseCaseProvider)(email, password));
    return state.value;
  }

  bool isAuthenticated() {
    return ref.read(isAuthenticatedUseCaseProvider)();
  }

  String? displayName() {
    return ref.read(displayNameUseCaseProvider)();
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() async {
      await ref.read(logoutUseCaseProvider)();
      return null;
    });
  }
}
