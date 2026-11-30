import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/core/di/injection_container.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_local_data_source.dart';
import 'package:aman_graduation_broject/features/fears/data/cubit/fear/fear_cubit.dart';
import 'package:aman_graduation_broject/features/fears/data/cubit/fear/fear_state.dart';

import '../../../core/theme/app_colors.dart';
import '../data/fear_option.dart';

class FearSelectionScreen extends StatelessWidget {
  const FearSelectionScreen({super.key});

  void _onSelect(BuildContext context, FearOption fear) {
    context.read<FearCubit>().selectFear(fear.id);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<FearCubit, FearState>(
      listener: (context, state) {
        if (state is FearSaved) {
          context.push('/fear-home/${state.fearId}');
        }
        if (state is FearError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      child: Scaffold(
        // مؤقت: زر الخروج للتجربة. شيلي الـ appBar لما تخلصي التجارب
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.logout, color: AppColors.textPrimary),
              onPressed: () async {
                await sl<AuthLocalDataSource>().clearTokens();
                if (context.mounted) context.go('/login');
              },
            ),
          ],
        ),
        extendBodyBehindAppBar: true,
        backgroundColor: AppColors.fearScreenBackground,
        body: Stack(
          fit: StackFit.expand,
          children: [
            // الخلفية
            Image.asset(
              'assets/images/image copy 12.png',
              fit: BoxFit.cover,
              alignment: Alignment.bottomCenter,
            ),

            // المحتوى (الشاشة كلها Scroll)
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 16),
                    const _HeaderLogo(),
                    const SizedBox(height: 24),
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
                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: fearOptions.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 16,
                        crossAxisSpacing: 16,
                        childAspectRatio: 0.95,
                      ),
                      itemBuilder: (context, i) {
                        final fear = fearOptions[i];
                        return BlocBuilder<FearCubit, FearState>(
                          builder: (context, state) {
                            final isSaving = state is FearSaving &&
                                state.fearId == fear.id;
                            final isSelected = isSaving ||
                                (state is FearSaved &&
                                    state.fearId == fear.id);
                            return _FearCard(
                              fear: fear,
                              isLoading: isSaving,
                              isSelected: isSelected,
                              onTap: () => _onSelect(context, fear),
                            );
                          },
                        );
                      },
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FearCard extends StatelessWidget {
  const _FearCard({
    required this.fear,
    required this.onTap,
    this.isLoading = false,
    this.isSelected = false,
  });

  final FearOption fear;
  final VoidCallback onTap;
  final bool isLoading;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    final enabled = fear.isAvailable;

    return Opacity(
      opacity: enabled ? 1 : 0.5,
      child: Material(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(24),
        elevation: enabled ? 2 : 0,
        shadowColor: Colors.black12,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: enabled ? onTap : null,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected ? Colors.blue : AppColors.cardBorder,
                width: isSelected ? 2.5 : 1.5,
              ),
            ),
            padding: const EdgeInsets.all(12),
            child: Stack(
              children: [
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 76,
                        height: 76,
                        decoration: BoxDecoration(
                          color: fear.color.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: isLoading
                            ? Padding(
                                padding: const EdgeInsets.all(22),
                                child: CircularProgressIndicator(
                                  strokeWidth: 3,
                                  color: fear.color,
                                ),
                              )
                            : Icon(fear.icon, size: 40, color: fear.color),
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
                if (!enabled)
                  Align(
                    alignment: AlignmentDirectional.topStart,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.textPrimary,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text(
                        AppStrings.comingSoon,
                        style: TextStyle(fontSize: 11, color: Colors.white),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// لوجو صغير في النص فوق
class _HeaderLogo extends StatelessWidget {
  const _HeaderLogo();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Image.asset(
        'assets/images/image copy 9.png', // غيّري الاسم لو مختلف (من غير مسافات)
        height: 56,
        fit: BoxFit.contain,
      ),
    );
  }
}