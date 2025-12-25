import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFFFFFFFF);
  static const Color secondaryColor = Color(0xFFF74470);
  static const Color backgroundColor = Color(0xFF161616);
  static const Color variantColor = Color(0xFF8A3497);
  static const Color neutralColor = Color(0xFF808080);

  static const Color errorColor = Color.fromARGB(255, 255, 37, 37);
  static const Color successColor = Color.fromARGB(255, 37, 255, 37);

  static const Color goldenColor = Color(0xFFFFD700);

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: backgroundColor,

      //  Color Scheme
      colorScheme: const ColorScheme.dark(
        primary: primaryColor,
        secondary: secondaryColor,
        surface: backgroundColor,
        error: errorColor,
      ),

      //  AppBar styling
      appBarTheme: AppBarTheme(
        backgroundColor: backgroundColor,
        elevation: 0,
        titleTextStyle: TextStyle(
          color: primaryColor,
          fontSize: ScreenSize.height * 0.02,
          fontWeight: FontWeight.bold,
        ),
        iconTheme: const IconThemeData(color: primaryColor),
      ),

      //  Text styles
      textTheme: TextTheme(
        displayLarge: TextStyle(
          fontSize: ScreenSize.height * 0.032,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
        //edited
        displayMedium: TextStyle(
          fontSize: ScreenSize.height * 0.030,
          fontWeight: FontWeight.w400,
          color: primaryColor,
        ),
        displaySmall: TextStyle(
          fontSize: ScreenSize.height * 0.024,
          fontWeight: FontWeight.w600,
          color: primaryColor,
        ),
        headlineMedium: TextStyle(
          fontSize: ScreenSize.height * 0.022,
          fontWeight: FontWeight.w500,
          color: primaryColor,
        ),
        bodyLarge: TextStyle(
          fontSize: ScreenSize.height * 0.016,
          color: primaryColor,
        ),
        bodyMedium: TextStyle(
          fontSize: ScreenSize.height * 0.024,
          fontWeight: FontWeight.w500,
          color: neutralColor,
        ),
        //edited
        labelLarge: TextStyle(
          fontSize: ScreenSize.height * 0.034,
          fontWeight: FontWeight.w500,
          color: secondaryColor,
        ),
      ),

      //  Button styles
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: secondaryColor,
          foregroundColor: primaryColor,
          minimumSize: Size(ScreenSize.width * 0.86, ScreenSize.height * 0.07),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          ),
          textStyle: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: ScreenSize.height * 0.025,
          ),
        ),
      ),

      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          minimumSize: Size(ScreenSize.width * 0.86, ScreenSize.height * 0.075),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          ),
          textStyle: TextStyle(
            fontWeight: FontWeight.w400,
            fontSize: ScreenSize.height * 0.024,
            color: AppTheme.primaryColor,
          ),
        ),
      ),

      //  TextField style
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: backgroundColor,
        contentPadding: EdgeInsets.symmetric(
          horizontal: ScreenSize.height * 0.016,
          vertical: ScreenSize.height * 0.014,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          borderSide: const BorderSide(color: neutralColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          borderSide: const BorderSide(color: neutralColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          borderSide: BorderSide(
            color: secondaryColor,
            width: ScreenSize.height * 0.002,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          borderSide: const BorderSide(color: errorColor),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
          borderSide: BorderSide(
            color: errorColor,
            width: ScreenSize.height * 0.002,
          ),
        ),
        hintStyle: const TextStyle(color: neutralColor),
        labelStyle: const TextStyle(color: neutralColor),
        floatingLabelStyle: const TextStyle(color: secondaryColor),
        errorStyle: const TextStyle(color: errorColor),
      ),
    );
  }

  // Custom InputDecoration styles for specific use cases
  static InputDecoration get primaryInputDecoration {
    return InputDecoration(
      filled: true,
      fillColor: backgroundColor,
      contentPadding: EdgeInsets.symmetric(
        horizontal: ScreenSize.height * 0.016,
        vertical: ScreenSize.height * 0.014,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: const BorderSide(color: neutralColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: const BorderSide(color: neutralColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(
          color: errorColor,
          width: ScreenSize.height * 0.002,
        ),
      ),
      // Add success border to prevent default green
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(
          color: secondaryColor, // Use secondaryColor for valid fields
          width: ScreenSize.height * 0.002,
        ),
      ),
      hintStyle: const TextStyle(color: neutralColor),
      labelStyle: const TextStyle(color: neutralColor),
      floatingLabelStyle: const TextStyle(color: secondaryColor),
      errorStyle: const TextStyle(color: errorColor),
    );
  }

  static InputDecoration get searchInputDecoration {
    return InputDecoration(
      filled: true,
      fillColor: backgroundColor,
      contentPadding: EdgeInsets.symmetric(
        horizontal: ScreenSize.height * 0.016,
        vertical: ScreenSize.height * 0.012,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.025),
        borderSide: BorderSide.none,
      ),
      hintStyle: const TextStyle(color: neutralColor),
      prefixIcon: const Icon(Icons.search, color: neutralColor),
    );
  }

  static InputDecoration customInputDecoration({
    String? hintText,
    String? labelText,
    Widget? prefixIcon,
    Widget? suffixIcon,
    Color? fillColor,
    Color? borderColor,
    Color? prefixIconColor,
  }) {
    return InputDecoration(
      hintText: hintText,
      labelText: labelText,
      prefixIcon: prefixIcon,
      prefixIconColor: prefixIconColor,
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: fillColor ?? backgroundColor,
      contentPadding: EdgeInsets.symmetric(
        horizontal: ScreenSize.height * 0.016,
        vertical: ScreenSize.height * 0.014,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(color: borderColor ?? neutralColor),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(color: borderColor ?? neutralColor),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(
          color: secondaryColor,
          width: ScreenSize.height * 0.002,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: const BorderSide(color: errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(ScreenSize.height * 0.012),
        borderSide: BorderSide(
          color: errorColor,
          width: ScreenSize.height * 0.002,
        ),
      ),
      hintStyle: TextStyle(
        color: neutralColor,
        fontSize: ScreenSize.height * 0.022,
      ),
      labelStyle: TextStyle(
        color: neutralColor,
        fontSize: ScreenSize.height * 0.022,
      ),
      floatingLabelStyle: TextStyle(
        color: secondaryColor,
        fontSize: ScreenSize.height * 0.026,
      ),
    );
  }
}
