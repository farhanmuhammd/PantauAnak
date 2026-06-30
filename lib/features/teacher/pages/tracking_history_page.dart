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
  DateTime? selectedDate;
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

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final histories = ref.watch(trackingHistoryProvider);

    final filteredHistories = selectedDate == null
        ? histories
        : histories.where((item) {
            final date = item.latestStatus.timestamp;

            return date.year == selectedDate!.year &&
                date.month == selectedDate!.month &&
                date.day == selectedDate!.day;
          }).toList();

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1683F6),

        foregroundColor: Colors.white,

        elevation: 0,

        title: const Text("Track History"),
      ),

      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: _pickDate,
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_month),
                          const SizedBox(width: 10),

                          Expanded(
                            child: Text(
                              selectedDate == null
                                  ? 'Filter by date'
                                  : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                if (selectedDate != null) ...[
                  const SizedBox(width: 12),

                  IconButton(
                    onPressed: () {
                      setState(() {
                        selectedDate = null;
                      });
                    },
                    icon: const Icon(Icons.close),
                  ),
                ],
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: filteredHistories.isEmpty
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
                      itemCount: filteredHistories.length,
                      itemBuilder: (context, index) {
                        final item = filteredHistories[index];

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
          ),
        ],
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 3,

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
