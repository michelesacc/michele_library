// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'net_core_calls_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(netCoreCalls)
final netCoreCallsProvider = NetCoreCallsProvider._();

final class NetCoreCallsProvider
    extends
        $FunctionalProvider<
          NetCoreCallsRepository,
          NetCoreCallsRepository,
          NetCoreCallsRepository
        >
    with $Provider<NetCoreCallsRepository> {
  NetCoreCallsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreCallsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreCallsHash();

  @$internal
  @override
  $ProviderElement<NetCoreCallsRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreCallsRepository create(Ref ref) {
    return netCoreCalls(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreCallsRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreCallsRepository>(value),
    );
  }
}

String _$netCoreCallsHash() => r'65d96897c21913976c4be095631c572e97e55e50';

@ProviderFor(netCoreClockInOutUseCase)
final netCoreClockInOutUseCaseProvider = NetCoreClockInOutUseCaseProvider._();

final class NetCoreClockInOutUseCaseProvider
    extends
        $FunctionalProvider<
          NetCoreClockInOutUseCase,
          NetCoreClockInOutUseCase,
          NetCoreClockInOutUseCase
        >
    with $Provider<NetCoreClockInOutUseCase> {
  NetCoreClockInOutUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreClockInOutUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreClockInOutUseCaseHash();

  @$internal
  @override
  $ProviderElement<NetCoreClockInOutUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreClockInOutUseCase create(Ref ref) {
    return netCoreClockInOutUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreClockInOutUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreClockInOutUseCase>(value),
    );
  }
}

String _$netCoreClockInOutUseCaseHash() =>
    r'9775d0a0a8d92679c7b4385b32c99564ea1a1f5d';

@ProviderFor(NetCoreCallsNotifier)
final netCoreCallsNotifierProvider = NetCoreCallsNotifierProvider._();

final class NetCoreCallsNotifierProvider
    extends $AsyncNotifierProvider<NetCoreCallsNotifier, void> {
  NetCoreCallsNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreCallsNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreCallsNotifierHash();

  @$internal
  @override
  NetCoreCallsNotifier create() => NetCoreCallsNotifier();
}

String _$netCoreCallsNotifierHash() =>
    r'fedd882353ff5552ae3f9aaa5aba68bc742ea2ef';

abstract class _$NetCoreCallsNotifier extends $AsyncNotifier<void> {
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
