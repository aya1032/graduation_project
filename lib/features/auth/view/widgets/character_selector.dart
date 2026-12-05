import 'package:aman_graduation_broject/features/auth/data/model/character_option.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';


class CharacterSelector extends StatelessWidget {
  const CharacterSelector({
    super.key,
    required this.selectedId,
    required this.onChanged,
    this.showError = false,
  });

  final String? selectedId;
  final ValueChanged<String> onChanged;
  final bool showError;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'اختاري الشخصية المفضلة لطفلك',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: characterOptions.map((c) {
            final isSelected = selectedId == c.id;
            return GestureDetector(
              onTap: () => onChanged(c.id),
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    width: 62,
                    height: 62,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.white,
                      border: Border.all(
                        color: isSelected
                            ? AppColors.buttonPrimary
                            : AppColors.fieldBorder,
                        width: isSelected ? 3 : 1.5,
                      ),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.asset(
                      c.asset,
                      fit: BoxFit.cover,
                     errorBuilder: (_, error, __) {
  debugPrint('IMAGE ERROR: $error');
  return const Icon(Icons.face, color: AppColors.textHint);
},
                    ),
                  ),
                  Positioned(
                    bottom: -2,
                    right: -2,
                    child: Container(
                      width: 22,
                      height: 22,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: isSelected
                            ? AppColors.buttonPrimary
                            : AppColors.textPrimary,
                      ),
                      child: Text(
                        '${c.number}',
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        if (showError) ...[
          const SizedBox(height: 6),
          const Text(
            'من فضلك اختاري شخصية',
            style: TextStyle(fontSize: 12, color: AppColors.error),
          ),
        ],
      ],
    );
  }
}