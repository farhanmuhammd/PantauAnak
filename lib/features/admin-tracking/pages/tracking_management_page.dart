import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../providers/tracking_provider.dart';

import '../widgets/tracking_card.dart';

class TrackingManagementPage extends ConsumerStatefulWidget {
  const TrackingManagementPage({super.key});

  @override
  ConsumerState<TrackingManagementPage> createState() =>
      _TrackingManagementPageState();
}

class _TrackingManagementPageState
    extends ConsumerState<TrackingManagementPage> {
  final searchController = TextEditingController();

  String query = '';

  String selectedStatus = 'all';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(trackingProvider.notifier).loadTrackings();
    });
  }

  @override
  Widget build(BuildContext context) {
    final trackings = ref.watch(trackingProvider);

    final filtered = trackings.where((item) {
      final searchMatch =
          item.childName.toLowerCase().contains(query.toLowerCase()) ||
          item.parentName.toLowerCase().contains(query.toLowerCase());

      final statusMatch = selectedStatus == 'all'
          ? true
          : item.status == selectedStatus;

      return searchMatch && statusMatch;
    }).toList();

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

            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  'Monitoring Tracking',

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  'Pantau seluruh aktivitas penjemputan',

                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref.read(trackingProvider.notifier).loadTrackings();
              },

              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Column(
                      children: [
                        const Text(
                          'Total Tracking',
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          trackings.length.toString(),

                          style: const TextStyle(
                            fontSize: 32,

                            fontWeight: FontWeight.bold,

                            color: Color(0xff1683F6),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  TextField(
                    controller: searchController,

                    onChanged: (value) {
                      setState(() {
                        query = value;
                      });
                    },

                    decoration: InputDecoration(
                      hintText: 'Cari Anak / Orang Tua',

                      prefixIcon: const Icon(Icons.search),

                      filled: true,

                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,

                    child: Row(
                      children: [
                        buildFilterButton(
                          value: 'all',
                          label: 'Semua',
                          icon: Icons.apps,
                        ),

                        buildFilterButton(
                          value: 'waiting_pickup',
                          label: 'Menunggu',
                          icon: Icons.schedule,
                        ),

                        buildFilterButton(
                          value: 'on_the_way',
                          label: 'Perjalanan',
                          icon: Icons.route,
                        ),

                        buildFilterButton(
                          value: 'arrived_home',
                          label: 'Tiba',
                          icon: Icons.home,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  ...filtered.map(
                    (tracking) => TrackingCard(
                      tracking: tracking,

                      onTap: () {
                        context.push('/admin/tracking/${tracking.id}');
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AdminBottomNavigation(
        currentIndex: 3,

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
      ),
    );
  }

  Widget filterChip(String value, String label) {
    final selected = selectedStatus == value;

    return Padding(
      padding: const EdgeInsets.only(right: 10),

      child: ChoiceChip(
        label: Text(label),

        selected: selected,

        onSelected: (_) {
          setState(() {
            selectedStatus = value;
          });
        },
      ),
    );
  }

  Widget buildFilterButton({
    required String value,
    required String label,
    required IconData icon,
  }) {
    final isSelected = selectedStatus == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedStatus = value;
        });
      },

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),

        margin: const EdgeInsets.only(right: 12),

        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),

        decoration: BoxDecoration(
          color: isSelected ? const Color(0xff1683F6) : Colors.white,

          borderRadius: BorderRadius.circular(16),

          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.04), blurRadius: 10),
          ],
        ),

        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: isSelected ? Colors.white : Colors.grey.shade700,
            ),

            const SizedBox(width: 8),

            Text(
              label,

              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,

                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
