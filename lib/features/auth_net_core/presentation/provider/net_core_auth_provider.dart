import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/net_core_auth_repository_impl.dart';
import '../../domain/net_core_auth_repository.dart';
import '../../domain/usecases/net_core_auth_use_cases.dart';

part 'net_core_auth_provider.g.dart';

@riverpod
NetCoreAuthRepository netCoreAuth(Ref ref) {
  return NetCoreAuthRepositoryImpl();
}

@riverpod
NetCoreLoginWithCredentialsUseCase loginWithCredentialsUseCase(Ref ref) {
  return NetCoreLoginWithCredentialsUseCase(ref.watch(netCoreAuthProvider));
}

@riverpod
NetCoreLogoutUseCase logoutUseCase(Ref ref) {
  return NetCoreLogoutUseCase(ref.watch(netCoreAuthProvider));
}
