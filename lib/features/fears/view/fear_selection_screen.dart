import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/core/di/injection_container.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_local_data_source.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../data/fear_option.dart';

class FearSelectionScreen extends StatelessWidget {
  const FearSelectionScreen({super.key});

  void _onSelect(BuildContext context, FearOption fear) {
    // مؤقتاً: صفحة ابتدائية لحد ما القصص والفيديوهات يجهزوا
    context.push('/fear-home/${fear.id}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fear Selection'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await sl<AuthLocalDataSource>().clearToken();
              if (context.mounted) context.go('/login');
            },
          ),
        ],
      ),
      
      backgroundColor: AppColors.fearScreenBackground,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const SizedBox(height: 16),
              const _LogoPlaceholder(),
              const SizedBox(height: 28),
              const Text(
                AppStrings.fearTitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 24,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                AppStrings.fearSubtitle,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: AppColors.textBody,
                ),
              ),
              const SizedBox(height: 28),
              Expanded(
                child: GridView.builder(
                  itemCount: fearOptions.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, i) => _FearCard(
                    fear: fearOptions[i],
                    onTap: () => _onSelect(context, fearOptions[i]),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FearCard extends StatelessWidget {
  const _FearCard({required this.fear, required this.onTap});

  final FearOption fear;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.cardBackground,
      borderRadius: BorderRadius.circular(24),
      elevation: 2,
      shadowColor: Colors.black12,
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: AppColors.cardBorder, width: 1.5),
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // مؤقت: أيقونة. لما الصور توصل: Image.asset(..., height: 70)
              Container(
                width: 76,
                height: 76,
                decoration: BoxDecoration(
                  color: fear.color.withOpacity(0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(fear.icon, size: 40, color: fear.color),
              ),
              const SizedBox(height: 12),
              Text(
                fear.label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                  color: AppColors.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// مؤقت: لحد ما لوجو التطبيق يوصل
class _LogoPlaceholder extends StatelessWidget {
  const _LogoPlaceholder();

  @override
  Widget build(BuildContext context) {
    // لما اللوجو يوصل: return Image.asset('assets/images/logo.png', height: 60);
    return const Text(
      AppStrings.appName,
      style: TextStyle(
        fontSize: 34,
        fontWeight: FontWeight.w900,
        color: AppColors.textPrimary,
      ),
    );
  }
}