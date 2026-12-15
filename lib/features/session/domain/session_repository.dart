import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';

abstract interface class SessionRepository {
  Future<void> createSession({
    required String id,
    required DateTime startedAtUtc,
  });

  Future<void> updateSession({
    required String id,
    required SessionStatus status,
    DateTime? endedAtUtc,
  });

  Future<void> addLocationSample({
    required String sessionId,
    required LocationSample sample,
  });

  Future<int> countLocationSamples(String sessionId);
}
