import 'package:flutter/material.dart';

class AppColors {
  AppColors._();
  static const Color mainColor = Color(0xFF003777);
  static const Color backgroundColor = Color(0xFFFCFEFF);
  static const Color defaultColor = Color(0xFF212121);
  static const Color greyColor = Color(0xff6d6d6d);
  static const Color offWhiteGreyColor = Color(0xFFC1C1C1);
  static const Color whiteGreyColor = Color(0xFF5f5f5f);
  static const Color avatarWhiteColor = Color(0xFFF7F7F7);
  static const Color redColor = Color(0xFFE9132F);
  static const Color yellowColor = Color(0xFFFFA115);
  static const Color greenColor = Color(0xff00ed51);
  static const Color whiteColor = Color(0x0fffffff);
  static const Color lightBlue=  Color(0xFFd3e3fd);


  static const MaterialColor materialMainColor = MaterialColor(
    _mainColorValue,
    <int, Color>{
      50: Color(0xFFE8EAF6),
      100: Color(0xFFC5CAE9),
      200: Color(0xFF9FA8DA),
      300: Color(0xFF7986CB),
      400: Color(0xFF5C6BC0),
      500: Color(_mainColorValue),
      600: Color(0xFF3949AB),
      700: Color(0xFF303F9F),
      800: Color(0xFF283593),
      900: Color(0xFF1A237E),
    },
  );
  static const int _mainColorValue = 0xFF003777;
  static Color primaryGreen = Color.fromRGBO(196, 214, 0, 1.0);
  static Color darkGreen = Color(0xff00919F);
  static Color primaryOrange = Color.fromRGBO(241, 90, 33, 1.0);
  static Color primaryBlue = Colors.lightBlue;

  static Color lightGrey = Color(0xFFF9FAFB);
  static  Color white = Color(0xffFFFFFF);
  static Color darkGrey = Color(0xFFA6AAB4);
  static Color greyHint = Colors.grey;



  static const Color primaryColor = Color(0xFF1A9B91); // Teal Green
  static const Color primaryDark = Color(0xFF0E3A52);  // Navy Blue

  // Neutral / Background / Borders
  static const Color background = Colors.white;
  static const Color lightGray = Color(0xFFCCCCCC);
  static const Color mediumGray = Color(0xFFB3B3B3);
  static const Color darkGray = Color(0xFF666666);

  // Semantic colors
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFFA000);
  static const Color info = Color(0xFF2196F3);

  // Text Colors
  static const Color textPrimary = Color(0xFF0E3A52); // Same as primaryDark
  static const Color textSecondary = Color(0xFF666666);
  static const Color primaryLight = Color(0xFFD5F4F2);    // Light version of primaryColor
  static const Color ultraLightGray = Color(0xFFF5F5F5);
}
