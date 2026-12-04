import 'package:flutter/material.dart';

import '../../../../core/constant/app_string.dart';
import '../../../../core/theme/app_colors.dart';

class ProgramCard extends StatelessWidget {
  const ProgramCard({super.key, this.onStart});

  /// null = زر "ابدأ التقييم" معطّل لحد ما صفحة الأسئلة تجهز
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.75),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        children: [
          const Icon(Icons.explore_outlined,
              size: 40, color: AppColors.buttonPrimary),
          const SizedBox(height: 8),
          const Text(
            AppStrings.notAssessedTitle,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: 220,
            child: ElevatedButton(
              onPressed: onStart,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonPrimary,
                foregroundColor: Colors.white,
                disabledBackgroundColor: AppColors.buttonDisabled,
                disabledForegroundColor: Colors.white,
                minimumSize: const Size.fromHeight(48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
              ),
              child: const Text(
                AppStrings.startAssessment,
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}