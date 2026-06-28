import 'package:taskflow/features/tasks/domain/entities/task.dart';

abstract class TaskRepository {
  List<Task> getTasks();
  Task? getTaskById(String id);
  Future<void> addTask(Task task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(String id);
  Future<void> toggleCompletion(String id);
}
