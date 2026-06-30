import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../../auth/providers/auth_provider.dart';

import '../../teacher/providers/teacher_profile_provider.dart';
import '../../parent/providers/parent_profile_provider.dart';

import '../../../shared/widgets/app_bottom_navigation.dart';

class PersonalInfoPage extends ConsumerWidget {
  const PersonalInfoPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);

    final role = auth.user?.role;

    final teacher = ref.watch(teacherProfileProvider);

    final parent = ref.watch(parentProfileProvider);

    final fullName = role == 'admin'
        ? 'Administrator'
        : role == 'teacher'
        ? teacher?.fullName ?? ''
        : parent?.primaryParent?.fullName ?? '';

    final email = role == 'admin'
        ? auth.user?.email ?? ''
        : role == 'teacher'
        ? teacher?.email ?? ''
        : parent?.email ?? '';

    final phone = role == 'admin'
        ? '-'
        : role == 'teacher'
        ? teacher?.phone ?? ''
        : parent?.primaryParent?.phone ?? '';

    final address = role == 'admin'
        ? '-'
        : role == 'teacher'
        ? teacher?.address ?? ''
        : parent?.address ?? '';

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1683F6),

        foregroundColor: Colors.white,

        title: const Text("Personal Info"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),

        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 50,
              backgroundColor: Colors.white,

              child: Icon(
                role == 'admin' ? Icons.admin_panel_settings : Icons.person,
                size: 50,
                color: const Color(0xff1683F6),
              ),
            ),

            const SizedBox(height: 16),

            Text(
              fullName,
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 6),

            Text(email, style: const TextStyle(color: Colors.grey)),

            const SizedBox(height: 30),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(16),

                border: Border.all(color: const Color(0xffECECEC)),
              ),

              child: Column(
                children: [
                  _InfoItem(icon: Icons.person_outline, value: fullName),

                  const Divider(height: 1),

                  _InfoItem(icon: Icons.email_outlined, value: email),

                  const Divider(height: 1),

                  _InfoItem(icon: Icons.phone_outlined, value: phone),

                  const Divider(height: 1),

                  _InfoItem(icon: Icons.location_on_outlined, value: address),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: role == 'admin'
          ? AdminBottomNavigation(
              currentIndex: 4,

              onTap: (index) {
                switch (index) {
                  case 0:
                    context.go('/admin-dashboard');
                    break;

                  case 1:
                    context.go('/admin/teachers');
                    break;

                  case 2:
                    context.go('/admin/children');
                    break;

                  case 3:
                    context.go('/admin/tracking');
                    break;

                  case 4:
                    context.go('/profile');
                    break;
                }
              },
            )
          : AppBottomNavigation(
              currentIndex: 4,

              onTap: (index) {
                switch (index) {
                  case 0:
                    if (role == 'teacher') {
                      context.go('/teacher-dashboard');
                    }

                    if (role == 'user') {
                      context.go('/parent-dashboard');
                    }
                    break;

                  case 1:
                    context.go('/journal');
                    break;

                  case 2:
                    context.go('/qr-scanner');
                    break;

                  case 3:
                    context.go('/tracking-history');
                    break;

                  case 4:
                    context.go('/profile');
                    break;
                }
              },
            ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String value;

  const _InfoItem({required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),

      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,

            decoration: BoxDecoration(
              color: const Color(0xffF5F5F5),

              shape: BoxShape.circle,
            ),

            child: Icon(icon, color: Colors.grey),
          ),

          const SizedBox(width: 14),

          Expanded(child: Text(value, style: const TextStyle(fontSize: 15))),
        ],
      ),
    );
  }
}
