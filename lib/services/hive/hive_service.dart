import 'package:hive_flutter/hive_flutter.dart';
import 'package:taskflow/core/constants/app_constants.dart';
import 'package:taskflow/features/tasks/data/models/task_model.dart';

class HiveService {
  HiveService._();

  static final HiveService instance = HiveService._();

  factory HiveService() => instance;

  static Future<void> init() async {
    await Hive.initFlutter();
    if (!Hive.isAdapterRegistered(TaskModelAdapter().typeId)) {
      Hive.registerAdapter(TaskModelAdapter());
    }
    await Hive.openBox<TaskModel>(AppConstants.hiveTasksBox);
    await Hive.openBox(AppConstants.hiveSettingsBox);
  }

  Box<TaskModel> get tasksBox =>
      Hive.box<TaskModel>(AppConstants.hiveTasksBox);

  Box get settingsBox => Hive.box(AppConstants.hiveSettingsBox);
}
