import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/features/tasks/data/datasources/task_local_datasource.dart';
import 'package:taskflow/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/features/tasks/domain/repositories/task_repository.dart';
import 'package:taskflow/features/tasks/domain/usecases/task_usecases.dart';
import 'package:taskflow/services/hive/hive_providers.dart';

final taskLocalDataSourceProvider = Provider<TaskLocalDataSource>((ref) {
  return TaskLocalDataSource(ref.watch(hiveServiceProvider));
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(ref.watch(taskLocalDataSourceProvider));
});

final getTasksUseCaseProvider = Provider((ref) {
  return GetTasksUseCase(ref.watch(taskRepositoryProvider));
});

final getTaskByIdUseCaseProvider = Provider((ref) {
  return GetTaskByIdUseCase(ref.watch(taskRepositoryProvider));
});

final addTaskUseCaseProvider = Provider((ref) {
  return AddTaskUseCase(ref.watch(taskRepositoryProvider));
});

final updateTaskUseCaseProvider = Provider((ref) {
  return UpdateTaskUseCase(ref.watch(taskRepositoryProvider));
});

final deleteTaskUseCaseProvider = Provider((ref) {
  return DeleteTaskUseCase(ref.watch(taskRepositoryProvider));
});

final toggleTaskCompletionUseCaseProvider = Provider((ref) {
  return ToggleTaskCompletionUseCase(ref.watch(taskRepositoryProvider));
});

enum TaskStatusFilter { all, active, completed }

class TaskFilterState {
  const TaskFilterState({
    this.searchQuery = '',
    this.statusFilter = TaskStatusFilter.all,
    this.categoryFilter,
  });

  final String searchQuery;
  final TaskStatusFilter statusFilter;
  final TaskCategory? categoryFilter;

  TaskFilterState copyWith({
    String? searchQuery,
    TaskStatusFilter? statusFilter,
    TaskCategory? categoryFilter,
    bool clearCategory = false,
  }) {
    return TaskFilterState(
      searchQuery: searchQuery ?? this.searchQuery,
      statusFilter: statusFilter ?? this.statusFilter,
      categoryFilter:
          clearCategory ? null : (categoryFilter ?? this.categoryFilter),
    );
  }
}

final taskFilterProvider =
    StateProvider<TaskFilterState>((ref) => const TaskFilterState());

final taskListProvider =
    StateNotifierProvider<TaskListNotifier, List<Task>>((ref) {
  return TaskListNotifier(ref);
});

final filteredTasksProvider = Provider<List<Task>>((ref) {
  final tasks = ref.watch(taskListProvider);
  final filter = ref.watch(taskFilterProvider);
  final query = filter.searchQuery.trim().toLowerCase();

  return tasks.where((task) {
    final matchesSearch = query.isEmpty ||
        task.title.toLowerCase().contains(query) ||
        task.description.toLowerCase().contains(query);

    final matchesStatus = switch (filter.statusFilter) {
      TaskStatusFilter.all => true,
      TaskStatusFilter.active => !task.isCompleted,
      TaskStatusFilter.completed => task.isCompleted,
    };

    final matchesCategory = filter.categoryFilter == null ||
        task.category == filter.categoryFilter;

    return matchesSearch && matchesStatus && matchesCategory;
  }).toList();
});

class TaskListNotifier extends StateNotifier<List<Task>> {
  TaskListNotifier(this._ref) : super([]) {
    _loadTasks();
  }

  final Ref _ref;

  void _loadTasks() {
    state = _ref.read(getTasksUseCaseProvider)();
  }

  Future<void> addTask(Task task) async {
    await _ref.read(addTaskUseCaseProvider)(task);
    _loadTasks();
  }

  Future<void> updateTask(Task task) async {
    await _ref.read(updateTaskUseCaseProvider)(task);
    _loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await _ref.read(deleteTaskUseCaseProvider)(id);
    _loadTasks();
  }

  Future<void> toggleCompletion(String id) async {
    await _ref.read(toggleTaskCompletionUseCaseProvider)(id);
    _loadTasks();
  }

  void refresh() => _loadTasks();
}
