import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

class Sessions extends Table {
  TextColumn get id => text()();
  IntColumn get startedAtUtcMicros => integer()();
  IntColumn get endedAtUtcMicros => integer().nullable()();
  TextColumn get state => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class LocationSamples extends Table {
  TextColumn get id => text()();
  TextColumn get sessionId =>
      text().references(Sessions, #id, onDelete: KeyAction.cascade)();
  IntColumn get timestampUtcMicros => integer()();
  RealColumn get latitude => real()();
  RealColumn get longitude => real()();
  RealColumn get horizontalAccuracyM => real()();
  RealColumn get altitudeM => real().nullable()();
  RealColumn get verticalAccuracyM => real().nullable()();
  RealColumn get speedMps => real().nullable()();
  RealColumn get headingDeg => real().nullable()();
  TextColumn get provider => text()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

@DriftDatabase(tables: [Sessions, LocationSamples])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor])
    : super(executor ?? driftDatabase(name: 'snowtracker'));

  @override
  int get schemaVersion => 1;
}
