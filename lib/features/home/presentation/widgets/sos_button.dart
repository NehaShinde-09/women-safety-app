import 'package:flutter/material.dart';
import 'package:women_safety/core/utils/colors.dart';
import 'package:women_safety/core/utils/helper_functions.dart';
import 'package:women_safety/core/utils/sizes.dart';
import 'package:women_safety/core/utils/text_strings.dart';

class SosButton extends StatefulWidget {
  const SosButton({super.key, required this.onPressed});

  final VoidCallback onPressed;

  @override
  _SosButtonState createState() => _SosButtonState();
}

class _SosButtonState extends State<SosButton> {
  double _scale = 1.0;

  void _onTapDown(TapDownDetails details) {
    setState(() => _scale = 0.9);
  }

  void _onTapUp(TapUpDetails details) {
    setState(() => _scale = 1.0);
    widget.onPressed(); // Call the callback function
  }

  @override
  Widget build(BuildContext context) {
    final dark = AppHelperFunctions.isDarkMode(context);
    return SizedBox(
      height: AppHelperFunctions.screenWidth() * 0.9,
      child: Center(
        child: Column(
          children: [
            Text(
              AppTexts.emergencyMessage1,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            Text(
              AppTexts.emergencyMessage2,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(
              height: AppSizes.spaceBtwSections,
            ),
            GestureDetector(
              onTapDown: _onTapDown,
              onTapUp: _onTapUp,
              child: AnimatedScale(
                scale: _scale,
                duration: const Duration(milliseconds: 100),
                child: Container(
                  width: AppHelperFunctions.screenWidth() * 0.45,
                  height: AppHelperFunctions.screenWidth() * 0.45,
                  decoration: BoxDecoration(
                    color: AppColors.sosRed,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.redAccent.withOpacity(dark?0.2:0.4),
                        blurRadius: 15,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      AppTexts.sos,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: AppSizes.spaceBtwItems,
            ),
            Text(
              AppTexts.sosButtonPressInstruction,
              style: Theme.of(context).textTheme.bodyLarge!.copyWith(
                    color: dark ? AppColors.darkGrey : AppColors.darkerGrey,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
