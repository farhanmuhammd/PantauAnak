import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/admin/providers/dashboard_provider.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../widgets/admin_header.dart';
import '../widgets/admin_summary_card.dart';
import '../widgets/admin_menu_card.dart';

class AdminDashboardPage extends ConsumerStatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  ConsumerState<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends ConsumerState<AdminDashboardPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(dashboardProvider.notifier).loadDashboard();
    });
  }

  Color statusColor(String status) {
    switch (status) {
      case 'waiting_pickup':
        return Colors.orange;

      case 'on_the_way':
        return Colors.blue;

      case 'arrived_home':
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  String statusLabel(String status) {
    switch (status) {
      case 'waiting_pickup':
        return 'Menunggu Dijemput';

      case 'on_the_way':
        return 'Dalam Perjalanan';

      case 'arrived_home':
        return 'Tiba Di Rumah';

      default:
        return status;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dashboard = ref.watch(dashboardProvider);

    if (dashboard == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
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
                        title: "Guru",
                        value: "24",
                        color: Colors.blue,
                        icon: Icons.school,
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: AdminSummaryCard(
                        title: "Anak",
                        value: "120",
                        color: Colors.green,
                        icon: Icons.child_care,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Quick Menu",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                // const SizedBox(height: 10),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.6,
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
                      title: "Classes",
                      icon: Icons.meeting_room,
                      onTap: () {
                        context.push('/admin/classes');
                      },
                    ),

                    AdminMenuCard(
                      title: "Tracking",
                      icon: Icons.route,
                      onTap: () {
                        context.push('/admin/tracking');
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                const Text(
                  "Recent Activities",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                Column(
                  children: dashboard.recentTrackings.map((tracking) {
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),

                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(.03),
                            blurRadius: 10,
                          ),
                        ],
                      ),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Container(
                            width: 52,
                            height: 52,

                            decoration: BoxDecoration(
                              color: statusColor(
                                tracking.status,
                              ).withOpacity(.1),

                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Icon(
                              Icons.route,
                              color: statusColor(tracking.status),
                            ),
                          ),

                          const SizedBox(width: 14),

                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Text(
                                  tracking.childName,

                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  '${statusLabel(tracking.status)} • ${tracking.parentName}',

                                  style: TextStyle(color: Colors.grey.shade600),
                                ),

                                const SizedBox(height: 8),

                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                    vertical: 4,
                                  ),

                                  decoration: BoxDecoration(
                                    color: statusColor(
                                      tracking.status,
                                    ).withOpacity(.1),

                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  child: Text(
                                    statusLabel(tracking.status),

                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,

                                      color: statusColor(tracking.status),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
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
              context.go('/profile');
              break;
          }
        },
      ),
    );
  }

  Widget activityCard({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(18),
      ),

      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,

            decoration: BoxDecoration(
              color: color.withOpacity(.1),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Icon(icon, color: color),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 4),

                Text(subtitle, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
