import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pantau_anak/features/teacher-student/widgets/teacher_student_card.dart';
import 'package:pantau_anak/shared/widgets/app_bottom_navigation.dart';

import '../../teacher/providers/teacher_profile_provider.dart';

import '../providers/teacher_student_provider.dart';

class TeacherStudentPage extends ConsumerStatefulWidget {
  const TeacherStudentPage({super.key});

  @override
  ConsumerState<TeacherStudentPage> createState() => _TeacherStudentPageState();
}

class _TeacherStudentPageState extends ConsumerState<TeacherStudentPage> {
  final searchController = TextEditingController();

  String query = '';

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      final teacher = ref.read(teacherProfileProvider);

      if (teacher != null) {
        await ref.read(teacherStudentProvider.notifier).loadStudents();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final students = ref.watch(teacherStudentProvider);

    final filteredStudents = students.where((student) {
      return student.childName.toLowerCase().contains(query.toLowerCase());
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
                  "Manajemen Siswa",

                  style: TextStyle(
                    color: Colors.white,

                    fontSize: 26,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "Daftar siswa dalam kelas anda",

                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: RefreshIndicator(
              onRefresh: () async {
                final teacher = ref.read(teacherProfileProvider);

                if (teacher != null) {
                  await ref
                      .read(teacherStudentProvider.notifier)
                      .loadStudents();
                }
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
                          "Total Siswa",

                          style: TextStyle(color: Colors.grey),
                        ),

                        const SizedBox(height: 8),

                        Text(
                          students.length.toString(),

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
                      hintText: "Cari Siswa",

                      prefixIcon: const Icon(Icons.search),

                      filled: true,

                      fillColor: Colors.white,

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),

                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  if (filteredStudents.isEmpty)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(20),

                        child: Text('Tidak ada siswa'),
                      ),
                    ),

                  ...filteredStudents.map((student) {
                    return TeacherStudentCard(
                      student: student,

                      onDetail: () {
                        context.push('/teacher/students/${student.id}');
                      },
                    );
                  }),
                ],
              ),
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
