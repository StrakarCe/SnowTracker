import 'package:snowtracker/features/session/domain/location_sample.dart';

enum SettingsDestination { app, location }

class LocationSetupException implements Exception {
  const LocationSetupException(this.message, {this.settingsDestination});

  final String message;
  final SettingsDestination? settingsDestination;
}

abstract interface class LocationEngine {
  Future<void> ensureBackgroundPermission();
  Future<void> openSettings(SettingsDestination destination);
  Stream<LocationSample> watchLocations();
}
