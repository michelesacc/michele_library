// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'geolocation_data_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(geolocationRepository)
final geolocationRepositoryProvider = GeolocationRepositoryProvider._();

final class GeolocationRepositoryProvider
    extends
        $FunctionalProvider<
          GeolocationRepository,
          GeolocationRepository,
          GeolocationRepository
        >
    with $Provider<GeolocationRepository> {
  GeolocationRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'geolocationRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$geolocationRepositoryHash();

  @$internal
  @override
  $ProviderElement<GeolocationRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  GeolocationRepository create(Ref ref) {
    return geolocationRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(GeolocationRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<GeolocationRepository>(value),
    );
  }
}

String _$geolocationRepositoryHash() =>
    r'b9b981e5c8e462cc63d7a0d614b1429e4d1087da';
