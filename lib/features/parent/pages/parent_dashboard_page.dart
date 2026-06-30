import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/auth/providers/auth_provider.dart';
import 'package:pantau_anak/features/journal/providers/journal_provider.dart';
import 'package:pantau_anak/features/journal/widgets/journal_card.dart';

import '../providers/parent_profile_provider.dart';
import '../providers/parent_appointment_provider.dart';

import '../../teacher/widgets/dashboard_header.dart';
import '../../teacher/widgets/appointment_card.dart';

import '../../../shared/widgets/app_bottom_navigation.dart';

class ParentDashboardPage extends ConsumerStatefulWidget {
  const ParentDashboardPage({super.key});

  @override
  ConsumerState<ParentDashboardPage> createState() =>
      _ParentDashboardPageState();
}

class _ParentDashboardPageState extends ConsumerState<ParentDashboardPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final parent = ref.read(parentProfileProvider);

      if (parent != null) {
        await ref
            .read(parentAppointmentProvider.notifier)
            .loadAppointments(parent.id);
      }

      await ref.read(journalProvider.notifier).loadJournals();
    });
  }

  @override
  Widget build(BuildContext context) {
    final profile = ref.watch(parentProfileProvider);
    final journals = ref.watch(journalProvider);

    final appointments = ref.watch(parentAppointmentProvider);

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Column(
        children: [
          DashboardHeader(name: profile?.primaryParent?.fullName ?? ''),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                Container(
                  width: double.infinity,

                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xff6AA7FF),

                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),

                        child: Image.asset(
                          'assets/images/child_status.png',
                          width: 110,
                          height: 110,
                          fit: BoxFit.cover,
                        ),
                      ),

                      const SizedBox(width: 16),

                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            Text(
                              "Your child is currently at school.",
                              style: TextStyle(
                                color: Colors.white,

                                fontSize: 24,

                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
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
                            "View in kid's tracker",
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
                      child: Text('No appointment today'),
                    ),
                  ),

                ...appointments.map(
                  (item) => AppointmentCard(
                    trackingId: item.id,
                    familyName: item.childName,
                    time: item.latestTime,
                    status: item.formattedStatus,
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Text(
                            "Latest Journals",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          SizedBox(height: 2),

                          Text(
                            "Recent activities from school",
                            style: TextStyle(
                              fontSize: 11,
                              color: Color(0xff9E9E9E),
                            ),
                          ),
                        ],
                      ),
                    ),

                    InkWell(
                      onTap: () {
                        context.push('/journal');
                      },

                      child: const Row(
                        children: [
                          Text(
                            "See All",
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

                if (journals.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Center(child: Text('Belum ada jurnal')),
                  ),

                ...journals
                    .take(3)
                    .map((journal) => JournalCard(journal: journal)),
              ],
            ),
          ),
        ],
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 0,

        onTap: (index) {
          final auth = ref.watch(authProvider);

          final role = auth.user?.role;
          switch (index) {
            case 0:
              if (role == 'teacher') {
                context.go('/teacher-dashboard');
              }

              if (role == 'user') {
                context.go('/parent-dashboard');
              }

            case 1:
              context.push('/journal');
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
