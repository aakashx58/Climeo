/// Base exception for all app errors.
abstract class AppException implements Exception {
  final String message;
  final String? details;

  AppException(this.message, [this.details]);

  @override
  String toString() => details != null ? '$message: $details' : message;
}

/// Thrown when there is no internet connection.
class NoInternetException extends AppException {
  NoInternetException([String? details]) : super('No internet connection', details);
}

/// Thrown when the server returns an error response.
class ServerException extends AppException {
  ServerException([String? details]) : super('Server error', details);
}

/// Thrown when the request times out.
class TimeoutException extends AppException {
  TimeoutException([String? details]) : super('Request timeout', details);
}

/// Thrown when the city is not found.
class CityNotFoundException extends AppException {
  CityNotFoundException([String? details]) : super('City not found', details);
}

/// Thrown when the cache fails.
class CacheException extends AppException {
  CacheException([String? details]) : super('Cache error', details);
}

/// Thrown when the user denies location permission.
class LocationPermissionDeniedException extends AppException {
  /// True when permission was permanently denied (must be enabled in settings).
  final bool permanentlyDenied;

  LocationPermissionDeniedException({this.permanentlyDenied = false})
      : super('Location permission denied');
}

/// Thrown when location services are disabled on the device.
class LocationServicesDisabledException extends AppException {
  LocationServicesDisabledException()
      : super('Location services are disabled');
}

/// Thrown when the position cannot be determined.
class LocationUnavailableException extends AppException {
  LocationUnavailableException([String? details])
      : super('Location unavailable', details);
}
