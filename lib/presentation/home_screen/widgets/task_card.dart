import 'package:flutter/material.dart';
import 'package:task_app/core/models/task_model.dart';

class TaskCard extends StatelessWidget {
  final Task task;
  final VoidCallback onDelete;
  final bool isDragging;

  const TaskCard({super.key, required this.task, required this.onDelete, this.isDragging = false});

  void _showDeleteMenu(BuildContext context, Offset tapPosition) async {
    final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;

    await showMenu(
      context: context,
      position: RelativeRect.fromRect(tapPosition & const Size(40, 40), Offset.zero & overlay.size),
      color: Colors.white,
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      items: [
        PopupMenuItem(
          onTap: onDelete,
          height: 48,
          child: Row(
            children: const [
              Icon(Icons.delete_outline, color: Colors.black, size: 23),
              SizedBox(width: 12),
              Text(
                "Удалить",
                style: TextStyle(fontSize: 14, color: Color(0xFF111111), fontWeight: FontWeight.w400),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapUp: (TapUpDetails details) {
        if (!isDragging) {
          _showDeleteMenu(context, details.globalPosition);
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: isDragging
              ? [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 10))]
              : [BoxShadow(color: Colors.black.withValues(alpha:0.03), blurRadius: 8, offset: const Offset(0, 4))],
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.bookmark, size: 16, color: Color(0xffFF5A5A)),
                          const SizedBox(width: 6),
                          Text(
                            task.title,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.calendar_today_outlined, size: 16, color: Colors.black),
                              const SizedBox(width: 6),
                              Text(task.formattedDate, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400, color: Colors.black)),
                            ],
                          ),
                          if (task.isOverdue)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFEF5350),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                "Просрочено",
                                style: TextStyle(fontSize: 11, color: Color(0xFFFFEBEE), fontWeight: FontWeight.bold),
                              ),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
