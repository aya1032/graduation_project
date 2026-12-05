import 'package:aman_graduation_broject/core/di/injection_container.dart';
import 'package:aman_graduation_broject/features/assestments/data/cubit/parent_question_cubit.dart';
import 'package:aman_graduation_broject/features/assestments/data/repositories/assestment_repository.dart';
import 'package:aman_graduation_broject/features/assestments/view/assestment_introduction_screen.dart';
import 'package:aman_graduation_broject/features/assestments/view/parent_question_screen.dart';
import 'package:aman_graduation_broject/features/auth/cubit/forgetpassword/forgetpassword_cubit.dart';
import 'package:aman_graduation_broject/features/auth/cubit/login/login_cubit.dart';
import 'package:aman_graduation_broject/features/auth/cubit/register/register_cubit.dart';
import 'package:aman_graduation_broject/features/auth/data/data%20sources/auth_local_data_source.dart';
import 'package:aman_graduation_broject/features/auth/data/repositories/auth_repository.dart';
import 'package:aman_graduation_broject/features/auth/data/repositories/fake_auth_repositories.dart';
import 'package:aman_graduation_broject/features/auth/view/forget_code_screen.dart';
import 'package:aman_graduation_broject/features/auth/view/forget_new_password_screen.dart';
import 'package:aman_graduation_broject/features/auth/view/forgetpassword.dart';
import 'package:aman_graduation_broject/features/auth/view/register_screen.dart';
import 'package:aman_graduation_broject/features/auth/view/welcome_screen.dart';
import 'package:aman_graduation_broject/features/fears/data/cubit/fear/fear_cubit.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fake_fear_repository.dart';
import 'package:aman_graduation_broject/features/fears/data/repositories/fear_repositories.dart';
import 'package:aman_graduation_broject/features/fears/view/fear_home_screen.dart';
import 'package:aman_graduation_broject/features/fears/view/fear_selection_screen.dart';
import 'package:aman_graduation_broject/features/home/view/home_shell.dart';
import 'package:aman_graduation_broject/features/profile/cubit/profile_cubit.dart';
import 'package:aman_graduation_broject/features/profile/data/repository/profile_repository.dart';
import 'package:aman_graduation_broject/features/setting/cubit/edit_profile/edit_profile_cubit.dart';
import 'package:aman_graduation_broject/features/setting/cubit/setting_cubit.dart';
import 'package:aman_graduation_broject/features/setting/data/repository/setting_repository.dart';
import 'package:aman_graduation_broject/features/setting/view/change_password_screen.dart';
import 'package:aman_graduation_broject/features/setting/view/edit_profile_screen.dart';
import 'package:aman_graduation_broject/features/splash/cubit/splash-cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/view/login_screen.dart';

import '../../features/splash/view/splash_screen.dart';

final appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => BlocProvider(
        create: (_) => SplashCubit(sl<AuthLocalDataSource>())..start(),
        child: const SplashScreen(),
      ),
    ),

    GoRoute(
      path: '/login',
      builder: (context, state) => BlocProvider(
        create: (_) => LoginCubit(sl<AuthRepository>()),
        child: const LoginScreen(),
      )
    ),

   
    GoRoute(
      path: '/register',
      builder: (context, state) => BlocProvider(
        create: (_) => RegisterCubit(sl<AuthRepository>()),
        child: const RegisterScreen(),
      ),
    ),

    
  ShellRoute(
  builder: (context, state, child) => BlocProvider(
    create: (_) => ForgotPasswordCubit(sl<AuthRepository>()),
    child: child,
  ),
  routes: [
    GoRoute(
      path: '/forgot-password',
      builder: (context, state) => const ForgotPasswordScreen(),
      routes: [
        GoRoute(
          path: 'code',
          builder: (context, state) => const ForgotCodeScreen(),
        ),
        GoRoute(
          path: 'new-password',
          builder: (context, state) => const ForgotNewPasswordScreen(),
        ),
      ],
    ),
  ],
),

    GoRoute(
  path: '/fear-selection',
  builder: (context, state) => BlocProvider(
    create: (_) => FearCubit(sl<FearRepository>()),
    child: const FearSelectionScreen(),
  ),
),

    GoRoute(
  path: '/fear-home/:fearId',
  builder: (context, state) =>
      FearHomeScreen(fearId: state.pathParameters['fearId']!),
),



GoRoute(
  path: '/home',
  builder: (context, state) => MultiBlocProvider(
    providers: [
      BlocProvider(create: (_) => FearCubit(sl<FearRepository>())),
      BlocProvider(
        create: (_) => ProfileCubit(sl<ProfileRepository>())..load(),
      ),
    ],
    child: const HomeShell(),
  ),
),
GoRoute(
  path: '/assessment-intro',
  builder: (context, state) => const AssessmentIntroScreen(),
),


// app_router.dart
GoRoute(
  path: '/edit-profile',
  builder: (context, state) {
    final profileCubit = state.extra as ProfileCubit;
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: profileCubit),
        BlocProvider(create: (_) => EditProfileCubit(sl<SettingsRepository>())),
      ],
      child: const EditProfileScreen(),
    );
  },
),


GoRoute(
  path: '/change-password',
  builder: (context, state) => BlocProvider(
    create: (_) => ChangePasswordCubit(sl<SettingsRepository>()),
    child: const ChangePasswordScreen(),
  ),
),

GoRoute(
  path: '/parent-questionnaire',
  builder: (context, state) => BlocProvider(
    create: (_) =>
        ParentQuestionnaireCubit(sl<AssessmentRepository>())..load(),
    child: const ParentQuestionnaireScreen(),
  ),
),


    GoRoute(
  path: '/welcome',
  builder: (context, state) => const WelcomeScreen(),
),
  ],
);
// class _FearTempScreen extends StatelessWidget {
//   const _FearTempScreen();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Fear Selection'),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.logout),
//             onPressed: () async {
//               await sl<AuthLocalDataSource>().clearToken();
//               if (context.mounted) context.go('/login');
//             },
//           ),
//         ],
//       ),
//       body: const Center(child: Text('Fear Selection')),
//     );
//   }
// }

class _TempScreen extends StatelessWidget {
  const _TempScreen(this.title);
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text(title)));
  }
}