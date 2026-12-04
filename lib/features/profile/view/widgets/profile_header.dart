import 'package:flutter/material.dart';

import '../../../../core/constant/app_string.dart';
import '../../../../core/theme/app_colors.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    super.key,
    required this.childName,
    required this.childAge,
    required this.parentName,
    this.childGender, // 'male' / 'female' أو null
  });

  final String childName;
  final int childAge;
  final String parentName;
  final String? childGender;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          childName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              AppStrings.ageYears(childAge),
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            // النوع يظهر بس لو الباك رجّعه
            if (childGender != null) ...[
              const SizedBox(width: 10),
              const Text('|', style: TextStyle(color: AppColors.textHint)),
              const SizedBox(width: 10),
              Text(
                childGender == 'female' ? AppStrings.girl : AppStrings.boy,
                style: const TextStyle(color: AppColors.textBody),
              ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(
          '${AppStrings.parentLabel}: $parentName',
          style: const TextStyle(fontSize: 13, color: AppColors.textBody),
        ),
      ],
    );
  }
}