import 'package:aman_graduation_broject/features/setting/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:aman_graduation_broject/features/setting/cubit/edit_profile/edit_profile_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constant/app_string.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/validators.dart';
import '../../../core/widgets/app_button.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../auth/view/widgets/age_selector.dart';
import '../../profile/cubit/profile_cubit.dart';
import '../../profile/cubit/profile_state.dart';


class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _parentCtrl;
  late final TextEditingController _childCtrl;
  int? _age;

  @override
  void initState() {
    super.initState();
    final state = context.read<ProfileCubit>().state;
    final user = state is ProfileLoaded ? state.user : null;
    _parentCtrl = TextEditingController(text: user?.parentName ?? '');
    _childCtrl = TextEditingController(text: user?.childName ?? '');
    _age = user?.childAge;
  }

  @override
  void dispose() {
    _parentCtrl.dispose();
    _childCtrl.dispose();
    super.dispose();
  }

  void _onSave() {
    if (!_formKey.currentState!.validate() || _age == null) return;
    context.read<EditProfileCubit>().save(
          parentName: _parentCtrl.text,
          childName: _childCtrl.text,
          childAge: _age!,
        );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EditProfileCubit, EditProfileState>(
      listener: (context, state) {
        if (state is EditProfileSuccess) {
          context.read<ProfileCubit>().load(); // تحديث البروفايل
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text(AppStrings.profileUpdated)),
          );
          context.pop();
        }
        if (state is EditProfileError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.screenBackground,
          body: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/profile_bg.png',
                  fit: BoxFit.cover, alignment: Alignment.bottomCenter),
              SafeArea(
                child: SingleChildScrollView(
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
                              icon: const Icon(Icons.arrow_back,
                                  color: AppColors.textPrimary),
                            ),
                            const Expanded(
                              child: Text(
                                AppStrings.editProfileTitle,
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
                        const SizedBox(height: 20),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.75),
                            borderRadius: BorderRadius.circular(26),
                          ),
                          child: Column(
                            children: [
                              AppTextField(
                                controller: _parentCtrl,
                                label: AppStrings.parentNameLabel,
                                hint: AppStrings.parentNameHint,
                                icon: Icons.person_outline,
                                textInputAction: TextInputAction.next,
                                validator: Validators.name,
                              ),
                              const SizedBox(height: 14),
                              AppTextField(
                                controller: _childCtrl,
                                label: AppStrings.childNameLabel,
                                hint: AppStrings.childNameHint,
                                icon: Icons.child_care,
                                textInputAction: TextInputAction.done,
                                validator: Validators.name,
                              ),
                              const SizedBox(height: 16),
                              AgeSelector(
                                selected: _age,
                                showError: false,
                                onChanged: (a) => setState(() => _age = a),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        AppButton(
                          text: AppStrings.saveChanges,
                          isLoading: state is EditProfileLoading,
                          onPressed: _onSave,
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