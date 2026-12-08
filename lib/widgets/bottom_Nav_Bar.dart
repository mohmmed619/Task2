import 'package:app/widgets/PrimaryButton%20.dart';
import 'package:flutter/material.dart';

class bottom_Nav_Bar extends StatelessWidget {
  const bottom_Nav_Bar({super.key, this.onPressed});
  final Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: PrimaryButton(
          icon: Icons.add,
          label: 'Add',
          onPressed: onPressed,
        ),
      ),
    );
  }
}
