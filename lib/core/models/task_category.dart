import 'package:task_app/core/utils/enums.dart';
import 'task_model.dart';


class TaskCategory {
  final String title;
  final TaskStatus status;
  final List<Task> tasks;
  bool isExpanded;

  TaskCategory({required this.title, required this.status, required this.tasks, this.isExpanded = true});
}