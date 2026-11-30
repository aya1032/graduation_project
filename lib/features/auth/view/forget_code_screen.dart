import 'dart:async';

import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_cubit.dart';
import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/widgets/app_button.dart';

import 'widgets/otp_field.dart';

class ForgotCodeScreen extends StatefulWidget {
  const ForgotCodeScreen({super.key});

  @override
  State<ForgotCodeScreen> createState() => _ForgotCodeScreenState();
}

class _ForgotCodeScreenState extends State<ForgotCodeScreen> {
  static const _resendSeconds = 60;

  final _codeController = TextEditingController();
  final _focusNode = FocusNode();
  Timer? _timer;
  int _secondsLeft = _resendSeconds;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _codeController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    setState(() => _secondsLeft = _resendSeconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
      }
      if (mounted) setState(() => _secondsLeft--);
    });
  }

  String get _timeText {
    final s = _secondsLeft.clamp(0, _resendSeconds);
    return '00:${s.toString().padLeft(2, '0')}';
  }

  void _onVerify() {
    final code = _codeController.text;
    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text(AppStrings.codeIncomplete)),
      );
      return;
    }
    context.read<ForgotPasswordCubit>().verifyCode(code);
  }

  void _onResend() {
    _codeController.clear();
    context.read<ForgotPasswordCubit>().resendCode();
  }

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final canResend = _secondsLeft <= 0;

    return BlocConsumer<ForgotPasswordCubit, ForgotPasswordState>(
      listener: (context, state) {
        if (ModalRoute.of(context)?.isCurrent != true) return;

        if (state is ForgotPasswordCodeVerified) {
          context.push('/forgot-password/new-password');
        }
        if (state is ForgotPasswordCodeResent) _startTimer();
        if (state is ForgotPasswordError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        final isLoading = state is ForgotPasswordLoading;

        return Scaffold(
          backgroundColor: AppColors.screenBackground,
          resizeToAvoidBottomInset: false,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/code_bg.png',
                  fit: BoxFit.cover),
              SafeArea(
                child: SingleChildScrollView(
                  padding: EdgeInsets.only(
                    left: 24,
                    right: 24,
                    bottom: MediaQuery.of(context).viewInsets.bottom,
                  ),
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
                      SizedBox(height: h * 0.28),
                      const Text(
                        AppStrings.codeTitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w700,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        AppStrings.codeSubtitle,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.7,
                          color: AppColors.textBody,
                        ),
                      ),
                      const SizedBox(height: 28),
                      OtpField(
                        controller: _codeController,
                        focusNode: _focusNode,
                      ),
                      const SizedBox(height: 24),

                      // إعادة الإرسال + العدّاد
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed:
                                (canResend && !isLoading) ? _onResend : null,
                            child: Text(
                              AppStrings.resendCode,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                color: canResend
                                    ? AppColors.link
                                    : AppColors.textHint,
                              ),
                            ),
                          ),
                          if (!canResend)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.fieldBackground,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.access_time,
                                      size: 16,
                                      color: AppColors.textPrimary),
                                  const SizedBox(width: 6),
                                  Text(
                                    _timeText,
                                    style: const TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 28),

                      AppButton(
                        text: AppStrings.verifyButton,
                        icon: Icons.arrow_back,
                        isLoading: isLoading,
                        onPressed: _onVerify,
                      ),
                      const SizedBox(height: 16),
                      TextButton.icon(
                        onPressed: () => context.go('/login'),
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
            ],
          ),
        );
      },
    );
  }
}