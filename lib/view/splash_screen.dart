import 'dart:async';

import 'package:app/auth/login.dart';
import 'package:app/core/colors.dart';
import 'package:flutter/material.dart';
import 'package:app/widgets/splash_logo.dart';
import 'package:app/widgets/splash_title.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? _navigationTimer;

  @override
  void initState() {
    super.initState();
    _navigationTimer = Timer(const Duration(seconds: 2), _openHome);
  }

  void _openHome() {
    if (!mounted) {
      return;
    }
    Navigator.of(
      context,
    ).pushReplacement(MaterialPageRoute(builder: (_) => const Login()));
  }

  @override
  void dispose() {
    _navigationTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            SplashLogo(),
            SizedBox(height: 18),
            SplashTitle(title: 'Task Manager'),
          ],
        ),
      ),
    );
  }
}
