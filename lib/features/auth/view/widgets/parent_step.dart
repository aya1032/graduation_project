import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import 'password_field.dart';
import 'register_section_card.dart';

class RegisterParentStep extends StatelessWidget {
  const RegisterParentStep({
    super.key,
    required this.formKey,
    required this.nameController,
    required this.emailController,
    required this.passwordController,
    required this.confirmController,
    required this.onNext,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController confirmController;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          RegisterSectionCard(
            title: AppStrings.parentSectionTitle,
            icon: Icons.person_outline,
            children: [
              AppTextField(
                controller: nameController,
                label: AppStrings.parentNameLabel,
                hint: AppStrings.parentNameHint,
                icon: Icons.person_outline,
                textInputAction: TextInputAction.next,
                validator: Validators.name,
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: emailController,
                label: AppStrings.emailLabel,
                hint: 'name@example.com',
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                validator: Validators.email,
              ),
              const SizedBox(height: 12),
              PasswordField(
                controller: passwordController,
                label: AppStrings.passwordLabel,
                hint: AppStrings.passwordCreateHint,
                textInputAction: TextInputAction.next,
                validator: Validators.password,
              ),
              const SizedBox(height: 12),
              PasswordField(
                controller: confirmController,
                label: AppStrings.confirmPasswordLabel,
                hint: AppStrings.confirmPasswordHint,
                textInputAction: TextInputAction.done,
                validator: (v) =>
                    Validators.confirmPassword(passwordController.text)(v),
              ),
            ],
          ),
          const SizedBox(height: 20),
          AppButton(
            text: AppStrings.nextButton,
            icon: Icons.arrow_back,
            onPressed: onNext,
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                AppStrings.haveAccount,
                style: TextStyle(color: AppColors.textBody),
              ),
              GestureDetector(
                onTap: () => context.pop(),
                child: const Text(
                  AppStrings.loginLink,
                  style: TextStyle(
                    color: AppColors.link,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}