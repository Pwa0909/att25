import 'package:shared_preferences/shared_preferences.dart';

import '../models/task_item.dart';

class PomodoroStorage {
  static const _dayKey = 'pomodoro_day';
  static const _cyclesKey = 'pomodoro_cycles';
  static const _tasksKey = 'pomodoro_tasks';

  Future<PomodoroSavedState> load() async {
    final preferences = await SharedPreferences.getInstance();
    final today = DateTime.now().toIso8601String().substring(0, 10);
    final savedDay = preferences.getString(_dayKey);
    final savedCycles = preferences.getInt(_cyclesKey) ?? 0;
    final taskStrings = preferences.getStringList(_tasksKey) ?? [];

    return PomodoroSavedState(
      completedCycles: savedDay == today ? savedCycles : 0,
      tasks: taskStrings.map((value) {
        final separator = value.indexOf('|');
        return TaskItem(
          title: separator >= 0 ? value.substring(separator + 1) : value,
          done: separator >= 0 && value.substring(0, separator) == '1',
        );
      }).toList(),
    );
  }

  Future<void> save({
    required int completedCycles,
    required List<TaskItem> tasks,
  }) async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.setString(
      _dayKey,
      DateTime.now().toIso8601String().substring(0, 10),
    );
    await preferences.setInt(_cyclesKey, completedCycles);
    await preferences.setStringList(
      _tasksKey,
      tasks.map((task) => '${task.done ? '1' : '0'}|${task.title}').toList(),
    );
  }
}

class PomodoroSavedState {
  const PomodoroSavedState({
    required this.completedCycles,
    required this.tasks,
  });

  final int completedCycles;
  final List<TaskItem> tasks;
}
