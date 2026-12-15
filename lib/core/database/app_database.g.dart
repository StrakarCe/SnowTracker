// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $SessionsTable extends Sessions with TableInfo<$SessionsTable, Session> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SessionsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtUtcMicrosMeta =
      const VerificationMeta('startedAtUtcMicros');
  @override
  late final GeneratedColumn<int> startedAtUtcMicros = GeneratedColumn<int>(
    'started_at_utc_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _endedAtUtcMicrosMeta = const VerificationMeta(
    'endedAtUtcMicros',
  );
  @override
  late final GeneratedColumn<int> endedAtUtcMicros = GeneratedColumn<int>(
    'ended_at_utc_micros',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _stateMeta = const VerificationMeta('state');
  @override
  late final GeneratedColumn<String> state = GeneratedColumn<String>(
    'state',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    startedAtUtcMicros,
    endedAtUtcMicros,
    state,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sessions';
  @override
  VerificationContext validateIntegrity(
    Insertable<Session> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('started_at_utc_micros')) {
      context.handle(
        _startedAtUtcMicrosMeta,
        startedAtUtcMicros.isAcceptableOrUnknown(
          data['started_at_utc_micros']!,
          _startedAtUtcMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startedAtUtcMicrosMeta);
    }
    if (data.containsKey('ended_at_utc_micros')) {
      context.handle(
        _endedAtUtcMicrosMeta,
        endedAtUtcMicros.isAcceptableOrUnknown(
          data['ended_at_utc_micros']!,
          _endedAtUtcMicrosMeta,
        ),
      );
    }
    if (data.containsKey('state')) {
      context.handle(
        _stateMeta,
        state.isAcceptableOrUnknown(data['state']!, _stateMeta),
      );
    } else if (isInserting) {
      context.missing(_stateMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Session map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Session(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      startedAtUtcMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}started_at_utc_micros'],
      )!,
      endedAtUtcMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}ended_at_utc_micros'],
      ),
      state: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state'],
      )!,
    );
  }

  @override
  $SessionsTable createAlias(String alias) {
    return $SessionsTable(attachedDatabase, alias);
  }
}

class Session extends DataClass implements Insertable<Session> {
  final String id;
  final int startedAtUtcMicros;
  final int? endedAtUtcMicros;
  final String state;
  const Session({
    required this.id,
    required this.startedAtUtcMicros,
    this.endedAtUtcMicros,
    required this.state,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['started_at_utc_micros'] = Variable<int>(startedAtUtcMicros);
    if (!nullToAbsent || endedAtUtcMicros != null) {
      map['ended_at_utc_micros'] = Variable<int>(endedAtUtcMicros);
    }
    map['state'] = Variable<String>(state);
    return map;
  }

  SessionsCompanion toCompanion(bool nullToAbsent) {
    return SessionsCompanion(
      id: Value(id),
      startedAtUtcMicros: Value(startedAtUtcMicros),
      endedAtUtcMicros: endedAtUtcMicros == null && nullToAbsent
          ? const Value.absent()
          : Value(endedAtUtcMicros),
      state: Value(state),
    );
  }

  factory Session.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Session(
      id: serializer.fromJson<String>(json['id']),
      startedAtUtcMicros: serializer.fromJson<int>(json['startedAtUtcMicros']),
      endedAtUtcMicros: serializer.fromJson<int?>(json['endedAtUtcMicros']),
      state: serializer.fromJson<String>(json['state']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'startedAtUtcMicros': serializer.toJson<int>(startedAtUtcMicros),
      'endedAtUtcMicros': serializer.toJson<int?>(endedAtUtcMicros),
      'state': serializer.toJson<String>(state),
    };
  }

  Session copyWith({
    String? id,
    int? startedAtUtcMicros,
    Value<int?> endedAtUtcMicros = const Value.absent(),
    String? state,
  }) => Session(
    id: id ?? this.id,
    startedAtUtcMicros: startedAtUtcMicros ?? this.startedAtUtcMicros,
    endedAtUtcMicros: endedAtUtcMicros.present
        ? endedAtUtcMicros.value
        : this.endedAtUtcMicros,
    state: state ?? this.state,
  );
  Session copyWithCompanion(SessionsCompanion data) {
    return Session(
      id: data.id.present ? data.id.value : this.id,
      startedAtUtcMicros: data.startedAtUtcMicros.present
          ? data.startedAtUtcMicros.value
          : this.startedAtUtcMicros,
      endedAtUtcMicros: data.endedAtUtcMicros.present
          ? data.endedAtUtcMicros.value
          : this.endedAtUtcMicros,
      state: data.state.present ? data.state.value : this.state,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Session(')
          ..write('id: $id, ')
          ..write('startedAtUtcMicros: $startedAtUtcMicros, ')
          ..write('endedAtUtcMicros: $endedAtUtcMicros, ')
          ..write('state: $state')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, startedAtUtcMicros, endedAtUtcMicros, state);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Session &&
          other.id == this.id &&
          other.startedAtUtcMicros == this.startedAtUtcMicros &&
          other.endedAtUtcMicros == this.endedAtUtcMicros &&
          other.state == this.state);
}

class SessionsCompanion extends UpdateCompanion<Session> {
  final Value<String> id;
  final Value<int> startedAtUtcMicros;
  final Value<int?> endedAtUtcMicros;
  final Value<String> state;
  final Value<int> rowid;
  const SessionsCompanion({
    this.id = const Value.absent(),
    this.startedAtUtcMicros = const Value.absent(),
    this.endedAtUtcMicros = const Value.absent(),
    this.state = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SessionsCompanion.insert({
    required String id,
    required int startedAtUtcMicros,
    this.endedAtUtcMicros = const Value.absent(),
    required String state,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       startedAtUtcMicros = Value(startedAtUtcMicros),
       state = Value(state);
  static Insertable<Session> custom({
    Expression<String>? id,
    Expression<int>? startedAtUtcMicros,
    Expression<int>? endedAtUtcMicros,
    Expression<String>? state,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (startedAtUtcMicros != null)
        'started_at_utc_micros': startedAtUtcMicros,
      if (endedAtUtcMicros != null) 'ended_at_utc_micros': endedAtUtcMicros,
      if (state != null) 'state': state,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SessionsCompanion copyWith({
    Value<String>? id,
    Value<int>? startedAtUtcMicros,
    Value<int?>? endedAtUtcMicros,
    Value<String>? state,
    Value<int>? rowid,
  }) {
    return SessionsCompanion(
      id: id ?? this.id,
      startedAtUtcMicros: startedAtUtcMicros ?? this.startedAtUtcMicros,
      endedAtUtcMicros: endedAtUtcMicros ?? this.endedAtUtcMicros,
      state: state ?? this.state,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (startedAtUtcMicros.present) {
      map['started_at_utc_micros'] = Variable<int>(startedAtUtcMicros.value);
    }
    if (endedAtUtcMicros.present) {
      map['ended_at_utc_micros'] = Variable<int>(endedAtUtcMicros.value);
    }
    if (state.present) {
      map['state'] = Variable<String>(state.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SessionsCompanion(')
          ..write('id: $id, ')
          ..write('startedAtUtcMicros: $startedAtUtcMicros, ')
          ..write('endedAtUtcMicros: $endedAtUtcMicros, ')
          ..write('state: $state, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $LocationSamplesTable extends LocationSamples
    with TableInfo<$LocationSamplesTable, LocationSample> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocationSamplesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _sessionIdMeta = const VerificationMeta(
    'sessionId',
  );
  @override
  late final GeneratedColumn<String> sessionId = GeneratedColumn<String>(
    'session_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES sessions (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _timestampUtcMicrosMeta =
      const VerificationMeta('timestampUtcMicros');
  @override
  late final GeneratedColumn<int> timestampUtcMicros = GeneratedColumn<int>(
    'timestamp_utc_micros',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _latitudeMeta = const VerificationMeta(
    'latitude',
  );
  @override
  late final GeneratedColumn<double> latitude = GeneratedColumn<double>(
    'latitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _longitudeMeta = const VerificationMeta(
    'longitude',
  );
  @override
  late final GeneratedColumn<double> longitude = GeneratedColumn<double>(
    'longitude',
    aliasedName,
    false,
    type: DriftSqlType.double,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _horizontalAccuracyMMeta =
      const VerificationMeta('horizontalAccuracyM');
  @override
  late final GeneratedColumn<double> horizontalAccuracyM =
      GeneratedColumn<double>(
        'horizontal_accuracy_m',
        aliasedName,
        false,
        type: DriftSqlType.double,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _altitudeMMeta = const VerificationMeta(
    'altitudeM',
  );
  @override
  late final GeneratedColumn<double> altitudeM = GeneratedColumn<double>(
    'altitude_m',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _verticalAccuracyMMeta = const VerificationMeta(
    'verticalAccuracyM',
  );
  @override
  late final GeneratedColumn<double> verticalAccuracyM =
      GeneratedColumn<double>(
        'vertical_accuracy_m',
        aliasedName,
        true,
        type: DriftSqlType.double,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _speedMpsMeta = const VerificationMeta(
    'speedMps',
  );
  @override
  late final GeneratedColumn<double> speedMps = GeneratedColumn<double>(
    'speed_mps',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _headingDegMeta = const VerificationMeta(
    'headingDeg',
  );
  @override
  late final GeneratedColumn<double> headingDeg = GeneratedColumn<double>(
    'heading_deg',
    aliasedName,
    true,
    type: DriftSqlType.double,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _providerMeta = const VerificationMeta(
    'provider',
  );
  @override
  late final GeneratedColumn<String> provider = GeneratedColumn<String>(
    'provider',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    sessionId,
    timestampUtcMicros,
    latitude,
    longitude,
    horizontalAccuracyM,
    altitudeM,
    verticalAccuracyM,
    speedMps,
    headingDeg,
    provider,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'location_samples';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocationSample> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('session_id')) {
      context.handle(
        _sessionIdMeta,
        sessionId.isAcceptableOrUnknown(data['session_id']!, _sessionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_sessionIdMeta);
    }
    if (data.containsKey('timestamp_utc_micros')) {
      context.handle(
        _timestampUtcMicrosMeta,
        timestampUtcMicros.isAcceptableOrUnknown(
          data['timestamp_utc_micros']!,
          _timestampUtcMicrosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_timestampUtcMicrosMeta);
    }
    if (data.containsKey('latitude')) {
      context.handle(
        _latitudeMeta,
        latitude.isAcceptableOrUnknown(data['latitude']!, _latitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_latitudeMeta);
    }
    if (data.containsKey('longitude')) {
      context.handle(
        _longitudeMeta,
        longitude.isAcceptableOrUnknown(data['longitude']!, _longitudeMeta),
      );
    } else if (isInserting) {
      context.missing(_longitudeMeta);
    }
    if (data.containsKey('horizontal_accuracy_m')) {
      context.handle(
        _horizontalAccuracyMMeta,
        horizontalAccuracyM.isAcceptableOrUnknown(
          data['horizontal_accuracy_m']!,
          _horizontalAccuracyMMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_horizontalAccuracyMMeta);
    }
    if (data.containsKey('altitude_m')) {
      context.handle(
        _altitudeMMeta,
        altitudeM.isAcceptableOrUnknown(data['altitude_m']!, _altitudeMMeta),
      );
    }
    if (data.containsKey('vertical_accuracy_m')) {
      context.handle(
        _verticalAccuracyMMeta,
        verticalAccuracyM.isAcceptableOrUnknown(
          data['vertical_accuracy_m']!,
          _verticalAccuracyMMeta,
        ),
      );
    }
    if (data.containsKey('speed_mps')) {
      context.handle(
        _speedMpsMeta,
        speedMps.isAcceptableOrUnknown(data['speed_mps']!, _speedMpsMeta),
      );
    }
    if (data.containsKey('heading_deg')) {
      context.handle(
        _headingDegMeta,
        headingDeg.isAcceptableOrUnknown(data['heading_deg']!, _headingDegMeta),
      );
    }
    if (data.containsKey('provider')) {
      context.handle(
        _providerMeta,
        provider.isAcceptableOrUnknown(data['provider']!, _providerMeta),
      );
    } else if (isInserting) {
      context.missing(_providerMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocationSample map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocationSample(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      sessionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}session_id'],
      )!,
      timestampUtcMicros: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}timestamp_utc_micros'],
      )!,
      latitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}latitude'],
      )!,
      longitude: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}longitude'],
      )!,
      horizontalAccuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}horizontal_accuracy_m'],
      )!,
      altitudeM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}altitude_m'],
      ),
      verticalAccuracyM: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}vertical_accuracy_m'],
      ),
      speedMps: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}speed_mps'],
      ),
      headingDeg: attachedDatabase.typeMapping.read(
        DriftSqlType.double,
        data['${effectivePrefix}heading_deg'],
      ),
      provider: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}provider'],
      )!,
    );
  }

  @override
  $LocationSamplesTable createAlias(String alias) {
    return $LocationSamplesTable(attachedDatabase, alias);
  }
}

class LocationSample extends DataClass implements Insertable<LocationSample> {
  final String id;
  final String sessionId;
  final int timestampUtcMicros;
  final double latitude;
  final double longitude;
  final double horizontalAccuracyM;
  final double? altitudeM;
  final double? verticalAccuracyM;
  final double? speedMps;
  final double? headingDeg;
  final String provider;
  const LocationSample({
    required this.id,
    required this.sessionId,
    required this.timestampUtcMicros,
    required this.latitude,
    required this.longitude,
    required this.horizontalAccuracyM,
    this.altitudeM,
    this.verticalAccuracyM,
    this.speedMps,
    this.headingDeg,
    required this.provider,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['session_id'] = Variable<String>(sessionId);
    map['timestamp_utc_micros'] = Variable<int>(timestampUtcMicros);
    map['latitude'] = Variable<double>(latitude);
    map['longitude'] = Variable<double>(longitude);
    map['horizontal_accuracy_m'] = Variable<double>(horizontalAccuracyM);
    if (!nullToAbsent || altitudeM != null) {
      map['altitude_m'] = Variable<double>(altitudeM);
    }
    if (!nullToAbsent || verticalAccuracyM != null) {
      map['vertical_accuracy_m'] = Variable<double>(verticalAccuracyM);
    }
    if (!nullToAbsent || speedMps != null) {
      map['speed_mps'] = Variable<double>(speedMps);
    }
    if (!nullToAbsent || headingDeg != null) {
      map['heading_deg'] = Variable<double>(headingDeg);
    }
    map['provider'] = Variable<String>(provider);
    return map;
  }

  LocationSamplesCompanion toCompanion(bool nullToAbsent) {
    return LocationSamplesCompanion(
      id: Value(id),
      sessionId: Value(sessionId),
      timestampUtcMicros: Value(timestampUtcMicros),
      latitude: Value(latitude),
      longitude: Value(longitude),
      horizontalAccuracyM: Value(horizontalAccuracyM),
      altitudeM: altitudeM == null && nullToAbsent
          ? const Value.absent()
          : Value(altitudeM),
      verticalAccuracyM: verticalAccuracyM == null && nullToAbsent
          ? const Value.absent()
          : Value(verticalAccuracyM),
      speedMps: speedMps == null && nullToAbsent
          ? const Value.absent()
          : Value(speedMps),
      headingDeg: headingDeg == null && nullToAbsent
          ? const Value.absent()
          : Value(headingDeg),
      provider: Value(provider),
    );
  }

  factory LocationSample.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocationSample(
      id: serializer.fromJson<String>(json['id']),
      sessionId: serializer.fromJson<String>(json['sessionId']),
      timestampUtcMicros: serializer.fromJson<int>(json['timestampUtcMicros']),
      latitude: serializer.fromJson<double>(json['latitude']),
      longitude: serializer.fromJson<double>(json['longitude']),
      horizontalAccuracyM: serializer.fromJson<double>(
        json['horizontalAccuracyM'],
      ),
      altitudeM: serializer.fromJson<double?>(json['altitudeM']),
      verticalAccuracyM: serializer.fromJson<double?>(
        json['verticalAccuracyM'],
      ),
      speedMps: serializer.fromJson<double?>(json['speedMps']),
      headingDeg: serializer.fromJson<double?>(json['headingDeg']),
      provider: serializer.fromJson<String>(json['provider']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'sessionId': serializer.toJson<String>(sessionId),
      'timestampUtcMicros': serializer.toJson<int>(timestampUtcMicros),
      'latitude': serializer.toJson<double>(latitude),
      'longitude': serializer.toJson<double>(longitude),
      'horizontalAccuracyM': serializer.toJson<double>(horizontalAccuracyM),
      'altitudeM': serializer.toJson<double?>(altitudeM),
      'verticalAccuracyM': serializer.toJson<double?>(verticalAccuracyM),
      'speedMps': serializer.toJson<double?>(speedMps),
      'headingDeg': serializer.toJson<double?>(headingDeg),
      'provider': serializer.toJson<String>(provider),
    };
  }

  LocationSample copyWith({
    String? id,
    String? sessionId,
    int? timestampUtcMicros,
    double? latitude,
    double? longitude,
    double? horizontalAccuracyM,
    Value<double?> altitudeM = const Value.absent(),
    Value<double?> verticalAccuracyM = const Value.absent(),
    Value<double?> speedMps = const Value.absent(),
    Value<double?> headingDeg = const Value.absent(),
    String? provider,
  }) => LocationSample(
    id: id ?? this.id,
    sessionId: sessionId ?? this.sessionId,
    timestampUtcMicros: timestampUtcMicros ?? this.timestampUtcMicros,
    latitude: latitude ?? this.latitude,
    longitude: longitude ?? this.longitude,
    horizontalAccuracyM: horizontalAccuracyM ?? this.horizontalAccuracyM,
    altitudeM: altitudeM.present ? altitudeM.value : this.altitudeM,
    verticalAccuracyM: verticalAccuracyM.present
        ? verticalAccuracyM.value
        : this.verticalAccuracyM,
    speedMps: speedMps.present ? speedMps.value : this.speedMps,
    headingDeg: headingDeg.present ? headingDeg.value : this.headingDeg,
    provider: provider ?? this.provider,
  );
  LocationSample copyWithCompanion(LocationSamplesCompanion data) {
    return LocationSample(
      id: data.id.present ? data.id.value : this.id,
      sessionId: data.sessionId.present ? data.sessionId.value : this.sessionId,
      timestampUtcMicros: data.timestampUtcMicros.present
          ? data.timestampUtcMicros.value
          : this.timestampUtcMicros,
      latitude: data.latitude.present ? data.latitude.value : this.latitude,
      longitude: data.longitude.present ? data.longitude.value : this.longitude,
      horizontalAccuracyM: data.horizontalAccuracyM.present
          ? data.horizontalAccuracyM.value
          : this.horizontalAccuracyM,
      altitudeM: data.altitudeM.present ? data.altitudeM.value : this.altitudeM,
      verticalAccuracyM: data.verticalAccuracyM.present
          ? data.verticalAccuracyM.value
          : this.verticalAccuracyM,
      speedMps: data.speedMps.present ? data.speedMps.value : this.speedMps,
      headingDeg: data.headingDeg.present
          ? data.headingDeg.value
          : this.headingDeg,
      provider: data.provider.present ? data.provider.value : this.provider,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocationSample(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampUtcMicros: $timestampUtcMicros, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('horizontalAccuracyM: $horizontalAccuracyM, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('verticalAccuracyM: $verticalAccuracyM, ')
          ..write('speedMps: $speedMps, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('provider: $provider')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    sessionId,
    timestampUtcMicros,
    latitude,
    longitude,
    horizontalAccuracyM,
    altitudeM,
    verticalAccuracyM,
    speedMps,
    headingDeg,
    provider,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocationSample &&
          other.id == this.id &&
          other.sessionId == this.sessionId &&
          other.timestampUtcMicros == this.timestampUtcMicros &&
          other.latitude == this.latitude &&
          other.longitude == this.longitude &&
          other.horizontalAccuracyM == this.horizontalAccuracyM &&
          other.altitudeM == this.altitudeM &&
          other.verticalAccuracyM == this.verticalAccuracyM &&
          other.speedMps == this.speedMps &&
          other.headingDeg == this.headingDeg &&
          other.provider == this.provider);
}

class LocationSamplesCompanion extends UpdateCompanion<LocationSample> {
  final Value<String> id;
  final Value<String> sessionId;
  final Value<int> timestampUtcMicros;
  final Value<double> latitude;
  final Value<double> longitude;
  final Value<double> horizontalAccuracyM;
  final Value<double?> altitudeM;
  final Value<double?> verticalAccuracyM;
  final Value<double?> speedMps;
  final Value<double?> headingDeg;
  final Value<String> provider;
  final Value<int> rowid;
  const LocationSamplesCompanion({
    this.id = const Value.absent(),
    this.sessionId = const Value.absent(),
    this.timestampUtcMicros = const Value.absent(),
    this.latitude = const Value.absent(),
    this.longitude = const Value.absent(),
    this.horizontalAccuracyM = const Value.absent(),
    this.altitudeM = const Value.absent(),
    this.verticalAccuracyM = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.headingDeg = const Value.absent(),
    this.provider = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocationSamplesCompanion.insert({
    required String id,
    required String sessionId,
    required int timestampUtcMicros,
    required double latitude,
    required double longitude,
    required double horizontalAccuracyM,
    this.altitudeM = const Value.absent(),
    this.verticalAccuracyM = const Value.absent(),
    this.speedMps = const Value.absent(),
    this.headingDeg = const Value.absent(),
    required String provider,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       sessionId = Value(sessionId),
       timestampUtcMicros = Value(timestampUtcMicros),
       latitude = Value(latitude),
       longitude = Value(longitude),
       horizontalAccuracyM = Value(horizontalAccuracyM),
       provider = Value(provider);
  static Insertable<LocationSample> custom({
    Expression<String>? id,
    Expression<String>? sessionId,
    Expression<int>? timestampUtcMicros,
    Expression<double>? latitude,
    Expression<double>? longitude,
    Expression<double>? horizontalAccuracyM,
    Expression<double>? altitudeM,
    Expression<double>? verticalAccuracyM,
    Expression<double>? speedMps,
    Expression<double>? headingDeg,
    Expression<String>? provider,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (sessionId != null) 'session_id': sessionId,
      if (timestampUtcMicros != null)
        'timestamp_utc_micros': timestampUtcMicros,
      if (latitude != null) 'latitude': latitude,
      if (longitude != null) 'longitude': longitude,
      if (horizontalAccuracyM != null)
        'horizontal_accuracy_m': horizontalAccuracyM,
      if (altitudeM != null) 'altitude_m': altitudeM,
      if (verticalAccuracyM != null) 'vertical_accuracy_m': verticalAccuracyM,
      if (speedMps != null) 'speed_mps': speedMps,
      if (headingDeg != null) 'heading_deg': headingDeg,
      if (provider != null) 'provider': provider,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocationSamplesCompanion copyWith({
    Value<String>? id,
    Value<String>? sessionId,
    Value<int>? timestampUtcMicros,
    Value<double>? latitude,
    Value<double>? longitude,
    Value<double>? horizontalAccuracyM,
    Value<double?>? altitudeM,
    Value<double?>? verticalAccuracyM,
    Value<double?>? speedMps,
    Value<double?>? headingDeg,
    Value<String>? provider,
    Value<int>? rowid,
  }) {
    return LocationSamplesCompanion(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      timestampUtcMicros: timestampUtcMicros ?? this.timestampUtcMicros,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      horizontalAccuracyM: horizontalAccuracyM ?? this.horizontalAccuracyM,
      altitudeM: altitudeM ?? this.altitudeM,
      verticalAccuracyM: verticalAccuracyM ?? this.verticalAccuracyM,
      speedMps: speedMps ?? this.speedMps,
      headingDeg: headingDeg ?? this.headingDeg,
      provider: provider ?? this.provider,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (sessionId.present) {
      map['session_id'] = Variable<String>(sessionId.value);
    }
    if (timestampUtcMicros.present) {
      map['timestamp_utc_micros'] = Variable<int>(timestampUtcMicros.value);
    }
    if (latitude.present) {
      map['latitude'] = Variable<double>(latitude.value);
    }
    if (longitude.present) {
      map['longitude'] = Variable<double>(longitude.value);
    }
    if (horizontalAccuracyM.present) {
      map['horizontal_accuracy_m'] = Variable<double>(
        horizontalAccuracyM.value,
      );
    }
    if (altitudeM.present) {
      map['altitude_m'] = Variable<double>(altitudeM.value);
    }
    if (verticalAccuracyM.present) {
      map['vertical_accuracy_m'] = Variable<double>(verticalAccuracyM.value);
    }
    if (speedMps.present) {
      map['speed_mps'] = Variable<double>(speedMps.value);
    }
    if (headingDeg.present) {
      map['heading_deg'] = Variable<double>(headingDeg.value);
    }
    if (provider.present) {
      map['provider'] = Variable<String>(provider.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocationSamplesCompanion(')
          ..write('id: $id, ')
          ..write('sessionId: $sessionId, ')
          ..write('timestampUtcMicros: $timestampUtcMicros, ')
          ..write('latitude: $latitude, ')
          ..write('longitude: $longitude, ')
          ..write('horizontalAccuracyM: $horizontalAccuracyM, ')
          ..write('altitudeM: $altitudeM, ')
          ..write('verticalAccuracyM: $verticalAccuracyM, ')
          ..write('speedMps: $speedMps, ')
          ..write('headingDeg: $headingDeg, ')
          ..write('provider: $provider, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $SessionsTable sessions = $SessionsTable(this);
  late final $LocationSamplesTable locationSamples = $LocationSamplesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    sessions,
    locationSamples,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'sessions',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('location_samples', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$SessionsTableCreateCompanionBuilder = SessionsCompanion Function({
  required String id,
  required int startedAtUtcMicros,
  Value<int?> endedAtUtcMicros,
  required String state,
  Value<int> rowid,
});
typedef $$SessionsTableUpdateCompanionBuilder = SessionsCompanion Function({
  Value<String> id,
  Value<int> startedAtUtcMicros,
  Value<int?> endedAtUtcMicros,
  Value<String> state,
  Value<int> rowid,
});

final class $$SessionsTableReferences
    extends BaseReferences<_$AppDatabase, $SessionsTable, Session> {
  $$SessionsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$LocationSamplesTable, List<LocationSample>>
  _locationSamplesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.locationSamples,
    aliasName: 'sessions__id__location_samples__session_id',
  );

  $$LocationSamplesTableProcessedTableManager get locationSamplesRefs {
    final manager = $$LocationSamplesTableTableManager(
      $_db,
      $_db.locationSamples,
    ).filter((f) => f.sessionId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _locationSamplesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SessionsTableFilterComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startedAtUtcMicros => $composableBuilder(
    column: $table.startedAtUtcMicros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get endedAtUtcMicros => $composableBuilder(
    column: $table.endedAtUtcMicros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> locationSamplesRefs(
    Expression<bool> Function($$LocationSamplesTableFilterComposer f) f,
  ) {
    final $$LocationSamplesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locationSamples,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationSamplesTableFilterComposer(
            $db: $db,
            $table: $db.locationSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableOrderingComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startedAtUtcMicros => $composableBuilder(
    column: $table.startedAtUtcMicros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get endedAtUtcMicros => $composableBuilder(
    column: $table.endedAtUtcMicros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get state => $composableBuilder(
    column: $table.state,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SessionsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SessionsTable> {
  $$SessionsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get startedAtUtcMicros => $composableBuilder(
    column: $table.startedAtUtcMicros,
    builder: (column) => column,
  );

  GeneratedColumn<int> get endedAtUtcMicros => $composableBuilder(
    column: $table.endedAtUtcMicros,
    builder: (column) => column,
  );

  GeneratedColumn<String> get state =>
      $composableBuilder(column: $table.state, builder: (column) => column);

  Expression<T> locationSamplesRefs<T extends Object>(
    Expression<T> Function($$LocationSamplesTableAnnotationComposer a) f,
  ) {
    final $$LocationSamplesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.locationSamples,
      getReferencedColumn: (t) => t.sessionId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$LocationSamplesTableAnnotationComposer(
            $db: $db,
            $table: $db.locationSamples,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SessionsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SessionsTable,
          Session,
          $$SessionsTableFilterComposer,
          $$SessionsTableOrderingComposer,
          $$SessionsTableAnnotationComposer,
          $$SessionsTableCreateCompanionBuilder,
          $$SessionsTableUpdateCompanionBuilder,
          (Session, $$SessionsTableReferences),
          Session,
          PrefetchHooks Function({bool locationSamplesRefs})
        > {
  $$SessionsTableTableManager(_$AppDatabase db, $SessionsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SessionsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SessionsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SessionsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<int> startedAtUtcMicros = const Value.absent(),
                Value<int?> endedAtUtcMicros = const Value.absent(),
                Value<String> state = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion(
                id: id,
                startedAtUtcMicros: startedAtUtcMicros,
                endedAtUtcMicros: endedAtUtcMicros,
                state: state,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required int startedAtUtcMicros,
                Value<int?> endedAtUtcMicros = const Value.absent(),
                required String state,
                Value<int> rowid = const Value.absent(),
              }) => SessionsCompanion.insert(
                id: id,
                startedAtUtcMicros: startedAtUtcMicros,
                endedAtUtcMicros: endedAtUtcMicros,
                state: state,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SessionsTable, Session>(table),
                  $$SessionsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({locationSamplesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (locationSamplesRefs) db.locationSamples,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (locationSamplesRefs)
                    await $_getPrefetchedDataByColumns<
                      Session,
                      $SessionsTable,
                      LocationSample,
                      $LocationSamplesTable
                    >(
                      currentTable: table,
                      referencedTable: $$SessionsTableReferences
                          ._locationSamplesRefsTable(db),
                      managerFromTypedResult: (p0) => $$SessionsTableReferences(
                        db,
                        table,
                        p0,
                      ).locationSamplesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'session_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SessionsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SessionsTable,
      Session,
      $$SessionsTableFilterComposer,
      $$SessionsTableOrderingComposer,
      $$SessionsTableAnnotationComposer,
      $$SessionsTableCreateCompanionBuilder,
      $$SessionsTableUpdateCompanionBuilder,
      (Session, $$SessionsTableReferences),
      Session,
      PrefetchHooks Function({bool locationSamplesRefs})
    >;
typedef $$LocationSamplesTableCreateCompanionBuilder =
    LocationSamplesCompanion Function({
      required String id,
      required String sessionId,
      required int timestampUtcMicros,
      required double latitude,
      required double longitude,
      required double horizontalAccuracyM,
      Value<double?> altitudeM,
      Value<double?> verticalAccuracyM,
      Value<double?> speedMps,
      Value<double?> headingDeg,
      required String provider,
      Value<int> rowid,
    });
typedef $$LocationSamplesTableUpdateCompanionBuilder =
    LocationSamplesCompanion Function({
      Value<String> id,
      Value<String> sessionId,
      Value<int> timestampUtcMicros,
      Value<double> latitude,
      Value<double> longitude,
      Value<double> horizontalAccuracyM,
      Value<double?> altitudeM,
      Value<double?> verticalAccuracyM,
      Value<double?> speedMps,
      Value<double?> headingDeg,
      Value<String> provider,
      Value<int> rowid,
    });

final class $$LocationSamplesTableReferences
    extends
        BaseReferences<_$AppDatabase, $LocationSamplesTable, LocationSample> {
  $$LocationSamplesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SessionsTable _sessionIdTable(_$AppDatabase db) =>
      db.sessions.createAlias('location_samples__session_id__sessions__id');

  $$SessionsTableProcessedTableManager get sessionId {
    final $_column = $_itemColumn<String>('session_id')!;

    final manager = $$SessionsTableTableManager(
      $_db,
      $_db.sessions,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_sessionIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$LocationSamplesTableFilterComposer
    extends Composer<_$AppDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get altitudeM => $composableBuilder(
    column: $table.altitudeM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnFilters(column),
  );

  $$SessionsTableFilterComposer get sessionId {
    final $$SessionsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableFilterComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableOrderingComposer
    extends Composer<_$AppDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get latitude => $composableBuilder(
    column: $table.latitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get longitude => $composableBuilder(
    column: $table.longitude,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get altitudeM => $composableBuilder(
    column: $table.altitudeM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get speedMps => $composableBuilder(
    column: $table.speedMps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get provider => $composableBuilder(
    column: $table.provider,
    builder: (column) => ColumnOrderings(column),
  );

  $$SessionsTableOrderingComposer get sessionId {
    final $$SessionsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableOrderingComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocationSamplesTable> {
  $$LocationSamplesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get timestampUtcMicros => $composableBuilder(
    column: $table.timestampUtcMicros,
    builder: (column) => column,
  );

  GeneratedColumn<double> get latitude =>
      $composableBuilder(column: $table.latitude, builder: (column) => column);

  GeneratedColumn<double> get longitude =>
      $composableBuilder(column: $table.longitude, builder: (column) => column);

  GeneratedColumn<double> get horizontalAccuracyM => $composableBuilder(
    column: $table.horizontalAccuracyM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get altitudeM =>
      $composableBuilder(column: $table.altitudeM, builder: (column) => column);

  GeneratedColumn<double> get verticalAccuracyM => $composableBuilder(
    column: $table.verticalAccuracyM,
    builder: (column) => column,
  );

  GeneratedColumn<double> get speedMps =>
      $composableBuilder(column: $table.speedMps, builder: (column) => column);

  GeneratedColumn<double> get headingDeg => $composableBuilder(
    column: $table.headingDeg,
    builder: (column) => column,
  );

  GeneratedColumn<String> get provider =>
      $composableBuilder(column: $table.provider, builder: (column) => column);

  $$SessionsTableAnnotationComposer get sessionId {
    final $$SessionsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.sessionId,
      referencedTable: $db.sessions,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SessionsTableAnnotationComposer(
            $db: $db,
            $table: $db.sessions,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$LocationSamplesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocationSamplesTable,
          LocationSample,
          $$LocationSamplesTableFilterComposer,
          $$LocationSamplesTableOrderingComposer,
          $$LocationSamplesTableAnnotationComposer,
          $$LocationSamplesTableCreateCompanionBuilder,
          $$LocationSamplesTableUpdateCompanionBuilder,
          (LocationSample, $$LocationSamplesTableReferences),
          LocationSample,
          PrefetchHooks Function({bool sessionId})
        > {
  $$LocationSamplesTableTableManager(
    _$AppDatabase db,
    $LocationSamplesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocationSamplesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocationSamplesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocationSamplesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> sessionId = const Value.absent(),
                Value<int> timestampUtcMicros = const Value.absent(),
                Value<double> latitude = const Value.absent(),
                Value<double> longitude = const Value.absent(),
                Value<double> horizontalAccuracyM = const Value.absent(),
                Value<double?> altitudeM = const Value.absent(),
                Value<double?> verticalAccuracyM = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> headingDeg = const Value.absent(),
                Value<String> provider = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocationSamplesCompanion(
                id: id,
                sessionId: sessionId,
                timestampUtcMicros: timestampUtcMicros,
                latitude: latitude,
                longitude: longitude,
                horizontalAccuracyM: horizontalAccuracyM,
                altitudeM: altitudeM,
                verticalAccuracyM: verticalAccuracyM,
                speedMps: speedMps,
                headingDeg: headingDeg,
                provider: provider,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String sessionId,
                required int timestampUtcMicros,
                required double latitude,
                required double longitude,
                required double horizontalAccuracyM,
                Value<double?> altitudeM = const Value.absent(),
                Value<double?> verticalAccuracyM = const Value.absent(),
                Value<double?> speedMps = const Value.absent(),
                Value<double?> headingDeg = const Value.absent(),
                required String provider,
                Value<int> rowid = const Value.absent(),
              }) => LocationSamplesCompanion.insert(
                id: id,
                sessionId: sessionId,
                timestampUtcMicros: timestampUtcMicros,
                latitude: latitude,
                longitude: longitude,
                horizontalAccuracyM: horizontalAccuracyM,
                altitudeM: altitudeM,
                verticalAccuracyM: verticalAccuracyM,
                speedMps: speedMps,
                headingDeg: headingDeg,
                provider: provider,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocationSamplesTable, LocationSample>(table),
                  $$LocationSamplesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({sessionId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (sessionId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.sessionId,
                        referencedTable: $$LocationSamplesTableReferences
                            ._sessionIdTable(db),
                        referencedColumn: $$LocationSamplesTableReferences
                            ._sessionIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $$LocationSamplesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocationSamplesTable,
      LocationSample,
      $$LocationSamplesTableFilterComposer,
      $$LocationSamplesTableOrderingComposer,
      $$LocationSamplesTableAnnotationComposer,
      $$LocationSamplesTableCreateCompanionBuilder,
      $$LocationSamplesTableUpdateCompanionBuilder,
      (LocationSample, $$LocationSamplesTableReferences),
      LocationSample,
      PrefetchHooks Function({bool sessionId})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$SessionsTableTableManager get sessions =>
      $$SessionsTableTableManager(_db, _db.sessions);
  $$LocationSamplesTableTableManager get locationSamples =>
      $$LocationSamplesTableTableManager(_db, _db.locationSamples);
}
