import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/features/auth/view/widgets/character_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../cubit/register/register_cubit.dart';
import '../../cubit/register/register_state.dart';
import 'age_selector.dart';
import 'register_section_card.dart';

class RegisterChildStep extends StatelessWidget {
  const RegisterChildStep({
    super.key,
    required this.formKey,
    required this.childNameController,
    required this.childAge,
    required this.ageError,
    required this.acceptedTerms,
    required this.onAgeChanged,
    required this.onTermsChanged,
    required this.onRegister,
    required this.characterId,
required this.characterError,
required this.onCharacterChanged,


  });

  final GlobalKey<FormState> formKey;
  final TextEditingController childNameController;
  final int? childAge;
  final bool ageError;
  final bool acceptedTerms;
  final ValueChanged<int> onAgeChanged;
  final ValueChanged<bool> onTermsChanged;
  final VoidCallback onRegister;
  final String? characterId;
final bool characterError;
final ValueChanged<String> onCharacterChanged;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        children: [
          RegisterSectionCard(
            title: AppStrings.childSectionTitle,
            icon: Icons.child_care,
            children: [
              AppTextField(
                controller: childNameController,
                label: AppStrings.childNameLabel,
                hint: AppStrings.childNameHint,
                icon: Icons.person_outline,
                textInputAction: TextInputAction.done,
                validator: Validators.name,
              ),
              const SizedBox(height: 14),
              AgeSelector(
                selected: childAge,
                showError: ageError,
                onChanged: onAgeChanged,
              ),
              const SizedBox(height: 16),
CharacterSelector(
  selectedId: characterId,
  showError: characterError,
  onChanged: onCharacterChanged,
),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Checkbox(
                value: acceptedTerms,
                activeColor: AppColors.buttonPrimary,
                onChanged: (v) => onTermsChanged(v ?? false),
              ),
              const Expanded(
                child: Text(
                  AppStrings.acceptTerms,
                  style: TextStyle(fontSize: 13, color: AppColors.textBody),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          BlocBuilder<RegisterCubit, RegisterState>(
            builder: (context, state) {
              return AppButton(
                text: AppStrings.registerButton,
                icon: Icons.arrow_back,
                isLoading: state is RegisterLoading,
                onPressed: acceptedTerms ? onRegister : null,
              );
            },
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}