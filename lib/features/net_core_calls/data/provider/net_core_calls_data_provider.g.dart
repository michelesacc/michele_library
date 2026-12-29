// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_core_calls_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(netCoreCallsRepository)
final netCoreCallsRepositoryProvider = NetCoreCallsRepositoryProvider._();

final class NetCoreCallsRepositoryProvider
    extends
        $FunctionalProvider<
          NetCoreCallsRepository,
          NetCoreCallsRepository,
          NetCoreCallsRepository
        >
    with $Provider<NetCoreCallsRepository> {
  NetCoreCallsRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreCallsRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreCallsRepositoryHash();

  @$internal
  @override
  $ProviderElement<NetCoreCallsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreCallsRepository create(Ref ref) {
    return netCoreCallsRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreCallsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreCallsRepository>(value),
    );
  }
}

String _$netCoreCallsRepositoryHash() =>
    r'9ebd0bf266ba64416ff3e886a7bc9330b2ecec9d';
