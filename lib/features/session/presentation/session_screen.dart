import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:snowtracker/app/theme.dart';
import 'package:snowtracker/features/session/domain/session_status.dart';
import 'package:snowtracker/features/session/presentation/session_controller.dart';
import 'package:snowtracker/features/session/presentation/session_providers.dart';
import 'package:snowtracker/features/session/presentation/session_view_state.dart';

class SessionScreen extends ConsumerWidget {
  const SessionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(sessionControllerProvider);
    final controller = ref.read(sessionControllerProvider.notifier);

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 28, 24, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _BrandHeader(),
                  const SizedBox(height: 32),
                  _SessionHero(state: state),
                  const SizedBox(height: 20),
                  _SessionStats(state: state),
                  if (state.lastSample != null) ...[
                    const SizedBox(height: 12),
                    _LastLocationCard(
                      accuracyM: state.lastSample!.horizontalAccuracyM,
                    ),
                  ],
                  if (state.errorMessage != null) ...[
                    const SizedBox(height: 16),
                    _ErrorCard(
                      message: state.errorMessage!,
                      canOpenSettings: state.settingsDestination != null,
                      isBusy: state.isBusy,
                      onOpenSettings: controller.openRequestedSettings,
                      onDismiss: controller.dismissError,
                    ),
                  ],
                  const SizedBox(height: 24),
                  _SessionActions(state: state, controller: controller),
                  const SizedBox(height: 18),
                  Text(
                    'Les points GPS sont enregistrés sur cet appareil. '
                    'Le suivi écran verrouillé dépend des autorisations et '
                    'des limites du système.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall
                        ?.copyWith(color: Colors.white60, height: 1.45),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BrandHeader extends StatelessWidget {
  const _BrandHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: snowTrackAccent.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Icon(Icons.terrain, color: snowTrackAccent),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'SNOWTRACK',
              style: Theme.of(context).textTheme.titleMedium
                  ?.copyWith(fontWeight: FontWeight.w800, letterSpacing: 2.2),
            ),
            Text(
              'VOTRE JOURNÉE, VOS TRACES',
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: Colors.white60, letterSpacing: 1.1),
            ),
          ],
        ),
      ],
    );
  }
}

class _SessionHero extends StatelessWidget {
  const _SessionHero({required this.state});

  final SessionViewState state;

  @override
  Widget build(BuildContext context) {
    final isRecording = state.status == SessionDisplayStatus.recording;
    final isPaused = state.status == SessionDisplayStatus.paused;
    final isCompleted = state.status == SessionDisplayStatus.completed;
    final statusColor = isRecording
        ? const Color(0xFF8DE0B5)
        : isPaused
        ? const Color(0xFFF1C977)
        : snowTrackAccent;
    final title = switch (state.status) {
      SessionDisplayStatus.idle => 'Prêt pour la montagne ?',
      SessionDisplayStatus.recording => 'Session en cours',
      SessionDisplayStatus.paused => 'Session en pause',
      SessionDisplayStatus.completed => 'Belle journée sur les pistes',
    };
    final subtitle = switch (state.status) {
      SessionDisplayStatus.idle =>
        'Lancez l’enregistrement avant votre première descente.',
      SessionDisplayStatus.recording =>
        'Votre trace est enregistrée localement, même hors réseau.',
      SessionDisplayStatus.paused =>
        'La collecte GPS est arrêtée jusqu’à la reprise.',
      SessionDisplayStatus.completed =>
        'Votre résumé reste disponible sur cet appareil.',
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(
                    color: statusColor,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 9),
                Text(
                  state.status.name.toUpperCase(),
                  style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: statusColor,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.5,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 22),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium
                  ?.copyWith(color: Colors.white70),
            ),
            if (state.status == SessionDisplayStatus.recording ||
                state.status == SessionDisplayStatus.paused ||
                isCompleted) ...[
              const SizedBox(height: 28),
              Text(
                _formatDuration(state.activeDuration),
                style: Theme.of(context).textTheme.displaySmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
              Text(
                'TEMPS ACTIF',
                style: Theme.of(context).textTheme.labelSmall
                    ?.copyWith(color: Colors.white60, letterSpacing: 1.5),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SessionStats extends StatelessWidget {
  const _SessionStats({required this.state});

  final SessionViewState state;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _StatCard(
            icon: Icons.my_location,
            label: 'POINTS GPS',
            value: '${state.sampleCount}',
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _StatCard(
            icon: Icons.cloud_off_outlined,
            label: 'STOCKAGE',
            value: 'Hors ligne',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: snowTrackAccent, size: 20),
            const SizedBox(height: 18),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall
                  ?.copyWith(color: Colors.white60, letterSpacing: 1.1),
            ),
            const SizedBox(height: 5),
            Text(
              value,
              style: Theme.of(context).textTheme.titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ),
    );
  }
}

class _LastLocationCard extends StatelessWidget {
  const _LastLocationCard({required this.accuracyM});

  final double accuracyM;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
        child: Row(
          children: [
            const Icon(Icons.gps_fixed, color: snowTrackAccent, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Dernier point reçu',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
            Text(
              '±${accuracyM.toStringAsFixed(0)} m',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: Colors.white70,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorCard extends StatelessWidget {
  const _ErrorCard({
    required this.message,
    required this.canOpenSettings,
    required this.isBusy,
    required this.onOpenSettings,
    required this.onDismiss,
  });

  final String message;
  final bool canOpenSettings;
  final bool isBusy;
  final VoidCallback onOpenSettings;
  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFF3A2528),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.error_outline, color: Color(0xFFFFB5AA)),
                const SizedBox(width: 10),
                Expanded(child: Text(message)),
                IconButton(
                  tooltip: 'Fermer',
                  onPressed: onDismiss,
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
            if (canOpenSettings) ...[
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: isBusy ? null : onOpenSettings,
                icon: const Icon(Icons.settings_outlined),
                label: const Text('Ouvrir les réglages'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _SessionActions extends StatelessWidget {
  const _SessionActions({required this.state, required this.controller});

  final SessionViewState state;
  final SessionController controller;

  @override
  Widget build(BuildContext context) {
    if (state.status == SessionDisplayStatus.recording) {
      return Row(
        children: [
          Expanded(
            child: OutlinedButton.icon(
              onPressed: state.isBusy ? null : controller.pauseSession,
              icon: const Icon(Icons.pause),
              label: const Text('Pause'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: FilledButton.icon(
              onPressed: state.isBusy ? null : controller.finishSession,
              icon: const Icon(Icons.stop),
              label: const Text('Terminer'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFB84C50),
              ),
            ),
          ),
        ],
      );
    }

    if (state.status == SessionDisplayStatus.paused) {
      return Row(
        children: [
          Expanded(
            child: FilledButton.icon(
              onPressed: state.isBusy ? null : controller.resumeSession,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Reprendre'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: OutlinedButton.icon(
              onPressed: state.isBusy ? null : controller.finishSession,
              icon: const Icon(Icons.stop),
              label: const Text('Terminer'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(56),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return FilledButton.icon(
      onPressed: state.isBusy ? null : controller.startSession,
      icon: state.isBusy
          ? const SizedBox.square(
              dimension: 18,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.play_arrow),
      label: Text(
        state.status == SessionDisplayStatus.completed
            ? 'Nouvelle session'
            : 'Démarrer une session',
      ),
    );
  }
}

String _formatDuration(Duration duration) {
  final hours = duration.inHours.toString().padLeft(2, '0');
  final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');
  final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');
  return '$hours:$minutes:$seconds';
}
