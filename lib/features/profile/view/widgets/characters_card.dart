import 'package:flutter/material.dart';

import '../../../../core/constant/app_string.dart';
import '../../../../core/theme/app_colors.dart';

class CharactersCard extends StatelessWidget {
  const CharactersCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(26),
      ),
      child: const Column(
        children: [
          Text(
            AppStrings.favoriteCharacters,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 10),
          Icon(Icons.star_rounded, color: AppColors.buttonDisabled, size: 28),
          SizedBox(height: 6),
          Text(
            AppStrings.noCharacters,
            style: TextStyle(fontSize: 13, color: AppColors.textBody),
          ),
        ],
      ),
    );
  }
}