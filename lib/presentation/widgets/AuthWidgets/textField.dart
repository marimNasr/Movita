import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

// A text field widget with customizable properties
textField({
  required TextEditingController controller,
  required String hint,
  required String label,
  bool obscure = false,
  VoidCallback? toggleFunction,
  Widget? prefixIcon,
  required String? Function(String?) validator,
}) {
  return TextFormField(
    controller: controller,
    // Hide text if it's a password field
    obscureText: obscure,
    style: TextStyle(
      color: AppTheme.primaryColor,
      fontSize: ScreenSize.width * 0.045,
    ),
    decoration: AppTheme.customInputDecoration(
      hintText: hint,
      labelText: label,
      prefixIcon: prefixIcon,
      prefixIconColor: AppTheme.neutralColor,
      suffixIcon: toggleFunction != null
          /// Show toggle button only if toggle function is provided
          ? IconButton(
              icon: Icon(
                obscure ? Icons.visibility_off : Icons.visibility,
                color: AppTheme.neutralColor,
              ),
              onPressed: toggleFunction,
            )
          : null,
    ),

    /// Validator function for form validation
    validator: validator,
  );
}
