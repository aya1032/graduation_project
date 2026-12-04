import 'package:aman_graduation_broject/core/di/injection_container.dart';
import 'package:aman_graduation_broject/features/profile/cubit/profile_cubit.dart';
import 'package:aman_graduation_broject/features/profile/data/repository/profile_repository.dart';
import 'package:aman_graduation_broject/features/setting/view/setting_tap.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_tab.dart';
import '../../profile/view/profile_tab.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  static const _tabs = [HomeTab(), ProfileTab(),SettingsTab()];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>ProfileCubit(sl<ProfileRepository>())..load(),
      child: Scaffold(
        body: IndexedStack(index: _index, children: _tabs),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person),
              label: 'البروفايل',
            ),
            NavigationDestination(
              icon: Icon(Icons.settings_outlined),
              selectedIcon: Icon(Icons.settings),
              label: 'الإعدادات',
            ),
          ],
        ),
      ),
    );
  }
}
