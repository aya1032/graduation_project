import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/theme/app_colors.dart';

class OtpField extends StatelessWidget {
  const OtpField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.length = 6,
    this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final int length;
  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context) {
    // الأرقام دايماً من الشمال لليمين
    return Directionality(
      textDirection: TextDirection.ltr,
      child: GestureDetector(
        onTap: () => focusNode.requestFocus(),
        child: Stack(
          children: [
            // الخانات
            AnimatedBuilder(
              animation: Listenable.merge([controller, focusNode]),
              builder: (context, _) {
                final text = controller.text;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(length, (i) {
                    final hasDigit = i < text.length;
                    final isActive = focusNode.hasFocus &&
                        i == (text.length < length ? text.length : length - 1);
                    return Container(
                      width: 48,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isActive
                              ? AppColors.fieldBorderFocused
                              : AppColors.fieldBorder,
                          width: isActive ? 2 : 1.2,
                        ),
                      ),
                      child: Text(
                        hasDigit ? text[i] : '',
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    );
                  }),
                );
              },
            ),

            // الحقل الحقيقي المخفي
            Positioned.fill(
              child: Opacity(
                opacity: 0,
                child: TextField(
                  controller: controller,
                  focusNode: focusNode,
                  keyboardType: TextInputType.number,
                  maxLength: length,
                  autofillHints: const [AutofillHints.oneTimeCode],
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(counterText: ''),
                  onChanged: (_) => onChanged?.call(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}