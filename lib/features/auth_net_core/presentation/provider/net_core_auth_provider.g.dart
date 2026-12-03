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

String _$netCoreAuthHash() => r'4e579ebc90dd9c650389d923f1609f158a98c64e';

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
