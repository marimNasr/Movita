// ============================================================================
// UNIT TESTS FOR AUTH REPOSITORY
// ============================================================================
//
// WHAT IS A UNIT TEST?
// - Tests a single "unit" of code in isolation (one class/method)
// - Uses mocks for dependencies to isolate the unit being tested
// - Fast and focused - no network calls, no UI, no database
//
// WHY UNIT TEST REPOSITORIES?
// - Ensure data layer works correctly
// - Test error handling
// - Verify data transformations
// - Catch bugs early before they reach UI
//
// TESTING STRATEGY FOR THIS FILE:
// 1. Mock Firebase Auth and Firestore (don't use real Firebase)
// 2. Test each repository method independently
// 3. Test both success and failure scenarios
// 4. Verify correct data transformations
//
// HOW TO RUN THESE TESTS:
// ```bash
// flutter test test/unit/auth_repository_test.dart
// ```
//
// OR run all tests:
// ```bash
// flutter test
// ```
// ============================================================================

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/mockito.dart';
import 'package:mockito/annotations.dart';
import 'package:firebase_auth/firebase_auth.dart' as firebase_auth;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:movita/data/repositories/auth_repository_impl.dart';
import '../helpers/test_helpers.dart';
import 'auth_repository_test.mocks.dart';

// ============================================================================
// MOCK GENERATION
// ============================================================================
//
// WHAT IS @GenerateMocks?
// - Annotation from mockito package
// - Auto-generates mock classes for testing
// - Creates fake implementations that you can control in tests
//
// HOW TO GENERATE MOCKS:
// Run this command:
// ```bash
// flutter pub run build_runner build --delete-conflicting-outputs
// ```
//
// WHAT IT CREATES:
// - A file: auth_repository_test.mocks.dart
// - Contains: MockFirebaseAuth, MockFirebaseFirestore, MockGoogleSignIn
//
// WHY USE MOCKS?
// - Don't need real Firebase in tests (faster, no network)
// - Control behavior (simulate success, errors, edge cases)
// - Verify interactions (check if methods were called)
// ============================================================================

@GenerateMocks([
  firebase_auth.FirebaseAuth,
  firebase_auth.UserCredential,
  firebase_auth.User,
  FirebaseFirestore,
  GoogleSignIn,
  GoogleSignInAccount,
  DocumentReference,
  DocumentSnapshot,
  CollectionReference,
])
void main() {
  // ==========================================================================
  // TEST SETUP
  // ==========================================================================
  //
  // This runs before each test to set up clean state
  //
  // WHAT'S BEING SET UP:
  // - Mock instances of Firebase services
  // - AuthRepositoryImpl with mock dependencies
  // - Test data (users, requests, etc.)
  //
  // WHY SETUP IS IMPORTANT:
  // - Each test starts with clean slate
  // - No test affects another (isolation)
  // - Consistent test environment
  // ==========================================================================

  /// Declare variables that will be used in tests
  /// late = will be initialized before use (in setUp)
  late AuthRepositoryImpl repository;
  late MockFirebaseAuth mockFirebaseAuth;
  late MockFirebaseFirestore mockFirestore;
  late MockGoogleSignIn mockGoogleSignIn;
  late MockUserCredential mockUserCredential;
  late MockUser mockFirebaseUser;
  late MockDocumentSnapshot<Map<String, dynamic>> mockDocSnapshot;

  /// setUp runs BEFORE EACH test
  /// This ensures clean state for every test
  setUp(() {
    // Create mock instances
    mockFirebaseAuth = MockFirebaseAuth();
    mockFirestore = MockFirebaseFirestore();
    mockGoogleSignIn = MockGoogleSignIn();
    mockUserCredential = MockUserCredential();
    mockFirebaseUser = MockUser();
    mockDocSnapshot = MockDocumentSnapshot<Map<String, dynamic>>();

    // Mock default document snapshot behavior
    // Return test user data when document is fetched
    // Note: Use Timestamp for date fields to match Firestore data structure
    when(mockDocSnapshot.data()).thenReturn({
      'id': testUserId,
      'name': testName,
      'email': testEmail,
      'createdAt': Timestamp.fromDate(DateTime(2024, 1, 1)),
      'emailVerified': false,
    });
    when(mockDocSnapshot.exists).thenReturn(true);

    // Create repository with mock dependencies
    // This is DEPENDENCY INJECTION for testing
    repository = AuthRepositoryImpl(
      firebaseAuth: mockFirebaseAuth,
      firestore: mockFirestore,
      googleSignIn: mockGoogleSignIn,
    );
  });

  /// tearDown runs AFTER EACH test
  /// Use for cleanup if needed (closing connections, etc.)
  tearDown(() {
    // Usually not needed for unit tests
    // But you can add cleanup code here
  });

  // ==========================================================================
  // TEST GROUP: SIGN UP
  // ==========================================================================
  //
  // Groups related tests together for organization
  //
  // WHAT WE'RE TESTING:
  // - signUp creates Firebase user account
  // - signUp stores user data in Firestore
  // - signUp returns User object
  // - signUp handles errors correctly
  // ==========================================================================

  group('signUp', () {
    // ------------------------------------------------------------------------
    // TEST: Successful sign-up
    // ------------------------------------------------------------------------
    //
    // SCENARIO: User provides valid email/password, account is created
    //
    // ARRANGE (Given): Set up test data and mock behavior
    // ACT (When): Call the method being tested
    // ASSERT (Then): Verify the results
    //
    // This pattern is called AAA (Arrange-Act-Assert)
    // ------------------------------------------------------------------------

    test('should create user account and return User on success', () async {
      // ========== ARRANGE ==========
      // 1. Create test data
      final request = createMockSignUpRequest();

      // 2. Set up mock Firebase user
      when(mockFirebaseUser.uid).thenReturn(testUserId);
      when(mockFirebaseUser.email).thenReturn(testEmail);
      when(mockFirebaseUser.displayName).thenReturn(testName);
      when(mockFirebaseUser.emailVerified).thenReturn(false);

      // 3. Set up mock UserCredential
      when(mockUserCredential.user).thenReturn(mockFirebaseUser);

      // 4. Mock Firebase Auth sign-up method
      // "when X happens, then return Y"
      when(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);

      // 5. Mock Firestore collection/document operations
      final mockCollection = MockCollectionReference<Map<String, dynamic>>();
      final mockDoc = MockDocumentReference<Map<String, dynamic>>();
      // Create separate snapshot for "document doesn't exist yet" check
      final mockNewDocSnapshot = MockDocumentSnapshot<Map<String, dynamic>>();
      when(mockNewDocSnapshot.exists).thenReturn(false);

      when(mockFirestore.collection('users')).thenReturn(mockCollection);
      when(mockCollection.doc(testUserId)).thenReturn(mockDoc);
      // First get() returns non-existent document (for _createOrUpdateUserDocument check)
      // Second get() returns document with data (for _convertFirebaseUser)
      var callCount = 0;
      when(mockDoc.get()).thenAnswer((_) async {
        callCount++;
        if (callCount == 1) {
          return mockNewDocSnapshot; // First call: document doesn't exist yet
        } else {
          return mockDocSnapshot; // Second call: document with data
        }
      });
      when(mockDoc.set(any)).thenAnswer((_) async {});

      // ========== ACT ==========
      // Call the method we're testing
      final result = await repository.signUp(request);

      // ========== ASSERT ==========
      // Verify the results

      // 1. Check returned user has correct data
      expect(result.id, testUserId);
      expect(result.email, testEmail);
      expect(result.name, testName);
      expect(result.isEmailVerified, false);

      // 2. Verify Firebase Auth was called correctly
      verify(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).called(1); // called exactly once

      // 3. Verify Firestore was updated
      // Note: collection/doc are called multiple times (set + get for _convertFirebaseUser)
      verify(mockFirestore.collection('users')).called(greaterThan(0));
      verify(mockCollection.doc(testUserId)).called(greaterThan(0));
      verify(mockDoc.set(any)).called(1); // set is called once for new document
      verify(
        mockDoc.get(),
      ).called(2); // get called twice (exists check + data fetch)
    });

    // ------------------------------------------------------------------------
    // TEST: Sign-up with duplicate email
    // ------------------------------------------------------------------------
    //
    // SCENARIO: User tries to sign up with email that already exists
    // EXPECTED: Should throw exception
    // ------------------------------------------------------------------------

    test('should throw exception when email already exists', () async {
      // ARRANGE
      final request = createMockSignUpRequest();

      // Mock Firebase throwing "email already in use" error
      when(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenThrow(
        firebase_auth.FirebaseAuthException(
          code: 'email-already-in-use',
          message: 'Email already exists',
        ),
      );

      // ACT & ASSERT
      // expect that calling signUp throws an exception
      // Note: AuthRepositoryImpl._handleFirebaseAuthError wraps Firebase exceptions
      // in generic Exception with user-friendly messages
      expect(() => repository.signUp(request), throwsException);

      // Verify Firebase Auth was called
      verify(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).called(1);
    });

    // ------------------------------------------------------------------------
    // TEST: Sign-up with weak password
    // ------------------------------------------------------------------------

    test('should throw exception when password is too weak', () async {
      // ARRANGE
      final request = createMockSignUpRequest(password: '123');

      when(
        mockFirebaseAuth.createUserWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenThrow(
        firebase_auth.FirebaseAuthException(
          code: 'weak-password',
          message: 'Password is too weak',
        ),
      );

      // ACT & ASSERT
      // Note: AuthRepositoryImpl wraps Firebase exceptions in generic Exception
      expect(() => repository.signUp(request), throwsException);
    });
  });

  // ==========================================================================
  // TEST GROUP: SIGN IN
  // ==========================================================================
  group('signIn', () {
    test('should authenticate user and return User on success', () async {
      // ARRANGE
      // Set up mock Firebase user
      when(mockFirebaseUser.uid).thenReturn(testUserId);
      when(mockFirebaseUser.email).thenReturn(testEmail);
      when(mockFirebaseUser.displayName).thenReturn(testName);
      when(mockFirebaseUser.emailVerified).thenReturn(true);

      when(mockUserCredential.user).thenReturn(mockFirebaseUser);

      // Mock sign-in
      when(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenAnswer((_) async => mockUserCredential);

      // Mock Firestore get
      final mockDoc = MockDocumentSnapshot<Map<String, dynamic>>();
      final mockDocRef = MockDocumentReference<Map<String, dynamic>>();
      final mockCollection = MockCollectionReference<Map<String, dynamic>>();

      when(mockFirestore.collection('users')).thenReturn(mockCollection);
      when(mockCollection.doc(testUserId)).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockDoc);
      when(mockDoc.exists).thenReturn(true);
      when(mockDoc.data()).thenReturn({
        'id': testUserId,
        'name': testName,
        'email': testEmail,
        'created_at': DateTime(2024, 1, 1).toIso8601String(),
        'is_email_verified': true,
      });

      // ACT
      final result = await repository.signIn(
        email: testEmail,
        password: testPassword,
      );

      // ASSERT
      expect(result.id, testUserId);
      expect(result.email, testEmail);
      expect(result.isEmailVerified, true);

      verify(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: testEmail,
          password: testPassword,
        ),
      ).called(1);
    });

    test('should throw exception when credentials are invalid', () async {
      // ARRANGE
      when(
        mockFirebaseAuth.signInWithEmailAndPassword(
          email: anyNamed('email'),
          password: anyNamed('password'),
        ),
      ).thenThrow(
        firebase_auth.FirebaseAuthException(
          code: 'wrong-password',
          message: 'Invalid credentials',
        ),
      );

      // ACT & ASSERT
      // Note: AuthRepositoryImpl wraps Firebase exceptions in generic Exception
      expect(
        () => repository.signIn(email: testEmail, password: 'wrong'),
        throwsException,
      );
    });
  });

  // ==========================================================================
  // TEST GROUP: GET CURRENT USER
  // ==========================================================================
  //
  // These tests verify:
  // - getCurrentUser returns user when authenticated
  // - getCurrentUser returns null when not authenticated
  // ==========================================================================

  group('getCurrentUser', () {
    test('should return User when user is authenticated', () async {
      // ARRANGE
      when(mockFirebaseAuth.currentUser).thenReturn(mockFirebaseUser);
      when(mockFirebaseUser.uid).thenReturn(testUserId);
      when(mockFirebaseUser.email).thenReturn(testEmail);
      when(mockFirebaseUser.displayName).thenReturn(testName);
      when(mockFirebaseUser.emailVerified).thenReturn(true);

      // Mock Firestore
      final mockDoc = MockDocumentSnapshot<Map<String, dynamic>>();
      final mockDocRef = MockDocumentReference<Map<String, dynamic>>();
      final mockCollection = MockCollectionReference<Map<String, dynamic>>();

      when(mockFirestore.collection('users')).thenReturn(mockCollection);
      when(mockCollection.doc(testUserId)).thenReturn(mockDocRef);
      when(mockDocRef.get()).thenAnswer((_) async => mockDoc);
      when(mockDoc.exists).thenReturn(true);
      when(mockDoc.data()).thenReturn({
        'id': testUserId,
        'name': testName,
        'email': testEmail,
        'created_at': DateTime(2024, 1, 1).toIso8601String(),
        'is_email_verified': true,
      });

      // ACT
      final result = await repository.getCurrentUser();

      // ASSERT
      expect(result, isNotNull);
      expect(result!.id, testUserId);
      expect(result.email, testEmail);
    });

    test('should return null when no user is authenticated', () async {
      // ARRANGE
      when(mockFirebaseAuth.currentUser).thenReturn(null);

      // ACT
      final result = await repository.getCurrentUser();

      // ASSERT
      expect(result, isNull);
    });
  });

  // ==========================================================================
  // TEST GROUP: SIGN OUT
  // ==========================================================================

  group('signOut', () {
    test('should call Firebase signOut', () async {
      // ARRANGE
      when(mockFirebaseAuth.signOut()).thenAnswer((_) async {});
      when(mockGoogleSignIn.signOut()).thenAnswer((_) async => null);

      // ACT
      await repository.signOut();

      // ASSERT
      // Verify both Firebase and Google sign-out were called
      verify(mockFirebaseAuth.signOut()).called(1);
      verify(mockGoogleSignIn.signOut()).called(1);
    });
  });
}

// ============================================================================
// KEY TESTING CONCEPTS DEMONSTRATED
// ============================================================================
//
// 1. MOCKING:
//    - Replace real dependencies with controlled fakes
//    - Use when() to define behavior
//    - Use verify() to check if methods were called
//
// 2. AAA PATTERN:
//    - Arrange: Set up test data and mocks
//    - Act: Call the method being tested
//    - Assert: Verify the results
//
// 3. TEST ISOLATION:
//    - Each test is independent
//    - setUp ensures clean state
//    - Tests can run in any order
//
// 4. DESCRIPTIVE TEST NAMES:
//    - "should [expected behavior] when [condition]"
//    - Makes test failures easy to understand
//
// 5. TESTING BOTH PATHS:
//    - Happy path (success cases)
//    - Sad path (error cases)
//
// ============================================================================
// HOW TO EXTEND THESE TESTS
// ============================================================================
//
// 1. Add more error scenarios:
//    - Network errors
//    - Timeout errors
//    - Invalid data formats
//
// 2. Test edge cases:
//    - Empty strings
//    - Null values
//    - Very long inputs
//
// 3. Test updateProfile:
// ```dart
// test('should update user profile', () async {
//   // Set up mocks
//   // Call repository.updateProfile
//   // Verify results
// });
// ```
//
// 4. Test password reset:
// ```dart
// test('should send password reset email', () async {
//   // Set up mocks
//   // Call repository.sendPasswordResetEmail
//   // Verify email sending was triggered
// });
// ```
//
// ============================================================================
