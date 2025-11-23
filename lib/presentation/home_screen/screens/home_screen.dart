import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:task_app/core/models/task_category.dart';
import 'package:task_app/core/models/task_model.dart';
import 'package:task_app/core/utils/enums.dart';
import 'package:task_app/presentation/home_screen/widgets/add_task_sheet.dart';
import 'package:task_app/presentation/home_screen/widgets/category_section_widget.dart';


class TodoHomeScreen extends StatefulWidget {
  const TodoHomeScreen({super.key});

  @override
  State<TodoHomeScreen> createState() => _TodoHomeScreenState();
}

class _TodoHomeScreenState extends State<TodoHomeScreen> {
  final _todoBox = Hive.box('todoBox');

  List<Task> allTasks = [];

  Map<TaskStatus, bool> expansionState = {
    TaskStatus.todo: true,
    TaskStatus.inProgress: true,
    TaskStatus.inReview: true,
    TaskStatus.done: false,
  };

  @override
  void initState() {
    super.initState();
    _loadTasks();
  }

  void _loadTasks() {
    setState(() {
      allTasks = _todoBox.values.map((e) {
        return Task.fromMap(Map<String, dynamic>.from(e));
      }).toList();
    });
  }

  void _addTask(String title, DateTime date) {
    final newTask = Task(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      date: date,
      status: TaskStatus.todo,
    );

    // Stores task locally to Hive using ID as key
    _todoBox.put(newTask.id, newTask.toMap());

    _loadTasks();
  }

  void _deleteTask(String id) {
    _todoBox.delete(id);
    _loadTasks();
  }

  // UPDATE (Move/Edit)
  void _moveTask(Task task, TaskStatus newStatus) {
    if (task.status == newStatus) return;

    final updatedTask = task.copyWith(status: newStatus);

    _todoBox.put(updatedTask.id, updatedTask.toMap());

    setState(() {
      expansionState[newStatus] = true;
    });
    _loadTasks();
  }

  void _toggleCategory(TaskStatus status) {
    setState(() {
      expansionState[status] = !(expansionState[status] ?? false);
    });
  }

  List<TaskCategory> _buildCategories() {
    return [
      TaskCategory(
        title: "К выполнению",
        status: TaskStatus.todo,
        tasks: allTasks.where((t) => t.status == TaskStatus.todo).toList(),
        isExpanded: expansionState[TaskStatus.todo]!,
      ),
      TaskCategory(
        title: "В работе",
        status: TaskStatus.inProgress,
        tasks: allTasks.where((t) => t.status == TaskStatus.inProgress).toList(),
        isExpanded: expansionState[TaskStatus.inProgress]!,
      ),
      TaskCategory(
        title: "На проверке",
        status: TaskStatus.inReview,
        tasks: allTasks.where((t) => t.status == TaskStatus.inReview).toList(),
        isExpanded: expansionState[TaskStatus.inReview]!,
      ),
      TaskCategory(
        title: "Выполнено",
        status: TaskStatus.done,
        tasks: allTasks.where((t) => t.status == TaskStatus.done).toList(),
        isExpanded: expansionState[TaskStatus.done]!,
      ),
    ];
  }

  void _showAddTaskModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => AddTaskSheet(onAddTask: _addTask),
    );
  }

  @override
  Widget build(BuildContext context) {
    final categories = _buildCategories();

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 24.0, top: 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Todo",
                      style: TextStyle(fontSize: 22, fontWeight: FontWeight.w500, color: Color(0xFF111111)),
                    ),
                    InkWell(
                      onTap: () => _showAddTaskModal(context),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: const Color(0xFF007D88),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF007D88).withValues(alpha: 0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 28),
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.separated(
                  itemCount: categories.length,
                  separatorBuilder: (ctx, index) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    return CategorySection(
                      category: categories[index],
                      onToggle: () => _toggleCategory(categories[index].status),
                      onDeleteTask: _deleteTask,
                      onTaskDrop: (task) => _moveTask(task, categories[index].status),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}