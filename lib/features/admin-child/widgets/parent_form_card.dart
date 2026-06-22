import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../admin-teacher/widgets/admin_text_field.dart';

import '../models/parent_form_data.dart';

class ParentFormCard extends StatefulWidget {
  final int index;

  final ParentFormData data;

  final VoidCallback? onDelete;

  const ParentFormCard({
    super.key,
    required this.index,
    required this.data,
    this.onDelete,
  });

  @override
  State<ParentFormCard> createState() => _ParentFormCardState();
}

class _ParentFormCardState extends State<ParentFormCard> {
  Future<void> pickDate() async {
    final date = await showDatePicker(
      context: context,

      initialDate: widget.data.birthDate ?? DateTime(1980),

      firstDate: DateTime(1950),

      lastDate: DateTime.now(),
    );

    if (date == null) return;

    setState(() {
      widget.data.birthDate = date;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Data Orang Tua #${widget.index + 1}',

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              if (widget.onDelete != null)
                IconButton(
                  onPressed: widget.onDelete,

                  icon: const Icon(Icons.delete_outline, color: Colors.red),
                ),
            ],
          ),

          const SizedBox(height: 20),

          AdminTextField(
            label: 'Nama Lengkap',

            hintText: 'Masukkan nama lengkap',

            controller: widget.data.fullNameController,
          ),

          const SizedBox(height: 16),

          AdminTextField(
            label: 'Tempat Lahir',

            hintText: 'Masukkan tempat lahir',

            controller: widget.data.birthPlaceController,
          ),

          const SizedBox(height: 16),

          const Text(
            'Tanggal Lahir',

            style: TextStyle(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          InkWell(
            onTap: pickDate,

            child: Container(
              width: double.infinity,

              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(16),

                border: Border.all(color: Colors.grey.shade300),
              ),

              child: Text(
                widget.data.birthDate == null
                    ? 'Pilih tanggal lahir'
                    : DateFormat('dd MMM yyyy').format(widget.data.birthDate!),
              ),
            ),
          ),

          const SizedBox(height: 16),

          AdminTextField(
            label: 'Nomor HP',

            hintText: 'Masukkan nomor HP',

            keyboardType: TextInputType.phone,

            controller: widget.data.phoneController,
          ),

          const SizedBox(height: 16),

          const Text(
            'Jenis Kelamin',

            style: TextStyle(fontWeight: FontWeight.w600),
          ),

          const SizedBox(height: 8),

          DropdownButtonFormField<String>(
            value: widget.data.gender,

            decoration: InputDecoration(
              filled: true,

              fillColor: Colors.white,

              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),

                borderSide: BorderSide.none,
              ),
            ),

            items: const [
              DropdownMenuItem(value: 'male', child: Text('Laki-laki')),

              DropdownMenuItem(value: 'female', child: Text('Perempuan')),
            ],

            onChanged: (value) {
              setState(() {
                widget.data.gender = value!;
              });
            },
          ),
        ],
      ),
    );
  }
}
