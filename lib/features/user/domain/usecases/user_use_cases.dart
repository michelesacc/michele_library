import 'package:firebase_auth/firebase_auth.dart';

import '../../data/models/firestore_user.dart';
import '../user_repository.dart';

class CreateUserUseCase {
  final UserRepository<User, FirestoreUser> _repository;

  CreateUserUseCase(this._repository);

  Future<void> call(User user) => _repository.createUser(user);
}

class UpdateUserAccessUseCase {
  final UserRepository<User, FirestoreUser> _repository;

  UpdateUserAccessUseCase(this._repository);

  Future<void> call(FirestoreUser user, {bool enable = false, bool admin = false}) =>
      _repository.updateAccessUser(user, enable: enable, admin: admin);
}

class GetUsersUseCase {
  final UserRepository<User, FirestoreUser> _repository;

  GetUsersUseCase(this._repository);

  Stream<List<FirestoreUser>> call() => _repository.readAllUsers() as Stream<List<FirestoreUser>>;
}

class UserAccessChangesUseCase {
  final UserRepository<User, FirestoreUser> _repository;

  UserAccessChangesUseCase(this._repository);

  Stream<EnabledFirestoreUser?> call(String uid) => _repository.userAccessChanges(uid) as Stream<EnabledFirestoreUser?>;
}
