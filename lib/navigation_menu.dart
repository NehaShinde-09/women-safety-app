import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax/iconsax.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/features/home/presentation/home_page.dart';
import 'package:women_safety/features/profile/presentation/profile_settings/OfflineHelp.dart';
import 'package:women_safety/features/profile/presentation/profile_settings/profile.dart';

class NavigationMenu extends StatelessWidget {
  const NavigationMenu({super.key});

  @override
  Widget build(BuildContext context) {
     final controller = Get.put(NavigationController()); 
     final darkMode = AppHelperFunctions.isDarkMode(context);

    return Scaffold(
      bottomNavigationBar: Obx(
        ()=> NavigationBar(
          height: 60,
          elevation: 0,
          selectedIndex: controller.selectedIndex.value,
          onDestinationSelected: (index)=> controller.selectedIndex.value = index,
          backgroundColor: darkMode? AppColors.black : Colors.white,
          indicatorColor: darkMode? AppColors.white.withOpacity(0.1): AppColors.black.withOpacity(0.1),
          destinations: [
            NavigationDestination(icon: const Icon(Iconsax.home), label: 'Home'),
            NavigationDestination(icon: const Icon(Iconsax.messages), label: 'Offline Help'),
            NavigationDestination(icon: const Icon(Iconsax.user), label: 'Profile'),
          ],
        ),
      ),
      body: Obx(()=> controller.screens[controller.selectedIndex.value]),
    );
  }
}



class NavigationController extends GetxController{
  // variable of current selected screen index
  final RxInt selectedIndex = 0.obs;

  // screens array 
  final screens = [
    HomePage(),
    ImportContactsPage(),
    ProfilePage(),
  ];
}