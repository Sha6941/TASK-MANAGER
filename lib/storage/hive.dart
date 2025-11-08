import 'package:hive/hive.dart';
import '../models/task_model1.dart';

class Boxes {
  static Box<TaskModel> getTasks() => Hive.box<TaskModel>('tasks');
}
