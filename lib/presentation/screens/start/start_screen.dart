import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';
import 'package:movita/presentation/screens/Auth_screens/sign_in_screen.dart';
import 'package:movita/presentation/screens/Auth_screens/sign_up_screen.dart';
import 'package:movita/presentation/widgets/custom_outlined_button.dart';
import 'package:movita/presentation/widgets/labeled_divider.dart';

class StartScreen extends StatefulWidget {
  const StartScreen({super.key});
  // route name
  static const String routeName = '/start';

  @override
  State<StartScreen> createState() => _StartScreenState();
}

class _StartScreenState extends State<StartScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: ScreenSize.width * 0.09),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to ',
                    style: Theme.of(context).textTheme.displayMedium,
                  ),
                  Text(
                    "Movita",
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppTheme.secondaryColor,
                    ),
                  ),
                ],
              ),

              SizedBox(height: ScreenSize.height * 0.06),

              // Auth Buttons
              SizedBox(
                width: double.infinity,
                child: CustomOutlinedButton(
                  text: "Sign Up",
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      SignUpScreen.routeName,
                    );
                  },
                  color: AppTheme.secondaryColor,
                ),
              ),

              // SizedBox(height: ScreenSize.height * 0.02),
              SizedBox(height: ScreenSize.height * 0.04),

              // Divider with label
              // make a short description here for useing by the existing users or tmdb users
              const LabeledDivider(label: "Movita and TMDB users"),
              SizedBox(height: ScreenSize.height * 0.02),
              SizedBox(
                width: double.infinity,
                child: CustomOutlinedButton(
                  text: "Log In",
                  onPressed: () {
                    Navigator.pushReplacementNamed(
                      context,
                      SignInScreen.routeName,
                    );
                  },
                  color: AppTheme.primaryColor,
                ),
              ),

              SizedBox(height: ScreenSize.height * 0.04),

              // Divider with label
              const LabeledDivider(label: "OR"),
              SizedBox(height: ScreenSize.height * 0.02),

              // Guest mode
              SizedBox(
                width: double.infinity,
                child: CustomOutlinedButton(
                  text: "Continue as Guest",
                  onPressed: () {},
                  color: AppTheme.neutralColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
