import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key, this.assetPath});

  /// مسار صورة الشخصية الكرتونية. null = أيقونة شخص
  final String? assetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 130,
      height: 130,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.fieldBackground,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 12)],
      ),
      clipBehavior: Clip.antiAlias,
      child: assetPath != null
          ? Image.asset(assetPath!, fit: BoxFit.cover)
          : const Icon(Icons.person, size: 76, color: AppColors.buttonPrimary),
    );
  }
}