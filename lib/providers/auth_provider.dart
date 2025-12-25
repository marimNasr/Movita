// ============================================================================
// AUTH PROVIDERS
// ============================================================================
// This file contains all Riverpod providers related to authentication.
//
// WHAT IS A PROVIDER?
// A Provider is an object that encapsulates a piece of state and allows
// widgets to listen to and modify that state.
//
// PROVIDER ARCHITECTURE IN THIS FILE:
// 1. authRepositoryProvider - Provides the AuthRepository instance
// 2. authStateProvider - Manages authentication state (StateNotifierProvider)
// 3. currentUserProvider - Provides quick access to current user
// 4. isAuthenticatedProvider - Provides quick access to auth status
//
// WHY MULTIPLE PROVIDERS?
// - Single Responsibility: Each provider has one job
// - Performance: Widgets only rebuild when their specific data changes
// - Reusability: Can compose complex state from simple providers
// ============================================================================

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:movita/core/http_request_handling/Dio/API/dioConsumer.dart';
import 'package:movita/core/storage/cache_service.dart';
import 'package:movita/data/repositories/TMDB_auth_repository_impl.dart';
import 'package:movita/domain/models/auth_models/sign_in_request.dart';
import 'package:movita/domain/repositories/TMDB_auth_repository.dart';
import 'package:movita/domain/repositories/auth_repository.dart';
import 'package:movita/data/repositories/auth_repository_impl.dart';
import 'package:movita/domain/models/auth_state.dart';
import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/domain/models/auth_models/sign_up_request.dart';

// ============================================================================
// CACHE SERVICE PROVIDER
// ============================================================================

/// Provider for CacheService (SharedPreferences wrapper)
///
/// WHY THIS PROVIDER?
/// - Provides centralized caching for login state, user data, and app settings
/// - Used by AuthRepository to cache login data for offline access
/// - Available throughout the app for any caching needs
///
/// PROVIDER TYPE: Provider
/// - Returns singleton CacheService instance
/// - Must be initialized before use (in main.dart)
/// - Can be easily mocked for testing
///
/// USAGE:
/// ```dart
/// final cacheService = ref.watch(cacheServiceProvider);
/// final isLoggedIn = await cacheService.isLoggedIn();
/// ```
final cacheServiceProvider = Provider<CacheService>((ref) {
  return CacheService();
});

// ============================================================================
// FIREBASE PROVIDERS
// ============================================================================

/// Provider for Firebase Authentication instance
///
/// WHY THIS PROVIDER?
/// - Provides Firebase Auth singleton throughout the app
/// - Used internally by AuthRepositoryProvider
/// - Generally, you won't need to use this directly
///
/// PROVIDER TYPE: Provider
/// - Immutable: The Firebase instance doesn't change
/// - Global: Available throughout the app
/// - Lazy: Only created when first accessed
final firebaseAuthProvider = Provider<firebase_auth.FirebaseAuth>((ref) {
  return firebase_auth.FirebaseAuth.instance;
});

/// Provider for Cloud Firestore instance
///
/// WHY THIS PROVIDER?
/// - Provides Firestore database access throughout the app
/// - Used internally by AuthRepositoryProvider
/// - Generally, you won't need to use this directly
final firestoreProvider = Provider<FirebaseFirestore>((ref) {
  return FirebaseFirestore.instance;
});

/// Provider for Google Sign-In instance
///
/// WHY THIS PROVIDER?
/// - Provides Google Sign-In functionality throughout the app
/// - Used internally by AuthRepositoryProvider
/// - Generally, you won't need to use this directly
final googleSignInProvider = Provider<GoogleSignIn>((ref) {
  return GoogleSignIn();
});

final dioProvider = Provider<DioConsumer>((ref) {
  return DioConsumer(dio: Dio()); // Configure Dio instance as needed
});

// ============================================================================
// REPOSITORY PROVIDER
// ============================================================================

/// Provides the AuthRepository implementation (Firebase-based)
///
/// WHY USE A PROVIDER FOR REPOSITORY?
/// - Single instance across the app (similar to singleton, but better)
/// - Easy to override in tests (dependency injection)
/// - Can dispose resources when no longer needed
/// - Other providers can depend on it
///
/// PROVIDER TYPE: Provider
/// - Immutable: The repository instance doesn't change
/// - Global: Available throughout the app
/// - Lazy: Only created when first accessed
///
/// USAGE IN OTHER PROVIDERS:
/// ```dart
/// final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
///   // Get repository from this provider
///   final repository = ref.watch(authRepositoryProvider);
///   return AuthNotifier(repository);
/// });
/// ```
///
/// TESTING:
/// ```dart
/// final container = ProviderContainer(
///   overrides: [
///     // Replace with mock for testing
///     authRepositoryProvider.overrideWithValue(MockAuthRepository()),
///   ],
/// );
/// ```
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  // Create and return the Firebase implementation
  // This injects Firebase dependencies AND cache service into the repository
  final repository = AuthRepositoryImpl(
    firebaseAuth: ref.watch(firebaseAuthProvider),
    firestore: ref.watch(firestoreProvider),
    googleSignIn: ref.watch(googleSignInProvider),
    cacheService: ref.watch(cacheServiceProvider),
  );

  // Riverpod will keep this instance alive as long as it's being watched
  return repository;
});

final tmdbAuthRepositoryProvider = Provider<TMDBAuthRepository>((ref) {
  // Create and return the Firebase implementation
  // This injects Firebase dependencies into the repository
  final repository = TMDBAuthRepositoryImpl(api: ref.watch(dioProvider));

  // Riverpod will keep this instance alive as long as it's being watched
  return repository;
});

// ============================================================================
// AUTH STATE NOTIFIER
// ============================================================================

/// Manages authentication state and operations
///
/// This class extends StateNotifier, which is Riverpod's way of managing
/// mutable state with immutable updates.
///
/// STATENOTIFIER\<T\>:
/// - T is the type of state (AuthState in our case)
/// - State is immutable (we replace it, not mutate it)
/// - Notifies listeners when state changes
/// - All state updates go through this class
///
/// RESPONSIBILITIES:
/// - Sign up users
/// - Sign in users
/// - Sign out users
/// - Check authentication status
/// - Handle loading and error states
class AuthNotifier extends StateNotifier<AuthState> {
  // Reference to the repository
  // This is how we access the AuthRepository to perform operations
  final AuthRepository _Auth_repository;
  final TMDBAuthRepository _tmdbAuth_repository;

  /// Creates an AuthNotifier
  ///
  /// INITIAL STATE:
  /// We start with an empty AuthState (not loading, no user, no error)
  ///
  /// PARAMETERS:
  /// - repository: Injected via Riverpod (dependency injection)
  AuthNotifier(this._Auth_repository, this._tmdbAuth_repository)
    : super(const AuthState());

  // ==========================================================================
  // CHECK AUTH STATUS
  // ==========================================================================

  /// Checks if user is already authenticated on app startup
  ///
  /// CALL THIS IN:
  /// - App initialization (main.dart or splash screen)
  ///
  /// FLOW:
  /// 1. Set loading state
  /// 2. Try to get current user from repository
  /// 3. If user exists, set authenticated state
  /// 4. If no user, set unauthenticated state
  /// 5. Handle any errors
  ///
  /// EXAMPLE:
  /// ```dart
  /// @override
  /// void initState() {
  ///   super.initState();
  ///   // Check auth status when app starts
  ///   WidgetsBinding.instance.addPostFrameCallback((_) {
  ///     ref.read(authProvider.notifier).checkEmailAuthStatus();
  ///   });
  /// }
  /// ```
  Future<void> checkEmailAuthStatus({bool isGoogle = false}) async {
    // STEP 1: Set loading state
    // This shows a loading indicator in the UI
    //use if condition if it is with email use signIsLoading
    state = isGoogle
        ? state.copyWith(googleSignInIsLoading: true)
        : state.copyWith(signIsLoading: true);

    try {
      // STEP 2: Try to get current user
      final user = await _Auth_repository.getCurrentUser();

      // STEP 3: Update state based on result
      if (user != null) {
        // User is authenticated
        state = AuthState.authenticated(
          user: user,
          token: 'token_from_storage', // Repository handles token internally
        );
      } else {
        // User is not authenticated
        state = AuthState.unauthenticated();
      }
    } catch (e) {
      // STEP 4: Handle errors
      // On error, assume not authenticated
      state = AuthState.unauthenticated();
      // Optionally log the error
      // ignore: avoid_print
      print('Error checking auth status: $e');
    }
  }

  // ==========================================================================
  // SIGN UP
  // ==========================================================================

  /// Creates a new user account
  ///
  /// CALL THIS FROM:
  /// - Sign up screen when user submits the form
  ///
  /// PARAMETERS:
  /// - request: Contains name, email, and password
  ///
  /// STATE FLOW:
  /// Initial State → Loading State → Success/Error State
  ///
  /// EXAMPLE USAGE:
  /// ```dart
  /// ElevatedButton(
  ///   onPressed: () async {
  ///     final request = SignUpRequest(
  ///       name: nameController.text,
  ///       email: emailController.text,
  ///       password: passwordController.text,
  ///     );
  ///     await ref.read(authProvider.notifier).signUp(request);
  ///   },
  ///   child: Text('Sign Up'),
  /// )
  /// ```
  Future<void> signUp(SignUpRequest request) async {
    // STEP 1: Set loading state
    // - isLoading: true → Show loading indicator
    // - error: null → Clear any previous errors
    state = state.copyWith(signIsLoading: true, error: null);

    try {
      // STEP 2: Attempt sign up via repository
      // This calls the API and creates the account
      final user = await _Auth_repository.signUp(request);

      // STEP 3: Success - Update state with user
      state = AuthState.authenticated(
        user: user,
        token: 'token_from_repository', // Repository stores token
      );

      // SUCCESS INDICATOR:
      // At this point, state.user is not null
      // UI can check this and navigate to home screen
    } catch (e) {
      // STEP 4: Error - Update state with error message
      state = state.copyWith(signIsLoading: false, error: e.toString());

      // ERROR INDICATOR:
      // state.error is not null
      // UI can show this error in a SnackBar or dialog

      // Re-throw if caller wants to handle error
      rethrow;
    }
  }

  // ==========================================================================
  // SIGN IN
  // ==========================================================================

  /// Authenticates a user with email and password
  ///
  /// PARAMETERS:
  /// - email: User's email address
  /// - password: User's password
  ///
  /// EXAMPLE:
  /// ```dart
  /// Future<void> _handleSignIn() async {
  ///   try {
  ///     await ref.read(authProvider.notifier).signIn(
  ///       email: emailController.text,
  ///       password: passwordController.text,
  ///     );
  ///
  ///     // Success - navigate to home
  ///     Navigator.of(context).pushReplacementNamed('/home');
  ///   } catch (e) {
  ///     // Error is already in state, can show from there
  ///     // Or handle here if you want custom error handling
  ///   }
  /// }
  /// ```
  Future<void> signIn(SignInRequest request) async {
    // Set loading state
    state = state.copyWith(signIsLoading: true, error: null);

    try {
      // Attempt sign in
      final user = await _Auth_repository.signIn(
        email: request.email,
        password: request.password,
      );

      // Success
      state = AuthState.authenticated(
        user: user,
        token: 'token_from_repository',
      );
    } catch (e) {
      // Error
      state = state.copyWith(signIsLoading: false, error: e.toString());
      rethrow;
    }
  }

  // ==========================================================================
  // SIGN IN WITH GOOGLE
  // ==========================================================================

  /// Authenticates using Google OAuth
  ///
  /// EXAMPLE:
  /// ```dart
  /// IconButton(
  ///   icon: Icon(Icons.login),
  ///   onPressed: () async {
  ///     try {
  ///       await ref.read(authProvider.notifier).signInWithGoogle();
  ///       // Success - user is now authenticated
  ///     } catch (e) {
  ///       // Show error
  ///       ScaffoldMessenger.of(context).showSnackBar(
  ///         SnackBar(content: Text('Google sign-in failed: $e')),
  ///       );
  ///     }
  ///   },
  /// )
  /// ```
  Future<void> signInWithGoogle() async {
    state = state.copyWith(googleSignInIsLoading: true, error: null);

    try {
      final user = await _Auth_repository.signInWithGoogle();

      state = AuthState.authenticated(
        user: user,
        token: 'token_from_repository',
      );
    } catch (e) {
      state = state.copyWith(googleSignInIsLoading: false, error: e.toString());
      rethrow;
    }
  }

  // ==========================================================================
  // SIGN OUT
  // ==========================================================================

  /// Signs out the current user
  ///
  /// FLOW:
  /// 1. Call repository to clear token and notify backend
  /// 2. Reset state to unauthenticated
  ///
  /// EXAMPLE:
  /// ```dart
  /// IconButton(
  ///   icon: Icon(Icons.logout),
  ///   onPressed: () async {
  ///     await ref.read(authProvider.notifier).signOut();
  ///     // User is now signed out
  ///     // Navigate to login screen
  ///     Navigator.of(context).pushReplacementNamed('/login');
  ///   },
  /// )
  /// ```
  Future<void> signOut() async {
    try {
      // Call repository to clear token
      await _Auth_repository.signOut();

      // Reset state to initial (unauthenticated)
      state = AuthState.unauthenticated();
    } catch (e) {
      // Even if backend call fails, we clear local state
      state = AuthState.unauthenticated();

      // Optionally show error (though sign-out usually succeeds locally)
      // ignore: avoid_print
      print('Sign out error (non-critical): $e');
    }
  }

  // ==========================================================================
  // REFRESH EMAIL VERIFICATION STATUS 👇
  // ==========================================================================

  Future<void> refreshEmailVerificationStatus() async {
    try {
      // Use repository method to refresh email verification status
      final updatedUser = await _Auth_repository.refreshEmailVerification();

      // If email is now verified, update state
      if (updatedUser != null) {
        state = AuthState.authenticated(
          user: updatedUser,
          token:
              state.token ??
              'token_from_storage', // Use existing token or placeholder
        );
      }
    } catch (e) {
      // ignore: avoid_print
      print('Error refreshing email verification: $e');
    }
  }

  // ==========================================================================
  // UPDATE PROFILE
  // ==========================================================================

  /// Updates user profile
  Future<void> updateProfile({String? name, String? photoUrl}) async {
    // Only allow update if user is authenticated
    if (state.user == null) {
      throw Exception('Must be authenticated to update profile');
    }

    state = state.copyWith(signIsLoading: true, error: null);

    try {
      final updatedUser = await _Auth_repository.updateProfile(
        name: name,
        photoUrl: photoUrl,
      );

      // Update state with new user data
      state = state.copyWith(signIsLoading: false, user: updatedUser);
    } catch (e) {
      state = state.copyWith(signIsLoading: false, error: e.toString());
      rethrow;
    }
  }

  // ==========================================================================
  // CLEAR ERROR
  // ==========================================================================

  /// Clears the current error state
  ///
  /// USAGE:
  /// Call this after showing error to user (e.g., dismissing error dialog)
  ///
  /// EXAMPLE:
  /// ```dart
  /// AlertDialog(
  ///   title: Text('Error'),
  ///   content: Text(authState.error!),
  ///   actions: [
  ///     TextButton(
  ///       onPressed: () {
  ///         // Clear error when dialog is dismissed
  ///         ref.read(authProvider.notifier).clearError();
  ///         Navigator.pop(context);
  ///       },
  ///       child: Text('OK'),
  ///     ),
  ///   ],
  /// )
  /// ```
  void clearError() {
    state = state.copyWithNullable(clearError: true);
  }

  // get token to TMDB user
  Future<void> getTMDBToken() async {
    state = state.copyWith(TMDBIsLoading: true, error: null);

    try {
      final result = await _tmdbAuth_repository.getTMDBToken();

      result.fold(
        (error) {
          // Left → something went wrong
          state = state.copyWith(TMDBIsLoading: false, error: error);
        },
        (tokenResponse) {
          // Right → got the token
          final token = tokenResponse.requestToken;
          state = state.copyWith(TMDBIsLoading: false, token: token);
        },
      );
    } catch (e) {
      state = state.copyWith(TMDBIsLoading: false, error: e.toString());
      rethrow;
    }
  }

  Future<void> createTMDBSession() async {
    state = state.copyWith(TMDBIsLoading: true, error: null);

    try {
      final requestToken = state.token;
      if (requestToken == null) {
        throw Exception('No TMDB request token available');
      }

      final result = await _tmdbAuth_repository.createTMDBSession(requestToken);

      result.fold(
        (error) {
          // Left → something went wrong
          state = state.copyWith(TMDBIsLoading: false, error: error);
        },
        (sessionResponse) async {
          state = state.copyWith(TMDBIsLoading: false);
          // get the tmdb user
          final userResult = await _tmdbAuth_repository.getCurrentTMDBUser();
          userResult.fold(
            (error) {
              state = state.copyWith(TMDBIsLoading: false, error: error);
            },
            (tmdbUser) {
              state = AuthState.authenticatedTMDB(
                token: requestToken,
                tmdbUser: tmdbUser, // pass user here
              );
            },
          );
        },
      );
    } catch (e) {
      state = state.copyWith(TMDBIsLoading: false, error: e.toString());
      rethrow;
    }
  }

  /// Sign out from TMDB (delete stored session)
  Future<void> signOutTMDB() async {
    try {
      await _tmdbAuth_repository.signOutTMDB();
      state = state.copyWith(token: null);
      state = AuthState.unauthenticated();
    } catch (e) {
      state = state.copyWith(error: e.toString());
      rethrow;
    }
  }
}

// ============================================================================
// AUTH STATE PROVIDER
// ============================================================================

/// Main provider for authentication state
///
/// PROVIDER TYPE: StateNotifierProvider
/// - Manages mutable state (AuthState)
/// - Uses AuthNotifier to handle state changes
/// - Notifies listeners when state changes
///
/// THIS IS THE PRIMARY PROVIDER YOU'LL USE IN THE UI!
///
/// READING STATE IN WIDGETS:
/// ```dart
/// // In ConsumerWidget
/// @override
/// Widget build(BuildContext context, WidgetRef ref) {
///   // Watch the state - rebuilds when state changes
///   final authState = ref.watch(authProvider);
///
///   if (authState.isLoading) {
///     return CircularProgressIndicator();
///   }
///
///   if (authState.user != null) {
///     return Text('Hello, ${authState.user!.name}');
///   }
///
///   return Text('Not logged in');
/// }
/// ```
///
/// CALLING METHODS:
/// ```dart
/// // Get the notifier to call methods
/// ElevatedButton(
///   onPressed: () {
///     // Use ref.read for one-time reads (in callbacks)
///     ref.read(authProvider.notifier).signOut();
///   },
///   child: Text('Sign Out'),
/// )
/// ```
final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  // Get the repository from authRepositoryProvider
  // This is dependency injection via Riverpod!
  final repository = ref.watch(authRepositoryProvider);
  final tmdbRepository = ref.watch(tmdbAuthRepositoryProvider);

  // Create and return the notifier
  return AuthNotifier(repository, tmdbRepository);
});

// ============================================================================
// DERIVED PROVIDERS (CONVENIENCE)
// ============================================================================

/// Provides the current user (or null if not authenticated)
///
/// WHY THIS PROVIDER?
/// - Convenience: Don't need to access state.user everywhere
/// - Type safety: Returns User? directly
/// - Performance: Widgets only rebuild when user changes, not other auth state
///
/// USAGE:
/// ```dart
/// final user = ref.watch(currentUserProvider);
/// if (user != null) {
///   return Text('Welcome, ${user.name}');
/// }
/// ```
///
/// EQUIVALENT TO:
/// ```dart
/// final authState = ref.watch(authProvider);
/// final user = authState.user;
/// ```
final currentUserProvider = Provider<User?>((ref) {
  // Watch the auth state and extract user
  final authState = ref.watch(authProvider);
  return authState.user;
});

/// Provides authentication status
///
/// USAGE:
/// ```dart
/// final isAuthenticated = ref.watch(isAuthenticatedProvider);
/// return isAuthenticated ? HomeScreen() : LoginScreen();
/// ```
final isAuthenticatedProvider = Provider<bool>((ref) {
  final authState = ref.watch(authProvider);
  return authState.isAuthenticated;
});

/// Provides loading status
///
/// USAGE:
/// ```dart
/// final isLoading = ref.watch(isLoadingProvider);
/// if (isLoading) {
///   return Center(child: CircularProgressIndicator());
/// }
/// ```
final signLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).signIsLoading;
});

final googleSignLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).googleSignInIsLoading;
});

final TMDBLoadingProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).TMDBIsLoading;
});

/// Provides error status
///
/// USAGE:
/// ```dart
/// final error = ref.watch(authErrorProvider);
/// if (error != null) {
///   return ErrorWidget(message: error);
/// }
/// ```
final authErrorProvider = Provider<String?>((ref) {
  final authState = ref.watch(authProvider);
  return authState.error;
});

// ============================================================================
// HOW TO USE THESE PROVIDERS - COMPLETE EXAMPLE
// ============================================================================

/// Example widget showing how to use auth providers
/// 
/// ```dart
/// class ProfileScreen extends ConsumerWidget {
///   const ProfileScreen({Key? key}) : super(key: key);
///   
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     // Option 1: Watch entire auth state
///     final authState = ref.watch(authProvider);
///     
///     // Option 2: Watch specific parts
///     final user = ref.watch(currentUserProvider);
///     final isLoading = ref.watch(isLoadingProvider);
///     final error = ref.watch(authErrorProvider);
///     
///     // Show error if exists
///     if (error != null) {
///       return ErrorWidget(error: error);
///     }
///     
///     // Show loading
///     if (isLoading) {
///       return Center(child: CircularProgressIndicator());
///     }
///     
///     // Show user info
///     if (user != null) {
///       return Column(
///         children: [
///           Text('Name: ${user.name}'),
///           Text('Email: ${user.email}'),
///           ElevatedButton(
///             onPressed: () {
///               // Call sign out
///               ref.read(authProvider.notifier).signOut();
///             },
///             child: Text('Sign Out'),
///           ),
///         ],
///       );
///     }
///     
///     // Not authenticated
///     return Text('Please log in');
///   }
/// }
/// ```
