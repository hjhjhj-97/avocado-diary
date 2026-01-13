class Todo {
  final int? id;
  final int diaryId;
  final String task;
  final int isDone;

  Todo({
    this.id,
    required this.diaryId,
    required this.task,
    this.isDone = 0,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'diary_id': diaryId,
      'task': task,
      'is_done': isDone,
    };
  }

  factory Todo.fromMap(Map<String, dynamic> map) {
    return Todo(
      id: map['id'],
      diaryId: map['diary_id'],
      task: map['task'],
      isDone: map['is_done'],
    );
  }

  Todo copyWith({
    int? id,
    int? diaryId,
    String? task,
    int? isDone,
  }) {
    return Todo(
      id: id ?? this.id,
      diaryId: diaryId ?? this.diaryId,
      task: task ?? this.task,
      isDone: isDone ?? this.isDone,
    );
  }
}