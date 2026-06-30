  import 'package:flutter/material.dart';

  class AdminMenuCard extends StatelessWidget {
    final String title;
    final IconData icon;
    final VoidCallback onTap;

    const AdminMenuCard({
      super.key,
      required this.title,
      required this.icon,
      required this.onTap,
    });

    @override
    Widget build(BuildContext context) {
      return InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,

        child: Container(
          width: 90,

          padding: const EdgeInsets.symmetric(vertical: 18),

          decoration: BoxDecoration(
            color: Colors.white,

            borderRadius: BorderRadius.circular(16),

            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 10),
            ],
          ),

          child: Column(
            children: [
              Icon(icon, size: 32, color: const Color(0xff1683F6)),

              const SizedBox(height: 8),

              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      );
    }
  }
