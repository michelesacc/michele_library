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

String _$netCoreDioHash() => r'e31e0097b20e1228c0a18eb7bb40766b022d8c58';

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

String _$netCoreAuthHash() => r'0adfb27ee576085f30c21bd4ff067b4b9bc215bf';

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
