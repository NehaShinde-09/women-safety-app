import 'package:flutter/material.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/features/auth/presentation/register/widgets/register_form.dart';
import 'package:women_safety/features/auth/presentation/register/widgets/register_header.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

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
            const SizedBox(height: AppSizes.defaultSpace,),

            // Register header
            RegisterHeader(dark: dark),
            const SizedBox(height: AppSizes.spaceBtwSections,),


            // Register Form 
            SignUpForm(dark: dark)

            // LoginForm()
          ],
        ),
      ),
    );
  }
}