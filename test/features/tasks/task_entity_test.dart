import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';

void main() {
  group('Task entity', () {
    test('copyWith toggles completion', () {
      final task = Task(
        id: '1',
        title: 'Test',
        description: 'Desc',
        category: TaskCategory.work,
        isCompleted: false,
        createdAt: DateTime(2026, 1, 1),
      );

      final updated = task.copyWith(isCompleted: true);
      expect(updated.isCompleted, isTrue);
      expect(updated.title, task.title);
    });

    test('isOverdue returns true for past due incomplete tasks', () {
      final task = Task(
        id: '1',
        title: 'Overdue',
        description: '',
        category: TaskCategory.personal,
        isCompleted: false,
        createdAt: DateTime.now(),
        dueDate: DateTime.now().subtract(const Duration(days: 2)),
      );

      expect(task.isOverdue, isTrue);
    });

    test('isOverdue returns false for completed tasks', () {
      final task = Task(
        id: '1',
        title: 'Done',
        description: '',
        category: TaskCategory.personal,
        isCompleted: true,
        createdAt: DateTime.now(),
        dueDate: DateTime.now().subtract(const Duration(days: 2)),
      );

      expect(task.isOverdue, isFalse);
    });
  });
}
