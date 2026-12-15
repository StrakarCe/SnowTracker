import 'package:snowtracker/core/platform/location_engine.dart';
import 'package:snowtracker/features/session/domain/location_sample.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';

class SessionViewState {
  const SessionViewState({
    this.status = SessionDisplayStatus.idle,
    this.sessionId,
    this.startedAtUtc,
    this.activeDuration = Duration.zero,
    this.sampleCount = 0,
    this.lastSample,
    this.isBusy = false,
    this.errorMessage,
    this.settingsDestination,
  });

  final SessionDisplayStatus status;
  final String? sessionId;
  final DateTime? startedAtUtc;
  final Duration activeDuration;
  final int sampleCount;
  final LocationSample? lastSample;
  final bool isBusy;
  final String? errorMessage;
  final SettingsDestination? settingsDestination;

  SessionViewState copyWith({
    SessionDisplayStatus? status,
    String? sessionId,
    bool clearSessionId = false,
    DateTime? startedAtUtc,
    bool clearStartedAtUtc = false,
    Duration? activeDuration,
    int? sampleCount,
    LocationSample? lastSample,
    bool clearLastSample = false,
    bool? isBusy,
    String? errorMessage,
    bool clearError = false,
    SettingsDestination? settingsDestination,
    bool clearSettingsDestination = false,
  }) {
    return SessionViewState(
      status: status ?? this.status,
      sessionId: clearSessionId ? null : sessionId ?? this.sessionId,
      startedAtUtc: clearStartedAtUtc
          ? null
          : startedAtUtc ?? this.startedAtUtc,
      activeDuration: activeDuration ?? this.activeDuration,
      sampleCount: sampleCount ?? this.sampleCount,
      lastSample: clearLastSample ? null : lastSample ?? this.lastSample,
      isBusy: isBusy ?? this.isBusy,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      settingsDestination: clearSettingsDestination
          ? null
          : settingsDestination ?? this.settingsDestination,
    );
  }
}
