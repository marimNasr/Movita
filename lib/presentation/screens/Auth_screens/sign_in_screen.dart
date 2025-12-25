import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';
import 'package:movita/domain/models/auth_models/sign_in_request.dart';
import 'package:movita/presentation/screens/main_navigation.dart';
import 'package:movita/presentation/widgets/AuthWidgets/AuthForm.dart';
import 'package:movita/presentation/widgets/AuthWidgets/TMDB_login_dialog.dart';
import 'package:movita/presentation/widgets/custom_outlined_button.dart';
import 'package:movita/presentation/widgets/snackBar.dart';
import 'package:movita/providers/auth_provider.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});
  // route name
  static const String routeName = '/sign_in';

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();

  /// Text editing controllers for form fields
  /// These are still needed to get user input
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final request = SignInRequest(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );
    try {
      await ref.read(authProvider.notifier).signIn(request);

      if (mounted) {
        CustomSnackBar.show(context, message: 'Sign-in successful!');
        Navigator.of(context).pushReplacementNamed(MainNavigation.routeName);
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, message: e.toString(), isError: true);
      }
    }
  }

  Future<void> _handleGoogleSignIn() async {
    try {
      // Call Google sign-in method from auth provider
      await ref.read(authProvider.notifier).signInWithGoogle();

      if (mounted) {
        CustomSnackBar.show(
          context,
          message: 'Signed In with Google successfully!',
        );
        // TODO: Navigate to home
        Navigator.of(context).pushReplacementNamed(MainNavigation.routeName);
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, message: e.toString(), isError: true);
      }
    }
  }

  Future<void> _handleTMDBSignIn() async {
    try {
      // Step 1: Get token from TMDB
      await ref.read(authProvider.notifier).getTMDBToken();

      // Step 2: Get the token from state
      final authState = ref.read(authProvider);
      final requestToken = authState.token;

      if (requestToken == null) {
        throw Exception('Failed to get TMDB request token');
      }

      // Step 3: Build the TMDB authentication URL
      final approvalUrl =
          'https://www.themoviedb.org/authenticate/$requestToken?redirect_to=movita://tmdb-auth-callback';

      if (mounted) {
        // Show dialog with instructions and URL
        final shouldContinue = await showTMDBApprovalDialog(
          context,
          approvalUrl,
          requestToken,
        );

        if (shouldContinue == true) {
          // Step 4: Create session after user approves
          await ref.read(authProvider.notifier).createTMDBSession();

          if (mounted) {
            CustomSnackBar.show(
              context,
              message: 'Signed In with TMDB Account successfully!',
            );
            Navigator.of(
              context,
            ).pushReplacementNamed(MainNavigation.routeName);
          }
        }
      }
    } catch (e) {
      if (mounted) {
        CustomSnackBar.show(context, message: e.toString(), isError: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(
            horizontal: ScreenSize.width * 0.02,
            // vertical: ScreenSize.height * 0.02,
          ),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.only(
                  top: ScreenSize.height * 0.05,
                  right: ScreenSize.width * 0.6,
                  bottom: ScreenSize.height * 0.07,
                ),
                child: Text(
                  "Sign In",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),

              AuthForm(
                isSignUp: false,
                formKey: _formKey,
                emailController: emailController,
                passwordController: passwordController,
              ),
              Row(
                children: [
                  // remember me checkbox can be added here
                  // Checkbox(
                  //   value: authState.rememberMe,
                  //   onChanged: (value) {
                  //     ref
                  //         .read(authProvider.notifier)
                  //         .setRememberMe(value ?? false);
                  //   },
                  // ),
                  // const Spacer(),
                  TextButton(
                    onPressed: () {
                      // Navigator.of(context).pushNamed('/forgot_password');
                    },
                    child: Text(
                      "Forgot Password?",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppTheme.primaryColor,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: ScreenSize.height * 0.04),
              ElevatedButton(
                // Disable button while loading to prevent multiple submissions
                onPressed: authState.signIsLoading ? null : _handleSignIn,

                // Show loading indicator or text
                child: authState.signIsLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            Colors.white,
                          ),
                        ),
                      )
                    : const Text('Sign In'),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              Text("or", style: Theme.of(context).textTheme.titleMedium),
              SizedBox(height: ScreenSize.height * 0.02),
              SizedBox(
                // height: ScreenSize.height * 0.06,
                width: ScreenSize.width * 0.86,
                child: CustomOutlinedButton(
                  icon: Brand(Brands.google, size: 25),
                  text: authState.googleSignInIsLoading
                      ? "Signing In..."
                      : "Sign In with Google",
                  // Call handler - show error in SnackBar if already loading
                  onPressed: () {
                    if (!authState.googleSignInIsLoading) {
                      _handleGoogleSignIn();
                    }
                  },
                  color: AppTheme.primaryColor,
                ),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              SizedBox(
                // height: ScreenSize.height * 0.06,
                width: ScreenSize.width * 0.86,
                child: CustomOutlinedButton(
                  text: authState.TMDBIsLoading
                      ? "Signing In..."
                      : "Sign In with TMDB Account",
                  // Call handler - show error in SnackBar if already loading
                  onPressed: () {
                    if (!authState.TMDBIsLoading) {
                      _handleTMDBSignIn();
                    }
                  },
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
