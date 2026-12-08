import 'package:flutter/material.dart';

class TaskProgressBar extends StatelessWidget {
  const TaskProgressBar({super.key, required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      borderRadius: const BorderRadius.all(Radius.circular(5)),
      minHeight: 6,
      value: value,
      backgroundColor: const Color(0xFFE0DDED),
      color: const Color(0xFF5141BB),
    );
  }
}

