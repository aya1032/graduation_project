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
    context.read<ForgotPasswordCubit>().sendCode(_emailController.text);
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;

    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        // نتجاهل الأحداث لو الشاشة مش الظاهرة (عشان مفيش SnackBar مكرر)
        if (ModalRoute.of(context)?.isCurrent != true) return;

        if (state is ForgotPasswordCodeSent) {
          context.push('/forgot-password/code');
        }
        if (state is ForgotPasswordError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.screenBackground,
          resizeToAvoidBottomInset: false,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/forget_password_bg.png', fit: BoxFit.cover),
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Align(
                          alignment: AlignmentDirectional.centerStart,
                          child: IconButton(
                            onPressed: () => context.pop(),
                            icon: const Icon(Icons.arrow_back,
                                color: AppColors.textPrimary),
                          ),
                        ),
                        SizedBox(height: h * 0.30),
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
                          controller: _emailController,
                          hint: AppStrings.emailHint,
                          icon: Icons.email_outlined,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          validator: Validators.email,
                        ),
                        const SizedBox(height: 20),
                        AppButton(
                          text: AppStrings.sendCodeButton,
                          icon: Icons.arrow_back,
                          isLoading: state is ForgotPasswordLoading,
                          onPressed: _onSend,
                        ),
                        const SizedBox(height: 16),
                        TextButton.icon(
                          onPressed: () => context.pop(),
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