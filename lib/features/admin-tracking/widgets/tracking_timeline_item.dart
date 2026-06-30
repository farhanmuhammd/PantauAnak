import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/tracking_detail_model.dart';

class TrackingTimelineItem extends StatelessWidget {
  final TrackingHistoryModel item;

  const TrackingTimelineItem({super.key, required this.item});

  Color getColor() {
    switch (item.status) {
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

  String getLabel() {
    switch (item.status) {
      case 'waiting_pickup':
        return 'Menunggu Dijemput';

      case 'on_the_way':
        return 'Dalam Perjalanan';

      case 'arrived_home':
        return 'Tiba Di Rumah';

      default:
        return item.status;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        Column(
          children: [
            Container(
              width: 18,
              height: 18,

              decoration: BoxDecoration(
                color: getColor(),
                shape: BoxShape.circle,
              ),
            ),

            Container(width: 2, height: 60, color: Colors.grey.shade300),
          ],
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),

            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(16),
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  getLabel(),

                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 4),

                Text(
                  DateFormat('dd MMM yyyy • HH:mm').format(item.timestamp),

                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
