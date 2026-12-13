import '../entities/login_result_entity.dart';
import '../entities/net_core_config_entity.dart';
import '../net_core_auth_repository.dart';

class NetCoreLoginWithCredentialsUseCase {
  final NetCoreAuthRepository _repository;

  NetCoreLoginWithCredentialsUseCase(this._repository);

  Future<LoginResultEntity> call(String email, String password) => _repository.loginWithCredentials(email, password);
}

class ReadConfigUseCase {
  final NetCoreAuthRepository _repository;

  ReadConfigUseCase(this._repository);

  Future<NetCoreConfigEntity?> call(String path, String doc) => _repository.readConfig(path, doc);
}
