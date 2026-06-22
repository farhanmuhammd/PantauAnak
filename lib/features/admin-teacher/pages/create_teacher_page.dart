import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/class_model.dart';
import '../models/create_teacher_request.dart';

import '../providers/class_provider.dart';
import '../providers/teacher_provider.dart';

import '../widgets/admin_text_field.dart';

class CreateTeacherPage extends ConsumerStatefulWidget {
  const CreateTeacherPage({super.key});

  @override
  ConsumerState<CreateTeacherPage> createState() => _CreateTeacherPageState();
}

class _CreateTeacherPageState extends ConsumerState<CreateTeacherPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final fullNameController = TextEditingController();
  final employeeIdController = TextEditingController();

  final birthPlaceController = TextEditingController();

  final phoneController = TextEditingController();

  final addressController = TextEditingController();

  DateTime? birthDate;

  String gender = 'male';

  ClassModel? selectedClass;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(classProvider.notifier).loadClasses();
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
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (selectedClass == null || birthDate == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Lengkapi semua data')));

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await ref
          .read(teacherManagementProvider.notifier)
          .createTeacher(
            CreateTeacherRequest(
              email: emailController.text,
              password: passwordController.text,
              classId: selectedClass!.id,
              fullName: fullNameController.text,
              employeeId: employeeIdController.text,
              birthDate: birthDate!,
              birthPlace: birthPlaceController.text,
              gender: gender,
              phone: phoneController.text,
              address: addressController.text,
            ),
          );

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Guru berhasil ditambahkan')),
      );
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
                        "Tambah Guru",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 4),

                      Text(
                        "Lengkapi data guru",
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
                      hintText: "Masukkan password",
                      obscureText: true,
                    ),

                    const SizedBox(height: 30),

                    const Text(
                      "Informasi Guru",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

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

                    DropdownButtonFormField<ClassModel>(
                      value: selectedClass,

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
                        return DropdownMenuItem(
                          value: item,
                          child: Text("Kelas ${item.name}"),
                        );
                      }).toList(),

                      onChanged: (value) {
                        setState(() {
                          selectedClass = value;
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
