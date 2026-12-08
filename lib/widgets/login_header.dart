import 'package:app/widgets/splash_logo.dart';
import 'package:flutter/material.dart';

class LoginHeader extends StatelessWidget {
  const LoginHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SplashLogo(size: 48),
        SizedBox(height: 12),
        Text(
          'Log In',
          style: TextStyle(
            color: Color(0xFF1E1B32),
            fontSize: 36,
            height: 1.15,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'Enter your email and password to continue.',
          style: TextStyle(color: Color(0xFF77738D), fontSize: 14, height: 1.5),
        ),
      ],
    );
  }
}
