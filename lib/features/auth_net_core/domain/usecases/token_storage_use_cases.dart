import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

class IsAuthenticatedUseCase {
  final TokenStorageRepository _repository;

  IsAuthenticatedUseCase(this._repository);

  bool call() => _repository.isAuthenticated;
}

class DisplayNameUseCase {
  final TokenStorageRepository _repository;

  DisplayNameUseCase(this._repository);

  String? call() => _repository.displayName;
}

class LogoutUseCase {
  final TokenStorageRepository _repository;

  LogoutUseCase(this._repository);

  Future<void> call() => _repository.logout();
}
