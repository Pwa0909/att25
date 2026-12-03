class TaskItem {
  TaskItem({required this.title, this.done = false});

  final String title;
  bool done;

  Map<String, Object> toJson() => {'title': title, 'done': done};

  factory TaskItem.fromJson(Map<String, dynamic> json) {
    return TaskItem(title: json['title'] as String, done: json['done'] as bool);
  }
}
