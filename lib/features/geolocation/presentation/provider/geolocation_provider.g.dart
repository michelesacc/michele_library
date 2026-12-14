// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geolocation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(geolocation)
final geolocationProvider = GeolocationProvider._();

final class GeolocationProvider
    extends
        $FunctionalProvider<
          GeolocationRepository,
          GeolocationRepository,
          GeolocationRepository
        >
    with $Provider<GeolocationRepository> {
  GeolocationProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geolocationProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geolocationHash();

  @$internal
  @override
  $ProviderElement<GeolocationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeolocationRepository create(Ref ref) {
    return geolocation(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeolocationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeolocationRepository>(value),
    );
  }
}

String _$geolocationHash() => r'6b38e71a9309c622964a575364865c3c9f404494';

@ProviderFor(getCurrentLocationUseCase)
final getCurrentLocationUseCaseProvider = GetCurrentLocationUseCaseProvider._();

final class GetCurrentLocationUseCaseProvider
    extends
        $FunctionalProvider<
          GetCurrentLocationUseCase,
          GetCurrentLocationUseCase,
          GetCurrentLocationUseCase
        >
    with $Provider<GetCurrentLocationUseCase> {
  GetCurrentLocationUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getCurrentLocationUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getCurrentLocationUseCaseHash();

  @$internal
  @override
  $ProviderElement<GetCurrentLocationUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GetCurrentLocationUseCase create(Ref ref) {
    return getCurrentLocationUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GetCurrentLocationUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GetCurrentLocationUseCase>(value),
    );
  }
}

String _$getCurrentLocationUseCaseHash() =>
    r'f212f25453769d79986c0f5e3accaa954ebe8924';

@ProviderFor(GeolocationNotifier)
final geolocationNotifierProvider = GeolocationNotifierProvider._();

final class GeolocationNotifierProvider
    extends $AsyncNotifierProvider<GeolocationNotifier, GeolocationEntity?> {
  GeolocationNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geolocationNotifierProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geolocationNotifierHash();

  @$internal
  @override
  GeolocationNotifier create() => GeolocationNotifier();
}

String _$geolocationNotifierHash() =>
    r'2d8a0f1132177a2641e8d56e6c88a2e92f1aa82c';

abstract class _$GeolocationNotifier
    extends $AsyncNotifier<GeolocationEntity?> {
  FutureOr<GeolocationEntity?> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref as $Ref<AsyncValue<GeolocationEntity?>, GeolocationEntity?>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GeolocationEntity?>, GeolocationEntity?>,
              AsyncValue<GeolocationEntity?>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
