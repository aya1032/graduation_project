import 'package:aman_graduation_broject/core/di/injection_container.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_local_data_source.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../data/fear_option.dart';

class FearHomeScreen extends StatelessWidget {
  const FearHomeScreen({super.key, required this.fearId});

  final String fearId;

  @override
  Widget build(BuildContext context) {
    final fear = fearOptions.firstWhere(
      (f) => f.id == fearId,
      orElse: () => fearOptions.first,
    );

    return Scaffold(
      backgroundColor: AppColors.fearScreenBackground,
      appBar:  AppBar(
  backgroundColor: Colors.transparent,
  elevation: 0,
  automaticallyImplyLeading: false,
  actions: [
    // تغيير الخوف
    IconButton(
      tooltip: 'تغيير الخوف',
      icon: const Icon(Icons.swap_horiz, color: AppColors.textPrimary),
      onPressed: () => context.go('/fear-selection'),
    ),
    // تسجيل الخروج
    IconButton(
      tooltip: 'تسجيل الخروج',
      icon: const Icon(Icons.logout, color: AppColors.textPrimary),
      onPressed: () async {
        await sl<AuthLocalDataSource>().clearTokens();
        if (context.mounted) context.go('/login');
      },
    ),
  ],
),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(fear.icon, size: 80, color: fear.color),
            const SizedBox(height: 16),
            Text(
              fear.label.replaceAll('\n', ' '),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'قريباً: القصص والفيديوهات والإرشادات',
              style: TextStyle(color: AppColors.textBody),
            ),
          ],
        ),
      ),
    );
  }
}