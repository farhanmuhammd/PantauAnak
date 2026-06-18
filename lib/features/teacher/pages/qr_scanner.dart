import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class QrScannerPage extends StatefulWidget {
  const QrScannerPage({super.key});

  @override
  State<QrScannerPage> createState() => _QrScannerPageState();
}

class _QrScannerPageState extends State<QrScannerPage> {
  bool scanned = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: Stack(
        children: [
          MobileScanner(
            onDetect: (capture) {
              if (scanned) return;

              final barcode = capture.barcodes.first;

              final value = barcode.rawValue;

              if (value == null) return;

              scanned = true;

              try {
                final data = jsonDecode(value);

                final parentProfileId = data['parentProfileId'];

                Navigator.pop(context, parentProfileId);
              } catch (e) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text('QR tidak valid')));

                scanned = false;
              }
            },
          ),

          Container(color: Colors.black45),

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
