import 'package:flutter/material.dart';

class UserProfile {
  final String name;
  final String avatarUrl;

  const UserProfile({
    required this.name,
    required this.avatarUrl,
  });
}

class ProfileMenuItem {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final bool isLogout;

  const ProfileMenuItem({
    required this.icon,
    required this.label,
    required this.onTap,
    this.isLogout = false,
  });
}
