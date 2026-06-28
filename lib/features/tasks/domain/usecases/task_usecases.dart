import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/features/tasks/domain/repositories/task_repository.dart';

class GetTasksUseCase {
  GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  List<Task> call() => _repository.getTasks();
}

class GetTaskByIdUseCase {
  GetTaskByIdUseCase(this._repository);

  final TaskRepository _repository;

  Task? call(String id) => _repository.getTaskById(id);
}

class AddTaskUseCase {
  AddTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(Task task) => _repository.addTask(task);
}

class UpdateTaskUseCase {
  UpdateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(Task task) => _repository.updateTask(task);
}

class DeleteTaskUseCase {
  DeleteTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(String id) => _repository.deleteTask(id);
}

class ToggleTaskCompletionUseCase {
  ToggleTaskCompletionUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call(String id) => _repository.toggleCompletion(id);
}
