// ============================================================================
// TEST HELPERS
// ============================================================================
// This file contains helper utilities for testing
//
// PURPOSE:
// - Provide reusable test data (mock users, requests, etc.)
// - Reduce code duplication across tests
// - Make tests more readable and maintainable
//
// WHAT'S IN THIS FILE:
// 1. Mock data factories (createMockUser, createMockSignUpRequest, etc.)
// 2. Test constants (testEmail, testPassword, etc.)
// 3. Helper functions for common test scenarios
//
// HOW TO USE:
// ```dart
// import 'package:movita/test/helpers/test_helpers.dart';
//
// test('should sign up user', () {
//   final request = createMockSignUpRequest();
//   final user = createMockUser();
//   // ... test logic
// });
// ```
// ============================================================================

import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/domain/models/auth_models/sign_up_request.dart';
import 'package:movita/domain/models/auth_models/sign_in_request.dart';
import 'package:movita/domain/models/auth_state.dart';

// ============================================================================
// TEST CONSTANTS
// ============================================================================

/// Common test email addresses
/// Use these to maintain consistency across tests
const String testEmail = 'test@example.com';
const String testEmail2 = 'john.doe@example.com';
const String testPassword = 'Test123!@#';
const String testName = 'Test User';
const String testUserId = 'user-123';
const String testToken = 'mock-jwt-token-abc123';
const String testPhotoUrl = 'https://example.com/photo.jpg';

// ============================================================================
// MOCK USER FACTORY
// ============================================================================

/// Creates a mock User object for testing
///
/// PURPOSE:
/// - Quickly create User instances in tests without repetitive code
/// - Provide sensible defaults while allowing customization
///
/// PARAMETERS:
/// - All optional, with defaults from test constants
///
/// USAGE:
/// ```dart
/// // Create with defaults
/// final user = createMockUser();
///
/// // Create with custom values
/// final customUser = createMockUser(
///   id: 'custom-id',
///   email: 'custom@test.com',
///   isEmailVerified: true,
/// );
/// ```
///
/// WHY THIS IS USEFUL:
/// Instead of writing this in every test:
/// ```dart
/// final user = User(
///   id: 'user-123',
///   name: 'Test User',
///   email: 'test@example.com',
///   createdAt: DateTime.now(),
///   isEmailVerified: false,
/// );
/// ```
/// You just write:
/// ```dart
/// final user = createMockUser();
/// ```
User createMockUser({
  String? id,
  String? name,
  String? email,
  DateTime? createdAt,
  DateTime? lastLoginAt,
  bool? isEmailVerified,
}) {
  return User(
    id: id ?? testUserId,
    name: name ?? testName,
    email: email ?? testEmail,
    createdAt: createdAt ?? DateTime(2024, 1, 1),
    lastLoginAt: lastLoginAt,
    isEmailVerified: isEmailVerified ?? false,
  );
}

// ============================================================================
// MOCK SIGN UP REQUEST FACTORY
// ============================================================================

/// Creates a mock SignUpRequest for testing
///
/// USAGE:
/// ```dart
/// test('should create user account', () async {
///   final request = createMockSignUpRequest();
///   final result = await authRepository.signUp(request);
///   expect(result.email, testEmail);
/// });
/// ```
SignUpRequest createMockSignUpRequest({
  String? name,
  String? email,
  String? password,
}) {
  return SignUpRequest(
    name: name ?? testName,
    email: email ?? testEmail,
    password: password ?? testPassword,
  );
}

// ============================================================================
// MOCK SIGN IN REQUEST FACTORY
// ============================================================================

/// Creates a mock SignInRequest for testing
///
/// USAGE:
/// ```dart
/// test('should authenticate user', () async {
///   final request = createMockSignInRequest();
///   final result = await authRepository.signIn(request.email, request.password);
///   expect(result.email, testEmail);
/// });
/// ```
SignInRequest createMockSignInRequest({String? email, String? password}) {
  return SignInRequest(
    email: email ?? testEmail,
    password: password ?? testPassword,
  );
}

// ============================================================================
// MOCK AUTH STATE FACTORY
// ============================================================================

/// Creates mock AuthState instances for testing state transitions
///
/// USAGE:
/// ```dart
/// test('should transition from loading to authenticated', () {
///   final loadingState = createMockAuthState(isLoading: true);
///   final authenticatedState = createMockAuthState(
///     user: createMockUser(),
///     token: testToken,
///   );
///   // Test state transition logic...
/// });
/// ```
AuthState createMockAuthState({
  bool signIsLoading = false,
  bool googleSignInIsLoading = false,
  bool TMDBIsLoading = false,
  User? user,
  String? error,
  String? token,
}) {
  return AuthState(
    signIsLoading: signIsLoading,
    googleSignInIsLoading: googleSignInIsLoading,
    TMDBIsLoading: TMDBIsLoading,
    user: user,
    error: error,
    token: token,
  );
}

// ============================================================================
// AUTH STATE MATCHERS
// ============================================================================

/// Extension to make AuthState assertions more readable
///
/// USAGE:
/// ```dart
/// expect(authState.isAuthenticated, isTrue);
/// expect(authState.hasUser, isTrue);
/// expect(authState.hasError, isFalse);
/// ```
extension AuthStateTestExtensions on AuthState {
  /// Check if state represents an authenticated user
  bool get isFullyAuthenticated => user != null && token != null;

  /// Check if state has a user (regardless of token)
  bool get hasUser => user != null;

  /// Check if state has an error
  bool get hasErrorMessage => error != null;

  /// Check if any loading is in progress
  bool get isAnyLoading =>
      signIsLoading || googleSignInIsLoading || TMDBIsLoading;
}

// ============================================================================
// DELAY HELPER
// ============================================================================

/// Helper to create artificial delays in tests
///
/// PURPOSE:
/// - Simulate network latency in mock repositories
/// - Test loading state transitions
///
/// USAGE:
/// ```dart
/// Future<User> signIn(String email, String password) async {
///   await testDelay(); // Simulate network call
///   return createMockUser();
/// }
/// ```
///
/// NOTE: Use sparingly - tests should be fast!
/// Only use when testing time-dependent behavior
Future<void> testDelay({
  Duration duration = const Duration(milliseconds: 100),
}) {
  return Future.delayed(duration);
}

// ============================================================================
// JSON TEST DATA
// ============================================================================

/// Mock JSON response for user data
///
/// PURPOSE:
/// - Test JSON parsing and serialization
/// - Simulate API responses
///
/// USAGE:
/// ```dart
/// test('should parse user from JSON', () {
///   final user = User.fromJson(mockUserJson);
///   expect(user.id, testUserId);
///   expect(user.email, testEmail);
/// });
/// ```
Map<String, dynamic> get mockUserJson => {
  'id': testUserId,
  'name': testName,
  'email': testEmail,
  'created_at': '2024-01-01T00:00:00.000Z',
  'last_login_at': null,
  'is_email_verified': false,
};

/// Mock JSON response for authenticated user (with token)
///
/// USAGE:
/// ```dart
/// test('should parse auth response', () {
///   // Simulate API response with user and token
///   expect(mockAuthResponseJson['token'], testToken);
///   expect(mockAuthResponseJson['user']['email'], testEmail);
/// });
/// ```
Map<String, dynamic> get mockAuthResponseJson => {
  'token': testToken,
  'user': mockUserJson,
};

/// Mock JSON for sign-up request
Map<String, dynamic> get mockSignUpRequestJson => {
  'name': testName,
  'email': testEmail,
  'password': testPassword,
};

/// Mock JSON for sign-in request
Map<String, dynamic> get mockSignInRequestJson => {
  'email': testEmail,
  'password': testPassword,
};

// ============================================================================
// ERROR MESSAGE CONSTANTS
// ============================================================================

/// Common error messages used in tests
///
/// PURPOSE:
/// - Maintain consistency in error messages
/// - Easy to update all tests if error messages change
const String errorInvalidCredentials = 'Invalid email or password';
const String errorNetworkError = 'Network error occurred';
const String errorEmailAlreadyExists = 'Email already exists';
const String errorUserNotFound = 'User not found';
const String errorWeakPassword = 'Password is too weak';
const String errorInvalidEmail = 'Invalid email format';

// ============================================================================
// COMPARISON HELPERS
// ============================================================================

/// Compares two User objects, useful for testing
///
/// USAGE:
/// ```dart
/// expect(usersAreEqual(user1, user2), isTrue);
/// ```
bool usersAreEqual(User user1, User user2) {
  return user1.id == user2.id &&
      user1.name == user2.name &&
      user1.email == user2.email &&
      user1.isEmailVerified == user2.isEmailVerified;
}

/// Compares two AuthState objects
bool authStatesAreEqual(AuthState state1, AuthState state2) {
  return state1.signIsLoading == state2.signIsLoading &&
      state1.googleSignInIsLoading == state2.googleSignInIsLoading &&
      state1.user?.id == state2.user?.id &&
      state1.error == state2.error &&
      state1.token == state2.token;
}

// ============================================================================
// WIDGET TEST HELPERS (for use in widget tests)
// ============================================================================

/// Creates a delay to allow widget animations to complete
///
/// USAGE IN WIDGET TESTS:
/// ```dart
/// await tester.pumpWidget(MyApp());
/// await pumpAndSettle(tester); // Wait for animations
/// expect(find.text('Welcome'), findsOneWidget);
/// ```
Future<void> pumpAndSettle(dynamic tester) async {
  await tester.pumpAndSettle();
}

/// Convenience method to tap and settle
///
/// USAGE:
/// ```dart
/// await tapAndSettle(tester, find.text('Sign Up'));
/// expect(find.text('Success'), findsOneWidget);
/// ```
Future<void> tapAndSettle(dynamic tester, dynamic finder) async {
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

// ============================================================================
// NOTES ON USING THESE HELPERS
// ============================================================================

/// HOW TO STRUCTURE YOUR TESTS:
///
/// 1. UNIT TESTS (test individual functions/classes):
/// ```dart
/// test('should create user with valid data', () {
///   final user = createMockUser();
///   expect(user.email, testEmail);
///   expect(user.isEmailVerified, false);
/// });
/// ```
///
/// 2. REPOSITORY TESTS (test data layer):
/// ```dart
/// test('signUp should return user on success', () async {
///   final mockRepo = MockAuthRepository();
///   when(mockRepo.signUp(any)).thenAnswer((_) async => createMockUser());
///
///   final request = createMockSignUpRequest();
///   final result = await mockRepo.signUp(request);
///
///   expect(result.email, testEmail);
/// });
/// ```
///
/// 3. PROVIDER TESTS (test state management):
/// ```dart
/// test('signUp should update state to authenticated', () async {
///   final container = ProviderContainer(
///     overrides: [
///       authRepositoryProvider.overrideWithValue(mockRepository),
///     ],
///   );
///
///   final notifier = container.read(authProvider.notifier);
///   await notifier.signUp(createMockSignUpRequest());
///
///   final state = container.read(authProvider);
///   expect(state.isAuthenticated, true);
/// });
/// ```
///
/// 4. WIDGET TESTS (test UI):
/// ```dart
/// testWidgets('should show sign up button', (tester) async {
///   await tester.pumpWidget(StartScreen());
///   expect(find.text('Sign Up'), findsOneWidget);
/// });
/// ```
///
/// 5. INTEGRATION TESTS (test complete flows):
/// ```dart
/// testWidgets('user can sign up and log in', (tester) async {
///   // Start app
///   await tester.pumpWidget(MyApp());
///
///   // Navigate to sign up
///   await tapAndSettle(tester, find.text('Sign Up'));
///
///   // Fill form
///   await tester.enterText(find.byKey(Key('email')), testEmail);
///   await tester.enterText(find.byKey(Key('password')), testPassword);
///
///   // Submit
///   await tapAndSettle(tester, find.text('Create Account'));
///
///   // Verify success
///   expect(find.text('Welcome'), findsOneWidget);
/// });
/// ```
