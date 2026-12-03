import '../net_core_auth_repository.dart';

class NetCoreLoginWithCredentialsUseCase {
  final NetCoreAuthRepository _repository;

  NetCoreLoginWithCredentialsUseCase(this._repository);

  Future<void> call(String email, String password) => _repository.loginWithCredentials(email, password);
}
