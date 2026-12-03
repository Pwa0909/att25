import 'package:flutter/material.dart';

import '../models/task_item.dart';

class TaskList extends StatelessWidget {
  const TaskList({
    super.key,
    required this.tasks,
    required this.accentColor,
    required this.onToggle,
    required this.onRemove,
  });

  final List<TaskItem> tasks;
  final Color accentColor;
  final ValueChanged<int> onToggle;
  final ValueChanged<int> onRemove;

  @override
  Widget build(BuildContext context) {
    if (tasks.isEmpty) {
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: 20),
        child: Text(
          'Nenhuma tarefa adicionada.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54),
        ),
      );
    }

    return Column(
      children: List.generate(tasks.length, (index) {
        final task = tasks[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 8),
          color: const Color(0xFF22252E),
          child: ListTile(
            leading: Checkbox(
              value: task.done,
              activeColor: accentColor,
              onChanged: (_) => onToggle(index),
            ),
            title: Text(
              task.title,
              style: TextStyle(
                decoration: task.done ? TextDecoration.lineThrough : null,
                color: task.done ? Colors.white54 : Colors.white,
              ),
            ),
            trailing: IconButton(
              tooltip: 'Excluir tarefa',
              onPressed: () => onRemove(index),
              icon: const Icon(Icons.delete_outline),
            ),
          ),
        );
      }),
    );
  }
}
