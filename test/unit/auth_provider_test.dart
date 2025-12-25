// ============================================================================
// UNIT TESTS FOR AUTH PROVIDER (STATE MANAGEMENT)
// ============================================================================
//
// WHAT ARE WE TESTING?
// - The AuthNotifier class (state management logic)
// - State transitions (loading → success → error)
// - Interaction with AuthRepository
// - Riverpod provider behavior
//
// WHY TEST PROVIDERS?
// - Providers contain business logic (how app responds to user actions)
// - State management bugs affect entire app
// - Easy to test in isolation with mocks
// - Catch logic errors before they reach UI
//
// TESTING APPROACH:
// 1. Mock AuthRepository (don't test repository here)
// 2. Create ProviderContainer (Riverpod test environment)
// 3. Trigger actions (signUp, signIn, etc.)
// 4. Verify state changes correctly
//
// HOW TO RUN:
// ```bash
// flutter test test/unit/auth_provider_test.dart
// ```
// ============================================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/domain/repositories/auth_repository.dart';
import 'package:movita/domain/repositories/TMDB_auth_repository.dart';
import 'package:movita/providers/auth_provider.dart';
import '../helpers/test_helpers.dart';
import 'auth_provider_test.mocks.dart';

// ============================================================================
// GENERATE MOCKS
// ============================================================================
//
// Creates mock versions of repositories for testing
// Run: flutter pub run build_runner build
// ============================================================================

@GenerateMocks([AuthRepository, TMDBAuthRepository])
void main() {
  // ==========================================================================
  // TEST SETUP
  // ==========================================================================

  /// Mock repositories
  late MockAuthRepository mockAuthRepository;
  late MockTMDBAuthRepository mockTMDBAuthRepository;

  /// Riverpod container for testing
  /// This is like a mini version of your app's provider tree
  late ProviderContainer container;

  setUp(() {
    // Create fresh mocks for each test
    mockAuthRepository = MockAuthRepository();
    mockTMDBAuthRepository = MockTMDBAuthRepository();

    // Create container with overridden providers
    // This lets us inject our mocks instead of real implementations
    container = ProviderContainer(
      overrides: [
        // Replace real repository with mock
        authRepositoryProvider.overrideWithValue(mockAuthRepository),
        tmdbAuthRepositoryProvider.overrideWithValue(mockTMDBAuthRepository),
      ],
    );
  });

  tearDown(() {
    // Clean up container after each test
    // Prevents memory leaks and state pollution
    container.dispose();
  });

  // ==========================================================================
  // TEST GROUP: INITIAL STATE
  // ==========================================================================
  //
  // Verify provider starts with correct default state
  // =========================================================================

  group('Initial State', () {
    test('should start with unauthenticated state', () {
      // ACT - Read initial state
      final state = container.read(authProvider);

      // ASSERT - Verify initial values
      expect(state.user, isNull, reason: 'User should be null initially');
      expect(state.token, isNull, reason: 'Token should be null initially');
      expect(
        state.signIsLoading,
        false,
        reason: 'Should not be loading initially',
      );
      expect(state.error, isNull, reason: 'Should have no error initially');
      expect(
        state.isAuthenticated,
        false,
        reason: 'Should not be authenticated initially',
      );
    });
  });

  // ==========================================================================
  // TEST GROUP: SIGN UP
  // ==========================================================================
  //
  // Test signup functionality:
  // - State transitions (initial → loading → authenticated)
  // - Repository is called with correct data
  // - User data is stored in state
  // - Errors are handled properly
  // ==========================================================================

  group('Sign Up', () {
    // ------------------------------------------------------------------------
    // TEST: Successful sign-up flow
    // ------------------------------------------------------------------------
    //
    // FLOW WE'RE TESTING:
    // 1. User submits sign-up form
    // 2. State changes to loading (signIsLoading = true)
    // 3. Repository creates account
    // 4. State changes to authenticated (user + token)
    // ------------------------------------------------------------------------

    test('should update state correctly during successful sign up', () async {
      // ARRANGE
      final request = createMockSignUpRequest();
      final mockUser = createMockUser();

      // Mock repository to return user
      when(mockAuthRepository.signUp(any)).thenAnswer((_) async => mockUser);

      // Get notifier to call methods
      final notifier = container.read(authProvider.notifier);

      // ACT - Trigger sign up
      final signUpFuture = notifier.signUp(request);

      // ASSERT - Check loading state
      // We check immediately, before signUp completes
      var state = container.read(authProvider);
      expect(
        state.signIsLoading,
        true,
        reason: 'Should be loading during sign up',
      );
      expect(state.error, isNull, reason: 'Should clear errors when starting');

      // Wait for sign-up to complete
      await signUpFuture;

      // ASSERT - Check authenticated state
      state = container.read(authProvider);
      expect(
        state.signIsLoading,
        false,
        reason: 'Should stop loading after completion',
      );
      expect(state.user, isNotNull, reason: 'Should have user after sign up');
      expect(
        state.user!.email,
        testEmail,
        reason: 'User should have correct email',
      );
      expect(
        state.isAuthenticated,
        true,
        reason: 'Should be authenticated after sign up',
      );

      // VERIFY - Repository was called correctly
      verify(mockAuthRepository.signUp(request)).called(1);
    });

    // ------------------------------------------------------------------------
    // TEST: Sign-up with error
    // ------------------------------------------------------------------------
    //
    // SCENARIO: Repository throws error (e.g., email exists)
    // EXPECTED: State should contain error message
    // ------------------------------------------------------------------------

    test('should handle sign up errors correctly', () async {
      // ARRANGE
      final request = createMockSignUpRequest();
      const errorMessage = 'Email already exists';

      // Mock repository to throw error
      when(mockAuthRepository.signUp(any)).thenThrow(Exception(errorMessage));

      final notifier = container.read(authProvider.notifier);

      // ACT - Try to sign up (will fail)
      try {
        await notifier.signUp(request);
      } catch (e) {
        // Expected to throw
      }

      // ASSERT - Check error state
      final state = container.read(authProvider);
      expect(
        state.signIsLoading,
        false,
        reason: 'Should stop loading on error',
      );
      expect(state.error, isNotNull, reason: 'Should have error message');
      expect(
        state.error,
        contains('Email already exists'),
        reason: 'Error should contain meaningful message',
      );
      expect(state.user, isNull, reason: 'Should not have user on error');
      expect(
        state.isAuthenticated,
        false,
        reason: 'Should not be authenticated on error',
      );
    });
  });

  // ==========================================================================
  // TEST GROUP: SIGN IN
  // ==========================================================================

  group('Sign In', () {
    test('should update state correctly during successful sign in', () async {
      // ARRANGE
      final request = createMockSignInRequest();
      final mockUser = createMockUser(isEmailVerified: true);

      when(
        mockAuthRepository.signIn(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);

      // ACT
      await notifier.signIn(request);

      // ASSERT
      final state = container.read(authProvider);
      expect(state.signIsLoading, false);
      expect(state.user, isNotNull);
      expect(state.user!.email, testEmail);
      expect(state.isAuthenticated, true);

      // VERIFY
      verify(
        mockAuthRepository.signIn(email: testEmail, password: testPassword),
      ).called(1);
    });

    test('should handle invalid credentials error', () async {
      // ARRANGE
      final request = createMockSignInRequest();

      when(
        mockAuthRepository.signIn(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenThrow(Exception('Invalid credentials'));

      final notifier = container.read(authProvider.notifier);

      // ACT
      try {
        await notifier.signIn(request);
      } catch (e) {
        // Expected
      }

      // ASSERT
      final state = container.read(authProvider);
      expect(state.error, isNotNull);
      expect(state.error, contains('Invalid credentials'));
      expect(state.isAuthenticated, false);
    });
  });

  // ==========================================================================
  // TEST GROUP: SIGN OUT
  // ==========================================================================

  group('Sign Out', () {
    test('should clear state when signing out', () async {
      // ARRANGE
      // First, set up an authenticated state
      final mockUser = createMockUser();
      when(mockAuthRepository.signUp(any)).thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);
      await notifier.signUp(createMockSignUpRequest());

      // Verify we're authenticated
      var state = container.read(authProvider);
      expect(state.isAuthenticated, true);

      // Mock sign out
      when(mockAuthRepository.signOut()).thenAnswer((_) async {});

      // ACT - Sign out
      await notifier.signOut();

      // ASSERT - State should be reset
      state = container.read(authProvider);
      expect(state.user, isNull, reason: 'User should be null after sign out');
      expect(
        state.token,
        isNull,
        reason: 'Token should be null after sign out',
      );
      expect(
        state.isAuthenticated,
        false,
        reason: 'Should not be authenticated after sign out',
      );

      // VERIFY - Repository signOut was called
      verify(mockAuthRepository.signOut()).called(1);
    });
  });

  // ==========================================================================
  // TEST GROUP: CHECK AUTH STATUS
  // ==========================================================================
  //
  // Test checking if user is already logged in (app startup)
  // ==========================================================================

  group('Check Auth Status', () {
    test('should set authenticated state when user exists', () async {
      // ARRANGE
      final mockUser = createMockUser();
      when(
        mockAuthRepository.getCurrentUser(),
      ).thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);

      // ACT
      await notifier.checkEmailAuthStatus();

      // ASSERT
      final state = container.read(authProvider);
      expect(state.isAuthenticated, true);
      expect(state.user, isNotNull);
      expect(state.user!.email, testEmail);
    });

    test('should set unauthenticated state when no user exists', () async {
      // ARRANGE
      when(mockAuthRepository.getCurrentUser()).thenAnswer((_) async => null);

      final notifier = container.read(authProvider.notifier);

      // ACT
      await notifier.checkEmailAuthStatus();

      // ASSERT
      final state = container.read(authProvider);
      expect(state.isAuthenticated, false);
      expect(state.user, isNull);
    });
  });

  // ==========================================================================
  // TEST GROUP: CLEAR ERROR
  // ==========================================================================

  group('Clear Error', () {
    test('should clear error from state', () async {
      // ARRANGE - Create an error state
      when(
        mockAuthRepository.signIn(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenThrow(Exception('Test error'));

      final notifier = container.read(authProvider.notifier);

      try {
        await notifier.signIn(createMockSignInRequest());
      } catch (e) {
        // Expected
      }

      // Verify error exists
      var state = container.read(authProvider);
      expect(state.error, isNotNull);

      // ACT - Clear error
      notifier.clearError();

      // ASSERT - Error should be cleared
      state = container.read(authProvider);
      expect(state.error, isNull, reason: 'Error should be null after clear');
    });
  });

  // ==========================================================================
  // TEST GROUP: DERIVED PROVIDERS
  // ==========================================================================
  //
  // Test the convenience providers (currentUserProvider, isAuthenticatedProvider, etc.)
  // ==========================================================================

  group('Derived Providers', () {
    test('currentUserProvider should return current user', () async {
      // ARRANGE
      final mockUser = createMockUser();
      when(mockAuthRepository.signUp(any)).thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);
      await notifier.signUp(createMockSignUpRequest());

      // ACT
      final user = container.read(currentUserProvider);

      // ASSERT
      expect(user, isNotNull);
      expect(user!.email, testEmail);
    });

    test(
      'isAuthenticatedProvider should return authentication status',
      () async {
        // ARRANGE
        final mockUser = createMockUser();
        when(mockAuthRepository.signUp(any)).thenAnswer((_) async => mockUser);

        // Initially not authenticated
        var isAuthenticated = container.read(isAuthenticatedProvider);
        expect(isAuthenticated, false);

        // ACT - Sign up
        final notifier = container.read(authProvider.notifier);
        await notifier.signUp(createMockSignUpRequest());

        // ASSERT - Now authenticated
        isAuthenticated = container.read(isAuthenticatedProvider);
        expect(isAuthenticated, true);
      },
    );

    test('signLoadingProvider should return loading status', () async {
      // ARRANGE
      final mockUser = createMockUser();
      when(mockAuthRepository.signUp(any)).thenAnswer((_) async => mockUser);

      final notifier = container.read(authProvider.notifier);

      // ACT - Start sign up
      final signUpFuture = notifier.signUp(createMockSignUpRequest());

      // ASSERT - Should be loading
      var isLoading = container.read(signLoadingProvider);
      expect(isLoading, true);

      // Wait for completion
      await signUpFuture;

      // ASSERT - Should not be loading
      isLoading = container.read(signLoadingProvider);
      expect(isLoading, false);
    });
  });
}

// ============================================================================
// KEY CONCEPTS IN PROVIDER TESTING
// ============================================================================
//
// 1. PROVIDERCONTAINER:
//    - Test version of ProviderScope
//    - Allows reading and overriding providers
//    - Must be disposed after each test
//
// 2. OVERRIDING PROVIDERS:
//    ```dart
//    ProviderContainer(
//      overrides: [
//        myProvider.overrideWithValue(mockValue),
//      ],
//    )
//    ```
//
// 3. READING STATE:
//    - container.read(provider) - One-time read
//    - container.listen(provider, callback) - Listen to changes
//
// 4. TESTING STATE TRANSITIONS:
//    - Check state at multiple points during async operations
//    - Verify loading → success → idle transitions
//
// 5. VERIFY INTERACTIONS:
//    - Use verify() to ensure repository methods were called
//    - Use verifyNever() to ensure methods weren't called
//
// ============================================================================
// HOW TO ADD MORE TESTS
// ============================================================================
//
// 1. Test Google Sign-In:
// ```dart
// test('should handle Google sign in', () async {
//   final mockUser = createMockUser();
//   when(mockAuthRepository.signInWithGoogle())
//       .thenAnswer((_) async => mockUser);
//
//   final notifier = container.read(authProvider.notifier);
//   await notifier.signInWithGoogle();
//
//   final state = container.read(authProvider);
//   expect(state.isAuthenticated, true);
// });
// ```
//
// 2. Test Update Profile:
// ```dart
// test('should update user profile', () async {
//   // Set up authenticated state first
//   // Call updateProfile
//   // Verify state updated
// });
// ```
//
// 3. Test Listener Pattern:
// ```dart
// test('should notify listeners when state changes', () {
//   final states = <AuthState>[];
//   container.listen(authProvider, (previous, next) {
//     states.add(next);
//   });
//
//   // Perform actions
//   // Check that states contains expected state transitions
// });
// ```
//
// ============================================================================
