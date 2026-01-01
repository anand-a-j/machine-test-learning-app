import 'package:flutter/material.dart';

class BottomNavItem {
  final IconData icon;
  final String label;

  const BottomNavItem({required this.icon, required this.label});
}

final List<BottomNavItem> bottomNavItems = [
  BottomNavItem(icon: Icons.home, label: 'Home'),
  BottomNavItem(icon: Icons.play_circle, label: 'Courses'),
  BottomNavItem(icon: Icons.local_fire_department, label: 'Streak'),
  BottomNavItem(icon: Icons.person, label: 'Profile'),
];
