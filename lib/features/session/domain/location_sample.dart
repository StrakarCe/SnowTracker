class LocationSample {
  LocationSample({
    required DateTime timestampUtc,
    required this.latitude,
    required this.longitude,
    required this.horizontalAccuracyM,
    required this.provider,
    this.altitudeM,
    this.verticalAccuracyM,
    this.speedMps,
    this.headingDeg,
  }) : timestampUtc = timestampUtc.toUtc() {
    if (!latitude.isFinite || latitude < -90 || latitude > 90) {
      throw ArgumentError.value(latitude, 'latitude');
    }
    if (!longitude.isFinite || longitude < -180 || longitude > 180) {
      throw ArgumentError.value(longitude, 'longitude');
    }
    if (!horizontalAccuracyM.isFinite || horizontalAccuracyM < 0) {
      throw ArgumentError.value(horizontalAccuracyM, 'horizontalAccuracyM');
    }
  }

  final DateTime timestampUtc;
  final double latitude;
  final double longitude;
  final double horizontalAccuracyM;
  final double? altitudeM;
  final double? verticalAccuracyM;
  final double? speedMps;
  final double? headingDeg;
  final String provider;
}
