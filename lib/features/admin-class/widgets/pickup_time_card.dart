import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pantau_anak/features/admin-class/providers/class_management_provider.dart';

class PickupTimeCard extends ConsumerWidget {
  const PickupTimeCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final setting = ref.watch(pickupTimeProvider);

    if (setting == null) {
      return const SizedBox();
    }

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(.03), blurRadius: 10),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,

                decoration: BoxDecoration(
                  color: const Color(0xff1683F6).withOpacity(.1),

                  borderRadius: BorderRadius.circular(14),
                ),

                child: const Icon(Icons.access_time, color: Color(0xff1683F6)),
              ),

              const SizedBox(width: 12),

              const Expanded(
                child: Text(
                  'Waktu Penjemputan',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            '${setting.pickupTime} WIB',

            style: const TextStyle(
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xff1683F6),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            'Anak dapat dijemput mulai pukul ${setting.pickupTime} WIB',

            style: TextStyle(color: Colors.grey.shade600),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            height: 50,

            child: ElevatedButton.icon(
              onPressed: () async {
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );

                if (time == null) {
                  return;
                }

                final value =
                    '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}';

                await ref.read(pickupTimeProvider.notifier).updateTime(value);
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xff1683F6),

                foregroundColor: Colors.white,

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),

              icon: const Icon(Icons.edit),

              label: const Text('Ubah Waktu'),
            ),
          ),
        ],
      ),
    );
  }
}
