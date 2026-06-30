import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/teacher/providers/teacher_profile_provider.dart';
import 'package:pantau_anak/features/teacher/providers/appointment_provider.dart';

import '../widgets/dashboard_header.dart';
import '../widgets/summary_card.dart';
import '../widgets/appointment_card.dart';
import '../widgets/quick_action_card.dart';
import '../../../shared/widgets/app_bottom_navigation.dart';

class TeacherDashboardPage extends ConsumerStatefulWidget {
  const TeacherDashboardPage({super.key});

  @override
  ConsumerState<TeacherDashboardPage> createState() =>
      _TeacherDashboardPageState();
}

class _TeacherDashboardPageState extends ConsumerState<TeacherDashboardPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final teacher = ref.read(teacherProfileProvider);

      if (teacher != null) {
        await ref
            .read(appointmentProvider.notifier)
            .loadAppointments(teacher.classId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(teacherProfileProvider);

    final appointments = ref.watch(appointmentProvider);

    final summaries = [
      {"title": "Students", "value": "20", "color": const Color(0xff1683F6)},
      {
        "title": "Arrived at Home",
        "value": "20",
        "color": const Color(0xffFFA62B),
      },
    ];

    final quickActions = [
      {"title": "Students", "icon": Icons.people, "route": "/teacher/students"},
      {"title": "Classes", "icon": Icons.school, "route": "/teacher/classes"},
      {"title": "Journals", "icon": Icons.book, "route": "/journal"},
      {
        "title": "Tracking",
        "icon": Icons.fact_check,
        "route": "/tracking-history",
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Column(
        children: [
          DashboardHeader(name: profile?.fullName ?? ''),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  "Today's Summary",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: summaries.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 1.4,
                  ),
                  itemBuilder: (context, index) {
                    final item = summaries[index];

                    return SummaryCard(
                      title: item["title"] as String,
                      value: item["value"] as String,
                      color: item["color"] as Color,
                    );
                  },
                ),

                const SizedBox(height: 30),

                const Text(
                  "Quick Actions",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    ...quickActions.map(
                      (item) => QuickActionCard(
                        title: item['title'] as String,
                        icon: item['icon'] as IconData,
                        onTap: () {
                          context.push(item['route'] as String);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Today's Appointment",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 2),

                          Text(
                            "Your Appointment for today",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xff9E9E9E),
                            ),
                          ),
                        ],
                      ),
                    ),

                    InkWell(
                      onTap: () {},

                      child: const Row(
                        children: [
                          Text(
                            "View in Appointment",
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xff1683F6),
                            ),
                          ),

                          SizedBox(width: 2),

                          Icon(
                            Icons.arrow_forward_ios,
                            size: 10,
                            color: Color(0xff1683F6),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                if (appointments.isEmpty)
                  const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20),
                      child: Text("No appointment today"),
                    ),
                  ),

                ...appointments.map(
                  (item) => AppointmentCard(
                    trackingId: item.id,
                    familyName: item.parentName,

                    time: item.latestTime,

                    status: item.formattedStatus,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 0,

        onTap: (index) {
          switch (index) {
            case 0:
              break;

            case 1:
              context.push('/journal');
              break;

            case 2:
              context.push('/qr-scanner');
              break;

            case 3:
              context.push('/tracking-history');
              break;

            case 4:
              context.push('/profile');
              break;
          }
        },
      ),
    );
  }
}
