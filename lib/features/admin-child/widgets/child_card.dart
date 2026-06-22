import 'package:flutter/material.dart';

import '../models/child_model.dart';

class ChildCard extends StatelessWidget {
  final ChildModel child;

  final VoidCallback onDetail;

  final VoidCallback onEdit;

  const ChildCard({
    super.key,
    required this.child,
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
      ),

      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 60,
                height: 60,

                decoration: BoxDecoration(
                  color: const Color(0xff1683F6).withOpacity(.1),

                  borderRadius: BorderRadius.circular(16),
                ),

                child: const Icon(Icons.child_care, color: Color(0xff1683F6)),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      child.childName,

                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text("Kelas ${child.className}"),

                    const SizedBox(height: 4),

                    Text(
                      child.parentName,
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
