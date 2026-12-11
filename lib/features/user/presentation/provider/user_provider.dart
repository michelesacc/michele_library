import 'package:firebase_auth/firebase_auth.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../features/firebase/data/provider/firebase_providers.dart';
import '../../data/user_repository_impl.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/user_use_cases.dart';
import '../../domain/user_repository.dart';

part 'user_provider.g.dart';

@riverpod
UserRepository user(Ref ref) {
  return UserRepositoryImpl(ref.watch(firestoreProvider));
}

@riverpod
CreateUserUseCase createUserUseCase(Ref ref) {
  return CreateUserUseCase(ref.watch(userProvider));
}

@riverpod
UpdateUserAccessUseCase updateUserAccessUseCase(Ref ref) {
  return UpdateUserAccessUseCase(ref.watch(userProvider));
}

@riverpod
GetUsersUseCase getUsersUseCase(Ref ref) {
  return GetUsersUseCase(ref.watch(userProvider));
}

@riverpod
UserAccessChangesUseCase userAccessChangesUseCase(Ref ref) {
  return UserAccessChangesUseCase(ref.watch(userProvider));
}

@riverpod
Stream<EnabledUserEntity?> userAccess(Ref ref, String uid) {
  return ref.watch(userAccessChangesUseCaseProvider)(uid);
}

@riverpod
Stream<List<UserEntity>> usersGetAll(Ref ref) {
  return ref.watch(getUsersUseCaseProvider)();
}

@Riverpod(keepAlive: true, name: 'userNotifierProvider')
class UserNotifier extends _$UserNotifier {
  @override
  FutureOr<void> build() {
    // no-op
  }

  Future<void> createUser(User value) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(createUserUseCaseProvider)(
        uid: value.uid,
        email: value.email,
        phoneNumber: value.phoneNumber,
      ),
    );
  }

  Future<void> enableUser(UserEntity value) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(updateUserAccessUseCaseProvider)(value, enable: true));
  }

  Future<void> disableUser(UserEntity value) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(updateUserAccessUseCaseProvider)(value, enable: false));
  }

  Future<void> makeAdminUser(UserEntity value) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => ref.read(updateUserAccessUseCaseProvider)(value, admin: true));
  }
}
