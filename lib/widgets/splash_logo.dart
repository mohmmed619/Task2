import 'package:app/core/colors.dart';
import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key, this.size = 100});

  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF6256CC), Color(0xFF5540B8)],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A5540B8),
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Container(
          width: size * 0.48,
          height: size * 0.48,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.1),
            border: Border.all(color: AppColors.background, width: size * 0.04),
          ),
          alignment: Alignment.center,
          child: Icon(
            Icons.check_rounded,
            size: size * 0.36,
            color: AppColors.background,
          ),
        ),
      ),
    );
  }
}
