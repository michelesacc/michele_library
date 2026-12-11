import 'entities/user_entity.dart';

abstract class UserRepository {
  Future<void> createUser({
    required String uid,
    String? email,
    String? phoneNumber,
  });

  Stream<List<UserEntity>> readAllUsers();

  Stream<EnabledUserEntity?> userAccessChanges(String uid);

  Future<void> updateAccessUser(UserEntity value, {bool enable = false, bool admin = false});
}
