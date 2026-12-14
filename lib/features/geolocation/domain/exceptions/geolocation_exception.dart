sealed class GeolocationException implements Exception {
  final String message;

  const GeolocationException(this.message);

  @override
  String toString() => '$runtimeType: $message';
}

final class LocationServiceDisabledException extends GeolocationException {
  const LocationServiceDisabledException([super.message = 'Location services are disabled.']);
}

final class LocationPermissionDeniedException extends GeolocationException {
  const LocationPermissionDeniedException([super.message = 'Location permission denied.']);
}

final class LocationPermissionPermanentlyDeniedException extends GeolocationException {
  const LocationPermissionPermanentlyDeniedException([
    super.message = 'Location permissions are permanently denied.',
  ]);
}

final class LocationFetchException extends GeolocationException {
  const LocationFetchException([super.message = 'Unable to retrieve current location.']);
}
