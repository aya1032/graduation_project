import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';

class AssessmentIntroScreen extends StatelessWidget {
  const AssessmentIntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/profile_bg.png',
              fit: BoxFit.cover, alignment: Alignment.bottomCenter),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: IconButton(
                      onPressed: () => context.pop(),
                      icon: const Icon(Icons.arrow_back,
                          color: AppColors.textPrimary),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Icon(Icons.assignment_outlined,
                      size: 90, color: AppColors.buttonPrimary),
                  const SizedBox(height: 16),
                  const Text(
                    AppStrings.introTitle,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.w700,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    AppStrings.introSubtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 15, height: 1.6, color: AppColors.textBody),
                  ),
                  const SizedBox(height: 24),
                  const _StepCard(
                    number: '1',
                    title: AppStrings.introStep1Title,
                    text: AppStrings.introStep1Text,
                  ),
                  const SizedBox(height: 12),
                  const _StepCard(
                    number: '2',
                    title: AppStrings.introStep2Title,
                    text: AppStrings.introStep2Text,
                  ),
                  const SizedBox(height: 16),
                  const _Disclaimer(),
                  const Spacer(),
                  AppButton(
                    text: AppStrings.introStart,
                    icon: Icons.arrow_back,
                    // placeholder لحد ما نبني استبيان الأم
                    onPressed: () => context.push('/parent-questionnaire'),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StepCard extends StatelessWidget {
  const _StepCard(
      {required this.number, required this.title, required this.text});

  final String number;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.8),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: AppColors.buttonPrimary,
            child: Text(number,
                style: const TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary)),
                const SizedBox(height: 2),
                Text(text,
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.textBody)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Disclaimer extends StatelessWidget {
  const _Disclaimer();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, color: AppColors.textPrimary, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(AppStrings.introDisclaimer,
                style: TextStyle(
                    fontSize: 12.5, height: 1.5, color: AppColors.textBody)),
          ),
        ],
      ),
    );
  }
}