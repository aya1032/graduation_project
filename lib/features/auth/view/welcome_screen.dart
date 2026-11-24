import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  void _next(BuildContext context) => context.go('/fear-selection');

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: AppColors.screenBackground,
      body: Stack(
        fit: StackFit.expand,
        children: [
          // الخلفية (فيها الأم والمستطيل والحبة البنفسجي)
          Image.asset('assets/images/welcome_bg.png', fit: BoxFit.cover),

          // زر تخطي
          // SafeArea(
          //   child: Align(
          //     alignment: AlignmentDirectional.topEnd,
          //     child: Padding(
          //       padding: const EdgeInsets.symmetric(horizontal: 16),
          //       child: TextButton(
          //         onPressed: () => _next(context),
          //         child: const Text(
          //           AppStrings.welcomeSkip,
          //           style: TextStyle(
          //             color: AppColors.link,
          //             fontWeight: FontWeight.w600,
          //           ),
          //         ),
          //       ),
          //     ),
          //   ),
          // ),

          // العنوان + الجملة (بين الأم والمستطيل)
          Positioned(
            top: h * 0.375,
            left: 24,
            right: 24,
            child: const Column(
              children: [
                Text(
                  AppStrings.welcomeTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 26,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  AppStrings.welcomeSubtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.6,
                    color: AppColors.textBody,
                  ),
                ),
              ],
            ),
          ),

          // نص داخل المستطيل (تحت الحبة البنفسجي)
          Positioned(
            top: h * 0.60,
            left: 24,
            right: 24,
            child: const _CardContent(),
          ),

          // الزر
          Positioned(
            bottom: h * 0.12,
            left: 24,
            right: 24,
            child: AppButton(
              text: AppStrings.welcomeStart,
              icon: Icons.arrow_back,
              onPressed: () => _next(context),
            ),
          ),
        ],
      ),
    );
  }
}

class _CardContent extends StatelessWidget {
  const _CardContent();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      width: double.infinity,
      child: Padding(
        // end = الشمال في RTL: نسيب مساحة للمفكرة
        padding: EdgeInsetsDirectional.only(start: 28, end: 110),
        child: Text(
          AppStrings.welcomeCardText,
          textAlign: TextAlign.start, // يمين في RTL
          style: TextStyle(
            fontSize: 14,
            height: 1.7,
            color: AppColors.textBody,
          ),
        ),
      ),
    );
  }
}