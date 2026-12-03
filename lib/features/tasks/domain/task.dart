final class Task {
  const Task({
    required this.id,
    required this.title,
    this.isCompleted = false,
    required this.createdAt,
  });

  final String id;
  final String title;
  final bool isCompleted;

  final DateTime createdAt;

  Task copyWith({String? title, bool? isCompleted}) {
    return Task(
      id: id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt,
    );
  }

  Task toggleCompleted() => copyWith(isCompleted: !isCompleted);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is Task &&
        other.id == id &&
        other.title == title &&
        other.isCompleted == isCompleted &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode => Object.hash(id, title, isCompleted, createdAt);

  @override
  String toString() {
    return 'Task(id: $id, title: $title, '
        'isCompleted: $isCompleted, createdAt: $createdAt)';
  }
}