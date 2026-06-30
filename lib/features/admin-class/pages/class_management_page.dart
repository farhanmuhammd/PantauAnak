import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/admin-class/widgets/pickup_time_card.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../providers/class_management_provider.dart';
import '../services/class_management_service.dart';

import '../widgets/class_card.dart';
import '../widgets/delete_class_dialog.dart';

class ClassManagementPage extends ConsumerStatefulWidget {
  const ClassManagementPage({super.key});

  @override
  ConsumerState<ClassManagementPage> createState() =>
      _ClassManagementPageState();
}

class _ClassManagementPageState extends ConsumerState<ClassManagementPage> {
  final searchController = TextEditingController();

  final service = ClassManagementService();

  String query = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(classManagementProvider.notifier).loadClasses();
      ref.read(pickupTimeProvider.notifier).loadPickupTime();
    });
  }

  Future<void> deleteClass(String id) async {
    try {
      await service.deleteClass(id);

      await ref.read(classManagementProvider.notifier).loadClasses();

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Kelas berhasil dihapus')));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final classes = ref.watch(classManagementProvider);

    final filteredClasses = classes.where((item) {
      return item.name.toLowerCase().contains(query.toLowerCase());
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
                  "Manajemen Kelas",

                  style: TextStyle(
                    color: Colors.white,

                    fontSize: 26,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Kelola data kelas sekolah",

                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref.read(classManagementProvider.notifier).loadClasses();

                await ref.read(pickupTimeProvider.notifier).loadPickupTime();
              },

              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
                  const PickupTimeCard(),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: Column(
                      children: [
                        const Text(
                          "Total Kelas",

                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          classes.length.toString(),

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

                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: searchController,

                          onChanged: (value) {
                            setState(() {
                              query = value;
                            });
                          },

                          decoration: InputDecoration(
                            hintText: "Cari Kelas",

                            prefixIcon: const Icon(Icons.search),

                            filled: true,

                            fillColor: Colors.white,

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),

                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      Container(
                        width: 55,
                        height: 55,

                        decoration: BoxDecoration(
                          color: const Color(0xff1683F6),

                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: IconButton(
                          onPressed: () {
                            context.push('/admin/class/create');
                          },

                          icon: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ...filteredClasses.map((item) {
                    return ClassCard(
                      classData: item,
                      onEdit: () {
                        context.push(
                          '/admin/class/edit/${item.id}',
                          extra: item,
                        );
                      },

                      onDelete: () {
                        showDialog(
                          context: context,

                          builder: (_) {
                            return DeleteClassDialog(
                              onConfirm: () async {
                                Navigator.pop(context);

                                await deleteClass(item.id);
                              },
                            );
                          },
                        );
                      },
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),

      bottomNavigationBar: AdminBottomNavigation(
        currentIndex: 0,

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
}
