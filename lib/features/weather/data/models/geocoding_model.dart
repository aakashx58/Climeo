/// Data model for geocoding API response (city name → lat/lon).
class GeocodingModel {
  final double latitude;
  final double longitude;
  final String name;

  const GeocodingModel({
    required this.latitude,
    required this.longitude,
    required this.name,
  });

  factory GeocodingModel.fromJson(Map<String, dynamic> json) {
    return GeocodingModel(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
      name: json['name'] as String? ?? 'Unknown',
    );
  }
}
