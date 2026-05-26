import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/features/auth/controller/auth_controller.dart';
import 'package:women_safety/features/profile/presentation/profile_settings/profile.dart';

class UserAppBar extends StatelessWidget {
  final String? currentCity;
  final String? currentState;
  const UserAppBar({
    super.key, this.currentCity, this.currentState,
  });

  @override
  Widget build(BuildContext context) {
    final AuthController authController = Get.find();
    return Center(
      child: Container(
        margin: const EdgeInsets.only(
            top: AppSizes.spaceBtwSections, bottom: AppSizes.defaultSpace),
        padding: const EdgeInsets.only(
            left: AppSizes.defaultSpace, right: AppSizes.defaultSpace),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onLongPress: () {
                Get.to(ProfilePage());
              },
              child: Row(
                children: [
                  Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          "assets/images/profile.jpg",
                          fit: BoxFit.cover,
                        )),
                  ),
                  const SizedBox(width: AppSizes.sm),
                  // Add some space between the profile picture and name
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    // Ensures the text is aligned to the left
                    children: [
                      Obx(() {
                        final user = authController.currentUser.value;
                        // Check if user is not null
                        return Text(
                          user != null
                              ? "${user['firstName']} ${user['lastName']}"
                              : "Guest User",
                          style: Theme.of(context).textTheme.labelLarge,
                        );
                      }),
                      Text("Edit Profile",
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      currentCity.toString(),
                      style: Theme.of(context).textTheme.labelLarge,
                    ),
                    Icon(
                      Icons.location_pin,
                      color: AppColors.primary,
                    ),
                  ],
                ),
                Text(
                  currentState.toString(),
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
