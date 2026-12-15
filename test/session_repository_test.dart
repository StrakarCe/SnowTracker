import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snowtracker/core/database/app_database.dart'
    hide LocationSample;
import 'package:snowtracker/features/session/data/drift_session_repository.dart';
import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';

void main() {
  test('persists raw GPS data with UTC timestamps and session state', () async {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final repository = DriftSessionRepository(database);
    final startedAt = DateTime.utc(2026, 12, 15, 9);
    final sample = LocationSample(
      timestampUtc: DateTime(2026, 12, 15, 9, 0, 1),
      latitude: 46.8,
      longitude: 9.5,
      horizontalAccuracyM: 4.2,
      altitudeM: 1840,
      speedMps: 8.3,
      provider: 'test',
    );

    await repository.createSession(id: 'session-1', startedAtUtc: startedAt);
    await repository.addLocationSample(sessionId: 'session-1', sample: sample);
    final endedAt = startedAt.add(const Duration(minutes: 12));
    await repository.updateSession(
      id: 'session-1',
      status: SessionStatus.completed,
      endedAtUtc: endedAt,
    );

    final storedSession = await database.select(database.sessions).getSingle();
    final storedSample = await database
        .select(database.locationSamples)
        .getSingle();
    expect(storedSession.state, SessionStatus.completed.name);
    expect(storedSession.startedAtUtcMicros, startedAt.microsecondsSinceEpoch);
    expect(storedSession.endedAtUtcMicros, endedAt.microsecondsSinceEpoch);
    expect(
      storedSample.timestampUtcMicros,
      sample.timestampUtc.microsecondsSinceEpoch,
    );
    expect(storedSample.latitude, sample.latitude);
    expect(storedSample.horizontalAccuracyM, sample.horizontalAccuracyM);
    expect(await repository.countLocationSamples('session-1'), 1);
  });
}
