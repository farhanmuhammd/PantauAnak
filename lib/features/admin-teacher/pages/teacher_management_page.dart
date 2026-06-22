import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/shared/widgets/admin_bottom_navigation.dart';

import '../providers/teacher_provider.dart';

import '../widgets/teacher_card.dart';

class TeacherManagementPage extends ConsumerStatefulWidget {
  const TeacherManagementPage({super.key});

  @override
  ConsumerState<TeacherManagementPage> createState() =>
      _TeacherManagementPageState();
}

class _TeacherManagementPageState extends ConsumerState<TeacherManagementPage> {
  final searchController = TextEditingController();

  String query = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(teacherManagementProvider.notifier).loadTeachers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final teachers = ref.watch(teacherManagementProvider);

    final filteredTeachers = teachers.where((teacher) {
      return teacher.fullName.toLowerCase().contains(query.toLowerCase());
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
                  "Manajemen Guru",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Kelola data guru sekolah",
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                await ref
                    .read(teacherManagementProvider.notifier)
                    .loadTeachers();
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
                          "Total Guru",
                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          teachers.length.toString(),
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
                            hintText: "Cari Guru",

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
                            context.push('/admin/teacher/create');
                          },

                          icon: const Icon(Icons.add, color: Colors.white),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  ...filteredTeachers.map(
                    (teacher) => TeacherCard(
                      teacher: teacher,

                      onDetail: () {
                        context.push('/admin/teacher/detail/${teacher.id}');
                      },

                      onEdit: () {
                        context.push('/admin/teacher/edit/${teacher.id}');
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
        currentIndex: 1,

        onTap: (index) {
          switch (index) {
            case 0:
              context.go('/admin/dashboard');
              break;

            case 1:
              context.go('/admin/teachers');
              break;

            case 2:
              context.go('/admin/students');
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
