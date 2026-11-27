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
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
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