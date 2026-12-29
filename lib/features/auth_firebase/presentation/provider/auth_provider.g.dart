// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(auth)
final authProvider = AuthProvider._();

final class AuthProvider
    extends $FunctionalProvider<AuthRepository, AuthRepository, AuthRepository>
    with $Provider<AuthRepository> {
  AuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authHash();

  @$internal
  @override
  $ProviderElement<AuthRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  AuthRepository create(Ref ref) {
    return auth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthRepository>(value),
    );
  }
}

String _$authHash() => r'1e6d92758311024817da21f16eb0beb45dd870ec';

@ProviderFor(signOutUseCase)
final signOutUseCaseProvider = SignOutUseCaseProvider._();

final class SignOutUseCaseProvider
    extends $FunctionalProvider<SignOutUseCase, SignOutUseCase, SignOutUseCase>
    with $Provider<SignOutUseCase> {
  SignOutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'signOutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$signOutUseCaseHash();

  @$internal
  @override
  $ProviderElement<SignOutUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SignOutUseCase create(Ref ref) {
    return signOutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SignOutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SignOutUseCase>(value),
    );
  }
}

String _$signOutUseCaseHash() => r'12bd9c3bd9b2007ab9ce0cddc669337653b806c9';

@ProviderFor(getCurrentUserUidUseCase)
final getCurrentUserUidUseCaseProvider = GetCurrentUserUidUseCaseProvider._();

final class GetCurrentUserUidUseCaseProvider
    extends
        $FunctionalProvider<
          GetCurrentUserUidUseCase,
          GetCurrentUserUidUseCase,
          GetCurrentUserUidUseCase
        >
    with $Provider<GetCurrentUserUidUseCase> {
  GetCurrentUserUidUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCurrentUserUidUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCurrentUserUidUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCurrentUserUidUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCurrentUserUidUseCase create(Ref ref) {
    return getCurrentUserUidUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCurrentUserUidUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCurrentUserUidUseCase>(value),
    );
  }
}

String _$getCurrentUserUidUseCaseHash() =>
    r'c37f693973caa8bb9cd2c2e25fb11ead3fa863d8';

@ProviderFor(isLoggedOutUseCase)
final isLoggedOutUseCaseProvider = IsLoggedOutUseCaseProvider._();

final class IsLoggedOutUseCaseProvider
    extends
        $FunctionalProvider<
          IsLoggedOutUseCase,
          IsLoggedOutUseCase,
          IsLoggedOutUseCase
        >
    with $Provider<IsLoggedOutUseCase> {
  IsLoggedOutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isLoggedOutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isLoggedOutUseCaseHash();

  @$internal
  @override
  $ProviderElement<IsLoggedOutUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IsLoggedOutUseCase create(Ref ref) {
    return isLoggedOutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoggedOutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoggedOutUseCase>(value),
    );
  }
}

String _$isLoggedOutUseCaseHash() =>
    r'eda782992274ea59c4f937d6d8b7402009db8896';

@ProviderFor(authStateChangesUseCase)
final authStateChangesUseCaseProvider = AuthStateChangesUseCaseProvider._();

final class AuthStateChangesUseCaseProvider
    extends
        $FunctionalProvider<
          AuthStateChangesUseCase,
          AuthStateChangesUseCase,
          AuthStateChangesUseCase
        >
    with $Provider<AuthStateChangesUseCase> {
  AuthStateChangesUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateChangesUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateChangesUseCaseHash();

  @$internal
  @override
  $ProviderElement<AuthStateChangesUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  AuthStateChangesUseCase create(Ref ref) {
    return authStateChangesUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AuthStateChangesUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AuthStateChangesUseCase>(value),
    );
  }
}

String _$authStateChangesUseCaseHash() =>
    r'ba212169e26f2258f59d2bf65b0b796740cc6a0c';

@ProviderFor(authState)
final authStateProvider = AuthStateProvider._();

final class AuthStateProvider
    extends
        $FunctionalProvider<
          AsyncValue<UserEntity?>,
          UserEntity?,
          Stream<UserEntity?>
        >
    with $FutureModifier<UserEntity?>, $StreamProvider<UserEntity?> {
  AuthStateProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authStateProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authStateHash();

  @$internal
  @override
  $StreamProviderElement<UserEntity?> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<UserEntity?> create(Ref ref) {
    return authState(ref);
  }
}

String _$authStateHash() => r'1c7f9266db19986e920ad7cbdb5863f73b658c0b';

@ProviderFor(AuthNotifier)
final authNotifierProvider = AuthNotifierProvider._();

final class AuthNotifierProvider
    extends $AsyncNotifierProvider<AuthNotifier, void> {
  AuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'authNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$authNotifierHash();

  @$internal
  @override
  AuthNotifier create() => AuthNotifier();
}

String _$authNotifierHash() => r'83ddf663871810e5fe9a671f388ef1d8590d9488';

abstract class _$AuthNotifier extends $AsyncNotifier<void> {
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
