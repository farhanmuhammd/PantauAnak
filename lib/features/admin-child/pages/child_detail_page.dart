import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pantau_anak/features/admin-child/providers/child_provider.dart';
import 'package:pantau_anak/features/admin-child/services/child_service.dart';
import 'package:pantau_anak/features/admin-child/widgets/delete_child_dialog.dart';

import '../providers/child_detail_provider.dart';

import '../widgets/child_info_card.dart';

class ChildDetailPage extends ConsumerStatefulWidget {
  final String childId;

  const ChildDetailPage({super.key, required this.childId});

  @override
  ConsumerState<ChildDetailPage> createState() => _ChildDetailPageState();
}

class _ChildDetailPageState extends ConsumerState<ChildDetailPage> {
  final _service = ChildService();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      ref.read(childDetailProvider.notifier).loadChild(widget.childId);
    });
  }

  String formatGender(String gender) {
    switch (gender) {
      case 'male':
        return 'Laki-laki';

      case 'female':
        return 'Perempuan';

      default:
        return gender;
    }
  }

  Future<void> deleteChild() async {
    try {
      await _service.deleteChild(widget.childId);

      await ref.read(childProvider.notifier).loadChildren();

      if (!mounted) return;

      Navigator.pop(context);

      context.pop();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data anak berhasil dihapus')),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(e.toString())));
    }
  }

  @override
  Widget build(BuildContext context) {
    final child = ref.watch(childDetailProvider);

    if (child == null) {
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
                        "Detail Anak",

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

                  child: Icon(
                    Icons.child_care,
                    size: 40,
                    color: Color(0xff1683F6),
                  ),
                ),

                const SizedBox(height: 12),

                Text(
                  child.child.fullName,

                  style: const TextStyle(
                    color: Colors.white,

                    fontSize: 20,

                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  "Kelas ${child.child.className}",

                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),

          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),

              children: [
                const Text(
                  "Informasi Anak",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                ChildInfoCard(
                  label: "Nama Lengkap",

                  value: child.child.fullName,
                ),

                ChildInfoCard(
                  label: "Tempat Lahir",

                  value: child.child.birthPlace,
                ),

                ChildInfoCard(
                  label: "Tanggal Lahir",

                  value: child.child.birthDate != null
                      ? DateFormat('dd MMM yyyy').format(child.child.birthDate!)
                      : '-',
                ),

                ChildInfoCard(
                  label: "Jenis Kelamin",

                  value: formatGender(child.child.gender),
                ),

                ChildInfoCard(label: "Kelas", value: child.child.className),

                const SizedBox(height: 24),

                const Text(
                  "Informasi Akun",

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                ChildInfoCard(label: "Email", value: child.email),

                ChildInfoCard(label: "Alamat", value: child.address),

                const SizedBox(height: 24),

                ...child.parents.asMap().entries.map((entry) {
                  final parent = entry.value;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      Text(
                        "Orang Tua #${entry.key + 1}",

                        style: const TextStyle(
                          fontSize: 18,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 12),

                      ChildInfoCard(label: "Nama", value: parent.fullName),

                      ChildInfoCard(
                        label: "Tempat Lahir",

                        value: parent.birthPlace,
                      ),

                      ChildInfoCard(
                        label: "Tanggal Lahir",

                        value: parent.birthDate != null
                            ? DateFormat(
                                'dd MMM yyyy',
                              ).format(parent.birthDate!)
                            : '-',
                      ),

                      ChildInfoCard(
                        label: "Jenis Kelamin",

                        value: formatGender(parent.gender),
                      ),

                      ChildInfoCard(label: "Nomor HP", value: parent.phone),

                      const SizedBox(height: 24),
                    ],
                  );
                }),

                SizedBox(
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {
                      context.push('/admin/child/edit/${child.id}');
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff1683F6),

                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Edit Anak"),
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
                          return DeleteChildDialog(
                            onConfirm: () async {
                              await deleteChild();
                            },
                          );
                        },
                      );
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,

                      foregroundColor: Colors.white,
                    ),

                    child: const Text("Hapus Anak"),
                  ),
                ),

                const SizedBox(height: 30),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
