import 'package:aman_graduation_broject/features/profile/cubit/profile_cubit.dart';
import 'package:aman_graduation_broject/features/setting/view/widgets/setting_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/di/injection_container.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/data/data sources/auth_local_data_source.dart';


class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _notifications = true; // UI بس لحد ما نعمل إشعارات

  void _soon() {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(const SnackBar(content: Text(AppStrings.soon)));
  }

  Future<void> _logout() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text(AppStrings.confirmLogoutTitle),
        content: const Text(AppStrings.confirmLogoutText),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(AppStrings.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text(AppStrings.confirm),
          ),
        ],
      ),
    );
    if (ok != true) return;

    await sl<AuthLocalDataSource>().clearTokens();
    if (mounted) context.go('/login');
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Image.asset(
          'assets/images/profile_bg.png',
          fit: BoxFit.cover,
          alignment: Alignment.bottomCenter,
        ),
        SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            children: [
              const SizedBox(height: 16),
              const Center(
                child: Text(
                  AppStrings.settingsTitle,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SettingsTile(
                icon: Icons.person_outline,
                title: AppStrings.editProfile,
                subtitle: AppStrings.editProfileSub,
                // settings_tab.dart
onTap: () {
  final profileCubit = context.read<ProfileCubit>();
  context.push('/edit-profile', extra: profileCubit);
},
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.lock_outline,
                title: AppStrings.changePassword,
                onTap: () => context.push('/change-password'),
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.notifications_none,
                title: AppStrings.notifications,
                trailing: Switch(
                  value: _notifications,
                  activeColor: Colors.white,
                  activeTrackColor: AppColors.buttonPrimary,
                  onChanged: (v) => setState(() => _notifications = v),
                ),
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.info_outline,
                title: AppStrings.aboutApp,
                onTap: _soon,
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.delete_outline,
                title: AppStrings.deleteAccount,
                subtitle: AppStrings.deleteAccountSub,
                onTap: _soon, // نفعّله بعد ما الباك يصلّح deleteOne
              ),
              const SizedBox(height: 12),
              SettingsTile(
                icon: Icons.logout,
                title: AppStrings.logout,
                onTap: _logout,
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}