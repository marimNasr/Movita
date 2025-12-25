import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'textField.dart';

/// An authentication form
class AuthForm extends StatefulWidget {
  final bool isSignUp;
  final GlobalKey<FormState> formKey;
  final TextEditingController? fullNameController;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController? confirmPasswordController;

  const AuthForm({
    super.key,
    required this.isSignUp,
    required this.formKey,
    this.fullNameController,
    required this.emailController,
    required this.passwordController,
    this.confirmPasswordController,
  });

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  // Password visibility toggles
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    // //Localization
    // final local = S.of(context);

    return Form(
      key: widget.formKey,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.05),
        child: Column(
          children: [
            /// Full Name field for Sign Up only
            if (widget.isSignUp) ...[
              textField(
                controller: widget.fullNameController!,
                label: "Name",
                hint: "Enter your name",
                prefixIcon: const Icon(Icons.person_outline),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Name is required';
                  }
                  if (value.trim().length < 2) {
                    return 'Name must be at least 2 characters';
                  }
                  if (value.trim().length > 100) {
                    return 'Name must not exceed 100 characters';
                  }
                  return null;
                },
              ),
            ],
            SizedBox(height: ScreenSize.height * 0.02),

            /// Email field
            textField(
              controller: widget.emailController,
              label: "Email",
              hint: "Enter your email",
              prefixIcon: Icon(Icons.email_outlined),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Email is required';
                } else if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return "Please enter a valid email address";
                }
                return null;
              },
            ),
            SizedBox(height: ScreenSize.height * 0.02),

            /// Password field
            textField(
              controller: widget.passwordController,
              label: "Password",
              hint: "Enter your password",
              obscure: _obscurePassword,
              toggleFunction: () => togglePasswordVisibility(true),
              prefixIcon: const Icon(Icons.lock_outline),
              validator: (value) {
                final hasUppercase = value.toString().contains(
                  RegExp(r'[A-Z]'),
                );
                final hasLowercase = value.toString().contains(
                  RegExp(r'[a-z]'),
                );
                final hasDigit = value.toString().contains(RegExp(r'[0-9]'));
                if (value == null || value.isEmpty) {
                  return 'Password is required';
                } else if (value.length < 6) {
                  return 'Password must be at least 6 characters';
                } else if (!hasUppercase || !hasLowercase || !hasDigit) {
                  return 'Password must contain uppercase, lowercase, and number';
                }

                return null;
              },
            ),
            SizedBox(height: ScreenSize.height * 0.02),

            /// Confirm Password field for Sign Up only
            if (widget.isSignUp) ...[
              textField(
                controller: widget.confirmPasswordController!,
                label: "Confirm Password",
                hint: "Re-enter your password",
                obscure: _obscureConfirmPassword,
                toggleFunction: () => togglePasswordVisibility(false),
                prefixIcon: const Icon(Icons.lock_outline),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Please confirm your password";
                  } else if (value != widget.passwordController.text) {
                    return "Passwords do not match";
                  }
                  return null;
                },
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// toggling password function
  void togglePasswordVisibility(bool isPassword) {
    setState(() {
      if (isPassword) {
        _obscurePassword = !_obscurePassword;
      } else {
        _obscureConfirmPassword = !_obscureConfirmPassword;
      }
    });
  }
}
