import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:flutter/material.dart';

class FearOption {
  const FearOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.color,
    this.isAvailable = false, // الافتراضي: مش متاح
  });

  final String id;
  final String label;
  final IconData icon;
  final Color color;
  final bool isAvailable;
}

const fearOptions = [
  FearOption(
    id: 'darkness',
    label: AppStrings.fearDark,
    icon: Icons.nightlight_round,
    color: Color(0xFF9B8CE8),
    isAvailable: true, // الوحيد المتاح
  ),
  FearOption(
    id: 'separation',
    label: AppStrings.fearSeparation,
    icon: Icons.home_rounded,
    color: Color(0xFFF08A6B),
  ),
  FearOption(
    id: 'doctor',
    label: AppStrings.fearDoctor,
    icon: Icons.local_hospital_rounded,
    color: Color(0xFF5BC0BE),
  ),
  FearOption(
    id: 'loud_sound',
    label: AppStrings.fearLoudSound,
    icon: Icons.volume_up_rounded,
    color: Color(0xFFF2B84B),
  ),
];