abstract class NetCoreAuthRepository {
  Future loginWithCredentials(String email, String password);

  Stream readConfig(String path, String doc);
}
