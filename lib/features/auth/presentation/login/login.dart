import 'package:flutter/material.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/features/auth/presentation/login/widgets/login_form.dart';
import 'package:women_safety/features/auth/presentation/login/widgets/login_header.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSizes.defaultSpace),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // app bar height
            const SizedBox(height: AppSizes.appBarHeight,),

            // login header
            LoginHeader(dark: dark),


            // login Form 
            LoginForm()
          ],
        ),
      ),
    );
  }
}
