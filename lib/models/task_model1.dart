import 'package:hive/hive.dart';

part 'task_model1.g.dart';

@HiveType(typeId: 0)
class TaskModel extends HiveObject {
  @HiveField(0)
  String title;

  @HiveField(1)
  String description;

  @HiveField(2)
  bool isCompleted;

  var createdAt;

  TaskModel({
    required this.title,
    required this.description,
    this.isCompleted = false,
    required this.createdAt,
  });
}
