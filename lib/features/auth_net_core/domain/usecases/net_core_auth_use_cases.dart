import 'package:michele_library/features/auth_net_core/data/models/net_core_config.dart';

import '../net_core_auth_repository.dart';

class NetCoreLoginWithCredentialsUseCase {
  final NetCoreAuthRepository _repository;

  NetCoreLoginWithCredentialsUseCase(this._repository);

  Future<void> call(String email, String password) => _repository.loginWithCredentials(email, password);
}

class ReadConfigUseCase {
  final NetCoreAuthRepository _repository;

  ReadConfigUseCase(this._repository);

  Stream<NetCoreConfig?> call(String path, String doc) => _repository.readConfig(path, doc) as Stream<NetCoreConfig?>;
}
