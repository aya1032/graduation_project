import 'package:aman_graduation_broject/features/auth/data/model/character_option.dart';
import 'package:aman_graduation_broject/features/profile/view/widgets/state_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/theme/app_colors.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import 'widgets/characters_card.dart';
import 'widgets/profile_avatar.dart';
import 'widgets/profile_header.dart';
import 'widgets/program_card.dart';


class ProfileTab extends StatelessWidget {
  const ProfileTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // Image.asset(
        //   'assets/images/profile_bg.png',
        //   fit: BoxFit.cover,
        //   alignment: Alignment.bottomCenter,
        // ),
        SafeArea(
          child: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              if (state is ProfileLoading) {
                return const Center(child: CircularProgressIndicator());
              }
              if (state is ProfileError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.message,
                          style: const TextStyle(color: AppColors.textBody)),
                      TextButton(
                        onPressed: () => context.read<ProfileCubit>().load(),
                        child: const Text('إعادة المحاولة'),
                      ),
                    ],
                  ),
                );
              }

              final user = (state as ProfileLoaded).user;

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 12),
                    // Image.asset('assets/images/image copy 9.png',
                    //     height: 40, fit: BoxFit.contain),
                    const SizedBox(height: 20),
                    //const ProfileAvatar(), // assetPath: لما نبني اختيار الشخصية
                    ProfileAvatar(
                      
  assetPath: characterAssetById(
    user.interests.isNotEmpty ? user.interests.first : null,
  ),
),
                    const SizedBox(height: 14),
                    ProfileHeader(
                      childName: user.childName,
                      childAge: user.childAge,
                      parentName: user.parentName,
                      childGender: user.childGender,
                    ),
                    const SizedBox(height: 20),
                    ProgramCard(onStart: () => context.push('/assessment-intro')), // onStart: لما صفحة الأسئلة تجهز
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: StatCard(
                            icon: Icons.star_rounded,
                            iconColor: const Color(0xFFF2B84B),
                            value: '0',
                            label: AppStrings.starsBalance,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Expanded(
                          child: StatCard(
                            icon: Icons.access_time,
                            iconColor: AppColors.buttonPrimary,
                            value: '0',
                            label: AppStrings.remainingSessions,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: StatCard(
                            icon: Icons.check_circle,
                            iconColor: const Color(0xFF4CC38A),
                            value: '0',
                            label: AppStrings.completedSessions,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    const CharactersCard(),
                    const SizedBox(height: 24),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}