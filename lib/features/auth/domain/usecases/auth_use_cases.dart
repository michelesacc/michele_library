import 'package:firebase_auth/firebase_auth.dart';

import '../auth_repository.dart';

class SignOutUseCase {
  final AuthRepository _repository;

  SignOutUseCase(this._repository);

  Future<void> call() => _repository.signOut();
}

class GetCurrentUserUidUseCase {
  final AuthRepository _repository;

  GetCurrentUserUidUseCase(this._repository);

  String? call() => _repository.getCurrentUserUid();
}

class IsLoggedOutUseCase {
  final AuthRepository _repository;

  IsLoggedOutUseCase(this._repository);

  bool call() => _repository.isLoggedOut();
}

class AuthStateChangesUseCase {
  final AuthRepository _repository;

  AuthStateChangesUseCase(this._repository);

  Stream<User?> call() => _repository.authStateChanges() as Stream<User?>;
}
