// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_core_auth_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(tokenStorageRepository)
final tokenStorageRepositoryProvider = TokenStorageRepositoryProvider._();

final class TokenStorageRepositoryProvider
    extends
        $FunctionalProvider<
          TokenStorageRepository,
          TokenStorageRepository,
          TokenStorageRepository
        >
    with $Provider<TokenStorageRepository> {
  TokenStorageRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'tokenStorageRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$tokenStorageRepositoryHash();

  @$internal
  @override
  $ProviderElement<TokenStorageRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  TokenStorageRepository create(Ref ref) {
    return tokenStorageRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(TokenStorageRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<TokenStorageRepository>(value),
    );
  }
}

String _$tokenStorageRepositoryHash() =>
    r'847c6cc6b6d0c83c39f612c82c3e2a5947664667';

@ProviderFor(netCoreConfigData)
final netCoreConfigDataProvider = NetCoreConfigDataProvider._();

final class NetCoreConfigDataProvider
    extends
        $FunctionalProvider<
          NetCoreConfigEntity,
          NetCoreConfigEntity,
          NetCoreConfigEntity
        >
    with $Provider<NetCoreConfigEntity> {
  NetCoreConfigDataProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreConfigDataProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreConfigDataHash();

  @$internal
  @override
  $ProviderElement<NetCoreConfigEntity> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreConfigEntity create(Ref ref) {
    return netCoreConfigData(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreConfigEntity value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreConfigEntity>(value),
    );
  }
}

String _$netCoreConfigDataHash() => r'd40ab918acf3ec81acd3291ad2eda909f71f47ca';

@ProviderFor(netCoreDioClient)
final netCoreDioClientProvider = NetCoreDioClientProvider._();

final class NetCoreDioClientProvider extends $FunctionalProvider<Dio, Dio, Dio>
    with $Provider<Dio> {
  NetCoreDioClientProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreDioClientProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreDioClientHash();

  @$internal
  @override
  $ProviderElement<Dio> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Dio create(Ref ref) {
    return netCoreDioClient(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Dio value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Dio>(value),
    );
  }
}

String _$netCoreDioClientHash() => r'2303d35f71bc0a90829494f53f424a4612a0b8b3';

@ProviderFor(netCoreAuthRepository)
final netCoreAuthRepositoryProvider = NetCoreAuthRepositoryProvider._();

final class NetCoreAuthRepositoryProvider
    extends
        $FunctionalProvider<
          NetCoreAuthRepository,
          NetCoreAuthRepository,
          NetCoreAuthRepository
        >
    with $Provider<NetCoreAuthRepository> {
  NetCoreAuthRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreAuthRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreAuthRepositoryHash();

  @$internal
  @override
  $ProviderElement<NetCoreAuthRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreAuthRepository create(Ref ref) {
    return netCoreAuthRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreAuthRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreAuthRepository>(value),
    );
  }
}

String _$netCoreAuthRepositoryHash() =>
    r'3a77135e211a087f8a318a1b987c3830ef881374';
