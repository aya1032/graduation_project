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
          Image.asset('assets/images/welcomee_bg.png', fit: BoxFit.cover),
          // صورة اللوجو (فوق النصوص)
// Positioned(
//   top: h * 0.08,
//   left: 24,
//   right: 24,
//   child: const _HeaderPlaceholder(),
// ),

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
            top: h * 0.41,
            left: 24,
            right: 24,
            child: const Column(
              children: [
                Text(
                  AppStrings.welcomeTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 38,
                    height: 1.4,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: 70),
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
          // Positioned(
          //   top: h * 0.60,
          //   left: 24,
          //   right: 24,
          //   child: const _CardContent(),
          // ),

          // الزر
          Positioned(
            bottom: h * 0.09,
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

// class _HeaderPlaceholder extends StatelessWidget {
//   const _HeaderPlaceholder();

//   @override
//   Widget build(BuildContext context) {
//     // لما الصورة توصل:
//     // return Image.asset('assets/images/login_header.png', height: 260);
//     return Container(
//       height: 120,
//       width: double.infinity,
//       decoration: BoxDecoration(
//         //color: Colors.white.withOpacity(0.5),
//         borderRadius: BorderRadius.circular(28),
//       ),
//       alignment: Alignment.center,
//       child:  Image.asset(
//                 'assets/images/image copy 9.png',
//                 fit: BoxFit.cover,
//                 alignment: Alignment.topCenter, // التلال والبيت تفضل ظاهرة
//               ),
//     );
//   }
// }