import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppointmentCard extends StatelessWidget {
  final String trackingId;
  final String familyName;
  final String time;
  final String status;

  const AppointmentCard({
    super.key,
    required this.trackingId,
    required this.familyName,
    required this.time,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.all(14),

      decoration: BoxDecoration(
        color: const Color(0xffF5F5F5),
        borderRadius: BorderRadius.circular(12),
      ),

      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.location_on, size: 22),

              const SizedBox(width: 6),

              Expanded(
                child: Text(
                  familyName,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          Row(
            children: [
              const Icon(Icons.access_time, size: 16, color: Colors.grey),

              const SizedBox(width: 4),

              Text(
                time,
                style: const TextStyle(color: Colors.grey, fontSize: 12),
              ),

              const SizedBox(width: 10),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),

                decoration: BoxDecoration(
                  color: status == "On the way"
                      ? const Color(0xffF4B73A)
                      : const Color(0xff14B866),

                  borderRadius: BorderRadius.circular(20),
                ),

                child: Text(
                  status,
                  style: const TextStyle(color: Colors.white, fontSize: 10),
                ),
              ),

              const Spacer(),

              SizedBox(
                height: 32,

                child: ElevatedButton(
                  onPressed: () {
                    context.push('/tracking-detail/$trackingId');
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff1683F6),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  child: const Text(
                    "See Detail",
                    style: TextStyle(fontSize: 10, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
