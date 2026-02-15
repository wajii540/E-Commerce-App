import 'package:e_commerce_app/utils/constants/colors.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/appbar_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/bottom_sheet_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/checkbox_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/chips_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/elevated_button_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/outlined_button_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/text_theme.dart';
import 'package:e_commerce_app/utils/theme/widget%20theme/textfield_theme.dart';
import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._(); //private contructor

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Nunito",
    brightness: Brightness.light,
    primaryColor: WColors.primary,
    disabledColor: WColors.grey,
    textTheme: WTextTheme.lightTextTheme,
    chipTheme: WChipTheme.lightChipTheme,
    scaffoldBackgroundColor: WColors.white,
    appBarTheme: WAppBarTheme.lightAppBarTheme,
    checkboxTheme: WCheckboxTheme.lightCheckboxTheme,
    bottomSheetTheme: WBottomSheetTheme.lightBottomSheetTheme,
    elevatedButtonTheme: WElevatedButtonTheme.lightElevatedButtonTheme,
    outlinedButtonTheme: WOutlinedButtonTheme.lightOutlinedButtonTheme,
    inputDecorationTheme: WTextFormFieldTheme.lightInputDecorationTheme,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    fontFamily: "Nunito",
    brightness: Brightness.dark,
    primaryColor: WColors.primary,
    disabledColor: WColors.grey,
    textTheme: WTextTheme.darkTextTheme,
    chipTheme: WChipTheme.lightChipTheme,
    scaffoldBackgroundColor: WColors.dark,
    appBarTheme: WAppBarTheme.darkAppBarTheme,
    checkboxTheme: WCheckboxTheme.darkCheckboxTheme,
    bottomSheetTheme: WBottomSheetTheme.darkBottomSheetTheme,
    elevatedButtonTheme: WElevatedButtonTheme.darkElevatedButtonTheme,
    outlinedButtonTheme: WOutlinedButtonTheme.darkOutlinedButtonTheme,
    inputDecorationTheme: WTextFormFieldTheme.darkInputDecorationTheme,
  );
}
