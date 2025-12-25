import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/animation/fading_animation.dart';
import 'package:movita/core/animation/splash_scale_fade_animation.dart';
import 'package:movita/presentation/screens/main_navigation.dart';
import 'package:movita/presentation/screens/start/start_screen.dart';
import 'package:movita/providers/auth_provider.dart';

/*
 This screen displays a splash animation while the app is loading.
 - It shows a GIF that plays in a loop.
 - After 1.5 seconds, it triggers an exit animation (fade out + shrink) lasting 500ms applied on the GIF.
 - The exit animation is handled by an AnimationController and Tween.
 - UPDATED: Now checks cached login state and navigates accordingly:
   • If user is logged in (cached) → Go directly to Home (MainNavigation)
   • If user is not logged in → Go to StartScreen (login/signup options)
 */
class SplashScreen extends ConsumerWidget {
  const SplashScreen({super.key});
  static const String routeName = '/splash';

  /// Checks cached login state and navigates to appropriate screen
  ///
  /// FLOW:
  /// 1. Check SharedPreferences for cached login state (fast!)
  /// 2. If logged in → Navigate to Home (Firebase restores session in background)
  /// 3. If not logged in → Navigate to StartScreen (show login/signup)
  ///
  /// WHY THIS APPROACH?
  /// - Faster app startup (show content immediately from cache)
  /// - Better UX (no unnecessary login screen if already logged in)
  /// - Firebase session restored in background after navigation
  Future<void> _checkAuthAndNavigate(
    BuildContext context,
    WidgetRef ref,
  ) async {
    // Get cache service from Riverpod
    final cacheService = ref.read(cacheServiceProvider);

    // Check if user was previously logged in (cached)
    final isLoggedIn = await cacheService.isLoggedIn();

    if (!context.mounted) return;

    if (isLoggedIn) {
      // User is logged in → Go directly to home
      // Firebase will restore the session in the background
      // AuthProvider will sync cached user with Firebase user
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const MainNavigation()),
      );
    } else {
      // User not logged in → Show start screen with login/signup options
      Navigator.of(
        context,
      ).pushReplacement(createRouteTransition(StartScreen()));
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      body: Center(
        child: SplashAnimation(
          onAnimationComplete: () => _checkAuthAndNavigate(context, ref),
        ),
      ),
    );
  }
}
