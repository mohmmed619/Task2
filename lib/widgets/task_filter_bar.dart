import 'package:flutter/material.dart';

class TaskFilterBar extends StatelessWidget {
  const TaskFilterBar({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
  });

  final int selectedFilter;
  final ValueChanged<int> onFilterChanged;

  static const _filters = ['All', 'Pending', 'Completed'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: List.generate(_filters.length, (i) {
        final selected = selectedFilter == i;
        return Expanded(
          child: GestureDetector(
            onTap: () => onFilterChanged(i),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFE8E4FF) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: selected
                      ? const Color(0xFFE8E4FF)
                      : const Color(0xFFE0E0E0),
                ),
              ),
              child: Text(
                _filters[i],
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: selected ? const Color(0xFF5141BB) : Colors.black87,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
