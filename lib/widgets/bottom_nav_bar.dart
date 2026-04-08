import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onTap;

  const CustomBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          decoration: AppTheme.neomorphicRaised(radius: 28),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _Item(icon: Icons.cloud_outlined, activeIcon: Icons.cloud, label: 'Home', index: 0, sel: selectedIndex, onTap: onTap),
              _Item(icon: Icons.calendar_today_outlined, activeIcon: Icons.calendar_today, label: 'Forecast', index: 1, sel: selectedIndex, onTap: onTap),
              _Item(icon: Icons.search, label: 'Search', index: 2, sel: selectedIndex, onTap: onTap),
              _Item(icon: Icons.info_outline, activeIcon: Icons.info, label: 'Details', index: 3, sel: selectedIndex, onTap: onTap),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final IconData icon;
  final IconData? activeIcon;
  final String label;
  final int index;
  final int sel;
  final ValueChanged<int> onTap;

  const _Item({
    required this.icon,
    this.activeIcon,
    required this.label,
    required this.index,
    required this.sel,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final active = index == sel;
    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        padding: EdgeInsets.symmetric(
          horizontal: active ? 16 : 12,
          vertical: 10,
        ),
        decoration: active
            ? BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.tertiary],
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              )
            : null,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              active ? (activeIcon ?? icon) : icon,
              color: active ? Colors.white : AppColors.onSurfaceVariant,
              size: 22,
            ),
            if (active) ...[
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
