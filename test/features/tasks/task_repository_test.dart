import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:taskflow/core/constants/app_constants.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/features/tasks/data/datasources/task_local_datasource.dart';
import 'package:taskflow/features/tasks/data/models/task_model.dart';
import 'package:taskflow/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';
import 'package:taskflow/services/hive/hive_service.dart';

void main() {
  late Directory tempDir;
  late HiveService hiveService;
  late TaskRepositoryImpl repository;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('taskflow_test');
    Hive.init(tempDir.path);
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(TaskModelAdapter());
    }
    await Hive.openBox<TaskModel>(AppConstants.hiveTasksBox);
    await Hive.openBox(AppConstants.hiveSettingsBox);

    hiveService = HiveService();
    repository = TaskRepositoryImpl(TaskLocalDataSource(hiveService));
  });

  tearDown(() async {
    await Hive.deleteBoxFromDisk(AppConstants.hiveTasksBox);
    await Hive.deleteBoxFromDisk(AppConstants.hiveSettingsBox);
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('TaskRepository CRUD', () {
    final sampleTask = Task(
      id: 'task-1',
      title: 'Write tests',
      description: 'Cover CRUD operations',
      category: TaskCategory.study,
      isCompleted: false,
      createdAt: DateTime(2026, 6, 1),
      dueDate: DateTime(2026, 6, 10),
    );

    test('add and get tasks persists data', () async {
      await repository.addTask(sampleTask);

      final tasks = repository.getTasks();
      expect(tasks, hasLength(1));
      expect(tasks.first.title, 'Write tests');
      expect(tasks.first.category, TaskCategory.study);
    });

    test('update task modifies stored task', () async {
      await repository.addTask(sampleTask);
      await repository.updateTask(
        sampleTask.copyWith(title: 'Updated title', isCompleted: true),
      );

      final task = repository.getTaskById('task-1');
      expect(task?.title, 'Updated title');
      expect(task?.isCompleted, isTrue);
    });

    test('toggle completion flips status', () async {
      await repository.addTask(sampleTask);
      await repository.toggleCompletion('task-1');

      expect(repository.getTaskById('task-1')?.isCompleted, isTrue);
    });

    test('delete task removes it from storage', () async {
      await repository.addTask(sampleTask);
      await repository.deleteTask('task-1');

      expect(repository.getTasks(), isEmpty);
      expect(repository.getTaskById('task-1'), isNull);
    });
  });
}
