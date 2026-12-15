import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snowtracker/core/database/app_database.dart';
import 'package:snowtracker/core/platform/geolocator_location_engine.dart';
import 'package:snowtracker/core/platform/location_engine.dart';
import 'package:snowtracker/features/session/data/drift_session_repository.dart';
import 'package:snowtracker/features/session/domain/session_repository.dart';
import 'package:uuid/uuid.dart';

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(() => unawaited(database.close()));
  return database;
});

final sessionRepositoryProvider = Provider<SessionRepository>(
  (ref) => DriftSessionRepository(ref.watch(appDatabaseProvider)),
);

final locationEngineProvider = Provider<LocationEngine>(
  (ref) => const GeolocatorLocationEngine(),
);

final sessionClockProvider = Provider<DateTime Function()>(
  (ref) => DateTime.now,
);

final sessionIdGeneratorProvider = Provider<String Function()>(
  (ref) => Uuid().v4,
);
