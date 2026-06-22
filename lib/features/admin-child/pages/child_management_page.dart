import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../providers/child_provider.dart';

import '../widgets/child_card.dart';

class ChildManagementPage extends ConsumerStatefulWidget {
  const ChildManagementPage({super.key});

  @override
  ConsumerState<ChildManagementPage> createState() =>
      _ChildManagementPageState();
}

class _ChildManagementPageState extends ConsumerState<ChildManagementPage> {
  final searchController = TextEditingController();

  String query = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(childProvider.notifier).loadChildren();
    });
  }

  @override
  Widget build(BuildContext context) {
    final children = ref.watch(childProvider);

    final filteredChildren = children.where((e) {
      return e.childName.toLowerCase().contains(query.toLowerCase());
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
                  "Manajemen Anak",

                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Kelola data anak sekolah",

                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref.read(childProvider.notifier).loadChildren();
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
                          "Total Anak",
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          children.length.toString(),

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
                            hintText: "Cari Anak",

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
                            context.push('/admin/child/create');
                          },

                          icon: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ...filteredChildren.map(
                    (child) => ChildCard(
                      child: child,

                      onDetail: () {
                        context.push('/admin/child/detail/${child.id}');
                      },

                      onEdit: () {
                        context.push('/admin/child/edit/${child.id}');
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
        currentIndex: 2,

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
              context.go('/admin/profile');
              break;
          }
        },
      ),
    );
  }
}
