import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/class_model.dart';
import '../models/create_teacher_request.dart';

import '../providers/class_provider.dart';
import '../providers/teacher_provider.dart';

import '../widgets/admin_text_field.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/class_provider.dart';
import '../providers/teacher_detail_provider.dart';

import '../services/teacher_service.dart';

class EditTeacherPage extends ConsumerStatefulWidget {
  final String teacherId;

  const EditTeacherPage({super.key, required this.teacherId});

  @override
  ConsumerState<EditTeacherPage> createState() => _EditTeacherPageState();
}

class _EditTeacherPageState extends ConsumerState<EditTeacherPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();

  final fullNameController = TextEditingController();

  final phoneController = TextEditingController();

  final birthPlaceController = TextEditingController();

  final addressController = TextEditingController();

  final employeeIdController = TextEditingController();

  final passwordController = TextEditingController();

  DateTime? birthDate;

  String gender = 'male';

  String? classId;

  bool loading = false;

  String? selectedClassId;

  bool initialized = false;

  final service = TeacherService();
  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref
          .read(teacherDetailProvider.notifier)
          .loadTeacher(widget.teacherId);

      await ref.read(classProvider.notifier).loadClasses();
    });
  }

  Future<void> pickBirthDate() async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(1970),
      lastDate: DateTime.now(),
      initialDate: DateTime(1990),
    );

    if (picked != null) {
      setState(() {
        birthDate = picked;
      });
    }
  }

  Future<void> submit() async {
    if (selectedClassId == null || birthDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Lengkapi semua data')));

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final data = {
        "email": emailController.text,

        "classId": selectedClassId,

        "fullName": fullNameController.text,

        "employeeId": employeeIdController.text,

        "birthDate": birthDate?.toIso8601String(),

        "birthPlace": birthPlaceController.text,

        "gender": gender,

        "phone": phoneController.text,

        "address": addressController.text,
      };

      if (passwordController.text.isNotEmpty) {
        data['password'] = passwordController.text;
      }

      await service.updateTeacher(id: widget.teacherId, data: data);

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Guru berhasil diperbarui')));
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final classes = ref.watch(classProvider);
    final teacher = ref.watch(teacherDetailProvider);

    if (teacher == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (!initialized && classes.isNotEmpty) {
      emailController.text = teacher.email;

      fullNameController.text = teacher.fullName;

      phoneController.text = teacher.phone;

      birthPlaceController.text = teacher.birthPlace;

      addressController.text = teacher.address;

      birthDate = teacher.birthDate;

      gender = teacher.gender;

      classId = teacher.classId;

      employeeIdController.text = teacher.employeeId;

   final classExists = classes.any((e) => e.id == teacher.classId);

      selectedClassId = classExists ? teacher.classId : null;

      initialized = true;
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

            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                ),

                const SizedBox(width: 8),

                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Edit Guru",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Perbarui data guru",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Form(
              key: formKey,

              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    const Text(
                      "Informasi Akun",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "Email",
                      controller: emailController,
                      hintText: "contoh@email.com",
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "Password",

                      controller: passwordController,

                      obscureText: true,

                      hintText: "Kosongkan jika tidak ingin mengubah password",
                    ),

                    const SizedBox(height: 20),

                    const Text(
                      "Informasi Guru",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    AdminTextField(
                      label: "Nama Lengkap",
                      controller: fullNameController,
                      hintText: "Masukkan Nama",
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "NIP",
                      controller: employeeIdController,
                      hintText: "Masukkan NIP",
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Kelas",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 8),

                    DropdownButtonFormField<String>(
                      value: selectedClassId,

                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.white,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),

                      hint: const Text("Pilih Kelas"),

                      items: classes.map((item) {
                        return DropdownMenuItem<String>(
                          value: item.id,

                          child: Text("Kelas ${item.name}"),
                        );
                      }).toList(),

                      onChanged: (value) {
                        setState(() {
                          selectedClassId = value;
                        });
                      },
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "Tempat Lahir",
                      controller: birthPlaceController,
                      hintText: "Masukkan tempat lahir",
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Tanggal Lahir",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 8),

                    InkWell(
                      onTap: pickBirthDate,

                      child: Container(
                        width: double.infinity,

                        padding: const EdgeInsets.all(16),

                        decoration: BoxDecoration(
                          color: Colors.white,

                          borderRadius: BorderRadius.circular(16),
                        ),

                        child: Text(
                          birthDate == null
                              ? "Pilih tanggal lahir"
                              : birthDate.toString().split(' ').first,
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    const Text(
                      "Jenis Kelamin",
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),

                    const SizedBox(height: 8),

                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                gender = 'male';
                              });
                            },

                            child: Container(
                              height: 52,

                              decoration: BoxDecoration(
                                color: gender == 'male'
                                    ? const Color(0xff1683F6)
                                    : Colors.white,

                                borderRadius: BorderRadius.circular(16),
                              ),

                              child: Center(
                                child: Text(
                                  "Male",
                                  style: TextStyle(
                                    color: gender == 'male'
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                gender = 'female';
                              });
                            },

                            child: Container(
                              height: 52,

                              decoration: BoxDecoration(
                                color: gender == 'female'
                                    ? const Color(0xff1683F6)
                                    : Colors.white,

                                borderRadius: BorderRadius.circular(16),
                              ),

                              child: Center(
                                child: Text(
                                  "Female",
                                  style: TextStyle(
                                    color: gender == 'female'
                                        ? Colors.white
                                        : Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "Nomor HP",
                      controller: phoneController,
                      keyboardType: TextInputType.phone,
                      hintText: "Masukkan nomor HP",
                    ),

                    const SizedBox(height: 16),

                    AdminTextField(
                      label: "Alamat",
                      controller: addressController,
                      maxLines: 3,
                      hintText: "Masukkan alamat",
                    ),

                    const SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton(
                        onPressed: loading ? null : submit,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff1683F6),

                          foregroundColor: Colors.white,

                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),

                        child: loading
                            ? const CircularProgressIndicator(
                                color: Colors.white,
                              )
                            : const Text("Simpan Guru"),
                      ),
                    ),

                    const SizedBox(height: 40),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
