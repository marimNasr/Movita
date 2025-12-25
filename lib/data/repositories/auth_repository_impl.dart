// ============================================================================
// AUTH REPOSITORY IMPLEMENTATION - FIREBASE
// ============================================================================
// This file contains the concrete implementation of AuthRepository using
// Firebase Authentication and Cloud Firestore.
//
// ARCHITECTURE:
// This is part of the DATA LAYER. It handles:
// - Firebase Authentication (Email/Password & Google Sign-In)
// - Cloud Firestore user document management
// - Error handling
// - User state synchronization
//
// RIVERPOD INTEGRATION:
// This implementation will be provided via Riverpod, making it available
// to all providers that need authentication functionality.
// ============================================================================

import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:movita/core/storage/cache_service.dart';
import 'package:movita/domain/repositories/auth_repository.dart';
import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/domain/models/auth_models/sign_up_request.dart';

/// Concrete implementation of AuthRepository using Firebase
///
///
/// WHY NOT USE SINGLETON?
/// In traditional patterns, you might make this a singleton. With Riverpod,
/// we don't need singletons - Riverpod manages the lifecycle for us!
class AuthRepositoryImpl implements AuthRepository {
  // ============================================================================
  // DEPENDENCIES & CONFIGURATION
  // ============================================================================

  /// Firebase Authentication instance
  final firebase_auth.FirebaseAuth _firebaseAuth;

  /// Cloud Firestore instance
  final FirebaseFirestore _firestore;

  /// Google Sign-In instance
  final GoogleSignIn _googleSignIn;

  /// Cache service for storing login state and user data locally
  /// This enables offline access and faster app startup
  final CacheService _cacheService;

  /// Firestore collection name for user documents
  static const String _usersCollection = 'users';

  // ============================================================================
  // CONSTRUCTOR
  // ============================================================================

  /// Creates an instance of AuthRepositoryImpl
  ///
  /// PARAMETERS:
  /// - firebaseAuth: Firebase Auth instance (can be mocked for testing)
  /// - firestore: Firestore instance (can be mocked for testing)
  /// - googleSignIn: Google Sign-In instance (can be mocked for testing)
  /// - cacheService: Cache service for local storage (can be mocked for testing)
  ///
  /// DEPENDENCY INJECTION:
  /// Riverpod will handle creating and injecting these dependencies.
  AuthRepositoryImpl({
    firebase_auth.FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
    GoogleSignIn? googleSignIn,
    CacheService? cacheService,
  }) : _firebaseAuth = firebaseAuth ?? firebase_auth.FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn(),
       _cacheService = cacheService ?? CacheService();

  // ============================================================================
  // SIGN UP IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<User> signUp(SignUpRequest request) async {
    try {
      // STEP 1: Create user with Firebase Authentication
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: request.email.trim(),
        password: request.password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw Exception('Failed to create user account');
      }

      // STEP 2: Update display name if provided
      if (request.name.isNotEmpty) {
        await firebaseUser.updateDisplayName(request.name);
        await firebaseUser.reload();
      }

      // STEP 3: Send email verification
      await firebaseUser.sendEmailVerification();

      // STEP 4: Create user document in Firestore
      await _createOrUpdateUserDocument(firebaseUser, name: request.name);

      // STEP 5: Convert to our domain User model
      final user = await _convertFirebaseUser(firebaseUser);

      // STEP 6: Cache the login state locally for offline access
      // This allows the app to remember the user even when offline
      await _cacheService.saveLoginState(user: user);

      return user;
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
      throw Exception('Sign up failed');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Sign up failed: $e');
    }
  }

  // ============================================================================
  // SIGN IN IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<User> signIn({required String email, required String password}) async {
    try {
      // STEP 1: Sign in with Firebase Authentication
      final userCredential = await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw Exception('Failed to sign in');
      }

      // STEP 2: Update user document in Firestore
      await _createOrUpdateUserDocument(firebaseUser);

      // STEP 3: Convert to our domain User model
      final user = await _convertFirebaseUser(firebaseUser);

      // STEP 4: Cache the login state for faster app startup next time
      // This allows the app to show the home screen immediately without
      // waiting for Firebase to restore the session
      await _cacheService.saveLoginState(user: user);

      return user;
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
      throw Exception('Sign in failed');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Sign in failed: $e');
    }
  }

  // ============================================================================
  // SIGN IN WITH GOOGLE IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<User> signInWithGoogle() async {
    try {
      // STEP 1: Trigger Google Sign-In flow
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) {
        // User canceled the sign-in
        throw Exception('Google Sign-In was canceled');
      }

      // STEP 2: Obtain Google Auth credentials
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      // STEP 3: Create Firebase credential
      final credential = firebase_auth.GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      // STEP 4: Sign in to Firebase with Google credential
      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );

      final firebaseUser = userCredential.user;
      if (firebaseUser == null) {
        throw Exception('Failed to sign in with Google');
      }

      // STEP 5: Create/update user document in Firestore
      await _createOrUpdateUserDocument(firebaseUser);

      // STEP 6: Convert to our domain User model
      final user = await _convertFirebaseUser(firebaseUser);

      // STEP 7: Cache the login state for quick app startup
      // Google Sign-In users benefit from caching just like email/password users
      await _cacheService.saveLoginState(user: user);

      return user;
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
      throw Exception('Google Sign-In failed');
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Google Sign-In failed: $e');
    }
  }

  // ============================================================================
  // SIGN OUT IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<void> signOut() async {
    try {
      // STEP 1: Clear cached login data first (before Firebase operations)
      // This ensures that even if Firebase signout fails, local cache is cleared
      await _cacheService.clearLoginState();

      // STEP 2: Sign out from Firebase
      await _firebaseAuth.signOut();

      // STEP 3: Sign out from Google if signed in
      await _googleSignIn.signOut();
    } catch (e) {
      throw Exception('Sign out failed: $e');
    }
  }

  // ============================================================================
  // HELPER METHODS
  // ============================================================================

  /// Converts Firebase User to our domain User model
  ///
  /// PARAMETERS:
  /// - firebaseUser: Firebase user object
  ///
  /// RETURNS:
  /// - User object that matches our domain model
  Future<User> _convertFirebaseUser(firebase_auth.User firebaseUser) async {
    // Fetch additional user data from Firestore
    final userDoc = await _firestore
        .collection(_usersCollection)
        .doc(firebaseUser.uid)
        .get();

    final userData = userDoc.data();

    return User(
      id: firebaseUser.uid,
      email: firebaseUser.email ?? '',
      name: userData?['name'] ?? firebaseUser.displayName ?? '',
      // photoUrl: userData?['photoUrl'] ?? firebaseUser.photoURL,
      isEmailVerified: firebaseUser.emailVerified,
      createdAt: userData?['createdAt'] != null
          ? (userData!['createdAt'] as Timestamp).toDate()
          : DateTime.now(),
      lastLoginAt: userData?['lastLoginAt'] != null
          ? (userData!['lastLoginAt'] as Timestamp).toDate()
          : null,
      // preferredTheme: userData?['preferredTheme'] as String?,
    );
  }

  /// Creates or updates user document in Firestore
  ///
  /// PARAMETERS:
  /// - firebaseUser: Firebase user object
  /// - name: User's display name (optional)
  ///
  /// This ensures we have a user document in Firestore for every authenticated user
  Future<void> _createOrUpdateUserDocument(
    firebase_auth.User firebaseUser, {
    String? name,
  }) async {
    final userRef = _firestore
        .collection(_usersCollection)
        .doc(firebaseUser.uid);
    final userDoc = await userRef.get();

    final userData = {
      'email': firebaseUser.email,
      'name': name ?? firebaseUser.displayName ?? '',
      // 'photoUrl': firebaseUser.photoURL,
      'emailVerified': firebaseUser.emailVerified,
      'updatedAt': FieldValue.serverTimestamp(),
    };

    if (!userDoc.exists) {
      // Create new user document
      userData['createdAt'] = FieldValue.serverTimestamp();
      await userRef.set(userData);
    } else {
      // Update existing user document
      await userRef.update(userData);
    }
  }

  /// Handles Firebase Auth exceptions and throws user-friendly messages
  ///
  /// CONVERTS FIREBASE ERROR CODES TO USER-FRIENDLY MESSAGES:
  /// - email-already-in-use: Email is already registered
  /// - invalid-email: Email format is invalid
  /// - user-not-found: No user found with this email
  /// - wrong-password: Incorrect password
  /// - weak-password: Password is too weak
  ///
  /// THROWS:
  /// Exception with user-friendly message
  void _handleFirebaseAuthError(firebase_auth.FirebaseAuthException e) {
    String errorMessage;

    switch (e.code) {
      case 'email-already-in-use':
        errorMessage =
            'This email is already registered. Please sign in or use a different email.';
        break;
      case 'invalid-email':
        errorMessage = 'The email address is not valid.';
        break;
      case 'operation-not-allowed':
        errorMessage =
            'This sign-in method is not enabled. Please contact support.';
        break;
      case 'weak-password':
        errorMessage =
            'The password is too weak. Please use a stronger password.';
        break;
      case 'user-not-found':
        errorMessage =
            'No account found with this email. Please sign up first.';
        break;
      case 'wrong-password':
        errorMessage = 'Incorrect password. Please try again.';
        break;
      case 'user-disabled':
        errorMessage =
            'This account has been disabled. Please contact support.';
        break;
      case 'too-many-requests':
        errorMessage = 'Too many failed attempts. Please try again later.';
        break;
      case 'network-request-failed':
        errorMessage = 'Network error. Please check your internet connection.';
        break;
      case 'account-exists-with-different-credential':
        errorMessage =
            'An account already exists with this email using a different sign-in method.';
        break;
      default:
        errorMessage = e.message ?? 'An error occurred during authentication.';
    }

    throw Exception(errorMessage);
  }

  // ============================================================================
  // GET CURRENT USER IMPLEMENTATION (Firebase)
  // ============================================================================
  @override
  Future<User?> getCurrentUser() async {
    try {
      // OPTIMIZATION: Try to get cached user first for faster response
      // This is especially useful on app startup - show cached data immediately
      // while Firebase restores the session in the background
      final cachedUser = await _cacheService.getCachedUser();

      // Check if Firebase has a current user
      final firebaseUser = _firebaseAuth.currentUser;

      if (firebaseUser == null) {
        // Firebase session expired but cache exists - clear cache
        if (cachedUser != null) {
          await _cacheService.clearLoginState();
        }
        return null;
      }

      // 🔄 Force refresh to check new email verification status and latest data
      await firebaseUser.reload();
      final refreshedUser = _firebaseAuth.currentUser;

      if (refreshedUser == null) return null;

      // Convert to domain model with fresh data from Firebase
      final user = await _convertFirebaseUser(refreshedUser);

      // Update cache with fresh data if user data changed
      // This ensures cache stays in sync with Firebase
      if (cachedUser == null || cachedUser != user) {
        await _cacheService.saveLoginState(user: user);
      }

      return user;
    } catch (e) {
      // If Firebase fails, return cached user as fallback
      // This provides offline support
      return await _cacheService.getCachedUser();
    }
  }

  // ============================================================================
  // UPDATE PROFILE IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<User> updateProfile({String? name, String? photoUrl}) async {
    try {
      // Validate: At least one field must be provided
      if (name == null && photoUrl == null) {
        throw Exception('At least one field must be provided for update');
      }

      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is currently signed in');
      }

      // Update Firebase Auth profile
      if (name != null) {
        await firebaseUser.updateDisplayName(name);
      }
      if (photoUrl != null) {
        await firebaseUser.updatePhotoURL(photoUrl);
      }

      // Reload to get updated data
      await firebaseUser.reload();
      final refreshedUser = _firebaseAuth.currentUser;

      if (refreshedUser == null) {
        throw Exception('Failed to refresh user data');
      }

      // Update Firestore document
      await _createOrUpdateUserDocument(refreshedUser, name: name);

      // Convert to our domain User model
      final user = await _convertFirebaseUser(refreshedUser);

      return user;
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Profile update failed: $e');
    }
  }

  // ============================================================================
  // CHANGE PASSWORD IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<void> changePassword({
    required String currentPassword,
    required String newPassword,
  }) async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is currently signed in');
      }

      final email = firebaseUser.email;
      if (email == null) {
        throw Exception('User email not found');
      }

      // Re-authenticate user before changing password (Firebase requirement)
      final credential = firebase_auth.EmailAuthProvider.credential(
        email: email,
        password: currentPassword,
      );

      await firebaseUser.reauthenticateWithCredential(credential);

      // Now change the password
      await firebaseUser.updatePassword(newPassword);
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Password change failed: $e');
    }
  }

  // ============================================================================
  // SEND PASSWORD RESET EMAIL IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<void> sendPasswordResetEmail(String email) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email.trim());
    } on firebase_auth.FirebaseAuthException catch (e) {
      // Don't throw error if user not found (prevents email enumeration)
      if (e.code != 'user-not-found') {
        _handleFirebaseAuthError(e);
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Password reset request failed: $e');
    }
  }

  // ============================================================================
  // SEND EMAIL VERIFICATION IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<void> sendEmailVerification() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is currently signed in');
      }

      if (firebaseUser.emailVerified) {
        throw Exception('Email is already verified');
      }

      await firebaseUser.sendEmailVerification();
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Email verification request failed: $e');
    }
  }

  // ============================================================================
  // DELETE ACCOUNT IMPLEMENTATION (Firebase)
  // ============================================================================

  @override
  Future<void> deleteAccount(String password) async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;
      if (firebaseUser == null) {
        throw Exception('No user is currently signed in');
      }

      final email = firebaseUser.email;
      if (email == null) {
        throw Exception('User email not found');
      }

      // Re-authenticate user before deleting account (Firebase requirement)
      final credential = firebase_auth.EmailAuthProvider.credential(
        email: email,
        password: password,
      );

      await firebaseUser.reauthenticateWithCredential(credential);

      // Delete user document from Firestore
      await _firestore
          .collection(_usersCollection)
          .doc(firebaseUser.uid)
          .delete();

      // Delete Firebase Auth user
      await firebaseUser.delete();
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Account deletion failed: $e');
    }
  }

  Future<void> updateEmailVerifiedStatus(String uid, bool verified) async {
    await _firestore.collection('users').doc(uid).update({
      'emailVerified': verified,
    });
  }

  // ============================================================================
  // REFRESH EMAIL VERIFICATION STATUS
  // ============================================================================

  @override
  Future<User?> refreshEmailVerification() async {
    try {
      final firebaseUser = _firebaseAuth.currentUser;

      if (firebaseUser == null) {
        throw Exception('No user is currently signed in');
      }

      // Reload user data from Firebase to get latest emailVerified status
      await firebaseUser.reload();

      // Get fresh user object after reload
      final freshUser = _firebaseAuth.currentUser;

      if (freshUser == null) {
        throw Exception('User session expired');
      }

      // Only proceed if email is now verified
      if (freshUser.emailVerified) {
        // Update Firestore with new verification status
        await updateEmailVerifiedStatus(freshUser.uid, true);

        // Return updated user object
        return _convertFirebaseUser(freshUser);
      }

      return null; // Email not verified yet
    } on firebase_auth.FirebaseAuthException catch (e) {
      _handleFirebaseAuthError(e);
      return null; // Return null on error
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Email verification refresh failed: $e');
    }
  }
}
