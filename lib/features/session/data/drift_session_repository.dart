import 'package:drift/drift.dart';
import 'package:snowtracker/core/database/app_database.dart'
    hide LocationSample;
import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_repository.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';
import 'package:uuid/uuid.dart';

class DriftSessionRepository implements SessionRepository {
  DriftSessionRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  @override
  Future<void> createSession({
    required String id,
    required DateTime startedAtUtc,
  }) {
    return _database
        .into(_database.sessions)
        .insert(
          SessionsCompanion.insert(
            id: id,
            startedAtUtcMicros: startedAtUtc.toUtc().microsecondsSinceEpoch,
            state: SessionStatus.recording.name,
          ),
        );
  }

  @override
  Future<void> updateSession({
    required String id,
    required SessionStatus status,
    DateTime? endedAtUtc,
  }) async {
    final values = SessionsCompanion(
      state: Value(status.name),
      endedAtUtcMicros: endedAtUtc == null
          ? const Value.absent()
          : Value(endedAtUtc.toUtc().microsecondsSinceEpoch),
    );
    final updatedRows = await (_database.update(
      _database.sessions,
    )..where((session) => session.id.equals(id))).write(values);

    if (updatedRows != 1) {
      throw StateError('Session $id was not found in local storage.');
    }
  }

  @override
  Future<void> addLocationSample({
    required String sessionId,
    required LocationSample sample,
  }) {
    return _database
        .into(_database.locationSamples)
        .insert(
          LocationSamplesCompanion.insert(
            id: _uuid.v4(),
            sessionId: sessionId,
            timestampUtcMicros: sample.timestampUtc.microsecondsSinceEpoch,
            latitude: sample.latitude,
            longitude: sample.longitude,
            horizontalAccuracyM: sample.horizontalAccuracyM,
            altitudeM: Value(sample.altitudeM),
            verticalAccuracyM: Value(sample.verticalAccuracyM),
            speedMps: Value(sample.speedMps),
            headingDeg: Value(sample.headingDeg),
            provider: sample.provider,
          ),
        );
  }

  @override
  Future<int> countLocationSamples(String sessionId) async {
    final countExpression = _database.locationSamples.id.count();
    final query = _database.selectOnly(_database.locationSamples)
      ..addColumns([countExpression])
      ..where(_database.locationSamples.sessionId.equals(sessionId));
    final row = await query.getSingle();
    return row.read(countExpression) ?? 0;
  }
}
