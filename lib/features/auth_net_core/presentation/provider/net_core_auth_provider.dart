import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/provider/net_core_auth_data_provider.dart';
import '../../domain/entities/login_result_entity.dart';
import '../../domain/entities/net_core_config_entity.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/token_storage_repository.dart';
import '../../domain/usecases/net_core_auth_use_cases.dart';
import '../../domain/usecases/token_storage_use_cases.dart';

part 'net_core_auth_provider.g.dart';

/// Provider for the .NET Core Auth API Configuration Entity.
@riverpod
NetCoreConfigEntity netCoreConfig(Ref ref) {
  return ref.watch(netCoreConfigDataProvider);
}

@riverpod
TokenStorageRepository tokenStorage(Ref ref) {
  return ref.watch(tokenStorageRepositoryProvider);
}

/// Dedicated provider for the Dio HTTP client instance.
@riverpod
Dio netCoreDio(Ref ref) {
  return ref.watch(netCoreDioClientProvider);
}

@riverpod
NetCoreAuthRepository netCoreAuth(Ref ref) {
  return ref.watch(netCoreAuthRepositoryProvider);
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
