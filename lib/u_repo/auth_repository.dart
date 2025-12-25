// ============================================================================
// AUTH REPOSITORY INTERFACE
// ============================================================================
// This file defines the AuthRepository interface (abstract class).
//
// WHY USE REPOSITORY PATTERN?
// 1. SEPARATION OF CONCERNS: Business logic doesn't know about API details
// 2. TESTABILITY: Easy to mock for testing
// 3. FLEXIBILITY: Can swap implementations (REST API, GraphQL, Firebase, Mock)
// 4. SINGLE SOURCE OF TRUTH: All auth operations go through one interface
//
// HOW IT WORKS WITH RIVERPOD:
// 1. Define interface (this file) - What operations are available
// 2. Create implementation - How to perform those operations
// 3. Provide via Riverpod - Make it available to providers
// 4. Consume in providers - Use it to manage state
//
// EXAMPLE FLOW:
// UI Widget → Riverpod Provider → Repository → API/Database → Repository → Provider → UI
// ============================================================================

import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/domain/models/auth_models/sign_up_request.dart';

/// Abstract interface for authentication operations
///
/// This defines the contract for authentication. Any implementation must
/// provide these methods.
///
/// WHY ABSTRACT?
/// - Allows multiple implementations (API, mock, Firebase, etc.)
/// - Makes testing easier (can inject mock implementation)
/// - Follows Dependency Inversion Principle (depend on abstractions, not implementations)
///
/// IMPLEMENTATIONS MIGHT INCLUDE:
/// - AuthRepositoryImpl: Real implementation using HTTP API
/// - MockAuthRepository: Fake implementation for testing
/// - FirebaseAuthRepository: Implementation using Firebase Auth
abstract class AuthRepository {
  // ============================================================================
  // SIGN UP
  // ============================================================================

  /// Creates a new user account
  ///
  /// PARAMETERS:
  /// - request: Contains name, email, and password
  ///
  /// RETURNS:
  /// - User object with token if successful
  ///
  /// THROWS:
  /// - Exception if sign-up fails (network error, email already exists, etc.)
  ///
  /// USAGE IN PROVIDER:
  /// ```dart
  /// Future<void> signUp(SignUpRequest request) async {
  ///   try {
  ///     state = state.copyWith(isLoading: true);
  ///     final user = await repository.signUp(request);
  ///     state = state.copyWith(isLoading: false, user: user);
  ///   } catch (e) {
  ///     state = state.copyWith(isLoading: false, error: e.toString());
  ///   }
  /// }
  /// ```
  Future<User> signUp(SignUpRequest request);

  // ============================================================================
  // SIGN IN
  // ============================================================================

  /// Authenticates a user with email and password
  ///
  /// PARAMETERS:
  /// - email: User's email address
  /// - password: User's password
  ///
  /// RETURNS:
  /// - User object with authentication token
  ///
  /// THROWS:
  /// - Exception if credentials are invalid or network error occurs
  ///
  /// TYPICAL ERRORS:
  /// - "Invalid credentials" - Wrong email/password
  /// - "User not found" - Email doesn't exist
  /// - "Network error" - No internet connection
  /// - "Server error" - Backend is down
  Future<User> signIn({required String email, required String password});

  // ============================================================================
  // SIGN IN WITH GOOGLE
  // ============================================================================

  /// Authenticates using Google OAuth
  ///
  /// FLOW:
  /// 1. Opens Google sign-in dialog
  /// 2. User selects account and grants permissions
  /// 3. Receives Google auth token
  /// 4. Exchanges token with backend for app token
  /// 5. Returns user data
  ///
  /// RETURNS:
  /// - User object with authentication token
  ///
  /// THROWS:
  /// - Exception if sign-in is cancelled or fails
  Future<User> signInWithGoogle();

  // ============================================================================
  // SIGN OUT
  // ============================================================================

  /// Signs out the current user
  ///
  /// This should:
  /// 1. Clear local storage (token, user data)
  /// 2. Revoke authentication token with backend
  /// 3. Clear any cached data
  ///
  /// RETURNS:
  /// - Future<void> that completes when sign-out is done
  ///
  /// USAGE IN PROVIDER:
  /// ```dart
  /// Future<void> signOut() async {
  ///   await repository.signOut();
  ///   state = const AuthState(); // Reset to initial state
  /// }
  /// ```
  Future<void> signOut();

  // ============================================================================
  // GET CURRENT USER
  // ============================================================================

  /// Retrieves the currently authenticated user
  ///
  /// This typically:
  /// 1. Checks if there's a stored token
  /// 2. Validates the token with backend
  /// 3. Fetches current user data
  ///
  /// RETURNS:
  /// - User object if authenticated
  /// - null if not authenticated or token expired
  ///
  /// USE CASE:
  /// Call this on app startup to check if user is still logged in.
  ///
  /// USAGE IN PROVIDER:
  /// ```dart
  /// Future<void> checkAuthStatus() async {
  ///   final user = await repository.getCurrentUser();
  ///   state = user != null
  ///       ? AuthState.authenticated(user: user)
  ///       : AuthState.unauthenticated();
  /// }
  /// ```
  Future<User?> getCurrentUser();

  // ============================================================================
  // UPDATE USER PROFILE
  // ============================================================================

  /// Updates the current user's profile information
  ///
  /// PARAMETERS:
  /// - name: New name (optional)
  /// - photoUrl: New photo URL (optional)
  ///
  /// RETURNS:
  /// - Updated User object
  ///
  /// THROWS:
  /// - Exception if update fails
  ///
  /// NOTE: At least one parameter must be provided
  Future<User> updateProfile({String? name, String? photoUrl});

  // ============================================================================
  // CHANGE PASSWORD
  // ============================================================================

  /// Changes the user's password
  ///
  /// PARAMETERS:
  /// - currentPassword: For verification
  /// - newPassword: New password to set
  ///
  /// RETURNS:
  /// - Future<void> that completes when password is changed
  ///
  /// THROWS:
  /// - Exception if current password is wrong or update fails
  ///
  /// SECURITY:
  /// Backend should verify current password before allowing change
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  });

  // ============================================================================
  // RESET PASSWORD
  // ============================================================================

  /// Sends password reset email
  ///
  /// PARAMETERS:
  /// - email: Email address to send reset link to
  ///
  /// FLOW:
  /// 1. Backend sends email with reset link
  /// 2. User clicks link in email
  /// 3. Opens reset password page (web or deep link)
  /// 4. User enters new password
  ///
  /// RETURNS:
  /// - Future<void> that completes when email is sent
  ///
  /// NOTE: This should succeed even if email doesn't exist (security best practice)
  /// to prevent email enumeration attacks
  Future<void> sendPasswordResetEmail(String email);

  // ============================================================================
  // VERIFY EMAIL
  // ============================================================================

  /// Sends email verification link
  ///
  /// FLOW:
  /// 1. Backend sends email with verification link
  /// 2. User clicks link
  /// 3. Email is marked as verified
  ///
  /// RETURNS:
  /// - Future<void> that completes when email is sent
  Future<void> sendEmailVerification();

  // ============================================================================
  // DELETE ACCOUNT
  // ============================================================================

  /// Permanently deletes the user's account
  ///
  /// PARAMETERS:
  /// - password: Required for verification
  ///
  /// This should:
  /// 1. Verify password
  /// 2. Delete all user data
  /// 3. Sign out user
  ///
  /// RETURNS:
  /// - Future<void> that completes when account is deleted
  ///
  /// THROWS:
  /// - Exception if password is wrong or deletion fails
  ///
  /// WARNING: This is irreversible!
  Future<void> deleteAccount(String password);

  // ============================================================================
  // REFRESH EMAIL VERIFICATION STATUS
  // ============================================================================

  /// Refreshes the email verification status from Firebase
  ///
  /// This method:
  /// 1. Reloads user data from Firebase
  /// 2. Checks if email is verified
  /// 3. Updates Firestore if verification status changed
  ///
  /// RETURNS:
  /// - Updated User object if email is verified, null otherwise
  ///
  /// USE CASE:
  /// - Check if user verified email after sending verification
  /// - Call when app resumes (user might have clicked email link)
  Future<User?> refreshEmailVerification();
}
