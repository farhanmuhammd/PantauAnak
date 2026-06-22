import 'package:flutter/material.dart';

class AdminTextField extends StatelessWidget {
  final String label;
  final TextEditingController controller;
  final String? hintText;

  final int maxLines;
  final bool obscureText;
  final TextInputType? keyboardType;

  const AdminTextField({
    super.key,
    required this.label,
    required this.controller,
    this.maxLines = 1,
    this.obscureText = false,
    this.keyboardType,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(
          label,
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,

          obscureText: obscureText,

          maxLines: maxLines,

          keyboardType: keyboardType,

          validator: (value) {
            if (value == null || value.isEmpty) {
              return '$label wajib diisi';
            }

            return null;
          },

          decoration: InputDecoration(
            hintText: hintText,
            filled: true,
            fillColor: Colors.white,

            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 16,
            ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xff1683F6)),
            ),
          ),
        ),
      ],
    );
  }
}
