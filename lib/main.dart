import 'package:flutter/material.dart';
import 'onboarding_screen.dart';

void main() {
  runApp(const Islamiapp());
}

class Islamiapp extends StatelessWidget {
  const Islamiapp({super.key});
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: OnboardingScreen(),
    );
  }
}
