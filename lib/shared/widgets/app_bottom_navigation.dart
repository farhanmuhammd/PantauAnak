import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/providers/auth_provider.dart';

class AppBottomNavigation extends ConsumerWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AppBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final role = ref.watch(authProvider).user?.role;

    return SafeArea(
      top: false,
      child: Container(
        height: 85,

        decoration: const BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 10, color: Colors.black12)],
        ),

        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,

          children: [
            _NavItem(
              icon: Icons.home_outlined,
              activeIcon: Icons.home,
              label: "Home",
              selected: currentIndex == 0,
              onTap: () => onTap(0),
            ),

            _NavItem(
              icon: Icons.menu_book_outlined,
              activeIcon: Icons.menu_book,
              label: "Journals",
              selected: currentIndex == 1,
              onTap: () => onTap(1),
            ),

            if (role == 'teacher')
              GestureDetector(
                onTap: () => onTap(2),

                child: Container(
                  width: 60,
                  height: 60,

                  decoration: const BoxDecoration(
                    color: Color(0xff5AA4FF),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.qr_code_scanner,
                    color: Colors.white,
                    size: 30,
                  ),
                ),
              ),

            _NavItem(
              icon: Icons.history,
              activeIcon: Icons.history,
              label: "History",
              selected: currentIndex == 3,
              onTap: () => onTap(3),
            ),

            _NavItem(
              icon: Icons.person_outline,
              activeIcon: Icons.person,
              label: "Profile",
              selected: currentIndex == 4,
              onTap: () => onTap(4),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? const Color(0xff1683F6) : Colors.grey.shade700;

    return InkWell(
      onTap: onTap,

      child: Column(
        mainAxisSize: MainAxisSize.min,

        children: [
          Icon(selected ? activeIcon : icon, color: color),

          const SizedBox(height: 4),

          Text(label, style: TextStyle(color: color, fontSize: 12)),
        ],
      ),
    );
  }
}
