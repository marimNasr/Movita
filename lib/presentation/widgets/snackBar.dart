import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

class CustomSnackBar {
  /// A static method that shows a SnackBar on the screen 👈
  ///
  /// [context] → The BuildContext used to find the nearest ScaffoldMessenger.
  /// [message] → The text message displayed inside the SnackBar.
  /// [isError] → Determines the color (error or success). Defaults to false.
  static void show(
    BuildContext context, {
    required String message,
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        behavior: SnackBarBehavior.floating,
        content: Container(
          padding: EdgeInsets.all(ScreenSize.width / 25),
          decoration: BoxDecoration(
            color: AppTheme.neutralColor.withOpacity(0.9),
            borderRadius: BorderRadius.circular(ScreenSize.width / 30),
            boxShadow: [
              BoxShadow(
                color: Colors.black12,
                blurRadius: ScreenSize.width / 40,
                offset: Offset(0, ScreenSize.width / 100),
              ),
            ],
          ),
          child: Text(
            message,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: isError ? AppTheme.errorColor : AppTheme.successColor,
            ),

            // style: TextStyle(
            //   color: isError ? AppTheme.errorColor : AppTheme.successColor,
            //   fontSize: ScreenSize.height * 0.022,
            //   fontWeight: FontWeight.w500,
            // ),
          ),
        ),
        duration: Duration(seconds: 3),
      ),
    );
  }
}
