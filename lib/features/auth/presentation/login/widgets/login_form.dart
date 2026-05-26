import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/core/utils/text_strings.dart';
import 'package:women_safety/features/auth/controller/auth_controller.dart';
import 'package:women_safety/features/auth/presentation/register/register.dart';
import 'package:women_safety/navigation_menu.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  bool _ispasswordShown = false;
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final AuthController _authController = Get.find<AuthController>();
  final _formKey = GlobalKey<FormState>();

  // controlleres
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _togglePasswordVisibility() {
    setState(() {
      _ispasswordShown = !_ispasswordShown;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Padding(
        padding:
            const EdgeInsets.symmetric(vertical: AppSizes.spaceBtwSections),
        child: Column(
          children: [
            // Email Field
            TextFormField(
              controller: _emailController, // ✅ Attach controller
              decoration: const InputDecoration(
                prefixIcon: Icon(Iconsax.direct_right),
                labelText: AppTexts.email,
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) => value!.isEmpty || !value.contains("@")
                  ? "Enter valid email"
                  : null,
            ),
            const SizedBox(height: AppSizes.spaceBtwInputFields),

            // Password Field
            TextFormField(
              controller: _passwordController,
              obscureText: !_ispasswordShown, // Toggle password visibility
              decoration: InputDecoration(
                prefixIcon: const Icon(Iconsax.password_check),
                labelText: AppTexts.password,
                suffixIcon: IconButton(
                  onPressed: _togglePasswordVisibility,
                  icon:
                      Icon(_ispasswordShown ? Iconsax.eye : Iconsax.eye_slash),
                ),
              ),
              validator: (value) =>
                  value!.length < 6 ? "Password must be 6+ chars" : null,
            ),
            const SizedBox(height: AppSizes.spaceBtwInputFields / 2),

            // Remember Me & Forgot Password
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Remember Me
                Row(
                  children: [
                    Checkbox(value: true, onChanged: (value) {}),
                    const Text(AppTexts.rememberMe),
                  ],
                ),
                // Forgot Password
                TextButton(
                  onPressed: () {
                    // Get.to(()=> const ForgotPasswordScreen());
                  },
                  child: const Text(AppTexts.forgetPassword),
                ),
              ],
            ),

            const SizedBox(height: AppSizes.spaceBtwSections),

            // Sign In Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  FirebaseAuth.instance.authStateChanges().listen((User? user) {
                    if (user == null) {
                      _authController.loginUser(
                          email: _emailController.text.trim(),
                          password: _passwordController.text.trim());
                    } else {
                      Get.offAll(NavigationMenu());
                    }
                  });
                },
                child: const Text(AppTexts.signIn),
              ),
            ),

            const SizedBox(height: AppSizes.spaceBtwItems),

            // Create Account Button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  Get.to(() => const RegisterScreen());
                },
                child: const Text(AppTexts.createAccount),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
