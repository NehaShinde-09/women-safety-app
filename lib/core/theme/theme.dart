import 'package:flutter/material.dart';
import 'package:women_safety/core/theme/custom_themes/appbar_theme.dart';
import 'package:women_safety/core/theme/custom_themes/bottom_sheet_theme.dart';
import 'package:women_safety/core/theme/custom_themes/checkbox_theme.dart';
import 'package:women_safety/core/theme/custom_themes/chip_theme.dart';
import 'package:women_safety/core/theme/custom_themes/elevated_button_theme.dart';
import 'package:women_safety/core/theme/custom_themes/outlined_button_theme.dart';
import 'package:women_safety/core/theme/custom_themes/text_field_theme.dart';
import 'package:women_safety/core/theme/custom_themes/text_theme.dart';
import 'package:women_safety/core/utils/colors.dart';

class MyAppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,    
    fontFamily: 'Poppins',
    disabledColor: AppColors.grey,
    brightness: Brightness.light,   // this sets the theme as light mode 
    primaryColor: AppColors.primary,    
    scaffoldBackgroundColor: AppColors.matWhite,
    textTheme: MyTextTheme.lightTextTheme,    // custome light text theme
    elevatedButtonTheme: MyElevatedButtonTheme.lightElevatedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.lightInputDecorationTheme,
    chipTheme: MyChipTheme.lightChipTheme,
    appBarTheme: MyAppBarTheme.lightAppBarTheme,
    checkboxTheme: MyCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.lightBottomSheetTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.lightOutlinedButtonTheme,
  );
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,    
    fontFamily: 'Poppins',
    disabledColor: AppColors.grey,
    brightness: Brightness.dark,   // this sets the theme as dark mode 
    primaryColor: AppColors.primary,    
    scaffoldBackgroundColor: AppColors.black,
    textTheme: MyTextTheme.darkTextTheme,    // custome light text theme
    elevatedButtonTheme: MyElevatedButtonTheme.darkElevatedButtonTheme,
    inputDecorationTheme: MyTextFormFieldTheme.darkInputDecorationTheme,
    chipTheme: MyChipTheme.darkChipTheme,
    appBarTheme: MyAppBarTheme.darkAppBarTheme,
    checkboxTheme: MyCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: MyBottomSheetTheme.darkBottomSheetTheme,
    outlinedButtonTheme: MyOutlinedButtonTheme.darkOutlinedButtonTheme,
  );
}