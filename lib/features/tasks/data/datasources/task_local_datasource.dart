import 'package:taskflow/features/tasks/data/models/task_model.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/services/hive/hive_service.dart';

class TaskLocalDataSource {
  TaskLocalDataSource(this._hiveService);

  final HiveService _hiveService;

  List<Task> getAllTasks() {
    return _hiveService.tasksBox.values
        .map((model) => model.toEntity())
        .toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }

  Task? getTaskById(String id) {
    final model = _hiveService.tasksBox.get(id);
    return model?.toEntity();
  }

  Future<void> saveTask(Task task) async {
    final model = TaskModel.fromEntity(task);
    await _hiveService.tasksBox.put(task.id, model);
  }

  Future<void> deleteTask(String id) async {
    await _hiveService.tasksBox.delete(id);
  }

  Future<void> clearAll() async {
    await _hiveService.tasksBox.clear();
  }
}
