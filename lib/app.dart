import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:women_safety/core/theme/theme.dart';
import 'package:women_safety/features/auth/presentation/login/login.dart';
import 'package:women_safety/features/auth/presentation/register/register.dart';
import 'package:women_safety/features/home/presentation/fake_call.dart';
import 'package:women_safety/features/home/presentation/home_page.dart';
import 'package:women_safety/features/profile/presentation/profile_settings/profile.dart';
import 'package:women_safety/navigation_menu.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: MyAppTheme.lightTheme,
      darkTheme: MyAppTheme.darkTheme,
      home: RegisterScreen(),
    );
  }
}