import 'package:michele_library/features/auth_net_core/domain/token_storage_repository.dart';

class IsAuthenticatedUseCase {
  final TokenStorageRepository _repository;

  IsAuthenticatedUseCase(this._repository);

  bool call() => _repository.isAuthenticated;
}

class LogoutUseCase {
  final TokenStorageRepository _repository;

  LogoutUseCase(this._repository);

  Future<void> call() => _repository.logout();
}
