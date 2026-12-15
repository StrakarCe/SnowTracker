import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:snowtracker/core/platform/location_engine.dart';
import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_repository.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';
import 'package:snowtracker/features/session/presentation/session_dependencies.dart';
import 'package:snowtracker/features/session/presentation/session_view_state.dart';

class SessionController extends Notifier<SessionViewState> {
  StreamSubscription<LocationSample>? _locationSubscription;
  Timer? _timer;
  Future<void> _pendingSampleWrites = Future<void>.value();
  String? _currentSessionId;
  DateTime? _runningSinceUtc;
  Duration _elapsedBeforeRunning = Duration.zero;

  SessionRepository get _repository => ref.read(sessionRepositoryProvider);
  LocationEngine get _locationEngine => ref.read(locationEngineProvider);
  DateTime _nowUtc() => ref.read(sessionClockProvider)().toUtc();

  @override
  SessionViewState build() {
    ref.onDispose(() {
      _timer?.cancel();
      unawaited(_locationSubscription?.cancel());
    });
    return const SessionViewState();
  }

  Future<void> startSession() async {
    if (state.status != SessionDisplayStatus.idle &&
        state.status != SessionDisplayStatus.completed) {
      throw StateError(
        'A session can only start from the idle or completed state.',
      );
    }

    state = state.copyWith(
      isBusy: true,
      clearError: true,
      clearSettingsDestination: true,
    );

    try {
      await _locationEngine.ensureBackgroundPermission();
      final sessionId = ref.read(sessionIdGeneratorProvider)();
      final startedAtUtc = _nowUtc();
      await _repository.createSession(
        id: sessionId,
        startedAtUtc: startedAtUtc,
      );

      _currentSessionId = sessionId;
      _elapsedBeforeRunning = Duration.zero;
      _runningSinceUtc = startedAtUtc;
      _pendingSampleWrites = Future<void>.value();

      try {
        _listenForLocations(sessionId);
      } catch (error, stackTrace) {
        await _repository.updateSession(
          id: sessionId,
          status: SessionStatus.completed,
          endedAtUtc: _nowUtc(),
        );
        _currentSessionId = null;
        _runningSinceUtc = null;
        _showFailure(
          'Le flux GPS n’a pas pu démarrer. Aucune session n’est en cours.',
          error: error,
          stackTrace: stackTrace,
          status: SessionDisplayStatus.idle,
        );
        return;
      }

      state = SessionViewState(
        status: SessionDisplayStatus.recording,
        sessionId: sessionId,
        startedAtUtc: startedAtUtc,
      );
      _startTimer();
    } on LocationSetupException catch (error) {
      _showMessage(
        error.message,
        settingsDestination: error.settingsDestination,
      );
    } catch (error, stackTrace) {
      _showFailure(
        'La session n’a pas pu démarrer. Vérifiez le stockage et réessayez.',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> pauseSession() async {
    _requireStatus(SessionDisplayStatus.recording);
    final sessionId = _requireSessionId();
    state = state.copyWith(isBusy: true, clearError: true);

    final pausedAtUtc = _nowUtc();
    final elapsed =
        _elapsedBeforeRunning + pausedAtUtc.difference(_runningSinceUtc!);
    try {
      await _repository.updateSession(
        id: sessionId,
        status: SessionStatus.paused,
      );
    } catch (error, stackTrace) {
      _showFailure(
        'La pause n’a pas pu être enregistrée localement.',
        error: error,
        stackTrace: stackTrace,
      );
      return;
    }

    _elapsedBeforeRunning = elapsed;
    _runningSinceUtc = null;
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(
      status: SessionDisplayStatus.paused,
      activeDuration: elapsed,
      isBusy: false,
    );
    await _cancelLocationStream();
  }

  Future<void> resumeSession() async {
    _requireStatus(SessionDisplayStatus.paused);
    final sessionId = _requireSessionId();
    state = state.copyWith(
      isBusy: true,
      clearError: true,
      clearSettingsDestination: true,
    );

    try {
      await _locationEngine.ensureBackgroundPermission();
      await _repository.updateSession(
        id: sessionId,
        status: SessionStatus.recording,
      );
      _runningSinceUtc = _nowUtc();
      state = state.copyWith(
        status: SessionDisplayStatus.recording,
        isBusy: false,
      );
      _listenForLocations(sessionId);
      _startTimer();
    } on LocationSetupException catch (error) {
      _showMessage(
        error.message,
        settingsDestination: error.settingsDestination,
      );
    } catch (error, stackTrace) {
      _runningSinceUtc = null;
      try {
        await _repository.updateSession(
          id: sessionId,
          status: SessionStatus.paused,
        );
      } catch (rollbackError, rollbackStackTrace) {
        _reportUnexpected(
          rollbackError,
          rollbackStackTrace,
          'Restoring the paused session state failed.',
        );
      }
      _showFailure(
        'La session n’a pas pu reprendre. Elle reste en pause.',
        error: error,
        stackTrace: stackTrace,
        status: SessionDisplayStatus.paused,
      );
    }
  }

  Future<void> finishSession() async {
    if (state.status != SessionDisplayStatus.recording &&
        state.status != SessionDisplayStatus.paused) {
      throw StateError('Only a recording or paused session can be finished.');
    }
    final sessionId = _requireSessionId();
    state = state.copyWith(isBusy: true, clearError: true);

    final endedAtUtc = _nowUtc();
    final elapsed = state.status == SessionDisplayStatus.recording
        ? _elapsedBeforeRunning + endedAtUtc.difference(_runningSinceUtc!)
        : _elapsedBeforeRunning;

    try {
      await _repository.updateSession(
        id: sessionId,
        status: SessionStatus.completed,
        endedAtUtc: endedAtUtc,
      );
    } catch (error, stackTrace) {
      _showFailure(
        'La fin de session n’a pas pu être enregistrée localement.',
        error: error,
        stackTrace: stackTrace,
      );
      return;
    }

    _runningSinceUtc = null;
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(
      status: SessionDisplayStatus.completed,
      activeDuration: elapsed,
      isBusy: false,
    );
    await _cancelLocationStream();
    _currentSessionId = null;
  }

  Future<void> openRequestedSettings() async {
    final destination = state.settingsDestination;
    if (destination == null) {
      throw StateError('No system settings destination was requested.');
    }

    try {
      await _locationEngine.openSettings(destination);
    } catch (error, stackTrace) {
      _showFailure(
        'Les réglages système n’ont pas pu être ouverts.',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void dismissError() {
    state = state.copyWith(clearError: true, clearSettingsDestination: true);
  }

  void _listenForLocations(String sessionId) {
    _locationSubscription = _locationEngine.watchLocations().listen(
      (sample) => _queueSampleWrite(sessionId, sample),
      onError: (Object error) {
        unawaited(_handleLocationStreamError(sessionId, error));
      },
      cancelOnError: true,
    );
  }

  void _queueSampleWrite(String sessionId, LocationSample sample) {
    _pendingSampleWrites = _pendingSampleWrites.then((_) async {
      try {
        await _repository.addLocationSample(
          sessionId: sessionId,
          sample: sample,
        );
        if (_currentSessionId == sessionId) {
          state = state.copyWith(
            sampleCount: state.sampleCount + 1,
            lastSample: sample,
          );
        }
      } catch (error, stackTrace) {
        _reportUnexpected(
          error,
          stackTrace,
          'Persisting a GPS sample locally failed.',
        );
        if (_currentSessionId == sessionId) {
          _showMessage('Un point GPS n’a pas pu être enregistré localement.');
        }
      }
    });
  }

  Future<void> _handleLocationStreamError(
    String sessionId,
    Object error,
  ) async {
    if (_currentSessionId != sessionId ||
        state.status != SessionDisplayStatus.recording) {
      return;
    }

    final interruptedAtUtc = _nowUtc();
    final elapsed =
        _elapsedBeforeRunning + interruptedAtUtc.difference(_runningSinceUtc!);
    _runningSinceUtc = null;
    _elapsedBeforeRunning = elapsed;
    _timer?.cancel();
    _timer = null;

    try {
      await _locationSubscription?.cancel();
      _locationSubscription = null;
      await _pendingSampleWrites;
      await _repository.updateSession(
        id: sessionId,
        status: SessionStatus.paused,
      );
      state = state.copyWith(
        status: SessionDisplayStatus.paused,
        activeDuration: elapsed,
        isBusy: false,
        errorMessage:
            'Le flux GPS a été interrompu. La session est en pause; '
            'reprenez-la pour réessayer.',
        clearSettingsDestination: true,
      );
      _reportUnexpected(
        error,
        StackTrace.current,
        'The location stream stopped unexpectedly.',
      );
    } catch (persistenceError, stackTrace) {
      _showFailure(
        'Le flux GPS s’est interrompu et son état n’a pas pu être sauvegardé.',
        error: persistenceError,
        stackTrace: stackTrace,
        status: SessionDisplayStatus.paused,
      );
    }
  }

  Future<void> _cancelLocationStream() async {
    final subscription = _locationSubscription;
    _locationSubscription = null;
    try {
      await subscription?.cancel();
      await _pendingSampleWrites;
    } catch (error, stackTrace) {
      _showFailure(
        'L’arrêt du flux GPS n’a pas pu être confirmé.',
        error: error,
        stackTrace: stackTrace,
      );
    }
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final runningSinceUtc = _runningSinceUtc;
      if (runningSinceUtc == null) {
        return;
      }
      state = state.copyWith(
        activeDuration:
            _elapsedBeforeRunning + _nowUtc().difference(runningSinceUtc),
      );
    });
  }

  String _requireSessionId() {
    final sessionId = _currentSessionId;
    if (sessionId == null) {
      throw StateError('There is no active local session.');
    }
    return sessionId;
  }

  void _requireStatus(SessionDisplayStatus expected) {
    if (state.status != expected) {
      throw StateError(
        'Expected session state $expected, got ${state.status}.',
      );
    }
  }

  void _showMessage(
    String message, {
    SettingsDestination? settingsDestination,
  }) {
    state = state.copyWith(
      isBusy: false,
      errorMessage: message,
      settingsDestination: settingsDestination,
      clearSettingsDestination: settingsDestination == null,
    );
  }

  void _showFailure(
    String message, {
    required Object error,
    required StackTrace stackTrace,
    SessionDisplayStatus? status,
  }) {
    _reportUnexpected(error, stackTrace, message);
    state = state.copyWith(
      status: status,
      isBusy: false,
      errorMessage: message,
      clearSettingsDestination: true,
    );
  }

  void _reportUnexpected(Object error, StackTrace stackTrace, String context) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'snowtracker',
        context: ErrorDescription(context),
      ),
    );
  }
}
