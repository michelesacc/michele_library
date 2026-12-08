import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:michele_library/core/utils/library_config.dart';
import 'package:michele_library/features/firebase/presentation/provider/firebase_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/models/net_core_config.dart';
import '../../data/net_core_auth_repository_impl.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/usecases/net_core_auth_use_cases.dart';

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

/// Dedicated provider for the Dio HTTP client instance.
@riverpod
Dio netCoreDio(Ref ref) {
  final netCoreConfig = ref.watch(netCoreConfigProvider);
  return Dio(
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
}

@riverpod
NetCoreAuthRepository netCoreAuth(Ref ref) {
  FirebaseFirestore? firestore;
  if (LibraryConfig.useFirebase) {
    firestore = ref.watch(firestoreProvider);
  }
  final dio = ref.watch(netCoreDioProvider);
  final netCoreConfig = ref.watch(netCoreConfigProvider);
  return NetCoreAuthRepositoryImpl(firestore: firestore, dio: dio, authUrl: netCoreConfig.netCoreAuthUrl);
}

@riverpod
NetCoreLoginWithCredentialsUseCase loginWithCredentialsUseCase(Ref ref) {
  return NetCoreLoginWithCredentialsUseCase(ref.watch(netCoreAuthProvider));
}

@Riverpod(keepAlive: true, name: 'netCoreAuthNotifierProvider')
class NetCoreAuthNotifier extends _$NetCoreAuthNotifier {
  @override
  FutureOr<void> build() {
    // no-op
  }

  Future<void> loginWithCredentials(String email, String password) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(loginWithCredentialsUseCaseProvider)(email, password));
  }
}

@riverpod
ReadConfigUseCase readNetCoreConfigUseCase(Ref ref) {
  return ReadConfigUseCase(ref.watch(netCoreAuthProvider));
}

@riverpod
Future<NetCoreConfig?> readNetCoreConfig(Ref ref, String path, String doc) {
  return ref.watch(readNetCoreConfigUseCaseProvider)(path, doc);
}
