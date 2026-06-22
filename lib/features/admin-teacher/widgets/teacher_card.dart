import 'package:flutter/material.dart';

import '../models/teacher_model.dart';

class TeacherCard extends StatelessWidget {
  final TeacherModel teacher;

  final VoidCallback onDetail;
  final VoidCallback onEdit;

  const TeacherCard({
    super.key,
    required this.teacher,
    required this.onDetail,
    required this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10),
        ],
      ),

      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xff1683F6).withOpacity(.1),

                child: const Icon(Icons.school, color: Color(0xff1683F6)),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      teacher.fullName,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Kelas ${teacher.className}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              const Icon(Icons.email_outlined, size: 18, color: Colors.grey),

              const SizedBox(width: 8),

              Expanded(child: Text(teacher.email)),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [
              const Icon(Icons.phone_outlined, size: 18, color: Colors.grey),

              const SizedBox(width: 8),

              Expanded(child: Text(teacher.phone)),
            ],
          ),

          const SizedBox(height: 16),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: onDetail,

                  child: const Text("Detail"),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: ElevatedButton(
                  onPressed: onEdit,

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1683F6),

                    foregroundColor: Colors.white,
                  ),

                  child: const Text("Edit"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
