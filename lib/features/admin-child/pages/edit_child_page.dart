import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pantau_anak/features/admin-child/models/child_detail_model.dart';
import 'package:pantau_anak/features/admin-child/providers/child_detail_provider.dart';

import '../../admin-teacher/models/class_model.dart';
import '../../admin-teacher/providers/class_provider.dart';
import '../../admin-teacher/widgets/admin_text_field.dart';

import '../models/parent_form_data.dart';

import '../providers/child_provider.dart';

import '../services/child_service.dart';

import '../widgets/parent_form_card.dart';

class EditChildPage extends ConsumerStatefulWidget {
  final String childId;

  const EditChildPage({super.key, required this.childId});

  @override
  ConsumerState<EditChildPage> createState() => _EditChildPageState();
}

class _EditChildPageState extends ConsumerState<EditChildPage> {
  final formKey = GlobalKey<FormState>();

  final childNameController = TextEditingController();

  final childBirthPlaceController = TextEditingController();

  final addressController = TextEditingController();

  DateTime? childBirthDate;

  String childGender = 'male';

  String? selectedClassId;

  bool loading = false;

  bool initialized = false;

  final List<ParentFormData> parents = [];

  final service = ChildService();

  void initForm(ChildDetailModel child) {
    if (initialized) return;

    childNameController.text = child.child.fullName;

    childBirthPlaceController.text = child.child.birthPlace;

    addressController.text = child.address;

    childBirthDate = child.child.birthDate;

    childGender = child.child.gender;

    selectedClassId = child.child.classId;

    parents.clear();

    for (final parent in child.parents) {
      parents.add(
        ParentFormData(
          fullNameController: TextEditingController(text: parent.fullName),

          birthPlaceController: TextEditingController(text: parent.birthPlace),

          phoneController: TextEditingController(text: parent.phone),

          gender: parent.gender,

          birthDate: parent.birthDate,
        ),
      );
    }

    initialized = true;
  }

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref.read(childDetailProvider.notifier).loadChild(widget.childId);

      await ref.read(classProvider.notifier).loadClasses();
    });
  }

  void addParent() {
    setState(() {
      parents.add(
        ParentFormData(
          fullNameController: TextEditingController(),

          birthPlaceController: TextEditingController(),

          phoneController: TextEditingController(),
        ),
      );
    });
  }

  void removeParent(int index) {
    if (parents.length == 1) return;

    setState(() {
      parents.removeAt(index);
    });
  }

  Future<void> pickChildBirthDate() async {
    final date = await showDatePicker(
      context: context,

      initialDate: childBirthDate ?? DateTime(2018),

      firstDate: DateTime(2000),

      lastDate: DateTime.now(),
    );

    if (date == null) return;

    setState(() {
      childBirthDate = date;
    });
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      final parentPayload = parents.map((parent) {
        return {
          "fullName": parent.fullNameController.text,

          "birthDate": parent.birthDate?.toIso8601String(),

          "birthPlace": parent.birthPlaceController.text,

          "phone": parent.phoneController.text,

          "gender": parent.gender,
        };
      }).toList();

      await service.updateChild(
        id: widget.childId,

        data: {
          "children": [
            {
              "fullName": childNameController.text,

              "birthDate": childBirthDate?.toIso8601String(),

              "birthPlace": childBirthPlaceController.text,

              "gender": childGender,

              "classId": selectedClassId,
            },
          ],

          "parents": parentPayload,

          "address": addressController.text,
        },
      );

      await ref.read(childProvider.notifier).loadChildren();

      if (!mounted) return;

      context.pop();

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Data berhasil diperbarui')));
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

    final child = ref.watch(childDetailProvider);

    if (child == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    initForm(child);

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      body: Form(
        key: formKey,

        child: Column(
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
                      context.pop();
                    },

                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),

                  const Expanded(
                    child: Text(
                      'Tambah Anak',

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Text(
                          'Data Anak',

                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 20),

                        AdminTextField(
                          label: 'Nama Anak',

                          hintText: 'Masukkan nama anak',

                          controller: childNameController,
                        ),

                        const SizedBox(height: 16),

                        AdminTextField(
                          label: 'Tempat Lahir',

                          hintText: 'Masukkan tempat lahir',

                          controller: childBirthPlaceController,
                        ),

                        const SizedBox(height: 16),

                        const Text(
                          'Tanggal Lahir',

                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),

                        const SizedBox(height: 8),

                        InkWell(
                          onTap: pickChildBirthDate,

                          child: Container(
                            width: double.infinity,

                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,

                              vertical: 16,
                            ),

                            decoration: BoxDecoration(
                              color: Colors.white,

                              borderRadius: BorderRadius.circular(16),

                              border: Border.all(color: Colors.grey.shade300),
                            ),

                            child: Text(
                              childBirthDate == null
                                  ? 'Pilih tanggal lahir'
                                  : DateFormat(
                                      'dd MMM yyyy',
                                    ).format(childBirthDate!),
                            ),
                          ),
                        ),

                        const SizedBox(height: 16),

                        const Text('Jenis Kelamin'),

                        const SizedBox(height: 8),

                        DropdownButtonFormField<String>(
                          value: childGender,

                          decoration: InputDecoration(
                            filled: true,

                            fillColor: Colors.white,

                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(16),

                              borderSide: BorderSide.none,
                            ),
                          ),

                          items: const [
                            DropdownMenuItem(
                              value: 'male',

                              child: Text('Laki-laki'),
                            ),

                            DropdownMenuItem(
                              value: 'female',

                              child: Text('Perempuan'),
                            ),
                          ],

                          onChanged: (value) {
                            setState(() {
                              childGender = value!;
                            });
                          },
                        ),

                        const SizedBox(height: 16),

                        const Text('Kelas'),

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

                          items: classes.map((ClassModel e) {
                            return DropdownMenuItem<String>(
                              value: e.id,

                              child: Text('Kelas ${e.name}'),
                            );
                          }).toList(),

                          onChanged: (value) {
                            setState(() {
                              selectedClassId = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),

                  ...parents.asMap().entries.map((entry) {
                    return ParentFormCard(
                      index: entry.key,

                      data: entry.value,

                      onDelete: parents.length == 1
                          ? null
                          : () {
                              removeParent(entry.key);
                            },
                    );
                  }),

                  OutlinedButton.icon(
                    onPressed: addParent,

                    icon: const Icon(Icons.add),

                    label: const Text('Tambah Orang Tua'),
                  ),

                  const SizedBox(height: 20),

                  Container(
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: Colors.white,

                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: AdminTextField(
                      label: 'Alamat',

                      hintText: 'Masukkan alamat',

                      maxLines: 4,

                      controller: addressController,
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    height: 55,

                    child: ElevatedButton(
                      onPressed: loading ? null : submit,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff1683F6),

                        foregroundColor: Colors.white,
                      ),

                      child: loading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Update Anak'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
