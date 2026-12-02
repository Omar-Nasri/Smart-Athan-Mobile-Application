/// How the current location was chosen.
enum LocationSource { gps, city, manual }

/// The location prayer times are computed for.
class AppLocation {
  const AppLocation({
    required this.latitude,
    required this.longitude,
    required this.name,
    required this.timeZoneId,
    required this.source,
  });

  final double latitude;
  final double longitude;

  /// Display name, e.g. "Riyadh" or "24.71, 46.68".
  final String name;

  /// IANA zone, e.g. "Asia/Riyadh". Times are computed in this zone (R-09).
  final String timeZoneId;
  final LocationSource source;

  /// Stable key for cached prayer days: coordinates rounded to ~1 km + zone.
  String get cacheKey =>
      '${latitude.toStringAsFixed(2)},${longitude.toStringAsFixed(2)}@$timeZoneId';

  Map<String, Object?> toJson() => {
        'latitude': latitude,
        'longitude': longitude,
        'name': name,
        'timeZoneId': timeZoneId,
        'source': source.name,
      };

  factory AppLocation.fromJson(Map<String, Object?> json) => AppLocation(
        latitude: (json['latitude']! as num).toDouble(),
        longitude: (json['longitude']! as num).toDouble(),
        name: json['name']! as String,
        timeZoneId: json['timeZoneId']! as String,
        source: LocationSource.values.byName(json['source']! as String),
      );

  @override
  bool operator ==(Object other) =>
      other is AppLocation &&
      other.latitude == latitude &&
      other.longitude == longitude &&
      other.name == name &&
      other.timeZoneId == timeZoneId &&
      other.source == source;

  @override
  int get hashCode => Object.hash(latitude, longitude, name, timeZoneId, source);
}
