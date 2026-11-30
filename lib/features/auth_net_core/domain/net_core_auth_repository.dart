abstract class NetCoreAuthRepository {
  Future loginWithCredentials(String email, String password);

  Future logout();
}
