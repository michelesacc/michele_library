// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_core_auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Provider for the .NET Core Auth API Base URL.
/// Defaults to [LibraryConfig.netCoreBaseUrl] if configured, or throws if missing.

@ProviderFor(netCoreConfig)
final netCoreConfigProvider = NetCoreConfigProvider._();

/// Provider for the .NET Core Auth API Base URL.
/// Defaults to [LibraryConfig.netCoreBaseUrl] if configured, or throws if missing.

final class NetCoreConfigProvider
    extends $FunctionalProvider<NetCoreConfig, NetCoreConfig, NetCoreConfig>
    with $Provider<NetCoreConfig> {
  /// Provider for the .NET Core Auth API Base URL.
  /// Defaults to [LibraryConfig.netCoreBaseUrl] if configured, or throws if missing.
  NetCoreConfigProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreConfigProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreConfigHash();

  @$internal
  @override
  $ProviderElement<NetCoreConfig> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  NetCoreConfig create(Ref ref) {
    return netCoreConfig(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreConfig value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreConfig>(value),
    );
  }
}

String _$netCoreConfigHash() => r'093034598bda946f20065dafc35561dbe6548e8f';

@ProviderFor(tokenStorage)
final tokenStorageProvider = TokenStorageProvider._();

final class TokenStorageProvider
    extends
        $FunctionalProvider<
          TokenStorageRepository,
          TokenStorageRepository,
          TokenStorageRepository
        >
    with $Provider<TokenStorageRepository> {
  TokenStorageProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenStorageProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenStorageHash();

  @$internal
  @override
  $ProviderElement<TokenStorageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TokenStorageRepository create(Ref ref) {
    return tokenStorage(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenStorageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenStorageRepository>(value),
    );
  }
}

String _$tokenStorageHash() => r'fd2d132c80451a08295557eb99d9b95dba12b609';

/// Dedicated provider for the Dio HTTP client instance.

@ProviderFor(netCoreDio)
final netCoreDioProvider = NetCoreDioProvider._();

/// Dedicated provider for the Dio HTTP client instance.

final class NetCoreDioProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  /// Dedicated provider for the Dio HTTP client instance.
  NetCoreDioProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreDioProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreDioHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return netCoreDio(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$netCoreDioHash() => r'c2ef20a8ba1881eef3481596b2111fc67963fb7b';

@ProviderFor(netCoreAuth)
final netCoreAuthProvider = NetCoreAuthProvider._();

final class NetCoreAuthProvider
    extends
        $FunctionalProvider<
          NetCoreAuthRepository,
          NetCoreAuthRepository,
          NetCoreAuthRepository
        >
    with $Provider<NetCoreAuthRepository> {
  NetCoreAuthProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreAuthProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreAuthHash();

  @$internal
  @override
  $ProviderElement<NetCoreAuthRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreAuthRepository create(Ref ref) {
    return netCoreAuth(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreAuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreAuthRepository>(value),
    );
  }
}

String _$netCoreAuthHash() => r'f257cd29631f24be2302a9144c8b1fdb253d268c';

@ProviderFor(readNetCoreConfigUseCase)
final readNetCoreConfigUseCaseProvider = ReadNetCoreConfigUseCaseProvider._();

final class ReadNetCoreConfigUseCaseProvider
    extends
        $FunctionalProvider<
          ReadConfigUseCase,
          ReadConfigUseCase,
          ReadConfigUseCase
        >
    with $Provider<ReadConfigUseCase> {
  ReadNetCoreConfigUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'readNetCoreConfigUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$readNetCoreConfigUseCaseHash();

  @$internal
  @override
  $ProviderElement<ReadConfigUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  ReadConfigUseCase create(Ref ref) {
    return readNetCoreConfigUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ReadConfigUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ReadConfigUseCase>(value),
    );
  }
}

String _$readNetCoreConfigUseCaseHash() =>
    r'5763462dce143e70b27f89ce0bab8aabae7f934f';

@ProviderFor(readNetCoreConfig)
final readNetCoreConfigProvider = ReadNetCoreConfigFamily._();

final class ReadNetCoreConfigProvider
    extends
        $FunctionalProvider<
          AsyncValue<NetCoreConfig?>,
          NetCoreConfig?,
          FutureOr<NetCoreConfig?>
        >
    with $FutureModifier<NetCoreConfig?>, $FutureProvider<NetCoreConfig?> {
  ReadNetCoreConfigProvider._({
    required ReadNetCoreConfigFamily super.from,
    required (String, String) super.argument,
  }) : super(
         retry: null,
         name: r'readNetCoreConfigProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$readNetCoreConfigHash();

  @override
  String toString() {
    return r'readNetCoreConfigProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<NetCoreConfig?> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<NetCoreConfig?> create(Ref ref) {
    final argument = this.argument as (String, String);
    return readNetCoreConfig(ref, argument.$1, argument.$2);
  }

  @override
  bool operator ==(Object other) {
    return other is ReadNetCoreConfigProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$readNetCoreConfigHash() => r'9b07f4faee0730d42f72b780bef764132e933290';

final class ReadNetCoreConfigFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<NetCoreConfig?>, (String, String)> {
  ReadNetCoreConfigFamily._()
    : super(
        retry: null,
        name: r'readNetCoreConfigProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  ReadNetCoreConfigProvider call(String path, String doc) =>
      ReadNetCoreConfigProvider._(argument: (path, doc), from: this);

  @override
  String toString() => r'readNetCoreConfigProvider';
}

@ProviderFor(loginWithCredentialsUseCase)
final loginWithCredentialsUseCaseProvider =
    LoginWithCredentialsUseCaseProvider._();

final class LoginWithCredentialsUseCaseProvider
    extends
        $FunctionalProvider<
          NetCoreLoginWithCredentialsUseCase,
          NetCoreLoginWithCredentialsUseCase,
          NetCoreLoginWithCredentialsUseCase
        >
    with $Provider<NetCoreLoginWithCredentialsUseCase> {
  LoginWithCredentialsUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'loginWithCredentialsUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$loginWithCredentialsUseCaseHash();

  @$internal
  @override
  $ProviderElement<NetCoreLoginWithCredentialsUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreLoginWithCredentialsUseCase create(Ref ref) {
    return loginWithCredentialsUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreLoginWithCredentialsUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreLoginWithCredentialsUseCase>(
        value,
      ),
    );
  }
}

String _$loginWithCredentialsUseCaseHash() =>
    r'578d39c254b595156a1d393a96403dc18a14770c';

@ProviderFor(NetCoreAuthNotifier)
final netCoreAuthNotifierProvider = NetCoreAuthNotifierProvider._();

final class NetCoreAuthNotifierProvider
    extends $AsyncNotifierProvider<NetCoreAuthNotifier, void> {
  NetCoreAuthNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreAuthNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreAuthNotifierHash();

  @$internal
  @override
  NetCoreAuthNotifier create() => NetCoreAuthNotifier();
}

String _$netCoreAuthNotifierHash() =>
    r'65f5323ad4b0d3b5490640046b3cfa09af49276e';

abstract class _$NetCoreAuthNotifier extends $AsyncNotifier<void> {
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

@ProviderFor(isAuthenticatedUseCase)
final isAuthenticatedUseCaseProvider = IsAuthenticatedUseCaseProvider._();

final class IsAuthenticatedUseCaseProvider
    extends
        $FunctionalProvider<
          IsAuthenticatedUseCase,
          IsAuthenticatedUseCase,
          IsAuthenticatedUseCase
        >
    with $Provider<IsAuthenticatedUseCase> {
  IsAuthenticatedUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAuthenticatedUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAuthenticatedUseCaseHash();

  @$internal
  @override
  $ProviderElement<IsAuthenticatedUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  IsAuthenticatedUseCase create(Ref ref) {
    return isAuthenticatedUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsAuthenticatedUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsAuthenticatedUseCase>(value),
    );
  }
}

String _$isAuthenticatedUseCaseHash() =>
    r'00efbb1e43a3160eed1c96bc48d0759b3871f370';

@ProviderFor(isAuthenticated)
final isAuthenticatedProvider = IsAuthenticatedProvider._();

final class IsAuthenticatedProvider
    extends $FunctionalProvider<bool, bool, bool>
    with $Provider<bool> {
  IsAuthenticatedProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'isAuthenticatedProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$isAuthenticatedHash();

  @$internal
  @override
  $ProviderElement<bool> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  bool create(Ref ref) {
    return isAuthenticated(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(bool value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<bool>(value),
    );
  }
}

String _$isAuthenticatedHash() => r'ff6592aad963c2e81c8d2c3a8c87d5ee9312630a';

@ProviderFor(logoutUseCase)
final logoutUseCaseProvider = LogoutUseCaseProvider._();

final class LogoutUseCaseProvider
    extends $FunctionalProvider<LogoutUseCase, LogoutUseCase, LogoutUseCase>
    with $Provider<LogoutUseCase> {
  LogoutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logoutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logoutUseCaseHash();

  @$internal
  @override
  $ProviderElement<LogoutUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  LogoutUseCase create(Ref ref) {
    return logoutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(LogoutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<LogoutUseCase>(value),
    );
  }
}

String _$logoutUseCaseHash() => r'386d8d6684381b2f4be6d3316219f7a89d8ec5eb';

@ProviderFor(logout)
final logoutProvider = LogoutProvider._();

final class LogoutProvider
    extends $FunctionalProvider<AsyncValue<void>, void, FutureOr<void>>
    with $FutureModifier<void>, $FutureProvider<void> {
  LogoutProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'logoutProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$logoutHash();

  @$internal
  @override
  $FutureProviderElement<void> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<void> create(Ref ref) {
    return logout(ref);
  }
}

String _$logoutHash() => r'ca10fc1d8e077c152343642270f864cd245d57fc';
