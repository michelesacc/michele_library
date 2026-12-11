import 'entities/net_core_config_entity.dart';

abstract class NetCoreAuthRepository {
  Future<void> loginWithCredentials(String email, String password);

  Future<NetCoreConfigEntity?> readConfig(String path, String doc);
}
