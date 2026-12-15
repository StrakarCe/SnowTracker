import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snowtracker/core/platform/location_engine.dart';
import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_repository.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';
import 'package:snowtracker/features/session/presentation/session_dependencies.dart';
import 'package:snowtracker/features/session/presentation/session_providers.dart';

void main() {
  test('records samples across pause, resume, and finish', () async {
    final repository = _MemorySessionRepository();
    final locationEngine = _FakeLocationEngine();
    var now = DateTime.utc(2026, 12, 15, 9);
    final container = ProviderContainer(
      overrides: [
        sessionRepositoryProvider.overrideWithValue(repository),
        locationEngineProvider.overrideWithValue(locationEngine),
        sessionClockProvider.overrideWithValue(() => now),
        sessionIdGeneratorProvider.overrideWithValue(() => 'session-1'),
      ],
    );
    addTearDown(container.dispose);
    addTearDown(locationEngine.close);

    final controller = container.read(sessionControllerProvider.notifier);
    await controller.startSession();
    expect(controller.state.status, SessionDisplayStatus.recording);

    locationEngine.locations.add(
      LocationSample(
        timestampUtc: now,
        latitude: 46.8,
        longitude: 9.5,
        horizontalAccuracyM: 4.2,
        provider: 'test',
      ),
    );
    now = now.add(const Duration(seconds: 35));
    await controller.pauseSession();

    expect(controller.state.status, SessionDisplayStatus.paused);
    expect(controller.state.sampleCount, 1);
    expect(controller.state.activeDuration, const Duration(seconds: 35));
    expect(repository.samples, hasLength(1));

    now = now.add(const Duration(minutes: 2));
    await controller.resumeSession();
    now = now.add(const Duration(seconds: 15));
    await controller.finishSession();

    expect(controller.state.status, SessionDisplayStatus.completed);
    expect(controller.state.activeDuration, const Duration(seconds: 50));
    expect(repository.states, [
      SessionStatus.paused,
      SessionStatus.recording,
      SessionStatus.completed,
    ]);
    expect(repository.endedAtUtc, now);
  });

  test(
    'does not create a session when background permission is unavailable',
    () async {
      final repository = _MemorySessionRepository();
      final locationEngine = _FakeLocationEngine()
        ..setupException = const LocationSetupException(
          'Autorisez la localisation « Toujours ».',
          settingsDestination: SettingsDestination.app,
        );
      final container = ProviderContainer(
        overrides: [
          sessionRepositoryProvider.overrideWithValue(repository),
          locationEngineProvider.overrideWithValue(locationEngine),
        ],
      );
      addTearDown(container.dispose);
      addTearDown(locationEngine.close);

      final controller = container.read(sessionControllerProvider.notifier);
      await controller.startSession();

      expect(controller.state.status, SessionDisplayStatus.idle);
      expect(controller.state.errorMessage, contains('Toujours'));
      expect(controller.state.settingsDestination, SettingsDestination.app);
      expect(repository.startedAtUtc, isNull);
    },
  );
}

class _MemorySessionRepository implements SessionRepository {
  DateTime? startedAtUtc;
  DateTime? endedAtUtc;
  final List<SessionStatus> states = [];
  final List<LocationSample> samples = [];

  @override
  Future<void> createSession({
    required String id,
    required DateTime startedAtUtc,
  }) async {
    this.startedAtUtc = startedAtUtc;
  }

  @override
  Future<void> updateSession({
    required String id,
    required SessionStatus status,
    DateTime? endedAtUtc,
  }) async {
    states.add(status);
    this.endedAtUtc = endedAtUtc ?? this.endedAtUtc;
  }

  @override
  Future<void> addLocationSample({
    required String sessionId,
    required LocationSample sample,
  }) async {
    samples.add(sample);
  }

  @override
  Future<int> countLocationSamples(String sessionId) async => samples.length;
}

class _FakeLocationEngine implements LocationEngine {
  final StreamController<LocationSample> _controller =
      StreamController<LocationSample>.broadcast(sync: true);
  LocationSetupException? setupException;

  StreamController<LocationSample> get locations => _controller;

  @override
  Future<void> ensureBackgroundPermission() async {
    final error = setupException;
    if (error != null) {
      throw error;
    }
  }

  @override
  Future<void> openSettings(SettingsDestination destination) async {}

  @override
  Stream<LocationSample> watchLocations() => _controller.stream;

  Future<void> close() => _controller.close();
}
