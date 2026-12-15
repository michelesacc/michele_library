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

@ProviderFor(NetCoreClockInOutNotifier)
final netCoreClockInOutNotifierProvider = NetCoreClockInOutNotifierProvider._();

final class NetCoreClockInOutNotifierProvider
    extends $AsyncNotifierProvider<NetCoreClockInOutNotifier, bool> {
  NetCoreClockInOutNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreClockInOutNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreClockInOutNotifierHash();

  @$internal
  @override
  NetCoreClockInOutNotifier create() => NetCoreClockInOutNotifier();
}

String _$netCoreClockInOutNotifierHash() =>
    r'e676339ebf1d074f232734f0b73f798d34f1bf40';

abstract class _$NetCoreClockInOutNotifier extends $AsyncNotifier<bool> {
  FutureOr<bool> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<bool>, bool>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<bool>, bool>,
              AsyncValue<bool>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(netCoreGetAttendanceUseCase)
final netCoreGetAttendanceUseCaseProvider =
    NetCoreGetAttendanceUseCaseProvider._();

final class NetCoreGetAttendanceUseCaseProvider
    extends
        $FunctionalProvider<
          NetCoreGetAttendanceUseCase,
          NetCoreGetAttendanceUseCase,
          NetCoreGetAttendanceUseCase
        >
    with $Provider<NetCoreGetAttendanceUseCase> {
  NetCoreGetAttendanceUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreGetAttendanceUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreGetAttendanceUseCaseHash();

  @$internal
  @override
  $ProviderElement<NetCoreGetAttendanceUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  NetCoreGetAttendanceUseCase create(Ref ref) {
    return netCoreGetAttendanceUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(NetCoreGetAttendanceUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<NetCoreGetAttendanceUseCase>(value),
    );
  }
}

String _$netCoreGetAttendanceUseCaseHash() =>
    r'03bc22404c7697723b76e2fa67d2b8cc8c43b360';

@ProviderFor(NetCoreAttendanceNotifier)
final netCoreAttendanceNotifierProvider = NetCoreAttendanceNotifierProvider._();

final class NetCoreAttendanceNotifierProvider
    extends
        $AsyncNotifierProvider<
          NetCoreAttendanceNotifier,
          NetCoreAttendanceResultEntity?
        > {
  NetCoreAttendanceNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'netCoreAttendanceNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$netCoreAttendanceNotifierHash();

  @$internal
  @override
  NetCoreAttendanceNotifier create() => NetCoreAttendanceNotifier();
}

String _$netCoreAttendanceNotifierHash() =>
    r'aec8be4be514a40fe174930241cffd6637fc6adc';

abstract class _$NetCoreAttendanceNotifier
    extends $AsyncNotifier<NetCoreAttendanceResultEntity?> {
  FutureOr<NetCoreAttendanceResultEntity?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<
              AsyncValue<NetCoreAttendanceResultEntity?>,
              NetCoreAttendanceResultEntity?
            >;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<NetCoreAttendanceResultEntity?>,
                NetCoreAttendanceResultEntity?
              >,
              AsyncValue<NetCoreAttendanceResultEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
