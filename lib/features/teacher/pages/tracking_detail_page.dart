import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/auth/providers/auth_provider.dart';
import 'package:pantau_anak/features/teacher/providers/tracking_action_provider.dart';
import 'package:pantau_anak/features/teacher/widgets/tracking_timeline_item.dart';
import 'package:pantau_anak/shared/widgets/app_bottom_navigation.dart';
import 'package:pantau_anak/shared/widgets/confirm_bottom_sheet.dart';

import '../providers/tracking_detail_provider.dart';

class TrackingDetailPage extends ConsumerStatefulWidget {
  final String trackId;

  const TrackingDetailPage({super.key, required this.trackId});

  @override
  ConsumerState<TrackingDetailPage> createState() => _TrackingDetailPageState();
}

class _TrackingDetailPageState extends ConsumerState<TrackingDetailPage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref
          .read(trackingDetailProvider.notifier)
          .loadDetail(widget.trackId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final tracking = ref.watch(trackingDetailProvider);

    if (tracking == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final auth = ref.watch(authProvider);

    final role = auth.user?.role;

    final canConfirm = role == 'user' && tracking.status == 'on_the_way';

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1E88E5),

        foregroundColor: Colors.white,

        title: const Text("Track Details"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 190,

              child: Image.asset(
                "assets/images/tracking.png",
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -20),

              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),

                child: Column(
                  children: [
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,

                                  children: [
                                    Text(
                                      tracking.childName,
                                      style: const TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    const SizedBox(height: 4),

                                    Text(
                                      "Orang Tua : ${tracking.parentName}",
                                      style: const TextStyle(
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              ElevatedButton.icon(
                                onPressed: () {},

                                icon: const Icon(Icons.support_agent, size: 16),

                                label: const Text(
                                  "Support",
                                  style: TextStyle(fontSize: 12),
                                ),

                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff1E88E5),

                                  foregroundColor: Colors.white,

                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),

                                  minimumSize: Size.zero,

                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 20),

                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(16),

                            decoration: BoxDecoration(
                              color: const Color(0xffF8F8F8),
                              borderRadius: BorderRadius.circular(16),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                const Text(
                                  "Current Status",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 12,
                                  ),
                                ),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    Container(
                                      width: 12,
                                      height: 12,

                                      decoration: const BoxDecoration(
                                        color: Color(0xff14B866),
                                        shape: BoxShape.circle,
                                      ),
                                    ),

                                    const SizedBox(width: 10),

                                    Text(
                                      tracking.formattedLatestStatus,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 20),

                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(16),

                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                      ),

                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,

                        children: [
                          const Text(
                            "Status",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          const SizedBox(height: 16),

                          Container(
                            width: double.infinity,

                            decoration: BoxDecoration(
                              color: const Color(0xffF8F8F8),

                              borderRadius: BorderRadius.circular(12),

                              border: Border.all(
                                color: const Color(0xffE5E5E5),
                              ),
                            ),

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,

                              children: [
                                Container(
                                  width: double.infinity,

                                  padding: const EdgeInsets.all(16),

                                  decoration: const BoxDecoration(
                                    border: Border(
                                      bottom: BorderSide(
                                        color: Color(0xffE5E5E5),
                                      ),
                                    ),
                                  ),

                                  child: const Text(
                                    "Check your kids status in realtime!",
                                    style: TextStyle(
                                      fontSize: 13,
                                      color: Color(0xff555555),
                                    ),
                                  ),
                                ),

                                Padding(
                                  padding: const EdgeInsets.all(16),

                                  child: Column(
                                    children: [
                                      ...tracking.statusHistory
                                          .asMap()
                                          .entries
                                          .map((entry) {
                                            final index = entry.key;

                                            final item = entry.value;

                                            final lastIndex =
                                                tracking.statusHistory.length -
                                                1;

                                            return TrackingTimelineItem(
                                              active: index == lastIndex,

                                              completed: index < lastIndex,

                                              isLast: index == lastIndex,

                                              status: item.formattedStatus,

                                              time: item.formattedTime,
                                            );
                                          }),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    if (canConfirm)
                      SizedBox(
                        width: double.infinity,

                        height: 52,

                        child: ElevatedButton(
                          onPressed: () {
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
                                  title: "Confirm Arrival",

                                  description:
                                      "Are you sure your child has arrived home safely?",

                                  confirmText: "Confirm",

                                  confirmColor: const Color(0xff1683F6),

                                  icon: Icons.check_circle_outline,

                                  onConfirm: () async {
                                    Navigator.pop(context);

                                    try {
                                      await ref
                                          .read(trackingActionProvider)
                                          .arrived(tracking.parentProfileId);

                                      if (!context.mounted) return;

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        const SnackBar(
                                          content: Text('Successfully arrived'),
                                        ),
                                      );

                                      await ref
                                          .read(trackingDetailProvider.notifier)
                                          .loadDetail(tracking.id);
                                    } catch (e) {
                                      String message = 'Failed to confirm';

                                      if (e is DioException) {
                                        message =
                                            e.response?.data['message']
                                                ?.toString() ??
                                            message;
                                      }

                                      if (!context.mounted) return;

                                      ScaffoldMessenger.of(
                                        context,
                                      ).showSnackBar(
                                        SnackBar(content: Text(message)),
                                      );
                                    }
                                  },
                                );
                              },
                            );
                          },

                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff1E88E5),
                            foregroundColor: Colors.white,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(40),
                            ),
                          ),

                          child: const Text("Confirm"),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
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
