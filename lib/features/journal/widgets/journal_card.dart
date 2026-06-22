import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/journal_model.dart';
import 'journal_download_dialog.dart';

class JournalCard extends StatelessWidget {
  final JournalModel journal;

  const JournalCard({super.key, required this.journal});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Padding(
            padding: const EdgeInsets.all(16),

            child: Row(
              children: [
                const CircleAvatar(radius: 24, child: Icon(Icons.person)),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [
                      const Text(
                        "Teacher",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      Text(
                        DateFormat('dd MMM yyyy').format(journal.createdAt),

                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),

                InkWell(
                  onTap: () {
                    showDialog(
                      context: context,

                      builder: (_) {
                        return JournalDownloadDialog(journal: journal);
                      },
                    );
                  },

                  child: Container(
                    width: 38,
                    height: 38,

                    decoration: const BoxDecoration(
                      color: Color(0xff1683F6),
                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.download,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ],
            ),
          ),

          ClipRRect(
            borderRadius: BorderRadius.circular(0),

            child: Image.network(
              journal.imageUrl,

              width: double.infinity,

              height: 260,

              fit: BoxFit.cover,

              errorBuilder: (_, __, ___) {
                return Container(
                  height: 260,
                  color: Colors.grey.shade200,

                  child: const Center(child: Icon(Icons.image_not_supported)),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  journal.title,

                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  journal.caption,

                  style: const TextStyle(color: Color(0xff555555), height: 1.6),
                ),

                const SizedBox(height: 16),

                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),

                      decoration: BoxDecoration(
                        color: const Color(0xff1683F6).withOpacity(.1),

                        borderRadius: BorderRadius.circular(20),
                      ),

                      child: const Text(
                        "School Activity",
                        style: TextStyle(
                          color: Color(0xff1683F6),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
