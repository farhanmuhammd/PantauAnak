import 'package:flutter/material.dart';

class TrackingTimelineItem extends StatelessWidget {
  final bool active;
  final bool completed;
  final bool isLast;

  final String status;
  final String time;

  const TrackingTimelineItem({
    super.key,
    required this.active,
    required this.completed,
    required this.isLast,
    required this.status,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final color = active || completed
        ? const Color(0xff1E88E5)
        : const Color(0xffD9D9D9);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Column(
            children: [
              Container(
                width: 18,
                height: 18,

                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  color: active || completed ? Colors.white : Colors.white,

                  border: Border.all(color: color, width: 2),
                ),

                child: active || completed
                    ? Center(
                        child: Container(
                          width: 8,
                          height: 8,

                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                      )
                    : null,
              ),

              if (!isLast)
                Expanded(
                  child: Container(width: 1.5, color: Colors.grey.shade300),
                ),
            ],
          ),

          const SizedBox(width: 16),

          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: isLast ? 0 : 20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  Text(
                    status,
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),

                  const SizedBox(height: 4),

                  Text(
                    time,
                    style: TextStyle(
                      color: active || completed
                          ? Colors.grey.shade600
                          : Colors.grey.shade400,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
