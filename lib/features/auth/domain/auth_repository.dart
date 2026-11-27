abstract class AuthRepository {
  String? getCurrentUserUid();

  bool isLoggedOut();

  Stream authStateChanges();

  Future signOut();
}
