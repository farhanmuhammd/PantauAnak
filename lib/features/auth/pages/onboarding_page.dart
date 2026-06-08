import 'package:flutter/material.dart';
import '../../../shared/widgets/custom_button.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const Spacer(),

              Image.asset('assets/images/login_illustration.png', height: 280),

              const SizedBox(height: 32),

              const Text(
                "Pantau Anak",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 16),

              const Text(
                "Monitor perkembangan anak dengan mudah dan realtime.",
                textAlign: TextAlign.center,
              ),

              const Spacer(),

              CustomButton(text: "Get Started", onPressed: () {}),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }
}
