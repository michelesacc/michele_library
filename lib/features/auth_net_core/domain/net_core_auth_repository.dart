abstract class NetCoreAuthRepository {
  Future loginWithCredentials(String email, String password);

  Future readConfig(String path, String doc);
}
