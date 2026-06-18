import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:intl/intl.dart';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';

import '../../parent/providers/parent_profile_provider.dart';
import '../../../shared/widgets/app_bottom_navigation.dart';

class BarcodePage extends ConsumerStatefulWidget {
  const BarcodePage({super.key});

  @override
  ConsumerState<BarcodePage> createState() => _BarcodePageState();
}

class _BarcodePageState extends ConsumerState<BarcodePage> {
  final GlobalKey qrKey = GlobalKey();

  Future<void> downloadQr() async {
    try {
      final boundary =
          qrKey.currentContext!.findRenderObject() as RenderRepaintBoundary;

      final image = await boundary.toImage(pixelRatio: 3);

      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);

      final pngBytes = byteData!.buffer.asUint8List();

      await ImageGallerySaver.saveImage(
        pngBytes,
        quality: 100,
        name: "pantau_anak_barcode",
      );

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Barcode berhasil disimpan")),
        );
      }
    } catch (e) {
      debugPrint(e.toString());

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal menyimpan barcode")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final parent = ref.watch(parentProfileProvider);

    if (parent == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final parentInfo = parent.primaryParent;

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1683F6),
        foregroundColor: Colors.white,
        title: const Text("Barcode"),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            const Text(
              "Barcode Detail",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xffE5E5E5)),
              ),

              child: Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),

                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,

                      children: [
                        Text(
                          parentInfo?.fullName ?? '',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const Text(
                          "Parent",
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ],
                    ),
                  ),

                  const Divider(height: 1),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),

                    child: RepaintBoundary(
                      key: qrKey,

                      child: Container(
                        color: Colors.white,

                        padding: const EdgeInsets.all(16),

                        child: QrImageView(
                          data: jsonEncode({
                            "type": "parent",
                            "parentProfileId": parent.id,
                          }),

                          version: QrVersions.auto,
                          size: 200,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Personal Details",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            Container(
              width: double.infinity,

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xffE5E5E5)),
              ),

              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: _InfoItem(
                            label: "Name",
                            value: parentInfo?.fullName ?? '-',
                          ),
                        ),

                        const SizedBox(height: 20, width: 40),

                        Expanded(
                          child: _InfoItem(
                            label: "Gender",
                            value: parentInfo?.gender ?? '-',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20, width: 40),

                    Row(
                      children: [
                        Expanded(
                          child: _InfoItem(label: "Email", value: parent.email),
                        ),

                        const SizedBox(width: 30),

                        Expanded(
                          child: _InfoItem(
                            label: "Phone",
                            value: parentInfo?.phone ?? '-',
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20, width: 40),

                    Row(
                      children: [
                        Expanded(
                          child: _InfoItem(
                            label: "Address",
                            value: parent.address,
                          ),
                        ),

                        const SizedBox(height: 20, width: 40),

                        Expanded(
                          child: _InfoItem(
                            label: "Tanggal Lahir",
                            value: DateFormat(
                              'dd MMMM yyyy',
                            ).format(parent.parents[0].birthDate),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: downloadQr,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1683F6),

                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),

                child: const Text(
                  "Download Barcode",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: AppBottomNavigation(
        currentIndex: 4,

        onTap: (index) {},
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final String label;
  final String value;

  const _InfoItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),

        const SizedBox(height: 6),

        Text(
          value,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
