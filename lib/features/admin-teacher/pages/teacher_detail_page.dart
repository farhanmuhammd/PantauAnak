import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pantau_anak/features/admin-teacher/providers/teacher_provider.dart';
import 'package:pantau_anak/features/admin-teacher/services/teacher_service.dart';
import 'package:pantau_anak/features/admin-teacher/widgets/teacher_info_card.dart';
import 'package:pantau_anak/shared/widgets/delete_confirmation_dialog.dart';

import '../providers/teacher_detail_provider.dart';

class TeacherDetailPage extends ConsumerStatefulWidget {
  final String teacherId;

  const TeacherDetailPage({super.key, required this.teacherId});

  @override
  ConsumerState<TeacherDetailPage> createState() => _TeacherDetailPageState();
}

class _TeacherDetailPageState extends ConsumerState<TeacherDetailPage> {
  final service = TeacherService();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(teacherDetailProvider.notifier).loadTeacher(widget.teacherId);
    });
  }

  Future<void> deleteTeacher() async {
    try {
      await service.deleteTeacher(widget.teacherId);

      await ref.read(teacherManagementProvider.notifier).loadTeachers();

      if (!mounted) return;

      context.go('/admin/teachers');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Guru berhasil dihapus')));
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }
  

  @override
  Widget build(BuildContext context) {
    final teacher = ref.watch(teacherDetailProvider);

    if (teacher == null) {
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
                        "Detail Guru",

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

                  child: Icon(Icons.school, size: 40, color: Color(0xff1683F6)),
                ),

                const SizedBox(height: 12),

                Text(
                  teacher.fullName,

                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Kelas ${teacher.className}",

                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                TeacherInfoCard(label: "Email", value: teacher.email),

                TeacherInfoCard(label: "NIP", value: teacher.employeeId),

                TeacherInfoCard(label: "Nomor HP", value: teacher.phone),

                TeacherInfoCard(
                  label: "Tempat Lahir",
                  value: teacher.birthPlace,
                ),

                TeacherInfoCard(
                  label: "Tanggal Lahir",
                  value: teacher.birthDate != null
                      ? DateFormat('dd MMM yyyy').format(teacher.birthDate!)
                      : '-',
                ),

                TeacherInfoCard(label: "Jenis Kelamin", value: teacher.gender),

                TeacherInfoCard(label: "Alamat", value: teacher.address),

                const SizedBox(height: 20),

                SizedBox(
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {
                      context.push('/admin/teacher/edit/${teacher.id}');
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1683F6),

                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Edit Guru"),
                  ),
                ),

                const SizedBox(height: 12),

                SizedBox(
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {
                      showDialog(
                        context: context,

                        builder: (_) {
                          return DeleteConfirmationDialog(
                            title: "Hapus Guru",

                            message:
                                "Apakah Anda yakin ingin menghapus guru ini?",

                            onConfirm: deleteTeacher,
                          );
                        },
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Hapus Guru"),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
