import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/teacher_profile_provider.dart';
import '../providers/tracking_history_provider.dart';
import '../widgets/tracking_history_card.dart';
import '../../parent/providers/parent_profile_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../../shared/widgets/app_bottom_navigation.dart';

class TrackingHistoryPage extends ConsumerStatefulWidget {
  const TrackingHistoryPage({super.key});

  @override
  ConsumerState<TrackingHistoryPage> createState() =>
      _TrackingHistoryPageState();
}

class _TrackingHistoryPageState extends ConsumerState<TrackingHistoryPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final auth = ref.read(authProvider);

      final role = auth.user?.role;

      if (role == 'teacher') {
        final teacher = ref.read(teacherProfileProvider);

        if (teacher != null) {
          await ref
              .read(trackingHistoryProvider.notifier)
              .loadHistory(classId: teacher.classId);
        }
      }

      if (role == 'user') {
        final parent = ref.read(parentProfileProvider);

        if (parent != null) {
          await ref
              .read(trackingHistoryProvider.notifier)
              .loadHistory(parentProfileId: parent.id);
        }
      }
    });
  }

  Future<void> _refresh() async {
    final auth = ref.read(authProvider);

    final role = auth.user?.role;

    if (role == 'teacher') {
      final teacher = ref.read(teacherProfileProvider);

      if (teacher != null) {
        await ref
            .read(trackingHistoryProvider.notifier)
            .loadHistory(classId: teacher.classId);
      }
    }

    if (role == 'user') {
      final parent = ref.read(parentProfileProvider);

      if (parent != null) {
        await ref
            .read(trackingHistoryProvider.notifier)
            .loadHistory(parentProfileId: parent.id);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final histories = ref.watch(trackingHistoryProvider);

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1683F6),

        foregroundColor: Colors.white,

        elevation: 0,

        title: const Text("Track History"),
      ),

      body: RefreshIndicator(
        onRefresh: _refresh,

        child: histories.isEmpty
            ? ListView(
                physics: const AlwaysScrollableScrollPhysics(),

                children: const [
                  SizedBox(height: 250),

                  Center(child: Text("No tracking history found")),
                ],
              )
            : ListView.builder(
                physics: const AlwaysScrollableScrollPhysics(),

                padding: const EdgeInsets.all(16),

                itemCount: histories.length,

                itemBuilder: (context, index) {
                  final item = histories[index];

                  return TrackingHistoryCard(
                    trackId: item.id,

                    childName: item.childName,

                    parentName: item.parentName,

                    status: item.formattedLatestStatus,

                    date: item.formattedLatestTime,
                  );
                },
              ),
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 2,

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
