import 'package:flutter/material.dart';

class AppDialog {
  static Future<void> showError(BuildContext context, String message) async {
    await showDialog(
      context: context,

      builder: (_) {
        return AlertDialog(title: const Text('Error'), content: Text(message));
      },
    );
  }

  static Future<void> showSuccess(BuildContext context, String message) async {
    await showDialog(
      context: context,

      builder: (_) {
        return AlertDialog(
          title: const Text('Success'),
          content: Text(message),
        );
      },
    );
  }
}
