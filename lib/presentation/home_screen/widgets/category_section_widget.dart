import 'package:flutter/material.dart';
import 'package:task_app/core/models/task_model.dart';

import 'package:task_app/core/models/task_category.dart';
import 'package:task_app/presentation/home_screen/widgets/draggable_task_card.dart';

class CategorySection extends StatelessWidget {
  final TaskCategory category;
  final VoidCallback onToggle;
  final Function(String) onDeleteTask;
  final Function(Task) onTaskDrop;

  const CategorySection({
    super.key,
    required this.category,
    required this.onToggle,
    required this.onDeleteTask,
    required this.onTaskDrop,
  });

  @override
  Widget build(BuildContext context) {
    return DragTarget<Task>(
      onWillAcceptWithDetails: (data) => true,
      onAcceptWithDetails: (task) => onTaskDrop(task.data),
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            border: isHovering
                ? Border.all(color: const Color(0xFF007D88), width: 2)
                : Border.all(color: Colors.transparent, width: 2),
          ),
          child: Column(
            children: [
              GestureDetector(
                onTap: onToggle,
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 2)),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        category.title,
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Color(0xFF333333)),
                      ),
                      Row(
                        children: [
                          Text(
                            "${category.tasks.length}",
                            style: const TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.w500),
                          ),
                          const SizedBox(width: 12),
                          Icon(
                            category.isExpanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              AnimatedCrossFade(
                firstChild: Container(),
                secondChild: Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Column(
                    children: category.tasks
                        .map((task) => DraggableTaskCard(task: task, onDelete: () => onDeleteTask(task.id)))
                        .toList(),
                  ),
                ),
                crossFadeState: category.isExpanded ? CrossFadeState.showSecond : CrossFadeState.showFirst,
                duration: const Duration(milliseconds: 300),
                sizeCurve: Curves.easeInOut,
              ),
            ],
          ),
        );
      },
    );
  }
}
