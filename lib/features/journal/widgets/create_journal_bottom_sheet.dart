import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import '../providers/journal_provider.dart';
import '../services/journal_service.dart';

class CreateJournalBottomSheet extends ConsumerStatefulWidget {
  const CreateJournalBottomSheet({super.key});

  @override
  ConsumerState<CreateJournalBottomSheet> createState() =>
      _CreateJournalBottomSheetState();
}

class _CreateJournalBottomSheetState
    extends ConsumerState<CreateJournalBottomSheet> {
  final titleController = TextEditingController();

  final captionController = TextEditingController();

  File? image;

  bool loading = false;

  Future<void> pickImage() async {
    final picked = await ImagePicker().pickImage(source: ImageSource.gallery);

    if (picked == null) return;

    setState(() {
      image = File(picked.path);
    });
  }

  Future<void> submit() async {
    if (image == null) return;

    setState(() {
      loading = true;
    });

    try {
      await JournalService().createJournal(
        title: titleController.text,
        caption: captionController.text,
        imagePath: image!.path,
      );

      await ref.read(journalProvider.notifier).loadJournals();

      if (!mounted) return;

      Navigator.pop(context);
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
    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),

      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            const Text(
              "Create Journal",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            GestureDetector(
              onTap: pickImage,

              child: Container(
                height: 180,

                decoration: BoxDecoration(
                  color: Colors.white,

                  borderRadius: BorderRadius.circular(16),

                  border: Border.all(color: Colors.grey.shade300),
                ),

                child: image == null
                    ? const Center(child: Icon(Icons.image, size: 60))
                    : ClipRRect(
                        borderRadius: BorderRadius.circular(16),

                        child: Image.file(image!, fit: BoxFit.cover),
                      ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: titleController,

              decoration: const InputDecoration(labelText: 'Title'),
            ),

            const SizedBox(height: 12),

            TextField(
              controller: captionController,

              maxLines: 4,

              decoration: const InputDecoration(labelText: 'Caption'),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 50,

              child: ElevatedButton(
                onPressed: loading ? null : submit,

                child: loading
                    ? const CircularProgressIndicator()
                    : const Text("Publish"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
