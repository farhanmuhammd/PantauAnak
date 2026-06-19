import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:pantau_anak/features/teacher/providers/verify_parent_provider.dart';

class QrScannerPage extends ConsumerStatefulWidget {
  const QrScannerPage({super.key});

  @override
  ConsumerState<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends ConsumerState<QrScannerPage> {
  bool scanned = false;
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          MobileScanner(
            onDetect: (capture) async {
              if (scanned || loading) return;

              final barcode = capture.barcodes.first;

              final value = barcode.rawValue;

              if (value == null) return;

              scanned = true;

              try {
                final data = jsonDecode(value);

                final parentProfileId = data['parentProfileId'];

                await ref
                    .read(verifyParentProvider.notifier)
                    .verify(parentProfileId);

                context.push('/verify-parent/$parentProfileId');
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.toString()),
                    duration: const Duration(seconds: 5),
                  ),
                );

                scanned = false;
              }
            },
          ),

          Container(color: const Color.fromARGB(51, 0, 0, 0)),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,

                    children: [
                      const Text(
                        "Scan QR Code",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },

                        icon: const Icon(Icons.close, color: Colors.white),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    "Point your camera at a QR code and capture it.",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const Spacer(),

                  Container(
                    width: 250,
                    height: 250,

                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.amber, width: 4),

                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  const Spacer(),

                  Container(
                    width: 80,
                    height: 80,

                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
