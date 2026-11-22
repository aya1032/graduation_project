import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_cubit.dart';
import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';


import '../../../core/theme/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';


class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _onSend() {
    if (!_formKey.currentState!.validate()) return;
    context.read<ForgotPasswordCubit>().sendResetLink(_emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (state is ForgotPasswordError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message)),
          );
        }
      },
      builder: (context, state) {
        final sent = state is ForgotPasswordSent;

        return Scaffold(
          backgroundColor: AppColors.screenBackground,
          resizeToAvoidBottomInset: false,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/auth_bg.png',
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Column(
                    children: [
                      // زر الرجوع
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: IconButton(
                          onPressed: () => context.pop(),
                          icon: const Icon(
                            Icons.arrow_back,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      const _EnvelopePlaceholder(),
                      const SizedBox(height: 28),

                      // تبديل المحتوى حسب الحالة
                      if (sent)
                        _SentContent(onBack: () => context.pop())
                      else
                        _FormContent(
                          formKey: _formKey,
                          controller: _emailController,
                          isLoading: state is ForgotPasswordLoading,
                          onSend: _onSend,
                          onBack: () => context.pop(),
                        ),
                    ],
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

// ---------- محتوى الفورم (الحالة العادية) ----------
class _FormContent extends StatelessWidget {
  const _FormContent({
    required this.formKey,
    required this.controller,
    required this.isLoading,
    required this.onSend,
    required this.onBack,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;
  final bool isLoading;
  final VoidCallback onSend;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          const Text(
            AppStrings.forgotTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            AppStrings.forgotSubtitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 15,
              height: 1.7,
              color: AppColors.textBody,
            ),
          ),
          const SizedBox(height: 28),
          AppTextField(
            controller: controller,
            hint: AppStrings.emailHint,
            icon: Icons.email_outlined,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            validator: Validators.email,
          ),
          const SizedBox(height: 20),
          AppButton(
            text: AppStrings.sendResetLink,
            icon: Icons.arrow_back,
            isLoading: isLoading,
            onPressed: onSend,
          ),
          const SizedBox(height: 16),
          TextButton.icon(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back,
                size: 18, color: AppColors.link),
            label: const Text(
              AppStrings.backToLogin,
              style: TextStyle(
                color: AppColors.link,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ---------- محتوى رسالة التأكيد ----------
class _SentContent extends StatelessWidget {
  const _SentContent({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          AppStrings.linkSentTitle,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          AppStrings.linkSentMessage,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            height: 1.7,
            color: AppColors.textBody,
          ),
        ),
        const SizedBox(height: 32),
        AppButton(
          text: AppStrings.backToLogin,
          icon: Icons.arrow_back,
          onPressed: onBack,
        ),
      ],
    );
  }
}

// مؤقت: لحد ما صورة المظروف توصل
class _EnvelopePlaceholder extends StatelessWidget {
  const _EnvelopePlaceholder();

  @override
  Widget build(BuildContext context) {
    // لما الصورة توصل:
    // return Image.asset('assets/images/forgot_envelope.png', height: 200);
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(28),
      ),
      alignment: Alignment.center,
      child: const Icon(
        Icons.mark_email_unread_outlined,
        size: 72,
        color: AppColors.textPrimary,
      ),
    );
  }
}