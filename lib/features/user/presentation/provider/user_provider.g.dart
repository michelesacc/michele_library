// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(user)
final userProvider = UserProvider._();

final class UserProvider
    extends $FunctionalProvider<UserRepository, UserRepository, UserRepository>
    with $Provider<UserRepository> {
  UserProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userHash();

  @$internal
  @override
  $ProviderElement<UserRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  UserRepository create(Ref ref) {
    return user(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserRepository>(value),
    );
  }
}

String _$userHash() => r'289776965bf621efb12b3953f3d7843516ba65ec';

@ProviderFor(createUserUseCase)
final createUserUseCaseProvider = CreateUserUseCaseProvider._();

final class CreateUserUseCaseProvider
    extends
        $FunctionalProvider<
          CreateUserUseCase,
          CreateUserUseCase,
          CreateUserUseCase
        >
    with $Provider<CreateUserUseCase> {
  CreateUserUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'createUserUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$createUserUseCaseHash();

  @$internal
  @override
  $ProviderElement<CreateUserUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CreateUserUseCase create(Ref ref) {
    return createUserUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CreateUserUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CreateUserUseCase>(value),
    );
  }
}

String _$createUserUseCaseHash() => r'55b13ceb3b62256c6859df1a536520ac242e7d7e';

@ProviderFor(updateUserAccessUseCase)
final updateUserAccessUseCaseProvider = UpdateUserAccessUseCaseProvider._();

final class UpdateUserAccessUseCaseProvider
    extends
        $FunctionalProvider<
          UpdateUserAccessUseCase,
          UpdateUserAccessUseCase,
          UpdateUserAccessUseCase
        >
    with $Provider<UpdateUserAccessUseCase> {
  UpdateUserAccessUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'updateUserAccessUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$updateUserAccessUseCaseHash();

  @$internal
  @override
  $ProviderElement<UpdateUserAccessUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UpdateUserAccessUseCase create(Ref ref) {
    return updateUserAccessUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UpdateUserAccessUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UpdateUserAccessUseCase>(value),
    );
  }
}

String _$updateUserAccessUseCaseHash() =>
    r'2a3ee55f39d45f0a984eb59067048311997e1ac4';

@ProviderFor(getUsersUseCase)
final getUsersUseCaseProvider = GetUsersUseCaseProvider._();

final class GetUsersUseCaseProvider
    extends
        $FunctionalProvider<GetUsersUseCase, GetUsersUseCase, GetUsersUseCase>
    with $Provider<GetUsersUseCase> {
  GetUsersUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getUsersUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getUsersUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetUsersUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  GetUsersUseCase create(Ref ref) {
    return getUsersUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetUsersUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetUsersUseCase>(value),
    );
  }
}

String _$getUsersUseCaseHash() => r'7e528497bdbfb8f3c614a4dec10315511dc5b0cd';

@ProviderFor(userAccessChangesUseCase)
final userAccessChangesUseCaseProvider = UserAccessChangesUseCaseProvider._();

final class UserAccessChangesUseCaseProvider
    extends
        $FunctionalProvider<
          UserAccessChangesUseCase,
          UserAccessChangesUseCase,
          UserAccessChangesUseCase
        >
    with $Provider<UserAccessChangesUseCase> {
  UserAccessChangesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userAccessChangesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userAccessChangesUseCaseHash();

  @$internal
  @override
  $ProviderElement<UserAccessChangesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  UserAccessChangesUseCase create(Ref ref) {
    return userAccessChangesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(UserAccessChangesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<UserAccessChangesUseCase>(value),
    );
  }
}

String _$userAccessChangesUseCaseHash() =>
    r'840c0b2a7714e98ff6b3459321aa2400a99c14f1';

@ProviderFor(userAccess)
final userAccessProvider = UserAccessFamily._();

final class UserAccessProvider
    extends
        $FunctionalProvider<
          AsyncValue<EnabledUserEntity?>,
          EnabledUserEntity?,
          Stream<EnabledUserEntity?>
        >
    with
        $FutureModifier<EnabledUserEntity?>,
        $StreamProvider<EnabledUserEntity?> {
  UserAccessProvider._({
    required UserAccessFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'userAccessProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$userAccessHash();

  @override
  String toString() {
    return r'userAccessProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $StreamProviderElement<EnabledUserEntity?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<EnabledUserEntity?> create(Ref ref) {
    final argument = this.argument as String;
    return userAccess(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is UserAccessProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$userAccessHash() => r'd97bc3843fd2fa6d6424c4b4d3210820676cbb18';

final class UserAccessFamily extends $Family
    with $FunctionalFamilyOverride<Stream<EnabledUserEntity?>, String> {
  UserAccessFamily._()
    : super(
        retry: null,
        name: r'userAccessProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  UserAccessProvider call(String uid) =>
      UserAccessProvider._(argument: uid, from: this);

  @override
  String toString() => r'userAccessProvider';
}

@ProviderFor(usersGetAll)
final usersGetAllProvider = UsersGetAllProvider._();

final class UsersGetAllProvider
    extends
        $FunctionalProvider<
          AsyncValue<List<UserEntity>>,
          List<UserEntity>,
          Stream<List<UserEntity>>
        >
    with $FutureModifier<List<UserEntity>>, $StreamProvider<List<UserEntity>> {
  UsersGetAllProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'usersGetAllProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$usersGetAllHash();

  @$internal
  @override
  $StreamProviderElement<List<UserEntity>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<List<UserEntity>> create(Ref ref) {
    return usersGetAll(ref);
  }
}

String _$usersGetAllHash() => r'df1350117e4e41cc0ddb8681ac98cf6f484002f9';

@ProviderFor(UserNotifier)
final userNotifierProvider = UserNotifierProvider._();

final class UserNotifierProvider
    extends $AsyncNotifierProvider<UserNotifier, void> {
  UserNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userNotifierHash();

  @$internal
  @override
  UserNotifier create() => UserNotifier();
}

String _$userNotifierHash() => r'5d0be3cebbe33de78961739e924e3cc0014cf1af';

abstract class _$UserNotifier extends $AsyncNotifier<void> {
  FutureOr<void> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
