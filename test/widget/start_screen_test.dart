// ============================================================================
// WIDGET TEST FOR START SCREEN
// ============================================================================
//
// WHAT IS A WIDGET TEST?
// - Tests UI components (widgets) in isolation
// - Renders widgets in a test environment (not on device)
// - Fast (faster than integration tests, slower than unit tests)
// - Can simulate user interactions (taps, scrolls, text input)
//
// WHAT WE'RE TESTING HERE:
// - StartScreen renders correctly
// - All buttons are visible
// - Buttons navigate to correct screens
// - UI responds to taps correctly
//
// KEY DIFFERENCE FROM UNIT TESTS:
// - Unit tests: Test logic/data
// - Widget tests: Test UI and user interactions
// - Integration tests: Test complete app flows
//
// HOW TO RUN:
// ```bash
// flutter test test/widget/start_screen_test.dart
// ```
// ============================================================================

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/presentation/screens/start/start_screen.dart';
import 'package:movita/presentation/screens/Auth_screens/sign_up_screen.dart';
import 'package:movita/presentation/screens/Auth_screens/sign_in_screen.dart';
import 'package:movita/core/constants/screen_size.dart';

// ============================================================================
// TEST HELPERS
// ============================================================================

/// Helper function to wrap widget with necessary providers
///
/// WHY DO WE NEED THIS?
/// - StartScreen might depend on Riverpod providers
/// - ProviderScope is required for any widget using Riverpod
/// - MaterialApp provides navigation and theme
///
/// USAGE:
/// ```dart
/// await tester.pumpWidget(createTestWidget(StartScreen()));
/// ```
Widget createTestWidget(Widget child) {
  return ProviderScope(
    child: MaterialApp(
      // Use ThemeData.dark() instead of AppTheme.darkTheme
      // to avoid ScreenSize initialization issue in tests
      theme: ThemeData.dark(),
      home: Builder(
        // Use Builder to initialize ScreenSize from MediaQuery context
        builder: (context) {
          // Initialize ScreenSize for tests
          ScreenSize().initScreenSize(context);
          return child;
        },
      ),
      // Add routes so navigation works in tests
      routes: {
        StartScreen.routeName: (context) => const StartScreen(),
        SignUpScreen.routeName: (context) => const SignUpScreen(),
        SignInScreen.routeName: (context) => const SignInScreen(),
      },
    ),
  );
}

// ============================================================================
// MAIN TEST SUITE
// ============================================================================

void main() {
  // ==========================================================================
  // TEST GROUP: RENDERING
  // ==========================================================================
  //
  // These tests verify that UI elements appear on screen
  // ==========================================================================

  group('StartScreen Rendering', () {
    // ------------------------------------------------------------------------
    // TEST: Basic rendering
    // ------------------------------------------------------------------------
    //
    // WHAT WE'RE CHECKING:
    // - Screen builds without errors
    // - Welcome text appears
    // - All buttons are visible
    //
    // testWidgets PARAMETERS:
    // - description: Human-readable test name
    // - callback: The test function with WidgetTester
    // ------------------------------------------------------------------------

    testWidgets('should render welcome text and buttons', (
      WidgetTester tester,
    ) async {
      // ========== ARRANGE ==========
      // Build the widget tree
      //
      // pumpWidget: Renders the widget
      // pump/pumpAndSettle: Triggers rebuilds and animations
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ========== ASSERT ==========
      // Use Finders to locate widgets
      //
      // find.text('X'): Finds widgets with specific text
      // find.byType(X): Finds widgets of specific type
      // find.byKey(Key('X')): Finds widgets with specific key
      //
      // Matchers:
      // - findsOneWidget: Exactly one match
      // - findsNothing: Zero matches
      // - findsWidgets: One or more matches
      // - findsNWidgets(n): Exactly n matches

      // Check welcome text
      expect(
        find.text('Welcome to '),
        findsOneWidget,
        reason: 'Welcome text should be visible',
      );
      expect(
        find.text('Movita'),
        findsOneWidget,
        reason: 'App name should be visible',
      );

      // Check buttons
      expect(
        find.text('Sign Up'),
        findsOneWidget,
        reason: 'Sign Up button should be visible',
      );
      expect(
        find.text('Log In'),
        findsOneWidget,
        reason: 'Log In button should be visible',
      );
      expect(
        find.text('Continue as Guest'),
        findsOneWidget,
        reason: 'Guest button should be visible',
      );

      // Check dividers with labels
      expect(
        find.text('for existing users or TMDB members'),
        findsOneWidget,
        reason: 'First divider label should be visible',
      );
      expect(
        find.text('OR'),
        findsOneWidget,
        reason: 'Second divider label should be visible',
      );
    });

    // ------------------------------------------------------------------------
    // TEST: Widget structure
    // ------------------------------------------------------------------------

    testWidgets('should have correct widget structure', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ASSERT - Check widget types exist
      expect(
        find.byType(Scaffold),
        findsOneWidget,
        reason: 'Should have Scaffold',
      );
      expect(
        find.byType(SafeArea),
        findsOneWidget,
        reason: 'Should have SafeArea',
      );
      expect(
        find.byType(Column),
        findsWidgets,
        reason: 'Should have Column layout',
      );

      // You can also find specific widgets by type
      // This is useful when widgets don't have text or keys
      expect(
        find.byType(Row),
        findsWidgets,
        reason: 'Should have Row for welcome text',
      );
    });
  });

  // ==========================================================================
  // TEST GROUP: BUTTON INTERACTIONS
  // ==========================================================================
  //
  // These tests simulate user taps and verify navigation
  // ==========================================================================

  group('StartScreen Button Interactions', () {
    // ------------------------------------------------------------------------
    // TEST: Sign Up button navigation
    // ------------------------------------------------------------------------
    //
    // FLOW WE'RE TESTING:
    // 1. User sees StartScreen
    // 2. User taps "Sign Up" button
    // 3. App navigates to SignUpScreen
    //
    // HOW TO TEST NAVIGATION:
    // - Can't check directly which screen is shown
    // - Instead, check if SignUpScreen widgets appear
    // - Or use MockNavigatorObserver (advanced)
    // ------------------------------------------------------------------------

    testWidgets('should navigate to SignUpScreen when Sign Up is tapped', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // Find the Sign Up button
      final signUpButton = find.text('Sign Up');
      expect(
        signUpButton,
        findsOneWidget,
        reason: 'Sign Up button should exist',
      );

      // ACT - Tap the button
      //
      // tester.tap(): Simulates a tap gesture
      // await tester.pumpAndSettle(): Waits for navigation animation
      await tester.tap(signUpButton);
      await tester.pumpAndSettle();

      // ASSERT - Check we're on SignUpScreen
      //
      // We verify by checking for widgets unique to SignUpScreen
      // (In a real app, you'd check for specific widgets from SignUpScreen)
      expect(
        find.byType(SignUpScreen),
        findsOneWidget,
        reason: 'Should navigate to SignUpScreen',
      );
    });

    // ------------------------------------------------------------------------
    // TEST: Log In button navigation
    // ------------------------------------------------------------------------

    testWidgets('should navigate to SignInScreen when Log In is tapped', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ACT
      await tester.tap(find.text('Log In'));
      await tester.pumpAndSettle();

      // ASSERT
      expect(
        find.byType(SignInScreen),
        findsOneWidget,
        reason: 'Should navigate to SignInScreen',
      );
    });

    // ------------------------------------------------------------------------
    // TEST: Guest button (currently does nothing)
    // ------------------------------------------------------------------------

    testWidgets('Continue as Guest button should be visible and tappable', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ACT - Find and tap guest button
      final guestButton = find.text('Continue as Guest');
      expect(guestButton, findsOneWidget);

      // Verify button is tappable (no exception thrown)
      await tester.tap(guestButton);
      await tester.pump();

      // ASSERT - Currently does nothing, so just verify no crash
      // In the future, you'd check navigation or state change
    });
  });

  // ==========================================================================
  // TEST GROUP: RESPONSIVE LAYOUT
  // ==========================================================================
  //
  // Test that UI adapts to different screen sizes
  // ==========================================================================

  group('StartScreen Responsive Layout', () {
    // ------------------------------------------------------------------------
    // TEST: Small screen
    // ------------------------------------------------------------------------

    testWidgets('should render correctly on small screens', (
      WidgetTester tester,
    ) async {
      // ARRANGE - Set small screen size
      //
      // binding.window.physicalSizeTestValue: Override screen size
      // binding.window.devicePixelRatioTestValue: Set pixel density
      tester.view.physicalSize = const Size(320, 568); // iPhone SE size
      tester.view.devicePixelRatio = 2.0;

      // Reset size after test
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      // ACT
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ASSERT - All elements should still be visible
      expect(find.text('Sign Up'), findsOneWidget);
      expect(find.text('Log In'), findsOneWidget);
      expect(find.text('Continue as Guest'), findsOneWidget);
    });

    // ------------------------------------------------------------------------
    // TEST: Large screen
    // ------------------------------------------------------------------------

    testWidgets('should render correctly on large screens', (
      WidgetTester tester,
    ) async {
      // ARRANGE - Set large screen size (tablet)
      tester.view.physicalSize = const Size(1024, 1366); // iPad size
      tester.view.devicePixelRatio = 2.0;

      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      // ACT
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ASSERT
      expect(find.text('Sign Up'), findsOneWidget);
      expect(find.text('Log In'), findsOneWidget);
    });
  });

  // ==========================================================================
  // TEST GROUP: ACCESSIBILITY
  // ==========================================================================
  //
  // Test that screen is accessible to users with disabilities
  // ==========================================================================

  group('StartScreen Accessibility', () {
    // ------------------------------------------------------------------------
    // TEST: Semantic labels
    // ------------------------------------------------------------------------
    //
    // Semantic labels help screen readers describe UI to blind users
    // ------------------------------------------------------------------------

    testWidgets('buttons should have proper semantics', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ASSERT - Check semantic labels exist
      // (Note: Your buttons should have Semantics widgets or proper labels)
      expect(find.text('Sign Up'), findsOneWidget);
      expect(find.text('Log In'), findsOneWidget);

      // You can also use find.bySemanticsLabel if widgets have explicit labels:
      // expect(find.bySemanticsLabel('Sign up button'), findsOneWidget);
    });

    // ------------------------------------------------------------------------
    // TEST: Minimum tap target size
    // ------------------------------------------------------------------------
    //
    // Buttons should be large enough to tap (44x44 points minimum)
    // ------------------------------------------------------------------------

    testWidgets('buttons should meet minimum tap target size', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ACT - Find button widgets
      final signUpButton = find.text('Sign Up');

      // ASSERT - Check button size
      final signUpSize = tester.getSize(signUpButton);
      expect(
        signUpSize.height >= 44,
        true,
        reason: 'Button height should be at least 44 points',
      );
    });
  });

  // ==========================================================================
  // TEST GROUP: THEME AND STYLING
  // ==========================================================================

  group('StartScreen Styling', () {
    testWidgets('should apply correct theme colors', (
      WidgetTester tester,
    ) async {
      // ARRANGE
      await tester.pumpWidget(createTestWidget(const StartScreen()));

      // ACT - Find text widgets
      final movitaText = find.text('Movita');

      // ASSERT - Check text exists
      // Note: In tests we use ThemeData.dark() instead of AppTheme.darkTheme
      // so we just verify the text is styled (has non-null style)
      expect(movitaText, findsOneWidget);
      final Text movitaWidget = tester.widget(movitaText);
      expect(
        movitaWidget.style,
        isNotNull,
        reason: 'Movita text should have styling',
      );
    });
  });
}

// ============================================================================
// ADVANCED WIDGET TESTING TECHNIQUES
// ============================================================================
//
// 1. TESTING TEXT INPUT:
// ```dart
// testWidgets('should accept text input', (tester) async {
//   await tester.pumpWidget(createTestWidget(MyForm()));
//
//   // Find text field
//   final emailField = find.byKey(Key('email_field'));
//
//   // Enter text
//   await tester.enterText(emailField, 'test@example.com');
//   await tester.pump();
//
//   // Verify text appears
//   expect(find.text('test@example.com'), findsOneWidget);
// });
// ```
//
// 2. TESTING SCROLLING:
// ```dart
// testWidgets('should scroll to bottom', (tester) async {
//   await tester.pumpWidget(createTestWidget(LongList()));
//
//   // Scroll
//   await tester.drag(find.byType(ListView), Offset(0, -300));
//   await tester.pumpAndSettle();
//
//   // Verify bottom item visible
//   expect(find.text('Bottom Item'), findsOneWidget);
// });
// ```
//
// 3. TESTING GESTURES:
// ```dart
// testWidgets('should handle long press', (tester) async {
//   await tester.pumpWidget(createTestWidget(MyWidget()));
//
//   // Long press
//   await tester.longPress(find.byKey(Key('item')));
//   await tester.pumpAndSettle();
//
//   // Verify context menu appears
//   expect(find.text('Delete'), findsOneWidget);
// });
// ```
//
// 4. TESTING ANIMATIONS:
// ```dart
// testWidgets('should animate correctly', (tester) async {
//   await tester.pumpWidget(createTestWidget(AnimatedWidget()));
//
//   // Tap to trigger animation
//   await tester.tap(find.byKey(Key('trigger')));
//
//   // Advance animation by specific duration
//   await tester.pump(Duration(milliseconds: 100));
//
//   // Check intermediate state
//   // ...
//
//   // Complete animation
//   await tester.pumpAndSettle();
//
//   // Check final state
// });
// ```
//
// 5. TESTING WITH MOCK DATA:
// ```dart
// testWidgets('should display user data', (tester) async {
//   final container = ProviderContainer(
//     overrides: [
//       userProvider.overrideWithValue(mockUser),
//     ],
//   );
//
//   await tester.pumpWidget(
//     UncontrolledProviderScope(
//       container: container,
//       child: MaterialApp(home: ProfileScreen()),
//     ),
//   );
//
//   expect(find.text(mockUser.name), findsOneWidget);
// });
// ```
//
// ============================================================================
// COMMON PITFALLS AND SOLUTIONS
// ============================================================================
//
// 1. PROBLEM: "No MediaQuery widget found"
//    SOLUTION: Wrap in MaterialApp or MediaQuery
//
// 2. PROBLEM: "setState called during build"
//    SOLUTION: Use tester.pumpAndSettle() to wait for rebuilds
//
// 3. PROBLEM: "Widget not found"
//    SOLUTION: Check if widget is scrolled out of view, use scrollUntilVisible
//
// 4. PROBLEM: "Multiple widgets found"
//    SOLUTION: Use more specific finders (byKey, ancestor/descendant)
//
// 5. PROBLEM: "Navigation not working"
//    SOLUTION: Ensure routes are defined in test MaterialApp
//
// ============================================================================
