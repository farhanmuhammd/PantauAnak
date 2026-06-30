import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/class_management_model.dart';
import '../providers/class_management_provider.dart';
import '../services/class_management_service.dart';

import '../../admin-teacher/widgets/admin_text_field.dart';

class EditClassPage extends ConsumerStatefulWidget {
  final ClassManagementModel classData;

  const EditClassPage({super.key, required this.classData});

  @override
  ConsumerState<EditClassPage> createState() => _EditClassPageState();
}

class _EditClassPageState extends ConsumerState<EditClassPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final service = ClassManagementService();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    nameController.text = widget.classData.name;
  }

  Future<void> submit() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await service.updateClass(
        id: widget.classData.id,
        name: nameController.text,
      );

      await ref.read(classManagementProvider.notifier).loadClasses();

      if (!mounted) return;

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Kelas berhasil diperbarui')),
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

                const Expanded(
                  child: Text(
                    'Edit Kelas',

                    style: TextStyle(
                      color: Colors.white,

                      fontSize: 26,

                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Form(
              key: formKey,

              child: ListView(
                padding: const EdgeInsets.all(20),

                children: [
                  AdminTextField(
                    label: 'Nama Kelas',

                    controller: nameController,

                    hintText: 'Masukkan nama kelas',
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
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
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text('Update Kelas'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
