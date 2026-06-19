import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:pantau_anak/features/teacher/providers/tracking_action_provider.dart';

import '../providers/verify_parent_provider.dart';

class VerifyParentPage extends ConsumerWidget {
  final String parentProfileId;

  const VerifyParentPage({super.key, required this.parentProfileId});

  String formatDate(DateTime date) {
    return DateFormat('dd MMM yyyy').format(date);
  }

  String formatGender(String gender) {
    switch (gender.toLowerCase()) {
      case 'male':
        return 'Male';

      case 'female':
        return 'Female';

      default:
        return gender;
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profile = ref.watch(verifyParentProvider);

    if (profile == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final parentFirst = profile.parents.isNotEmpty ? profile.parents[0] : null;

    final parentSecond = profile.parents.length > 1 ? profile.parents[1] : null;

    return Scaffold(
      backgroundColor: const Color(0xffF4F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xff1683F6),

        foregroundColor: Colors.white,

        title: const Text('Personal Info'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            if (parentFirst != null)
              _PersonCard(
                title: "PERSON IDENTIFICATION",

                name: parentFirst.fullName,

                gender: formatGender(parentFirst.gender),

                birthDate: formatDate(parentFirst.birthDate),

                birthPlace: parentFirst.birthPlace,
              ),

            const SizedBox(height: 24),

            if (parentSecond != null)
              _PersonCard(
                title: "PERSON IDENTIFICATION",

                name: parentSecond.fullName,

                gender: formatGender(parentSecond.gender),

                birthDate: formatDate(parentSecond.birthDate),

                birthPlace: parentSecond.birthPlace,
              ),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {
                  context.go('/teacher-dashboard');
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff1683F6),

                  foregroundColor: Colors.white,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),

                child: const Text("Back to Home"),
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {
                  try {
                    final response = await ref
                        .read(trackingActionProvider)
                        .startTracking(parentProfileId);

                    final trackingId = response['data']['tracking']['_id'];

                    if (!context.mounted) return;

                    context.push('/tracking-detail/$trackingId');
                  } catch (e) {
                    String message = 'Failed to start tracking';

                    if (e is DioException) {
                      message =
                          e.response?.data['message']?.toString() ?? message;
                    }

                    if (!context.mounted) return;

                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text(message)));
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey.shade200,

                  foregroundColor: Colors.black87,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                  ),
                ),

                child: const Text("Confirm"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PersonCard extends StatelessWidget {
  final String title;
  final String name;
  final String gender;
  final String birthDate;
  final String birthPlace;

  const _PersonCard({
    required this.title,
    required this.name,
    required this.gender,
    required this.birthDate,
    required this.birthPlace,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(16),

        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 4)],
      ),

      child: Column(
        children: [
          Container(
            width: double.infinity,

            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),

            decoration: const BoxDecoration(
              color: Color(0xff1683F6),

              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
              ),
            ),

            child: Text(
              title,

              style: const TextStyle(
                color: Colors.white,

                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Container(
                  width: 90,
                  height: 90,

                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,

                    borderRadius: BorderRadius.circular(12),
                  ),

                  child: const Icon(Icons.person, size: 40),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    children: [
                      _InfoRow(label: "NAME", value: name),

                      const SizedBox(height: 10),

                      _InfoRow(label: "GENDER", value: gender),

                      const SizedBox(height: 10),

                      _InfoRow(label: "DATE OF BIRTH", value: birthDate),

                      const SizedBox(height: 10),

                      _InfoRow(label: "PLACE OF BIRTH", value: birthPlace),
                    ],
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),

            child: Text(
              "THIS CARD CONFIRMS THAT THE INDIVIDUAL IS $name",

              textAlign: TextAlign.center,

              style: const TextStyle(fontSize: 10, letterSpacing: 1),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        SizedBox(
          width: 95,

          child: Text(
            label,

            style: const TextStyle(color: Colors.grey, fontSize: 11),
          ),
        ),

        Expanded(
          child: Text(
            value,

            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }
}
