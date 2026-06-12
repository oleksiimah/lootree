import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Initial screen displayed while the app loads or authenticates.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  Future<void> _navigateToHome() async {
    // Simulate initialization delay
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      context.go('/catalog');
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
