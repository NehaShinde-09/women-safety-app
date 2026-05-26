\import 'package:flutter/material.dart';
import 'package:women_safety/core/utils/helper_functions.dart';

class ProfilePic extends StatelessWidget {
  const ProfilePic({
    super.key, required this.imageString, required this.imageSizePercent,
  });
  
  final String imageString;
  final double imageSizePercent;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: AppHelperFunctions.screenWidth() * imageSizePercent * 0.01,
      width: AppHelperFunctions.screenWidth() * imageSizePercent * 0.01,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(100),
        child: Image(
          image: NetworkImage(imageString),
              height: AppHelperFunctions.screenWidth() * imageSizePercent * 0.01,
              width: AppHelperFunctions.screenWidth() * imageSizePercent * 0.01,
              fit: BoxFit.cover,
        ),
      ),
    );
  }
}