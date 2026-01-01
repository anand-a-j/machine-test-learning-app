import 'package:flutter/material.dart';
import 'package:trogon_learning/core/extension/common.dart';

import '../../../model/bottom_nav_item.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onChange;

  const CustomBottomNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onChange,
  });

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: context.onPrimary,
      child: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: context.onPrimary,
            boxShadow: [
              BoxShadow(
                blurRadius: 6,
                offset: const Offset(0, -3),
                color: context.secondary.withValues(alpha: 0.02),
              ),
              BoxShadow(
                blurRadius: 10,
                offset: const Offset(0, -10),
                color: context.secondary.withValues(alpha: 0.02),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(bottomNavItems.length, (index) {
              return _BottomNavItem(
                item: bottomNavItems[index],
                isSelected: currentIndex == index,
                onTap: () => onChange(index),
              );
            }),
          ),
        ),
      ),
    );
  }
}


class _BottomNavItem extends StatelessWidget {
  final BottomNavItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? context.primary : context.surface;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(item.icon, color: color),
          const SizedBox(height: 5),
          Text(
            item.label,
            style: context.bodyMedium?.copyWith(
              fontSize: 13.75,
              fontWeight: FontWeight.w500,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}
