import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/net_core_auth_repository_impl.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/usecases/net_core_auth_use_cases.dart';

part 'net_core_auth_provider.g.dart';

@riverpod
NetCoreAuthRepository netCoreAuth(Ref ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://unixcont.it/unixcontai",
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 15),
      sendTimeout: Duration(seconds: 15),
      headers: const <String, String>{'Accept': 'application/json', 'Content-Type': 'application/json'},
    ),
  );
  return NetCoreAuthRepositoryImpl(dio: dio);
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
