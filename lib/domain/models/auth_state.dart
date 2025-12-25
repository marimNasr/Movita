// ============================================================================
// AUTH STATE MODEL
// ============================================================================
// This file defines the AuthState class which represents the authentication
// state of the application.
//
// WHY A DEDICATED STATE CLASS?
// - Encapsulates all authentication-related state in one place
// - Makes it easy to handle loading, success, and error states
// - Provides type-safe state management
// - Easy to test and maintain
//
// STATE PATTERN WITH RIVERPOD:
// In Riverpod, we use immutable state objects. When something changes, we
// create a NEW state object rather than modifying the existing one. This
// allows Riverpod to detect changes and rebuild only affected widgets.
// ============================================================================

import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';
import 'package:movita/domain/models/auth_models/user.dart';

/// Represents the authentication state of the application
///
/// This class contains:
/// - Loading state (for showing loading indicators)
/// - Current user (if authenticated)
/// - Error message (if authentication failed)
///
/// Example states:
/// 1. Initial: AuthState() - Not logged in, not loading
/// 2. Loading: AuthState(isLoading: true) - Processing auth
/// 3. Success: AuthState(user: User(...)) - Logged in
/// 4. Error: AuthState(error: 'Invalid credentials') - Auth failed
class AuthState {
  // ============================================================================
  // PROPERTIES
  // ============================================================================

  /// Indicates whether an authentication operation is in progress
  ///
  /// USE CASE: Show loading indicator in UI
  /// - true: Show CircularProgressIndicator, disable buttons
  /// - false: Enable user interaction
  final bool signIsLoading;
  final bool googleSignInIsLoading;
  final bool TMDBIsLoading;

  /// The currently authenticated user
  ///
  /// USE CASE: Determine authentication status
  /// - null: User is not logged in → Show login screen
  /// - User object: User is logged in → Show home screen
  final User? user;
  final TmdbUser? tmdbUser;

  /// Error message if authentication failed
  ///
  /// USE CASE: Display error messages to user
  /// - null: No error
  /// - String: Show error in SnackBar or AlertDialog
  final String? error;

  /// Token for authenticated requests (JWT, OAuth, etc.)
  ///
  /// USE CASE: Include in API request headers for authorization
  /// Example: Authorization: Bearer <token>
  /// why we need it here in auth state?
  /// - To easily access the token throughout the app
  /// - To check if user is authenticated (token != null)
  final String? token;

  // ============================================================================
  // CONSTRUCTOR
  // ============================================================================

  /// Creates a new AuthState
  ///
  /// All parameters are optional with sensible defaults:
  /// - signUpIsLoading defaults to false (not loading)
  /// - signInIsLoading defaults to false (not loading)
  /// - googleSignInIsLoading defaults to false (not loading)
  /// - user defaults to null (not authenticated)
  /// - error defaults to null (no error)
  /// - token defaults to null (no auth token)
  const AuthState({
    this.signIsLoading = false,
    this.googleSignInIsLoading = false,
    this.TMDBIsLoading = false,
    this.user,
    this.tmdbUser,
    this.error,
    this.token,
  });

  // ============================================================================
  // COMPUTED PROPERTIES (GETTERS)
  // ============================================================================

  /// Convenience getter to check if user is authenticated
  ///
  /// Returns true if user is not null AND we have a token
  ///
  /// USAGE IN UI:
  /// ```dart
  /// if (authState.isAuthenticated) {
  ///   return HomeScreen();
  /// } else {
  ///   return LoginScreen();
  /// }
  /// ```
  bool get isAuthenticated => user != null && token != null;
  bool get isTMDBAuthenticated => token != null && tmdbUser != null;

  /// Convenience getter to check if there's an error
  ///
  /// Returns true if error message exists
  ///
  /// USAGE IN UI:
  /// ```dart
  /// if (authState.hasError) {
  ///   ScaffoldMessenger.of(context).showSnackBar(
  ///     SnackBar(content: Text(authState.error!)),
  ///   );
  /// }
  /// ```
  bool get hasError => error != null;

  // ============================================================================
  // COPY WITH METHOD
  // ============================================================================

  /// Creates a copy of this AuthState with some properties replaced
  ///
  /// This is THE MOST IMPORTANT METHOD for state management in Riverpod!
  ///
  /// WHY WE NEED THIS:
  /// In Riverpod (and functional programming), we don't mutate state directly.
  /// Instead, we create a NEW state object with updated values.
  ///
  /// EXAMPLE FLOW:
  /// ```dart
  /// // Current state
  /// AuthState currentState = AuthState();
  ///
  /// // User clicks "Sign In" - set loading
  /// AuthState loadingState = currentState.copyWith(
  ///   isLoading: true,
  ///   error: null, // Clear previous errors
  /// );
  ///
  /// // Sign in succeeds - set user
  /// AuthState successState = loadingState.copyWith(
  ///   isLoading: false,
  ///   user: fetchedUser,
  ///   token: 'jwt_token_here',
  /// );
  ///
  /// // OR sign in fails - set error
  /// AuthState errorState = loadingState.copyWith(
  ///   isLoading: false,
  ///   error: 'Invalid email or password',
  /// );
  /// ```
  ///
  /// Each step creates a NEW AuthState object. This is how Riverpod detects
  /// changes and triggers widget rebuilds.
  AuthState copyWith({
    bool? signIsLoading,
    bool? googleSignInIsLoading,
    bool? TMDBIsLoading,
    User? user,
    TmdbUser? tmdbUser,
    String? error,
    String? token,
  }) {
    return AuthState(
      // If parameter is provided, use it. Otherwise, keep current value.
      signIsLoading: signIsLoading ?? this.signIsLoading,
      googleSignInIsLoading:
          googleSignInIsLoading ?? this.googleSignInIsLoading,
      TMDBIsLoading: TMDBIsLoading ?? this.TMDBIsLoading,
      user: user ?? this.user,
      tmdbUser: tmdbUser ?? this.tmdbUser,
      error: error ?? this.error,
      token: token ?? this.token,
    );
  }

  /// Special copyWith that allows clearing nullable fields
  ///
  /// PROBLEM WITH REGULAR copyWith:
  /// ```dart
  /// // This won't clear the error (error is null, so keeps current value)
  /// state.copyWith(error: null);
  /// ```
  ///
  /// SOLUTION - Use this method to explicitly clear fields:
  /// ```dart
  /// state.copyWithNullable(clearError: true);
  /// ```
  AuthState copyWithNullable({
    bool? signIsLoading,
    bool? googleSignInIsLoading,
    bool? TMDBIsLoading,
    User? user,
    TmdbUser? tmdbUser,
    String? error,
    bool clearUser = false,
    bool clearTMDBUser = false,
    bool clearError = false,
    bool clearToken = false,
  }) {
    return AuthState(
      signIsLoading: signIsLoading ?? this.signIsLoading,
      googleSignInIsLoading:
          googleSignInIsLoading ?? this.googleSignInIsLoading,
      TMDBIsLoading: TMDBIsLoading ?? this.TMDBIsLoading,
      user: clearUser ? null : (user ?? this.user),
      tmdbUser: clearTMDBUser ? null : (tmdbUser ?? this.tmdbUser),
      error: clearError ? null : (error ?? this.error),
      token: clearToken ? null : token,
    );
  }

  // ============================================================================
  // FACTORY CONSTRUCTORS (CONVENIENCE METHODS)
  // ============================================================================

  /// Creates an AuthState in loading state
  ///
  /// USAGE:
  /// ```dart
  /// state = AuthState.loading();
  /// ```
  ///
  /// Same as:
  /// ```dart
  /// state = AuthState(isLoading: true);
  /// ```
  factory AuthState.signLoading() => const AuthState(signIsLoading: true);

  factory AuthState.googleSignInLoading() {
    return const AuthState(googleSignInIsLoading: true);
  }

  factory AuthState.TMDBLoading() {
    return const AuthState(TMDBIsLoading: true);
  }

  /// Creates an AuthState with an error
  ///
  /// USAGE:
  /// ```dart
  /// state = AuthState.error('Network error occurred');
  /// ```
  factory AuthState.error(String errorMessage) {
    return AuthState(
      signIsLoading: false,
      googleSignInIsLoading: false,
      TMDBIsLoading: false,
      error: errorMessage,
    );
  }

  /// Creates an AuthState with authenticated user
  ///
  /// USAGE:
  /// ```dart
  /// state = AuthState.authenticated(user: user, token: token);
  /// ```
  factory AuthState.authenticated({required User user, required String token}) {
    return AuthState(
      signIsLoading: false,
      googleSignInIsLoading: false,
      TMDBIsLoading: false,
      user: user,
      tmdbUser: null,
      token: token,
      error: null,
    );
  }

  // tmdb authenticated
  factory AuthState.authenticatedTMDB({
    required String token,
    required TmdbUser tmdbUser,
  }) {
    return AuthState(
      signIsLoading: false,
      googleSignInIsLoading: false,
      TMDBIsLoading: false,
      user: null,
      tmdbUser: tmdbUser,
      token: token,
      error: null,
    );
  }

  /// Creates an initial/unauthenticated state
  ///
  /// USAGE:
  /// ```dart
  /// state = AuthState.unauthenticated();
  /// ```
  factory AuthState.unauthenticated() {
    return const AuthState(
      signIsLoading: false,
      googleSignInIsLoading: false,
      TMDBIsLoading: false,
      user: null,
      tmdbUser: null,
      token: null,
      error: null,
    );
  }

  // ============================================================================
  // EQUALITY AND HASH CODE
  // ============================================================================

  /// Two AuthStates are equal if all their properties are equal
  ///
  /// This is CRITICAL for Riverpod performance!
  ///
  /// WHY?
  /// Riverpod uses == to check if state has changed. If state hasn't changed,
  /// widgets won't rebuild unnecessarily.
  ///
  /// EXAMPLE:
  /// ```dart
  /// final oldState = AuthState(isLoading: false);
  /// final newState = AuthState(isLoading: false);
  ///
  /// // oldState == newState is true
  /// // So Riverpod won't trigger rebuilds
  /// ```
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is AuthState &&
        other.signIsLoading == signIsLoading &&
        other.googleSignInIsLoading == googleSignInIsLoading &&
        other.TMDBIsLoading == TMDBIsLoading &&
        other.user == user &&
        other.tmdbUser == tmdbUser &&
        other.error == error &&
        other.token == token;
  }

  /// Hash code must be overridden when == is overridden
  ///
  /// Used for storing objects in hash-based collections (Set, Map)
  @override
  int get hashCode {
    return Object.hash(
      signIsLoading,
      googleSignInIsLoading,
      TMDBIsLoading,
      user,
      tmdbUser,
      error,
      token,
    );
  }

  // ============================================================================
  // STRING REPRESENTATION
  // ============================================================================

  /// Returns a string representation for debugging
  ///
  /// USAGE IN DEBUGGING:
  /// ```dart
  /// print(authState); // AuthState(isLoading: true, user: null, ...)
  /// ```
  @override
  String toString() {
    return 'AuthState(signIsLoading: $signIsLoading, googleSignInIsLoading: $googleSignInIsLoading, user: $user, error: $error, hasToken: ${token != null})';
  }
}
