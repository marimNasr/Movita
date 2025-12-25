import 'package:flutter/widget_previews.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/presentation/screens/Auth_screens/sign_in_screen.dart';

@Preview(name: 'Sign In Screen Preview')
Widget signInScreenPreview() {
  return ProviderScope(
    child: MaterialApp(
      home: Builder(
        builder: (context) {
          // Initialize ScreenSize before building SignInScreen
          ScreenSize().initScreenSize(context);
          return SignInScreen();
        },
      ),
    ),
  );
}
