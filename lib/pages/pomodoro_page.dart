import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/pomodoro_mode.dart';
import '../models/task_item.dart';
import '../services/pomodoro_storage.dart';
import '../widgets/task_list.dart';
import '../widgets/timer_card.dart';

class PomodoroPage extends StatefulWidget {
  const PomodoroPage({super.key});

  @override
  State<PomodoroPage> createState() => _PomodoroPageState();
}

class _PomodoroPageState extends State<PomodoroPage> {
  final _storage = PomodoroStorage();
  final _taskController = TextEditingController();
  final _tasks = <TaskItem>[];

  PomodoroMode _mode = PomodoroMode.focus;
  late int _remainingSeconds;
  bool _isRunning = false;
  Timer? _timer;
  int _completedFocusCycles = 0;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = _mode.minutes * 60;
    _loadState();
  }

  Future<void> _loadState() async {
    final state = await _storage.load();
    if (!mounted) return;
    setState(() {
      _completedFocusCycles = state.completedCycles;
      _tasks
        ..clear()
        ..addAll(state.tasks);
    });
  }

  void _saveState() {
    _storage.save(completedCycles: _completedFocusCycles, tasks: _tasks);
  }

  void _startOrPause() {
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }

    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_remainingSeconds <= 1) {
        _timer?.cancel();
        setState(() {
          _remainingSeconds = 0;
          _isRunning = false;
          if (_mode == PomodoroMode.focus) {
            _completedFocusCycles++;
          }
        });
        SystemSound.play(SystemSoundType.alert);
        _saveState();
        return;
      }
      setState(() => _remainingSeconds--);
    });
  }

  void _reset() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _remainingSeconds = _mode.minutes * 60;
    });
  }

  void _changeMode(PomodoroMode mode) {
    _timer?.cancel();
    setState(() {
      _mode = mode;
      _isRunning = false;
      _remainingSeconds = mode.minutes * 60;
    });
  }

  void _addTask() {
    final title = _taskController.text.trim();
    if (title.isEmpty) return;
    setState(() {
      _tasks.add(TaskItem(title: title));
      _taskController.clear();
    });
    _saveState();
  }

  void _toggleTask(int index) {
    setState(() => _tasks[index].done = !_tasks[index].done);
    _saveState();
  }

  void _removeTask(int index) {
    setState(() => _tasks.removeAt(index));
    _saveState();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _taskController.dispose();
    super.dispose();
  }

  String get _timeText {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    final modeColor = _mode.color;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 8),
                  const Text(
                    'Pomodoro',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Ciclos de foco hoje: $_completedFocusCycles',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.65),
                    ),
                  ),
                  const SizedBox(height: 20),
                  SegmentedButton<PomodoroMode>(
                    segments: PomodoroMode.values
                        .map(
                          (mode) => ButtonSegment(
                            value: mode,
                            label: Text(mode.label),
                          ),
                        )
                        .toList(),
                    selected: {_mode},
                    onSelectionChanged: (selection) =>
                        _changeMode(selection.first),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith(
                        (states) => states.contains(WidgetState.selected)
                            ? modeColor
                            : const Color(0xFF262933),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  TimerCard(
                    mode: _mode,
                    timeText: _timeText,
                    isRunning: _isRunning,
                    onStartPause: _startOrPause,
                    onReset: _reset,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Lista de tarefas',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          key: const Key('taskInput'),
                          controller: _taskController,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _addTask(),
                          decoration: const InputDecoration(
                            hintText: 'Ex: Revisar Física',
                            filled: true,
                            fillColor: Color(0xFF22252E),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.all(
                                Radius.circular(12),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.filled(
                        key: const Key('addTaskButton'),
                        onPressed: _addTask,
                        icon: const Icon(Icons.add),
                        style: IconButton.styleFrom(
                          minimumSize: const Size(48, 48),
                          backgroundColor: modeColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TaskList(
                    tasks: _tasks,
                    accentColor: modeColor,
                    onToggle: _toggleTask,
                    onRemove: _removeTask,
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
