import '../../user/domain/entities/user_entity.dart';

abstract class AuthRepository {
  String? getCurrentUserUid();

  bool isLoggedOut();

  Stream<UserEntity?> authStateChanges();

  Future<void> signOut();
}
