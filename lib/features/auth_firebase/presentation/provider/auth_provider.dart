import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../data/auth_repository_impl.dart';
import '../../domain/auth_repository.dart';
import '../../domain/usecases/auth_use_cases.dart';

part 'auth_provider.g.dart';

@riverpod
AuthRepository auth(Ref ref) {
  return AuthRepositoryImpl(ref.watch(firebaseAuthProvider));
}

@riverpod
SignOutUseCase signOutUseCase(Ref ref) {
  return SignOutUseCase(ref.watch(authProvider));
}

@riverpod
GetCurrentUserUidUseCase getCurrentUserUidUseCase(Ref ref) {
  return GetCurrentUserUidUseCase(ref.watch(authProvider));
}

@riverpod
IsLoggedOutUseCase isLoggedOutUseCase(Ref ref) {
  return IsLoggedOutUseCase(ref.watch(authProvider));
}

@riverpod
AuthStateChangesUseCase authStateChangesUseCase(Ref ref) {
  return AuthStateChangesUseCase(ref.watch(authProvider));
}

@riverpod
Stream<User?> authState(Ref ref) {
  return ref.read(authStateChangesUseCaseProvider)().cast<User?>();
}

@Riverpod(keepAlive: true, name: 'authNotifierProvider')
class AuthNotifier extends _$AuthNotifier {
  @override
  FutureOr<void> build() {
    // no-op
  }

  String? getCurrentUserUid() {
    return ref.read(getCurrentUserUidUseCaseProvider)();
  }

  bool isLoggedOut() {
    return ref.read(isLoggedOutUseCaseProvider)();
  }

  Future<void> signOut() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(signOutUseCaseProvider)());
  }
}
