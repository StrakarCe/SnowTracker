import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:snowtracker/core/platform/location_engine.dart';
import 'package:snowtracker/features/session/domain/location_sample.dart';

class GeolocatorLocationEngine implements LocationEngine {
  const GeolocatorLocationEngine();

  @override
  Future<void> ensureBackgroundPermission() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      throw const LocationSetupException(
        'Activez les services de localisation pour commencer une session.',
        settingsDestination: SettingsDestination.location,
      );
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.unableToDetermine) {
      throw const LocationSetupException(
        'L’autorisation de localisation est nécessaire pour enregistrer une '
        'session.',
      );
    }

    if (permission == LocationPermission.deniedForever) {
      throw const LocationSetupException(
        'Autorisez la localisation dans les réglages de l’application.',
        settingsDestination: SettingsDestination.app,
      );
    }

    if (permission != LocationPermission.always) {
      throw const LocationSetupException(
        'Pour continuer le suivi écran verrouillé, autorisez la localisation '
        '« Toujours » dans les réglages de l’application.',
        settingsDestination: SettingsDestination.app,
      );
    }
  }

  @override
  Future<void> openSettings(SettingsDestination destination) async {
    final opened = switch (destination) {
      SettingsDestination.app => await Geolocator.openAppSettings(),
      SettingsDestination.location => await Geolocator.openLocationSettings(),
    };
    if (!opened) {
      throw StateError('Les réglages système n’ont pas pu être ouverts.');
    }
  }

  @override
  Stream<LocationSample> watchLocations() {
    final settings = switch (defaultTargetPlatform) {
      TargetPlatform.android => AndroidSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 5,
        intervalDuration: const Duration(seconds: 1),
        foregroundNotificationConfig: const ForegroundNotificationConfig(
          notificationTitle: 'SNOWTRACK',
          notificationText: 'Enregistrement GPS de votre session en cours',
          enableWakeLock: true,
          setOngoing: true,
        ),
      ),
      TargetPlatform.iOS => AppleSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        activityType: ActivityType.fitness,
        distanceFilter: 5,
        pauseLocationUpdatesAutomatically: false,
        allowBackgroundLocationUpdates: true,
        showBackgroundLocationIndicator: true,
      ),
      _ => const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    };

    return Geolocator.getPositionStream(locationSettings: settings).map(
      (position) => LocationSample(
        timestampUtc: position.timestamp,
        latitude: position.latitude,
        longitude: position.longitude,
        horizontalAccuracyM: position.accuracy,
        altitudeM: position.hasAltitude ? position.altitude : null,
        verticalAccuracyM: position.hasAltitudeAccuracy
            ? position.altitudeAccuracy
            : null,
        speedMps: position.hasSpeed ? position.speed : null,
        headingDeg: position.hasHeading ? position.heading : null,
        provider: 'geolocator',
      ),
    );
  }
}
