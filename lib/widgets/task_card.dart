import 'package:flutter/material.dart';
import '../models/task_item.dart';
import '../theme/app_palette.dart';

class TaskCard extends StatelessWidget {
  final TaskItem task;
  final AppPalette palette;
  final VoidCallback onToggle; // called when the circle is tapped
  final VoidCallback onDelete; // called when the bin is tapped

  const TaskCard({
    super.key,
    required this.task,
    required this.palette,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: p.cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.cardBorder),
      ),
      child: Row(
        children: [
          // ---------- The circle you tap to complete ----------
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                color: task.isCompleted ? p.primary : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: task.isCompleted ? p.primary : p.textMuted,
                  width: 1.5,
                ),
              ),
              child: task.isCompleted
                  ? Icon(Icons.check, size: 16, color: p.textMain)
                  : null,
            ),
          ),

          const SizedBox(width: 14),

          // ---------- Title + tag + dot ----------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: p.textMain,
                    // line through the text when completed
                    decoration: task.isCompleted
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: task.tagBg,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        task.category,
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: task.tagText,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: task.dotColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ---------- Delete ----------
          IconButton(
            icon: Icon(
              Icons.delete_outline_rounded,
              color: p.textMuted,
              size: 20,
            ),
            onPressed: onDelete,
          ),
        ],
      ),
    );
  }
}
