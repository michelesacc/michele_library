import '../entities/user_entity.dart';
import '../user_repository.dart';

class CreateUserUseCase {
  final UserRepository _repository;

  CreateUserUseCase(this._repository);

  Future<void> call({required String uid, String? email, String? phoneNumber}) =>
      _repository.createUser(uid: uid, email: email, phoneNumber: phoneNumber);
}

class UpdateUserAccessUseCase {
  final UserRepository _repository;

  UpdateUserAccessUseCase(this._repository);

  Future<void> call(UserEntity user, {bool enable = false, bool admin = false}) =>
      _repository.updateAccessUser(user, enable: enable, admin: admin);
}

class GetUsersUseCase {
  final UserRepository _repository;

  GetUsersUseCase(this._repository);

  Stream<List<UserEntity>> call() => _repository.readAllUsers();
}

class UserAccessChangesUseCase {
  final UserRepository _repository;

  UserAccessChangesUseCase(this._repository);

  Stream<EnabledUserEntity?> call(String uid) => _repository.userAccessChanges(uid);
}
