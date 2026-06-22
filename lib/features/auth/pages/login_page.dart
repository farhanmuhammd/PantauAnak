import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/parent/providers/parent_profile_provider.dart';

import '../../../shared/widgets/custom_button.dart';
import '../../../shared/widgets/custom_input.dart';
import '../../../shared/widgets/custom_password_input.dart';
import '../providers/auth_provider.dart';
import '../../teacher/providers/teacher_profile_provider.dart';

class LoginPage extends ConsumerStatefulWidget {
  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool isAgree = false;

  @override
  Widget build(BuildContext context) {
    final auth = ref.watch(authProvider);
    return Scaffold(
      backgroundColor: const Color(0xffF8F8F8),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 30),

              const Center(
                child: Text(
                  "PantauAnak",
                  style: TextStyle(
                    color: Color(0xff1E88E5),
                    fontSize: 45,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),

              const SizedBox(height: 7),

              const Center(
                child: Text(
                  "Sign in to your account",
                  style: TextStyle(
                    fontSize: 18,
                    color: Color(0xff1E88E5),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              Center(
                child: Image.asset(
                  'assets/images/login_illustration.png',
                  width: 300,
                  fit: BoxFit.contain,
                ),
              ),

              const SizedBox(height: 30),

              CustomInput(
                label: "Username",
                controller: usernameController,
                hint: "Enter your username",
              ),

              const SizedBox(height: 24),

              CustomPasswordInput(
                label: "Password",
                controller: passwordController,
                hint: "Enter your password",
              ),

              const SizedBox(height: 10),

              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  child: const Text(
                    "Forgot password?",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              CustomButton(
                text: "Sign in",
                variant: ButtonVariant.primary,

                loading: auth.isLoading,

                onPressed: () async {
                  await ref
                      .read(authProvider.notifier)
                      .login(
                        username: usernameController.text,
                        password: passwordController.text,
                      );

                  final auth = ref.read(authProvider);

                  if (auth.user?.role == 'teacher') {
                    await ref
                        .read(teacherProfileProvider.notifier)
                        .loadProfile();

                    if (context.mounted) {
                      context.go('/teacher-dashboard');
                    }
                  }

                  if (auth.user?.role == 'user') {
                    await ref
                        .read(parentProfileProvider.notifier)
                        .loadProfile();
                    if (context.mounted) {
                      context.go('/parent-dashboard');
                    }
                  }

                  if (auth.user?.role == 'admin') {
                    if (context.mounted) {
                      context.go('/admin-dashboard');
                    }
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
