import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:line_awesome_flutter/line_awesome_flutter.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/helper_functions.dart';

class CustomAppBar extends StatelessWidget implements PreferredSize {
  const CustomAppBar({
    super.key, required this.title,
  });

  final String title;

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    return AppBar(
      leading: IconButton(
        onPressed: () {
          Get.back();
        },
        icon: Icon(LineAwesomeIcons.angle_left_solid, color: dark? AppColors.white : AppColors.black,),
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.headlineMedium,
      ),
      actions: [IconButton(onPressed: (){}, icon: Icon(dark? LineAwesomeIcons.sun : LineAwesomeIcons.moon))],
    );
  }

   // This is required for PreferredSizeWidget
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
  
  @override
  // TODO: implement child
  Widget get child => throw UnimplementedError();

}