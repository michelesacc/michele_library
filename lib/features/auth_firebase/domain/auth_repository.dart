abstract class AuthRepository {
  String? getCurrentUserUid();

  bool isLoggedOut();

  Stream<dynamic> authStateChanges();

  Future<void> signOut();
}
