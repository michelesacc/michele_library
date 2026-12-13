import 'entities/login_result_entity.dart';
import 'entities/net_core_config_entity.dart';

abstract class NetCoreAuthRepository {
  Future<LoginResultEntity> loginWithCredentials(String email, String password);

  Future<NetCoreConfigEntity?> readConfig(String path, String doc);
}
