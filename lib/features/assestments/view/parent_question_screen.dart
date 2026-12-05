import 'package:aman_graduation_broject/features/assestments/data/cubit/parent_question_cubit.dart';
import 'package:aman_graduation_broject/features/assestments/data/cubit/parent_question_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/theme/app_colors.dart';


class ParentQuestionnaireScreen extends StatelessWidget {
  const ParentQuestionnaireScreen({super.key});

  void _onBack(BuildContext context) {
    if (!context.read<ParentQuestionnaireCubit>().back()) context.pop();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ParentQuestionnaireCubit, ParentQuestionnaireState>(
      listener: (context, state) {
        if (state is QuestionnaireCompleted) {
          // لاحقاً: خط الأساس ثم إرسال الإجابات
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('تم: ${state.answers.length} إجابة')),
          );
        }
      },
      builder: (context, state) {
        return PopScope(
          canPop: !(state is QuestionnaireInProgress && state.index > 0),
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) context.read<ParentQuestionnaireCubit>().back();
          },
          child: Scaffold(
            backgroundColor: AppColors.screenBackground,
            body: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/images/profile_bg.png',
                    fit: BoxFit.cover, alignment: Alignment.bottomCenter),
                SafeArea(child: _body(context, state)),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _body(BuildContext context, ParentQuestionnaireState state) {
    if (state is QuestionnaireLoading || state is QuestionnaireCompleted) {
      return const Center(child: CircularProgressIndicator());
    }
    if (state is QuestionnaireError) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(state.message),
            TextButton(
              onPressed: () => context.read<ParentQuestionnaireCubit>().load(),
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      );
    }

    final s = state as QuestionnaireInProgress;
    final total = s.questions.length;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Row(
            children: [
              IconButton(
                onPressed: () => _onBack(context),
                icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
              ),
              const Expanded(
                child: Text(
                  AppStrings.parentQuestionsTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 48),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            AppStrings.questionOf(s.index + 1, total),
            style: const TextStyle(color: AppColors.textBody),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: LinearProgressIndicator(
              value: (s.index + 1) / total,
              minHeight: 8,
              backgroundColor: Colors.white,
              color: AppColors.buttonPrimary,
            ),
          ),
          const Spacer(),
          Text(
            s.current.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 22,
              height: 1.5,
              fontWeight: FontWeight.w700,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 32),
          for (final o in s.current.options) ...[
            _OptionButton(
              label: o.label,
              selected: s.currentAnswer == o.value,
              onTap: () =>
                  context.read<ParentQuestionnaireCubit>().answer(o.value),
            ),
            const SizedBox(height: 12),
          ],
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

class _OptionButton extends StatelessWidget {
  const _OptionButton(
      {required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          backgroundColor:
              selected ? AppColors.buttonPrimary : Colors.white.withOpacity(0.85),
          side: BorderSide(
            color: selected ? AppColors.buttonPrimary : AppColors.fieldBorder,
            width: 1.5,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : AppColors.textPrimary,
          ),
        ),
      ),
    );
  }
}