import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/auth/providers/auth_provider.dart';
import 'package:pantau_anak/features/parent/providers/parent_profile_provider.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';
import 'package:pantau_anak/shared/widgets/confirm_bottom_sheet.dart';

import '../../teacher/providers/teacher_profile_provider.dart';

import '../widgets/profile_menu_item.dart';

import '../../../shared/widgets/app_bottom_navigation.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teacherProfile = ref.watch(teacherProfileProvider);

    final parentProfile = ref.watch(parentProfileProvider);

    final auth = ref.watch(authProvider);

    final role = auth.user?.role;

    final fullName = role == 'admin'
        ? 'Administrator'
        : role == 'teacher'
        ? teacherProfile?.fullName ?? ''
        : parentProfile?.primaryParent?.fullName ?? '';

    final email = role == 'admin'
        ? auth.user?.email ?? ''
        : role == 'teacher'
        ? teacherProfile?.email ?? ''
        : parentProfile?.email ?? '';

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Column(
        children: [
          Container(
            width: double.infinity,
            height: 210,

            decoration: const BoxDecoration(color: Color(0xff1683F6)),

            child: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    right: 20,
                    top: 10,

                    child: IconButton(
                      onPressed: () {},

                      icon: const Icon(
                        Icons.edit_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),

                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,

                      children: [
                        const CircleAvatar(
                          radius: 34,

                          backgroundImage: AssetImage(
                            'assets/images/default-avatar.jpg',
                          ),
                        ),

                        const SizedBox(height: 12),

                        Text(
                          fullName,
                          style: const TextStyle(
                            color: Colors.white,

                            fontSize: 22,

                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          email,
                          style: const TextStyle(color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  "Settings",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                ProfileMenuItem(
                  icon: Icons.person_outline,
                  title: "Personal Info",
                  onTap: () {
                    context.push('/personal-info');
                  },
                ),

                if (role == "user")
                  ProfileMenuItem(
                    icon: Icons.qr_code,
                    title: "Barcode",
                    onTap: () {
                      context.push('/barcode');
                    },
                  ),

                ProfileMenuItem(
                  icon: Icons.lock_outline,
                  title: "Change Password",
                  onTap: () {},
                ),

                ProfileMenuItem(
                  icon: Icons.logout,
                  title: "Logout",
                  onTap: () {
                    showModalBottomSheet(
                      context: context,

                      backgroundColor: Colors.white,

                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.vertical(
                          top: Radius.circular(24),
                        ),
                      ),

                      builder: (_) {
                        return ConfirmBottomSheet(
                          title: "Logout",

                          description:
                              "Are you sure you want to logout from your account?",

                          confirmText: "Logout",

                          confirmColor: Colors.red,

                          icon: Icons.logout_rounded,

                          onConfirm: () async {
                            Navigator.pop(context);

                            await ref.read(authProvider.notifier).logout();

                            if (!context.mounted) return;

                            context.go('/login');
                          },
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 24),

                const Text(
                  "Others",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                ProfileMenuItem(
                  icon: Icons.help_outline,
                  title: "Help Center",
                  onTap: () {},
                ),

                ProfileMenuItem(
                  icon: Icons.privacy_tip_outlined,
                  title: "Privacy & Policy",
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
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
