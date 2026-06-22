import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/journal_model.dart';

class JournalPolaroid extends StatelessWidget {
  final JournalModel journal;

  const JournalPolaroid({super.key, required this.journal});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360,

      color: Colors.white,

      child: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),

              child: Image.network(
                journal.imageUrl,
                width: double.infinity,
                height: 320,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              journal.title,
              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 12),

            Text(
              journal.caption,
              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 15, height: 1.5),
            ),

            const SizedBox(height: 20),

            Text(
              DateFormat('dd MMMM yyyy').format(journal.createdAt),

              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 12),

            const Text(
              "Pantau Anak",
              style: TextStyle(
                color: Color(0xff1683F6),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
