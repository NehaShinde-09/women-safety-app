import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:women_safety/core/common/widgets/custom_appbar.dart';
import 'package:women_safety/core/common/widgets/profile_pic.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/features/auth/controller/auth_controller.dart';
import 'package:women_safety/features/auth/presentation/login/login.dart';
import 'package:women_safety/features/auth/presentation/register/register.dart';
import 'package:women_safety/features/profile/presentation/profile_settings/edit_contact.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    final AuthController authController = Get.find();
    final FirebaseAuth _auth = FirebaseAuth.instance;

    return Scaffold(
      appBar: CustomAppBar(title: "Profile"),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            children: [
              // Profile pic
              const SizedBox(height: AppSizes.spaceBtwItems),
              ProfilePic(
                imageString:
                    "https://www.pricechopper.com/wp-content/uploads/2023/08/Sunflowers-scaled.jpg", 
                imageSizePercent: 45,
              ),

              // User info with Obx
              const SizedBox(height: AppSizes.spaceBtwSections),
              Obx(() {
                final user = authController.currentUser.value;
                return Column(
                  children: [
                    user != null
                        ? Text(
                            "${user['firstName']} ${user['lastName']}",
                            style: Theme.of(context).textTheme.headlineMedium,
                          )
                        : Text(
                            "Guest User",
                            style: Theme.of(context).textTheme.headlineMedium,
                          ),
                    const SizedBox(height: AppSizes.spaceBtwItems / 2),
                    user != null
                        ? Text(
                            user['email'],
                            style: Theme.of(context).textTheme.titleLarge,
                          )
                        : Text(
                            "Not logged in",
                            style: Theme.of(context).textTheme.titleLarge,
                          ),
                  ],
                );
              }),

              // Edit profile button
              const SizedBox(height: AppSizes.spaceBtwItems),
              ElevatedButton(
                onPressed: () {
                  Get.to(EditContactBook());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.buttonWidth * 0.6),
                  child: Text("Edit Profile"),
                ),
              ),

              // Edit contact book
              const SizedBox(height: AppSizes.spaceBtwItems),
              OutlinedButton(
                onPressed: () {
                  Get.to(EditContactBook());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.buttonWidth * 0.5),
                  child: Text("Contacts Book"),
                ),
              ),


              // Logout
              const SizedBox(height: AppSizes.spaceBtwItems),
              OutlinedButton(
                onPressed: () {
                  authController.logoutUser();
                  Get.offAll(RegisterScreen());
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: AppSizes.buttonWidth * 0.7),
                  child: Text("Logout"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
