import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../providers/tracking_detail_provider.dart';
import '../providers/tracking_provider.dart';

import '../services/tracking_service.dart';

import '../widgets/tracking_timeline_item.dart';
import '../widgets/delete_tracking_dialog.dart';

class TrackingDetailPageAdmin extends ConsumerStatefulWidget {
  final String trackingId;

  const TrackingDetailPageAdmin({super.key, required this.trackingId});

  @override
  ConsumerState<TrackingDetailPageAdmin> createState() =>
      _TrackingDetailPageAdminState();
}

class _TrackingDetailPageAdminState
    extends ConsumerState<TrackingDetailPageAdmin> {
  final service = TrackingService();

  bool deleting = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(trackingDetailProvider.notifier).loadTracking(widget.trackingId);
    });
  }

  Future<void> deleteTracking() async {
    if (deleting) return;

    setState(() {
      deleting = true;
    });

    try {
      await service.deleteTracking(widget.trackingId);

      await ref.read(trackingProvider.notifier).loadTrackings();

      if (!mounted) return;

      context.pop();

      context.pop();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Tracking berhasil dihapus')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          deleting = false;
        });
      }
    }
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

  Widget infoCard({required String label, required String value}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Text(label, style: const TextStyle(color: Colors.grey)),

          const SizedBox(height: 4),

          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tracking = ref.watch(trackingDetailProvider);

    if (tracking == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Column(
        children: [
          Container(
            width: double.infinity,

            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 20,
              left: 20,
              right: 20,
              bottom: 30,
            ),

            decoration: const BoxDecoration(
              color: Color(0xff1683F6),

              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),

            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () {
                        context.pop();
                      },

                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                    ),

                    const Expanded(
                      child: Text(
                        'Detail Tracking',

                        style: TextStyle(
                          color: Colors.white,

                          fontSize: 22,

                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                const CircleAvatar(
                  radius: 42,

                  backgroundColor: Colors.white,

                  child: Icon(
                    Icons.child_care,
                    color: Color(0xff1683F6),
                    size: 40,
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  tracking.childName,

                  style: const TextStyle(
                    color: Colors.white,

                    fontSize: 20,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  'Kelas ${tracking.className}',

                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  'Informasi Anak',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                infoCard(label: 'Nama Anak', value: tracking.childName),

                infoCard(label: 'Kelas', value: tracking.className),

                const SizedBox(height: 24),

                const Text(
                  'Informasi Orang Tua',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                infoCard(label: 'Nama Orang Tua', value: tracking.parentName),

                infoCard(label: 'Nomor Telepon', value: tracking.parentPhone),

                const SizedBox(height: 24),

                const Text(
                  'Status Saat Ini',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: statusColor(tracking.status).withOpacity(.1),

                    borderRadius: BorderRadius.circular(16),
                  ),

                  child: Row(
                    children: [
                      Icon(
                        Icons.circle,
                        size: 14,
                        color: statusColor(tracking.status),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        statusLabel(tracking.status),

                        style: TextStyle(
                          fontWeight: FontWeight.bold,

                          color: statusColor(tracking.status),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                const Text(
                  'Riwayat Tracking',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 16),

                ...tracking.histories.map(
                  (item) => TrackingTimelineItem(item: item),
                ),

                const SizedBox(height: 20),

                SizedBox(
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,

                        builder: (_) {
                          return DeleteTrackingDialog(
                            onConfirm: () async {
                              Navigator.pop(context);

                              await deleteTracking();
                            },
                          );
                        },
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      foregroundColor: Colors.white,
                    ),

                    child: deleting
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Hapus Tracking'),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
