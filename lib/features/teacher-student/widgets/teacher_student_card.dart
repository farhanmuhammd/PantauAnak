import 'package:flutter/material.dart';

import '../models/teacher_student_model.dart';

class TeacherStudentCard extends StatelessWidget {
  final TeacherStudentModel student;

  final VoidCallback onDetail;

  const TeacherStudentCard({
    super.key,
    required this.student,
    required this.onDetail,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 10),
        ],
      ),

      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 56,
                height: 56,

                decoration: BoxDecoration(
                  color: const Color(0xff1683F6).withOpacity(.1),

                  borderRadius: BorderRadius.circular(16),
                ),

                child: const Icon(
                  Icons.child_care,
                  color: Color(0xff1683F6),
                  size: 28,
                ),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      student.childName,

                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Kelas ${student.className}",

                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          Container(
            padding: const EdgeInsets.all(12),

            decoration: BoxDecoration(
              color: const Color(0xffF8F9FB),

              borderRadius: BorderRadius.circular(14),
            ),

            child: Row(
              children: [
                const Icon(Icons.person, size: 18, color: Colors.grey),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    student.parentName,

                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          SizedBox(
            width: double.infinity,
            height: 48,

            child: ElevatedButton.icon(
              onPressed: onDetail,

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1683F6),

                foregroundColor: Colors.white,

                elevation: 0,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),

              icon: const Icon(Icons.visibility),

              label: const Text("Lihat Detail"),
            ),
          ),
        ],
      ),
    );
  }
}
