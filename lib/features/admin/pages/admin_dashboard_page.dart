import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../widgets/admin_header.dart';
import '../widgets/admin_summary_card.dart';
import '../widgets/admin_menu_card.dart';

class AdminDashboardPage extends StatelessWidget {
  const AdminDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Column(
        children: [
          const AdminHeader(name: "Administrator"),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  "Summary",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Expanded(
                      child: AdminSummaryCard(
                        title: "Teachers",
                        value: "24",
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: AdminSummaryCard(
                        title: "Students",
                        value: "120",
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: AdminSummaryCard(
                        title: "Parents",
                        value: "120",
                        color: Colors.orange,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: AdminSummaryCard(
                        title: "Tracking",
                        value: "15",
                        color: Colors.red,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Quick Menu",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,

                  children: [
                    AdminMenuCard(
                      title: "Teachers",
                      icon: Icons.school,
                      onTap: () {
                        context.push('/admin/teachers');
                      },
                    ),

                    AdminMenuCard(
                      title: "Students",
                      icon: Icons.child_care,
                      onTap: () {
                        context.push('/admin/children');
                      },
                    ),

                    AdminMenuCard(
                      title: "Tracking",
                      icon: Icons.route,
                      onTap: () {},
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Recent Activities",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: const Column(
                    children: [
                      ListTile(
                        leading: CircleAvatar(child: Icon(Icons.check)),
                        title: Text("Rina Kartika"),
                        subtitle: Text("Arrived Home"),
                      ),

                      Divider(),

                      ListTile(
                        leading: CircleAvatar(child: Icon(Icons.person)),
                        title: Text("Teacher Added"),
                        subtitle: Text("Budi Santoso"),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: AdminBottomNavigation(
        currentIndex: 0,

        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/admin/dashboard');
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
              context.go('/admin/profile');
              break;
          }
        },
      ),
    );
  }
}
