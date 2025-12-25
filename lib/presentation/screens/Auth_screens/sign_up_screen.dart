// ============================================================================
// SIGN UP SCREEN - RIVERPOD INTEGRATION
// ============================================================================
// This screen demonstrates how to use Riverpod for authentication.
//
// KEY CHANGES FROM ORIGINAL:
// 1. Import flutter_riverpod
// 2. Change StatefulWidget to ConsumerStatefulWidget
// 3. Change State to ConsumerState
// 4. Use ref to access providers
// 5. Watch auth state for loading/error
// 6. Call auth provider methods for sign up
//
// RIVERPOD BENEFITS HERE:
// - Centralized authentication logic
// - Easy loading state management
// - Automatic error handling
// - Testable authentication flow
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart'; // ADDED: Riverpod import
import 'package:icons_plus/icons_plus.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';
import 'package:movita/presentation/screens/main_navigation.dart';
import 'package:movita/presentation/widgets/AuthWidgets/AuthForm.dart';
import 'package:movita/presentation/widgets/custom_outlined_button.dart';
import 'package:movita/presentation/widgets/snackBar.dart';
// ADDED: Import Riverpod providers and models
import 'package:movita/providers/auth_provider.dart';
import 'package:movita/domain/models/auth_models/sign_up_request.dart';

/// Sign Up Screen Widget
///
/// CHANGE: StatefulWidget → ConsumerStatefulWidget
///
/// WHY CONSUMERSTATEFULWIDGET?
/// - Need StatefulWidget for form controllers and lifecycle management
/// - Need Riverpod access for auth providers
/// - ConsumerStatefulWidget provides both!
///
/// ALTERNATIVES:
/// - ConsumerWidget: For stateless widgets
/// - StatefulWidget + Consumer: Wrap only parts that need providers
/// - ConsumerStatefulWidget: Best when entire widget needs providers ✅
class SignUpScreen extends ConsumerStatefulWidget {
  // CHANGED: StatefulWidget → ConsumerStatefulWidget
  const SignUpScreen({super.key});

  /// Route name for navigation
  static const String routeName = '/sign_up';

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState(); // CHANGED: Return ConsumerState
}

/// State class for SignUpScreen
///
/// CHANGE: State<SignUpScreen> → ConsumerState<SignUpScreen>
///
/// WHAT IS CONSUMERSTATE?
/// - Extends State class
/// - Adds WidgetRef property called 'ref'
/// - Allows using ref.watch(), ref.read(), ref.listen()
/// - Automatically handles provider subscriptions
///
/// REF PROPERTY:
/// - Available throughout the widget lifecycle
/// - Can be used in build, initState, dispose, etc.
/// - Accesses all Riverpod providers
class _SignUpScreenState extends ConsumerState<SignUpScreen>
        // WidgertsBindingObserver added to monitor app lifecycle for email verification
        with
        WidgetsBindingObserver {
  // CHANGED: State → ConsumerState
  // ============================================================================
  // FORM STATE (UNCHANGED)
  // ============================================================================

  /// Form key for validation
  /// This remains the same - Riverpod doesn't replace form validation
  final _formKey = GlobalKey<FormState>();

  /// Text editing controllers for form fields
  /// These are still needed to get user input
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();

  // ============================================================================
  // LIFECYCLE METHODS
  // ============================================================================

  /// Flag to track if we've already checked email verification
  bool _hasCheckedEmailVerification = false;

  @override
  void initState() {
    super.initState();
    // Add app lifecycle observer to detect when user returns to app
    WidgetsBinding.instance.addObserver(this);

    // Check if user already exists and is verified when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await _checkEmailVerification();
    });
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    super.didChangeAppLifecycleState(state);

    // When user returns to app (e.g., from email app)
    if (state == AppLifecycleState.resumed) {
      await _checkEmailVerification();
    }
  }

  /// Checks if email is verified and navigates/shows success if true
  Future<void> _checkEmailVerification() async {
    try {
      // Get current auth state
      final currentUser = ref.read(authProvider).user;

      // Only check if user exists and hasn't been verified yet
      if (currentUser != null && !currentUser.isEmailVerified) {
        // Refresh user data from Firebase
        await ref.read(authProvider.notifier).refreshEmailVerificationStatus();

        // Get updated user state
        final updatedUser = ref.read(authProvider).user;

        // Check if email is now verified
        if (updatedUser != null &&
            updatedUser.isEmailVerified &&
            !_hasCheckedEmailVerification) {
          _hasCheckedEmailVerification = true;

          if (mounted) {
            // Show success message
            CustomSnackBar.show(
              context,
              message: 'Email verified. Account created successfully!',
            );

            // Navigate to home screen after a short delay
            await Future.delayed(const Duration(seconds: 2));
            if (mounted) {
              // TODO: Navigate to home screen
              // Navigator.of(context).pushReplacementNamed('/main');
            }
          }
        }
      }
    } catch (e) {
      // Silently handle errors - don't disrupt user experience
      // ignore: avoid_print
      print('Error checking email verification: $e');
    }
  }

  @override
  void dispose() {
    // Remove app lifecycle observer
    WidgetsBinding.instance.removeObserver(this);

    // Clean up controllers when widget is disposed
    // This is standard Flutter - not specific to Riverpod
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  // ============================================================================
  // SIGN UP HANDLER
  // ============================================================================

  /// Handles the sign-up process
  ///
  /// RIVERPOD INTEGRATION:
  /// - Uses ref.read() to access auth provider
  /// - Calls provider method to sign up
  /// - Provider handles state management
  ///
  /// FLOW:
  /// 1. Validate form
  /// 2. Create SignUpRequest with form data
  /// 3. Call authProvider.signUp()
  /// 4. Provider updates state (loading → success/error)
  /// 5. UI reacts to state changes automatically
  Future<void> _handleSignUp() async {
    // STEP 1: Validate form inputs
    // This is standard Flutter form validation
    if (!_formKey.currentState!.validate()) {
      // Form has validation errors
      return;
    }

    // STEP 2: Check if passwords match (additional validation)
    // if (passwordController.text != confirmPasswordController.text) {
    //   ScaffoldMessenger.of(context).showSnackBar(
    //     const SnackBar(
    //       content: Text('Passwords do not match'),
    //       backgroundColor: Colors.red,
    //     ),
    //   );
    //   return;
    // }

    // STEP 3: Create sign-up request
    // This is a data class containing the form data
    final request = SignUpRequest(
      name: nameController.text.trim(),
      email: emailController.text.trim(),
      password: passwordController.text,
    );

    try {
      // STEP 5: Call auth provider to sign up
      //
      // WHY ref.read()?
      // - We're in a callback (onPressed), not in build method
      // - ref.read() reads the provider once without listening
      // - Perfect for triggering actions
      //
      // WHY .notifier?
      // - Gets the AuthNotifier (the controller)
      // - Allows calling methods like signUp()
      //
      // WHAT HAPPENS:
      // - authProvider.notifier.signUp() is called
      // - Provider sets isLoading = true
      // - Makes API call via repository
      // - On success: sets user in state
      // - On error: sets error in state
      // - UI automatically updates based on state changes
      await ref.read(authProvider.notifier).signUp(request);

      // STEP 6: Handle success
      // If we reach here, sign-up was successful
      if (mounted) {
        // Show success message
        CustomSnackBar.show(
          context,
          message:
              'Verification email sent! Please check your inbox before re-clicking.',
        );

        // Navigate to home screen or auto-login
        // TODO: Navigate to home screen
        Navigator.of(context).pushReplacementNamed(MainNavigation.routeName);
      }
    } catch (e) {
      // STEP 7: Handle error
      // The error is already in auth state, but we can also handle it here
      if (mounted) {
        CustomSnackBar.show(context, message: e.toString(), isError: true);
      }
    }
  }

  // ============================================================================
  // GOOGLE SIGN UP HANDLER
  // ============================================================================

  /// Handles Google sign-up
  Future<void> _handleGoogleSignUp() async {
    try {
      // Call Google sign-in method from auth provider
      await ref.read(authProvider.notifier).signInWithGoogle();

      if (mounted) {
        CustomSnackBar.show(
          context,
          message: 'Signed up with Google successfully!',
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

  // ============================================================================
  // BUILD METHOD
  // ============================================================================

  @override
  Widget build(BuildContext context) {
    // ============================================================================
    // WATCH AUTH STATE
    // ============================================================================

    /// Watch the auth state to react to changes
    ///
    /// WHY ref.watch()?
    /// - Subscribes to provider changes
    /// - Widget rebuilds when state changes
    /// - Use in build method to react to state
    ///
    /// WHAT WE GET:
    /// - authState.isLoading: Show loading indicator
    /// - authState.error: Display error message
    /// - authState.user: Check if signed up successfully
    final authState = ref.watch(authProvider);

    return SafeArea(
      child: Scaffold(
        // resizeToAvoidBottomInset:
        //     false, // Prevent scaffold resizing with keyboard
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
                  "Sign Up",
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
              ),

              AuthForm(
                isSignUp: true,
                formKey: _formKey,
                fullNameController: nameController,
                emailController: emailController,
                passwordController: passwordController,
                confirmPasswordController: confirmPasswordController,
              ),
              SizedBox(height: ScreenSize.height * 0.04),

              // ================================================================
              // SIGN UP BUTTON WITH RIVERPOD INTEGRATION
              // ================================================================

              /// Sign Up Button
              ///
              /// RIVERPOD INTEGRATION:
              /// - Shows loading indicator when authState.isLoading is true
              /// - Disables button during loading
              /// - Calls _handleSignUp which uses Riverpod auth provider
              ElevatedButton(
                // Disable button while loading to prevent multiple submissions
                onPressed: authState.signIsLoading ? null : _handleSignUp,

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
                    : const Text('Sign Up'),
              ),
              SizedBox(height: ScreenSize.height * 0.02),
              Text("or", style: Theme.of(context).textTheme.titleMedium),
              SizedBox(height: ScreenSize.height * 0.02),

              // ================================================================
              // GOOGLE SIGN UP BUTTON
              // ================================================================

              /// Google Sign-Up Button
              ///
              /// RIVERPOD INTEGRATION:
              /// - Calls _handleGoogleSignUp which uses auth provider
              /// - Shows indicator during loading
              SizedBox(
                // height: ScreenSize.height * 0.06,
                width: ScreenSize.width * 0.86,
                child: CustomOutlinedButton(
                  icon: Brand(Brands.google, size: 25),
                  text: authState.googleSignInIsLoading
                      ? "Signing up..."
                      : "Sign Up with Google",
                  // Call handler - show error in SnackBar if already loading
                  onPressed: () {
                    if (!authState.googleSignInIsLoading) {
                      _handleGoogleSignUp();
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
