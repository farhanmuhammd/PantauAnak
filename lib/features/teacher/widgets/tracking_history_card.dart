import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TrackingHistoryCard extends StatelessWidget {
  final String trackId;
  final String childName;
  final String parentName;
  final String status;
  final String date;

  const TrackingHistoryCard({
    super.key,
    required this.trackId,
    required this.childName,
    required this.parentName,
    required this.status,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),

      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),
      ),

      child: Column(
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: const Color(0xffE8F7EE),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  status,

                  style: const TextStyle(
                    color: Color(0xff27AE60),

                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),

              const Spacer(),

              Text(date, style: const TextStyle(color: Colors.grey)),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Container(
                width: 70,
                height: 70,

                decoration: BoxDecoration(
                  color: const Color(0xffF4F4F4),

                  borderRadius: BorderRadius.circular(12),
                ),

                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.center,

                  children: [
                    Text(
                      "10",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text("June"),
                  ],
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    Text(
                      childName,

                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      "Orang Tua : $parentName",

                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          const Divider(),

          Row(
            children: [
              const Text(
                "Today, 09:20 AM",
                style: TextStyle(fontWeight: FontWeight.w600),
              ),

              const Spacer(),

              InkWell(
                onTap: () {
                  context.push('/tracking-detail/$trackId');
                },

                child: const Row(
                  children: [
                    Text(
                      "See more details",
                      style: TextStyle(color: Color(0xff1683F6)),
                    ),

                    SizedBox(width: 4),

                    Icon(
                      Icons.arrow_forward_ios,
                      size: 12,
                      color: Color(0xff1683F6),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
