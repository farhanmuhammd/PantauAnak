import 'package:flutter/material.dart';

class AdminBottomNavigation extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const AdminBottomNavigation({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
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
              icon: Icons.dashboard_outlined,
              activeIcon: Icons.dashboard,
              label: "Dashboard",
              selected: currentIndex == 0,
              onTap: () => onTap(0),
            ),

            _NavItem(
              icon: Icons.school_outlined,
              activeIcon: Icons.school,
              label: "Guru",
              selected: currentIndex == 1,
              onTap: () => onTap(1),
            ),

            _NavItem(
              icon: Icons.child_care_outlined,
              activeIcon: Icons.child_care,
              label: "Anak",
              selected: currentIndex == 2,
              onTap: () => onTap(2),
            ),

            _NavItem(
              icon: Icons.route_outlined,
              activeIcon: Icons.route,
              label: "Tracking",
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
      borderRadius: BorderRadius.circular(16),
      onTap: onTap,

      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),

        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        decoration: BoxDecoration(
          color: selected
              ? const Color(0xff1683F6).withOpacity(.12)
              : Colors.transparent,

          borderRadius: BorderRadius.circular(16),
        ),

        child: Column(
          mainAxisSize: MainAxisSize.min,

          children: [
            Icon(selected ? activeIcon : icon, color: color),

            const SizedBox(height: 4),

            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 12,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
