// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_core_auth_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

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

String _$netCoreAuthHash() => r'c260a1deb044c804860ff11a582cd3037e8e4aa1';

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

@ProviderFor(logoutUseCase)
final logoutUseCaseProvider = LogoutUseCaseProvider._();

final class LogoutUseCaseProvider
    extends
        $FunctionalProvider<
          NetCoreLogoutUseCase,
          NetCoreLogoutUseCase,
          NetCoreLogoutUseCase
        >
    with $Provider<NetCoreLogoutUseCase> {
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
  $ProviderElement<NetCoreLogoutUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreLogoutUseCase create(Ref ref) {
    return logoutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreLogoutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreLogoutUseCase>(value),
    );
  }
}

String _$logoutUseCaseHash() => r'f776d02a9d4cf525903b05f29ffb5646ef798bec';
