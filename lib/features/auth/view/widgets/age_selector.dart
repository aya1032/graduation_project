import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:flutter/material.dart';


import '../../../../core/theme/app_colors.dart';

class AgeSelector extends StatelessWidget {
  const AgeSelector({
    super.key,
    required this.selected,
    required this.showError,
    required this.onChanged,
  });

  final int? selected;
  final bool showError;
  final ValueChanged<int> onChanged;

  static const _ages = [3, 4, 5, 6, 7, 8, 9, 10];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          AppStrings.childAgeLabel,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 2),
        const Text(
          AppStrings.childAgeHint,
          style: TextStyle(fontSize: 12, color: AppColors.textBody),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _ages.map((age) {
            final isSelected = selected == age;
            return GestureDetector(
              onTap: () => onChanged(age),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.buttonPrimary
                      : AppColors.fieldBackground,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.buttonPrimary
                        : AppColors.fieldBorder,
                  ),
                ),
                child: Text(
                  AppStrings.yearsLabel(age),
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? Colors.white : AppColors.textBody,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (showError) ...[
          const SizedBox(height: 6),
          const Text(
            AppStrings.childAgeRequired,
            style: TextStyle(fontSize: 12, color: AppColors.error),
          ),
        ],
      ],
    );
  }
}