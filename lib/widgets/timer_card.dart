import 'package:flutter/material.dart';

import '../models/pomodoro_mode.dart';

class TimerCard extends StatelessWidget {
  const TimerCard({
    super.key,
    required this.mode,
    required this.timeText,
    required this.isRunning,
    required this.onStartPause,
    required this.onReset,
  });

  final PomodoroMode mode;
  final String timeText;
  final bool isRunning;
  final VoidCallback onStartPause;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    final modeColor = mode.color;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      decoration: BoxDecoration(
        color: const Color(0xFF22252E),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: modeColor.withValues(alpha: 0.45), width: 2),
      ),
      child: Column(
        children: [
          Text(
            timeText,
            key: const Key('timerText'),
            style: const TextStyle(
              fontSize: 82,
              height: 1,
              fontWeight: FontWeight.w900,
              letterSpacing: -4,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 28),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 12,
            runSpacing: 12,
            children: [
              FilledButton.icon(
                key: const Key('startPauseButton'),
                onPressed: onStartPause,
                icon: Icon(isRunning ? Icons.pause : Icons.play_arrow),
                label: Text(isRunning ? 'Pausar' : 'Iniciar'),
                style: FilledButton.styleFrom(
                  backgroundColor: modeColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(150, 48),
                ),
              ),
              OutlinedButton.icon(
                onPressed: onReset,
                icon: const Icon(Icons.replay),
                label: const Text('Resetar'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(130, 48),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
