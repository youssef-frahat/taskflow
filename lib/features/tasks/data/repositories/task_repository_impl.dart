import 'package:taskflow/features/tasks/data/datasources/task_local_datasource.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/features/tasks/domain/repositories/task_repository.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this._localDataSource);

  final TaskLocalDataSource _localDataSource;

  @override
  List<Task> getTasks() => _localDataSource.getAllTasks();

  @override
  Task? getTaskById(String id) => _localDataSource.getTaskById(id);

  @override
  Future<void> addTask(Task task) => _localDataSource.saveTask(task);

  @override
  Future<void> updateTask(Task task) => _localDataSource.saveTask(task);

  @override
  Future<void> deleteTask(String id) => _localDataSource.deleteTask(id);

  @override
  Future<void> toggleCompletion(String id) async {
    final task = _localDataSource.getTaskById(id);
    if (task == null) return;
    await _localDataSource.saveTask(
      task.copyWith(isCompleted: !task.isCompleted),
    );
  }
}
