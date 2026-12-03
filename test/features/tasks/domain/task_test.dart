import 'package:flutter_test/flutter_test.dart';
import 'package:todo_app/features/tasks/domain/task.dart';

void main() {
  final defaultCreatedAt = DateTime.utc(2026, 1, 1);

  Task buildTask({
    String id = 'task-1',
    String title = 'Write tests',
    bool isCompleted = false,
    DateTime? createdAt,
  }) {
    return Task(
      id: id,
      title: title,
      isCompleted: isCompleted,
      createdAt: createdAt ?? defaultCreatedAt,
    );
  }

  group('Task', () {
    test('stores the values passed to the constructor', () {
      final createdAt = DateTime.utc(2026, 2, 3, 4, 5, 6);
      final task = Task(
        id: 'task-42',
        title: 'Buy milk',
        isCompleted: true,
        createdAt: createdAt,
      );

      expect(task.id, 'task-42');
      expect(task.title, 'Buy milk');
      expect(task.isCompleted, isTrue);
      expect(task.createdAt, createdAt);
    });

    test('is incomplete by default', () {
      expect(buildTask().isCompleted, isFalse);
    });

    test('copyWith changes only the requested fields', () {
      final original = buildTask();
      final updated = original.copyWith(
        title: 'Write better tests',
        isCompleted: true,
      );

      expect(updated.title, 'Write better tests');
      expect(updated.isCompleted, isTrue);
      expect(updated.id, original.id);
      expect(updated.createdAt, original.createdAt);
    });

    test('copyWith leaves the original task unchanged', () {
      final original = buildTask();
      original.copyWith(title: 'Changed', isCompleted: true);

      expect(original.title, 'Write tests');
      expect(original.isCompleted, isFalse);
    });

    test('copyWith without arguments produces an equal task', () {
      final original = buildTask();

      expect(original.copyWith(), equals(original));
    });

    test('copyWith can set completion back to false', () {
      final completed = buildTask(isCompleted: true);

      expect(completed.copyWith(isCompleted: false).isCompleted, isFalse);
    });

    test('toggleCompleted flips completion and preserves other fields', () {
      final original = buildTask();
      final completed = original.toggleCompleted();

      expect(completed.isCompleted, isTrue);
      expect(completed.id, original.id);
      expect(completed.title, original.title);
      expect(completed.createdAt, original.createdAt);
      expect(original.isCompleted, isFalse);
      expect(original.toggleCompleted().toggleCompleted(), equals(original));
    });

    test('tasks with identical values are equal', () {
      final first = buildTask();
      final second = buildTask();

      expect(first, equals(second));
      expect(first.hashCode, second.hashCode);
    });

    test('tasks with different ids are not equal', () {
      expect(buildTask(), isNot(equals(buildTask(id: 'task-2'))));
    });

    test('tasks with different titles are not equal', () {
      expect(buildTask(), isNot(equals(buildTask(title: 'Other'))));
    });

    test('tasks with different completion states are not equal', () {
      expect(buildTask(), isNot(equals(buildTask(isCompleted: true))));
    });

    test('tasks with different creation times are not equal', () {
      expect(
        buildTask(),
        isNot(equals(buildTask(createdAt: DateTime.utc(2026, 1, 2)))),
      );
    });

    test('is not equal to an unrelated object', () {
      expect(buildTask(), isNot(equals(Object())));
    });

    test('toString includes the identifying fields', () {
      final description = buildTask().toString();

      expect(description, contains('task-1'));
      expect(description, contains('Write tests'));
    });
  });
}
