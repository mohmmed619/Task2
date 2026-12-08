import 'package:flutter/material.dart';
import 'package:app/model/TaskModel.dart';

class TaskCard extends StatelessWidget {
  const TaskCard({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  final TaskModel task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final done = task.isCompleted;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: done ? Color(0xFF5542BE).withOpacity(0.10) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: done ? const Color(0xFFE8E4FF) : const Color(0xFFE0DDED),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onToggle,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            child: Row(
              children: [
                // AnimatedContainer(
                //   duration: const Duration(milliseconds: 200),
                //   width: 24,
                //   height: 24,
                //   decoration: BoxDecoration(
                //     color: done ? const Color(0xFF5542BE) : Colors.white,
                //     shape: BoxShape.circle,
                //     border: Border.all(
                //       color: done
                //           ? const Color(0xFF5542BE)
                //           : const Color(0xFFB8B4CC),
                //       width: 1.5,
                //     ),
                //   ),
                //   child: done
                //       ? const Icon(Icons.check, size: 16, color: Colors.white)
                //       : null,
                // ),
                Checkbox(
                  value: done,
                  activeColor: const Color(0xFF5542BE),
                  onChanged: (_) => onToggle(),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: done
                          ? const Color(0xFF858099)
                          : const Color(0xFF29263D),
                      decoration: done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: onDelete,
                  icon: const Icon(
                    Icons.delete_outline,
                    color: Color.fromARGB(255, 1, 1, 1),
                    size: 22,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
