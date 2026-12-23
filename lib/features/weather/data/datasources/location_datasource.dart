import 'package:climeo/core/constants/app_strings.dart';
import 'package:climeo/core/networking/exceptions.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';

/// Wraps device location: permission handling, position, reverse geocoding.
class LocationDatasource {
  final Geocoding _geocoding;

  LocationDatasource() : _geocoding = Geocoding();
  /// Requests permission (if needed) and returns the current position.
  ///
  /// Throws:
  /// - [LocationServicesDisabledException] when location is off on the device
  /// - [LocationPermissionDeniedException] when the user denies permission
  /// - [LocationUnavailableException] when the position can't be determined
  Future<Position> getCurrentPosition() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationServicesDisabledException();
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.deniedForever) {
      throw LocationPermissionDeniedException(permanentlyDenied: true);
    }
    if (permission == LocationPermission.denied) {
      throw LocationPermissionDeniedException();
    }

    try {
      return await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.medium,
          timeLimit: Duration(seconds: 15),
        ),
      );
    } catch (e) {
      throw LocationUnavailableException(e.toString());
    }
  }

  /// Reverse-geocodes coordinates into a readable city name.
  /// Falls back to "My Location" when nothing is found.
  Future<String> getCityName(double latitude, double longitude) async {
    try {
      final placemarks = await _geocoding.placemarkFromCoordinates(latitude, longitude);
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        final name = p.locality?.isNotEmpty == true
            ? p.locality
            : p.subAdministrativeArea?.isNotEmpty == true
                ? p.subAdministrativeArea
                : p.administrativeArea?.isNotEmpty == true
                    ? p.administrativeArea
                    : null;
        if (name != null) return name;
      }
    } catch (_) {
      // Geocoding is best-effort; ignore failures.
    }
    return AppStrings.myLocation;
  }
}
