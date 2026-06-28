import 'package:hive/hive.dart';
import 'package:taskflow/core/constants/category_constants.dart';
import 'package:taskflow/features/tasks/domain/entities/task.dart';

class TaskModel extends HiveObject {
  TaskModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.isCompleted,
    required this.createdAt,
    this.dueDate,
  });

  String id;
  String title;
  String description;
  String category;
  bool isCompleted;
  DateTime createdAt;
  DateTime? dueDate;

  Task toEntity() {
    return Task(
      id: id,
      title: title,
      description: description,
      category: TaskCategory.fromString(category),
      isCompleted: isCompleted,
      createdAt: createdAt,
      dueDate: dueDate,
    );
  }

  factory TaskModel.fromEntity(Task task) {
    return TaskModel(
      id: task.id,
      title: task.title,
      description: task.description,
      category: task.category.name,
      isCompleted: task.isCompleted,
      createdAt: task.createdAt,
      dueDate: task.dueDate,
    );
  }

  void updateFromEntity(Task task) {
    title = task.title;
    description = task.description;
    category = task.category.name;
    isCompleted = task.isCompleted;
    dueDate = task.dueDate;
  }
}

class TaskModelAdapter extends TypeAdapter<TaskModel> {
  @override
  final int typeId = 0;

  @override
  TaskModel read(BinaryReader reader) {
    final numOfFields = reader.readByte();
    final fields = <int, dynamic>{
      for (var i = 0; i < numOfFields; i++) reader.readByte(): reader.read(),
    };
    return TaskModel(
      id: fields[0] as String,
      title: fields[1] as String,
      description: fields[2] as String,
      category: fields[3] as String,
      isCompleted: fields[4] as bool,
      createdAt: DateTime.parse(fields[5] as String),
      dueDate: fields[6] != null ? DateTime.parse(fields[6] as String) : null,
    );
  }

  @override
  void write(BinaryWriter writer, TaskModel obj) {
    writer
      ..writeByte(7)
      ..writeByte(0)
      ..write(obj.id)
      ..writeByte(1)
      ..write(obj.title)
      ..writeByte(2)
      ..write(obj.description)
      ..writeByte(3)
      ..write(obj.category)
      ..writeByte(4)
      ..write(obj.isCompleted)
      ..writeByte(5)
      ..write(obj.createdAt.toIso8601String())
      ..writeByte(6)
      ..write(obj.dueDate?.toIso8601String());
  }
}
