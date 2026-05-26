import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/core/utils/text_strings.dart';
import 'package:women_safety/features/auth/controller/auth_controller.dart';
import 'package:women_safety/features/auth/presentation/login/login.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key, required this.dark});

  final bool dark;

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  bool _isParent = false; // Checkbox state
  final AuthController _authController = Get.put(AuthController());
  final _formKey = GlobalKey<FormState>();

  // Controllers for text fields
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  // final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneNoController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    // Dispose controllers to prevent memory leaks
    _firstNameController.dispose();
    _lastNameController.dispose();
    // _usernameController.dispose();
    _emailController.dispose();
    _phoneNoController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey, // ✅ Add form key here
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _firstNameController, // ✅ Attach controller
                  decoration: const InputDecoration(
                    labelText: AppTexts.firstName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                  validator: (value) => value!.isEmpty ? "Enter first name" : null,
                ),
              ),
              const SizedBox(width: AppSizes.spaceBtwInputFields),
              Expanded(
                child: TextFormField(
                  controller: _lastNameController, // ✅ Attach controller
                  decoration: const InputDecoration(
                    labelText: AppTexts.lastName,
                    prefixIcon: Icon(Iconsax.user),
                  ),
                  validator: (value) => value!.isEmpty ? "Enter last name" : null,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSizes.spaceBtwInputFields),

          // TextFormField(
          //   controller: _usernameController, // ✅ Attach controller
          //   decoration: const InputDecoration(
          //     labelText: AppTexts.username,
          //     prefixIcon: Icon(Iconsax.user_edit),
          //   ),
          //   validator: (value) => value!.isEmpty ? "Enter username" : null,
          // ),

          const SizedBox(height: AppSizes.spaceBtwInputFields),

          TextFormField(
            controller: _emailController, // ✅ Attach controller
            decoration: const InputDecoration(
              labelText: AppTexts.email,
              prefixIcon: Icon(Iconsax.direct),
            ),
            keyboardType: TextInputType.emailAddress,
            validator: (value) =>
                value!.isEmpty || !value.contains("@") ? "Enter valid email" : null,
          ),

          const SizedBox(height: AppSizes.spaceBtwInputFields),

          TextFormField(
            controller: _phoneNoController, // ✅ Attach controller
            decoration: const InputDecoration(
              labelText: AppTexts.phoneNo,
              prefixIcon: Icon(Iconsax.call),
            ),
            keyboardType: TextInputType.phone,
            validator: (value) => value!.isEmpty ? "Enter phone number" : null,
          ),

          const SizedBox(height: AppSizes.spaceBtwInputFields),

          TextFormField(
            controller: _passwordController, // ✅ Attach controller
            obscureText: true,
            decoration: const InputDecoration(
              labelText: AppTexts.password,
              prefixIcon: Icon(Iconsax.password_check),
              suffix: Icon(Iconsax.eye_slash),
            ),
            validator: (value) => value!.length < 6 ? "Password must be 6+ chars" : null,
          ),

          const SizedBox(height: AppSizes.spaceBtwInputFields),

          // ✅ "Are you a parent?" Checkbox
          CheckboxListTile(
            title: const Text("Are you a parent?"),
            value: _isParent,
            onChanged: (bool? newValue) {
              setState(() {
                _isParent = newValue ?? false;
              });
            },
          ),

          const SizedBox(height: AppSizes.defaultSpace),

          // ✅ Sign-up button with null check fix
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                if (_formKey.currentState != null && _formKey.currentState!.validate()) {
                  _authController.signUpUser(
                    firstName: _firstNameController.text.trim(),
                    lastName: _lastNameController.text.trim(),
                    // username: _usernameController.text.trim(),
                    email: _emailController.text.trim(),
                    phoneNo: _phoneNoController.text.trim(),
                    password: _passwordController.text.trim(),
                    isParent: _isParent,
                  );
                  Get.offAll(LoginScreen());
                } else {
                  Get.snackbar("Error", "Please fill in all fields");
                }
              },
              child: const Text(AppTexts.createAccount),
            ),
          ),

          const SizedBox(
            height: AppSizes.spaceBtwItems,
          ),

          SizedBox(
            width: double.infinity,
            child: OutlinedButton(child: const Text(AppTexts.signIn), onPressed: (){
              Get.to(LoginScreen());
            },),
          )
        ],
      ),
    );
  }
}
