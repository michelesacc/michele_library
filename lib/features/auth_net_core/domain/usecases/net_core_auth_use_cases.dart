import '../net_core_auth_repository.dart';

class LoginWithCredentialsUseCase {
  final NetCoreAuthRepository _repository;

  LoginWithCredentialsUseCase(this._repository);

  Future<void> call(String email, String password) => _repository.loginWithCredentials(email, password);
}

class LogoutUseCase {
  final NetCoreAuthRepository _repository;

  LogoutUseCase(this._repository);

  Future<dynamic> call() => _repository.logout();
}
