import 'package:aman_graduation_broject/core/constant/app_string.dart';
import 'package:aman_graduation_broject/features/auth/view/widgets/child_step.dart';
import 'package:aman_graduation_broject/features/auth/view/widgets/parent_step.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../core/theme/app_colors.dart';
import '../cubit/register/register_cubit.dart';
import '../cubit/register/register_state.dart';


class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _parentFormKey = GlobalKey<FormState>();
  final _childFormKey = GlobalKey<FormState>();

  final _parentNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  final _childNameController = TextEditingController();

  int _step = 1;
  int? _childAge;
  bool _ageError = false;
  bool _acceptedTerms = false;
  String? _characterId;
  bool _characterError = false;

  @override
  void dispose() {
    _parentNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    _childNameController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (!_parentFormKey.currentState!.validate()) return;
    setState(() => _step = 2);
  }

  void _onBack() {
    if (_step == 2) {
      setState(() => _step = 1);
    } else {
      context.pop();
    }
  }

 void _onRegister() {
  final formValid = _childFormKey.currentState!.validate();
  if (_childAge == null) setState(() => _ageError = true);
  if (_characterId == null) setState(() => _characterError = true);
  if (!formValid || _childAge == null || _characterId == null) return;

  context.read<RegisterCubit>().register(
        parentName: _parentNameController.text,
        email: _emailController.text,
        password: _passwordController.text,
        confirmPassword: _confirmController.text,
        childName: _childNameController.text,
        childAge: _childAge!,
        characterId: _characterId!,
      );
}

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _step == 1,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step = 1);
      },
      child: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterSuccess) context.go('/welcome');
          if (state is RegisterError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
        },
        child: Scaffold(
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
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: IconButton(
                          onPressed: _onBack,
                          icon: const Icon(
                            Icons.arrow_back,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      const _HeaderPlaceholder(),
                      const SizedBox(height: 9),
                      // const Text(
                      //   AppStrings.registerTitle,
                      //   style: TextStyle(
                      //     fontSize: 26,
                      //     fontWeight: FontWeight.w700,
                      //     color: AppColors.textPrimary,
                      //   ),
                      // ),
                      // const SizedBox(height: 4),
                      // Text(
                      //   AppStrings.stepOf(_step),
                      //   style: const TextStyle(
                      //     fontSize: 13,
                      //     color: AppColors.textBody,
                      //   ),
                      // ),
                      const SizedBox(height: 16),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        child: _step == 1
                            ? RegisterParentStep(
                                key: const ValueKey(1),
                                formKey: _parentFormKey,
                                nameController: _parentNameController,
                                emailController: _emailController,
                                passwordController: _passwordController,
                                confirmController: _confirmController,
                                onNext: _onNext,
                              )
                            : RegisterChildStep(
                                key: const ValueKey(2),
                                formKey: _childFormKey,
                                childNameController: _childNameController,
                                childAge: _childAge,
                                ageError: _ageError,
                                acceptedTerms: _acceptedTerms,
                                characterId: _characterId,
                                characterError: _characterError,
                                onCharacterChanged: (id) => setState(() {
                                _characterId = id;
                                _characterError = false;
                                        }),
                                onAgeChanged: (age) => setState(() {
                                  _childAge = age;
                                  _ageError = false;
                                }),
                                onTermsChanged: (v) =>
                                    setState(() => _acceptedTerms = v),
                                onRegister: _onRegister,
                              ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeaderPlaceholder extends StatelessWidget {
  const _HeaderPlaceholder();

  @override
  Widget build(BuildContext context) {
    // لما الصورة توصل:
    // return Image.asset('assets/images/login_header.png', height: 260);
    return Container(
      height: 120,
      width: double.infinity,
      decoration: BoxDecoration(
        //color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(28),
      ),
      alignment: Alignment.center,
      child:  Image.asset(
                'assets/images/image copy 9.png',
                fit: BoxFit.cover,
                alignment: Alignment.topCenter, // التلال والبيت تفضل ظاهرة
              ),
    );
  }
}