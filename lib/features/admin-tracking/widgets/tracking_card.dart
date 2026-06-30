import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/tracking_model.dart';

class TrackingCard extends StatelessWidget {
  final TrackingModel tracking;

  final VoidCallback onTap;

  const TrackingCard({super.key, required this.tracking, required this.onTap});

  Color getStatusColor() {
    switch (tracking.status) {
      case 'waiting_pickup':
        return Colors.orange;

      case 'on_the_way':
        return Colors.blue;

      case 'arrived_home':
        return Colors.green;

      default:
        return Colors.grey;
    }
  }

  String getStatusLabel() {
    switch (tracking.status) {
      case 'waiting_pickup':
        return 'Menunggu Dijemput';

      case 'on_the_way':
        return 'Dalam Perjalanan';

      case 'arrived_home':
        return 'Tiba Di Rumah';

      default:
        return tracking.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(16),

      child: Container(
        margin: const EdgeInsets.only(bottom: 16),

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius: BorderRadius.circular(16),
        ),

        child: Row(
          children: [
            Container(
              width: 55,
              height: 55,

              decoration: BoxDecoration(
                color: getStatusColor().withOpacity(.1),

                borderRadius: BorderRadius.circular(14),
              ),

              child: Icon(Icons.route, color: getStatusColor()),
            ),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    tracking.childName,

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    tracking.parentName,

                    style: const TextStyle(color: Colors.grey),
                  ),

                  const SizedBox(height: 8),

                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),

                    decoration: BoxDecoration(
                      color: getStatusColor().withOpacity(.1),

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: Text(
                      getStatusLabel(),

                      style: TextStyle(
                        color: getStatusColor(),
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.end,

              children: [
                Text(DateFormat('dd MMM').format(tracking.createdAt)),

                const SizedBox(height: 8),

                const Icon(Icons.arrow_forward_ios, size: 14),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
