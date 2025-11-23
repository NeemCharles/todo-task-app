import 'package:flutter/material.dart';
import 'package:task_app/core/models/task_model.dart';
import 'package:task_app/presentation/home_screen/widgets/task_card.dart';

class DraggableTaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;

  const DraggableTaskCard({super.key, required this.task, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<Task>(
      data: task,
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: MediaQuery.of(context).size.width - 40,
          child: Opacity(
            opacity: 0.9,
            child: TaskCard(task: task, onDelete: onDelete, isDragging: true),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: TaskCard(task: task, onDelete: onDelete),
      ),
      child: TaskCard(task: task, onDelete: onDelete),
    );
  }
}


