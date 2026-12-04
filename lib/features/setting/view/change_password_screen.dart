import 'package:aman_graduation_broject/features/setting/cubit/setting_cubit.dart';
import 'package:aman_graduation_broject/features/setting/cubit/setting_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../auth/view/widgets/password_field.dart';


class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ChangePasswordCubit>().submit(
          current: _currentCtrl.text,
          newPassword: _newCtrl.text,
          confirm: _confirmCtrl.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        final success = state is ChangePasswordSuccess;
        final loading = state is ChangePasswordLoading;
        final error = state is ChangePasswordError ? state : null;

        return Scaffold(
          backgroundColor: const Color.fromARGB(255, 241, 232, 240),
          body: Stack(
            fit: StackFit.expand,
            children: [
              // Image.asset('assets/images/profile_bg.png',
              //     fit: BoxFit.cover, alignment: Alignment.bottomCenter),
              SafeArea(
                child: success
                    ? _SuccessView(onBack: () => context.pop())
                    : SingleChildScrollView(
                        padding: EdgeInsets.fromLTRB(
                          24,
                          0,
                          24,
                          MediaQuery.of(context).viewInsets.bottom + 16,
                        ),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () => context.pop(),
                                    icon: const Icon(Icons.arrow_forward,
                                        color: AppColors.textPrimary),
                                  ),
                                  const Expanded(
                                    child: Text(
                                      AppStrings.changePassword,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textPrimary,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 48),
                                ],
                              ),
                              if (error?.banner != null) ...[
                                const SizedBox(height: 8),
                                _ErrorBanner(text: error!.banner!),
                              ],
                              const SizedBox(height: 86),
                              // const Icon(Icons.lock_rounded,
                              //     size: 110, color: AppColors.buttonPrimary),
                              const SizedBox(height: 24),
                              PasswordField(
                                controller: _currentCtrl,
                                hint: AppStrings.currentPasswordHint,
                                textInputAction: TextInputAction.next,
                                validator: (v) => (v == null || v.isEmpty)
                                    ? 'من فضلك اكتبي كلمة المرور الحالية'
                                    : null,
                              ),
                              if (error?.currentError != null)
                                _FieldError(text: error!.currentError!),
                              const SizedBox(height: 14),
                              PasswordField(
                                controller: _newCtrl,
                                hint: AppStrings.newPasswordFieldHint,
                                textInputAction: TextInputAction.next,
                                validator: Validators.password,
                              ),
                              const SizedBox(height: 14),
                              PasswordField(
                                controller: _confirmCtrl,
                                hint: AppStrings.confirmNewPasswordFieldHint,
                                textInputAction: TextInputAction.done,
                                validator: (v) => Validators.confirmPassword(
                                    _newCtrl.text)(v),
                              ),
                              const SizedBox(height: 14),
                              const _RuleBox(),
                              const SizedBox(height: 24),
                              AppButton(
                                text: loading
                                    ? AppStrings.saving
                                    : AppStrings.savePassword,
                                isLoading: false,
                                onPressed: loading ? null : _onSave,
                              ),
                            ],
                          ),
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FieldError extends StatelessWidget {
  const _FieldError({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: Text(text,
            style: const TextStyle(fontSize: 12, color: AppColors.error)),
      ),
    );
  }
}

class _ErrorBanner extends StatelessWidget {
  const _ErrorBanner({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFE3E8),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.error.withOpacity(0.4)),
      ),
      child: Row(
        children: [
          const Icon(Icons.error, color: AppColors.error, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: const TextStyle(fontSize: 13, color: AppColors.error)),
          ),
        ],
      ),
    );
  }
}

class _RuleBox extends StatelessWidget {
  const _RuleBox();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.fieldBackground.withOpacity(0.9),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline, color: AppColors.textPrimary, size: 20),
          SizedBox(width: 10),
          Expanded(
            child: Text(AppStrings.changePasswordRule,
                style: TextStyle(fontSize: 13, color: AppColors.textBody)),
          ),
        ],
      ),
    );
  }
}

class _SuccessView extends StatelessWidget {
  const _SuccessView({required this.onBack});
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          const Spacer(flex: 2),
          const Icon(Icons.lock_rounded,
              size: 140, color: AppColors.buttonPrimary),
          const SizedBox(height: 24),
          const Text(
            AppStrings.passwordChangedTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const Spacer(flex: 3),
          AppButton(text: AppStrings.backToSettings, onPressed: onBack),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}