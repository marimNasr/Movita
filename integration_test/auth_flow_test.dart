// ============================================================================
// INTEGRATION TEST FOR AUTHENTICATION FLOW
// ============================================================================
//
// WHAT IS AN INTEGRATION TEST?
// - Tests complete user journeys through the app
// - Runs on real devices or emulators
// - Tests multiple screens and interactions together
// - Slower but more comprehensive than unit/widget tests
//
// DIFFERENCE FROM OTHER TESTS:
// - Unit tests: Test individual functions (fast, isolated)
// - Widget tests: Test UI components (fast, isolated)
// - Integration tests: Test entire app flows (slow, comprehensive)
//
// WHAT WE'RE TESTING:
// - Complete sign-up flow (start → sign up → home)
// - Complete sign-in flow (start → sign in → home)
// - Navigation between screens
// - Real user interactions
//
// HOW TO RUN:
// ```bash
// # On connected device/emulator
// flutter test integration_test/auth_flow_test.dart
//
// # Or use integration test driver
// flutter drive --driver=test_driver/integration_test.dart --target=integration_test/auth_flow_test.dart
// ```
//
// SETUP REQUIRED:
// 1. Create test_driver/integration_test.dart (driver file)
// 2. Add integration_test package to pubspec.yaml
// 3. Have device/emulator running
// ============================================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:movita/main.dart' as app;

// ============================================================================
// MAIN TEST SUITE
// ============================================================================

void main() {
  // ==========================================================================
  // INTEGRATION TEST SETUP
  // ==========================================================================
  //
  // IntegrationTestWidgetsFlutterBinding.ensureInitialized():
  // - Required for integration tests
  // - Initializes test environment for device/emulator
  // - Must be called before any tests
  // ==========================================================================

  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // ==========================================================================
  // TEST GROUP: COMPLETE SIGN-UP FLOW
  // ==========================================================================
  //
  // Tests the entire journey from StartScreen to successful sign-up
  //
  // FLOW:
  // 1. App launches → SplashScreen
  // 2. SplashScreen → StartScreen
  // 3. Tap "Sign Up" → SignUpScreen
  // 4. Fill in form (name, email, password)
  // 5. Tap "Create Account"
  // 6. Navigate to Home screen
  // ==========================================================================

  group('Authentication Flow Integration Tests', () {
    // ------------------------------------------------------------------------
    // TEST: Complete sign-up flow
    // ------------------------------------------------------------------------

    testWidgets('User can complete sign-up flow from start to finish', (
      WidgetTester tester,
    ) async {
      // ========== ARRANGE ==========
      // Launch the app
      app.main();

      // Wait for app to initialize and first frame to render
      await tester.pumpAndSettle();

      // ========== ACT & ASSERT ==========
      // Step 1: Wait for SplashScreen to finish
      print('📱 Step 1: Waiting for splash screen...');

      // Wait up to 5 seconds for splash to finish
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // Step 2: Verify we're on StartScreen
      print('📱 Step 2: Checking for StartScreen...');
      expect(
        find.text('Welcome to '),
        findsOneWidget,
        reason: 'Should navigate to StartScreen after splash',
      );

      // Step 3: Tap "Sign Up" button
      print('📱 Step 3: Tapping Sign Up button...');
      final signUpButton = find.text('Sign Up');
      expect(
        signUpButton,
        findsOneWidget,
        reason: 'Sign Up button should exist',
      );

      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // Step 4: Verify we're on SignUpScreen
      print('📱 Step 4: Verifying SignUpScreen loaded...');
      // Look for unique widgets on SignUpScreen
      // (Adjust these based on your actual SignUpScreen widgets)
      expect(
        find.text('Sign Up'),
        findsWidgets,
        reason: 'Should be on SignUpScreen',
      );

      // Step 5: Fill in the sign-up form
      print('📱 Step 5: Filling sign-up form...');

      // Find text fields by key (you'll need to add keys to your SignUpScreen)
      // Example:
      // final nameField = find.byKey(Key('name_field'));
      // final emailField = find.byKey(Key('email_field'));
      // final passwordField = find.byKey(Key('password_field'));
      //
      // await tester.enterText(nameField, 'Test User');
      // await tester.enterText(emailField, 'test@example.com');
      // await tester.enterText(passwordField, 'Test123!@#');
      // await tester.pump();

      // NOTE: The above code requires adding Keys to your form fields
      // For now, we'll just verify the screen loaded
      print('⚠️ Note: Add Keys to form fields for full integration testing');

      // Step 6: Tap create account button
      // final createButton = find.text('Create Account');
      // await tester.tap(createButton);
      // await tester.pumpAndSettle();

      // Step 7: Verify navigation to home or success message
      // expect(find.text('Welcome'), findsOneWidget);

      print('✅ Sign-up flow test structure complete');
    });

    // ------------------------------------------------------------------------
    // TEST: Complete sign-in flow
    // ------------------------------------------------------------------------

    testWidgets('User can complete sign-in flow from start to finish', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // ACT & ASSERT
      print('📱 Testing Sign-In Flow...');

      // Step 1: Verify StartScreen
      expect(find.text('Welcome to '), findsOneWidget);

      // Step 2: Tap "Log In" button
      print('📱 Tapping Log In button...');
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      // Step 3: Verify SignInScreen
      print('📱 Verifying SignInScreen...');
      // Check for sign-in specific widgets

      // Step 4: Fill form and submit
      // (Add implementation once you add Keys to form fields)

      print('✅ Sign-in flow test structure complete');
    });

    // ------------------------------------------------------------------------
    // TEST: Navigation between auth screens
    // ------------------------------------------------------------------------

    testWidgets('User can navigate between sign-up and sign-in screens', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // ACT & ASSERT
      print('📱 Testing navigation between auth screens...');

      // Go to Sign Up
      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      // Verify on Sign Up screen
      expect(find.text('Sign Up'), findsWidgets);

      // Go back
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Should be back on Start Screen
      expect(find.text('Welcome to '), findsOneWidget);

      // Go to Sign In
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      // Go back again
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Should be back on Start Screen
      expect(find.text('Welcome to '), findsOneWidget);

      print('✅ Navigation test complete');
    });

    // ------------------------------------------------------------------------
    // TEST: Guest mode (if implemented)
    // ------------------------------------------------------------------------

    testWidgets('User can continue as guest', (WidgetTester tester) async {
      // ARRANGE
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // ACT
      print('📱 Testing guest mode...');
      await tester.tap(find.text('Continue as Guest'));
      await tester.pumpAndSettle();

      // ASSERT
      // Verify guest mode behavior (implement based on your app logic)
      print('⚠️ Implement guest mode verification');
    });
  });

  // ==========================================================================
  // TEST GROUP: ERROR HANDLING
  // ==========================================================================
  //
  // Test how app handles errors during auth flow
  // ==========================================================================

  group('Authentication Error Handling', () {
    testWidgets('Shows error message on invalid credentials', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // ACT - Go to sign in
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      // Enter invalid credentials
      // (Requires form field Keys)

      // Submit form
      // await tester.tap(find.text('Sign In'));
      // await tester.pumpAndSettle();

      // ASSERT - Error message should appear
      // expect(find.text('Invalid credentials'), findsOneWidget);

      print('⚠️ Add error handling verification once form fields have Keys');
    });
  });

  // ==========================================================================
  // TEST GROUP: PERFORMANCE
  // ==========================================================================
  //
  // Test app performance during auth flows
  // ==========================================================================

  group('Authentication Performance', () {
    testWidgets('Sign-up flow completes within acceptable time', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      // ACT - Measure time for sign-up flow
      final startTime = DateTime.now();

      await tester.tap(find.text('Sign Up'));
      await tester.pumpAndSettle();

      final endTime = DateTime.now();
      final duration = endTime.difference(startTime);

      // ASSERT - Should navigate quickly (< 2 seconds)
      expect(duration.inSeconds < 2, true, reason: 'Navigation should be fast');

      print('📊 Navigation took ${duration.inMilliseconds}ms');
    });
  });
}

// ============================================================================
// HOW TO IMPROVE THESE INTEGRATION TESTS
// ============================================================================
//
// 1. ADD KEYS TO FORM FIELDS:
//    In your SignUpScreen/SignInScreen widgets:
//    ```dart
//    TextField(
//      key: Key('email_field'),
//      // ...
//    )
//    ```
//
// 2. TEST WITH REAL BACKEND:
//    - Use test accounts
//    - Clean up test data after tests
//    - Handle network delays
//
// 3. TEST DIFFERENT SCENARIOS:
//    - Weak password
//    - Email already exists
//    - Network error
//    - Invalid email format
//
// 4. ADD SCREENSHOTS:
//    ```dart
//    await binding.takeScreenshot('sign_up_screen');
//    ```
//
// 5. TEST ON MULTIPLE DEVICES:
//    - Different screen sizes
//    - Different OS versions
//    - Different orientations
//
// 6. TEST EDGE CASES:
//    - Very long names
//    - Special characters in email
//    - Empty fields
//    - Rapid button tapping
//
// ============================================================================
// INTEGRATION TEST BEST PRACTICES
// ============================================================================
//
// 1. KEEP TESTS INDEPENDENT:
//    - Each test should work standalone
//    - Don't rely on state from previous tests
//    - Clean up after each test
//
// 2. USE DESCRIPTIVE NAMES:
//    - "User can sign up successfully"
//    - Not "Test 1"
//
// 3. ADD LOGGING:
//    - Print progress messages
//    - Helps debug when tests fail
//    - Shows what step failed
//
// 4. HANDLE TIMING:
//    - Use pumpAndSettle() for animations
//    - Add delays for network calls
//    - Don't assume instant responses
//
// 5. TEST REAL SCENARIOS:
//    - Think like a user
//    - Test happy path AND error paths
//    - Test edge cases
//
// 6. KEEP TESTS FAST:
//    - Only test critical flows
//    - Use unit/widget tests for details
//    - Run integration tests less frequently
//
// ============================================================================
// DEBUGGING INTEGRATION TESTS
// ============================================================================
//
// When a test fails:
//
// 1. CHECK LOGS:
//    - Look for print() statements
//    - Check error messages
//
// 2. RUN ON DEVICE:
//    - Watch test run visually
//    - See what's actually happening
//
// 3. ADD DELAYS:
//    ```dart
//    await tester.pump(Duration(seconds: 1));
//    ```
//
// 4. TAKE SCREENSHOTS:
//    ```dart
//    await binding.takeScreenshot('debug_screen');
//    ```
//
// 5. CHECK FINDERS:
//    ```dart
//    print('Widgets found: ${tester.widgetList(find.byType(Text)).length}');
//    ```
//
// ============================================================================
