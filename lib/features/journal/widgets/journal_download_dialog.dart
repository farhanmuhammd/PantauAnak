import 'package:flutter/material.dart';
import 'package:widgets_to_image/widgets_to_image.dart';

import '../models/journal_model.dart';
import '../services/journal_export_service.dart';

import 'journal_polaroid.dart';

class JournalDownloadDialog extends StatefulWidget {
  final JournalModel journal;

  const JournalDownloadDialog({super.key, required this.journal});

  @override
  State<JournalDownloadDialog> createState() => _JournalDownloadDialogState();
}

class _JournalDownloadDialogState extends State<JournalDownloadDialog> {
  final controller = WidgetsToImageController();

  bool loading = false;

  Future<void> download() async {
    setState(() {
      loading = true;
    });

    try {
      final bytes = await controller.capture();

      if (bytes == null) return;

      await JournalExportService().saveImage(bytes);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Journal saved successfully')),
      );
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  Future<void> share() async {
    final bytes = await controller.capture();

    if (bytes == null) return;

    await JournalExportService().shareImage(bytes);
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      backgroundColor: Colors.white,
      elevation: 0,
      insetPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                "Journal Preview",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF0F172A),
                ),
              ),

              const SizedBox(height: 16),

              WidgetsToImage(
                controller: controller,
                child: JournalPolaroid(journal: widget.journal),
              ),

              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: OutlinedButton.icon(
                        onPressed: share,
                        icon: const Icon(Icons.share),
                        label: const Text("Share"),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF4F46E5),
                          side: const BorderSide(color: Color(0xFF4F46E5)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: SizedBox(
                      height: 52,
                      child: ElevatedButton.icon(
                        onPressed: loading ? null : download,
                        icon: const Icon(Icons.download),
                        label: const Text("Save"),
                        style: ElevatedButton.styleFrom(
                          elevation: 0,
                          backgroundColor: const Color(0xFF4F46E5),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
