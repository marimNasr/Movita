# 🧪 Movita App Testing Guide

Complete guide to automated testing in the Movita Flutter application with detailed explanations for learning.

## 📚 Table of Contents

1. [Testing Overview](#testing-overview)
2. [Setup Instructions](#setup-instructions)
3. [Running Tests](#running-tests)
4. [Test Structure](#test-structure)
5. [Writing New Tests](#writing-new-tests)
6. [Best Practices](#best-practices)
7. [Troubleshooting](#troubleshooting)

---

## 🎯 Testing Overview

### Types of Tests in This Project

#### 1. **Unit Tests** (`test/unit/`)
- **What**: Test individual functions and classes in isolation
- **Speed**: Very fast (milliseconds)
- **When to use**: Testing business logic, data transformations, state management
- **Example**: Testing if `AuthRepository.signUp()` creates a user correctly

#### 2. **Widget Tests** (`test/widget/`)
- **What**: Test UI components and user interactions
- **Speed**: Fast (seconds)
- **When to use**: Testing screen layouts, button clicks, form inputs
- **Example**: Testing if "Sign Up" button navigates to correct screen

#### 3. **Integration Tests** (`integration_test/`)
- **What**: Test complete user flows through the app
- **Speed**: Slower (minutes)
- **When to use**: Testing end-to-end scenarios, critical user journeys
- **Example**: Complete sign-up flow from start to home screen

### Testing Pyramid

```
     /\
    /  \      Integration Tests (Few)
   /----\     - Slow but comprehensive
  /      \    - Test complete flows
 /--------\   Widget Tests (More)
/          \  - Test UI components
/____________\ Unit Tests (Most)
               - Fast and focused
               - Test business logic
```

**Philosophy**: Many unit tests, some widget tests, few integration tests.

---

## 🛠 Setup Instructions

### Step 1: Install Test Dependencies

All test dependencies are already in `pubspec.yaml`:

```bash
# Install dependencies
flutter pub get
```

### Step 2: Generate Mock Classes

Some tests use Mockito to create mock objects. Generate mocks with:

```bash
# Generate mocks for unit tests
flutter pub run build_runner build --delete-conflicting-outputs
```

**What this does**: Creates mock implementations of classes for testing (e.g., `MockAuthRepository`).

### Step 3: Setup Test Environment (Optional)

For Firebase tests, you might want to use test mode or emulators:

```bash
# Start Firebase emulators (if using)
firebase emulators:start
```

---

## 🚀 Running Tests

### Run All Tests

```bash
# Run all unit and widget tests
flutter test
```

### Run Specific Test Files

```bash
# Run only auth repository tests
flutter test test/unit/auth_repository_test.dart

# Run only auth provider tests
flutter test test/unit/auth_provider_test.dart

# Run only start screen widget tests
flutter test test/widget/start_screen_test.dart
```

### Run Tests by Pattern

```bash
# Run all unit tests
flutter test test/unit/

# Run all widget tests
flutter test test/widget/

# Run tests matching a name pattern
flutter test --name="sign up"
```

### Run Integration Tests

Integration tests require a device or emulator:

```bash
# Start an emulator first, then:
flutter test integration_test/auth_flow_test.dart

# Or use flutter drive (alternative method)
flutter drive \
  --driver=test_driver/integration_test.dart \
  --target=integration_test/auth_flow_test.dart
```

### Run Tests with Coverage

```bash
# Generate code coverage report
flutter test --coverage

# View coverage in browser
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html  # macOS
start coverage/html/index.html  # Windows
```

### Watch Mode (Auto-rerun on changes)

```bash
# Using flutter_test
flutter test --watch
```

---

## 📁 Test Structure

### Project Test Organization

```
movita/
├── test/
│   ├── helpers/
│   │   └── test_helpers.dart          # Shared test utilities
│   ├── unit/
│   │   ├── auth_repository_test.dart  # Repository logic tests
│   │   └── auth_provider_test.dart    # State management tests
│   └── widget/
│       └── start_screen_test.dart     # UI component tests
├── integration_test/
│   └── auth_flow_test.dart            # End-to-end flow tests
└── test_driver/
    └── integration_test.dart          # Integration test driver
```

### Test File Naming Convention

- Test files end with `_test.dart`
- Match the file being tested: `auth_provider.dart` → `auth_provider_test.dart`
- Place in appropriate folder based on test type

---

## 📝 Understanding the Test Files

### 1. Unit Tests: `auth_repository_test.dart`

**Purpose**: Test the AuthRepository data layer

**Key Concepts Taught**:
- ✅ Using Mockito to create fake objects
- ✅ Mocking Firebase Auth and Firestore
- ✅ Testing async operations
- ✅ Testing error handling
- ✅ Verifying method calls

**Example Test Structure**:
```dart
test('should create user account on successful sign up', () async {
  // ARRANGE: Set up test data and mocks
  final request = createMockSignUpRequest();
  when(mockFirebaseAuth.createUser(...)).thenAnswer(...);
  
  // ACT: Call the method being tested
  final result = await repository.signUp(request);
  
  // ASSERT: Verify the results
  expect(result.email, testEmail);
  verify(mockFirebaseAuth.createUser(...)).called(1);
});
```

### 2. Unit Tests: `auth_provider_test.dart`

**Purpose**: Test Riverpod state management

**Key Concepts Taught**:
- ✅ Using ProviderContainer for testing
- ✅ Overriding providers with mocks
- ✅ Testing state transitions
- ✅ Testing loading/error states
- ✅ Verifying provider interactions

**Example Test Structure**:
```dart
test('should update state correctly during sign up', () async {
  // ARRANGE: Create container with mock repository
  final container = ProviderContainer(
    overrides: [
      authRepositoryProvider.overrideWithValue(mockRepository),
    ],
  );
  
  // ACT: Trigger state change
  await container.read(authProvider.notifier).signUp(request);
  
  // ASSERT: Verify new state
  final state = container.read(authProvider);
  expect(state.isAuthenticated, true);
});
```

### 3. Widget Tests: `start_screen_test.dart`

**Purpose**: Test StartScreen UI and interactions

**Key Concepts Taught**:
- ✅ Rendering widgets in tests
- ✅ Finding widgets (by text, type, key)
- ✅ Simulating user interactions (taps, scrolls)
- ✅ Testing navigation
- ✅ Testing responsive layouts

**Example Test Structure**:
```dart
testWidgets('should navigate to SignUpScreen when button tapped',
    (WidgetTester tester) async {
  // ARRANGE: Render the widget
  await tester.pumpWidget(createTestWidget(StartScreen()));
  
  // ACT: Tap the button
  await tester.tap(find.text('Sign Up'));
  await tester.pumpAndSettle();
  
  // ASSERT: Verify navigation
  expect(find.byType(SignUpScreen), findsOneWidget);
});
```

### 4. Integration Tests: `auth_flow_test.dart`

**Purpose**: Test complete authentication flows

**Key Concepts Taught**:
- ✅ Testing on real devices/emulators
- ✅ Testing multi-screen flows
- ✅ Handling async operations
- ✅ Testing real Firebase integration
- ✅ Performance testing

**Example Test Structure**:
```dart
testWidgets('User can complete full sign-up flow',
    (WidgetTester tester) async {
  // ARRANGE: Launch app
  app.main();
  await tester.pumpAndSettle();
  
  // ACT: Navigate through flow
  await tester.tap(find.text('Sign Up'));
  await tester.pumpAndSettle();
  
  // Fill form
  await tester.enterText(find.byKey(Key('email')), 'test@test.com');
  await tester.enterText(find.byKey(Key('password')), 'Test123!');
  
  // Submit
  await tester.tap(find.text('Create Account'));
  await tester.pumpAndSettle();
  
  // ASSERT: Verify success
  expect(find.text('Welcome'), findsOneWidget);
});
```

---

## ✍️ Writing New Tests

### Creating a New Unit Test

1. **Create test file** in `test/unit/`:
   ```dart
   // test/unit/my_service_test.dart
   import 'package:flutter_test/flutter_test.dart';
   import 'package:movita/services/my_service.dart';
   
   void main() {
     group('MyService', () {
       test('should do something', () {
         // Arrange
         final service = MyService();
         
         // Act
         final result = service.doSomething();
         
         // Assert
         expect(result, expectedValue);
       });
     });
   }
   ```

2. **Run the test**:
   ```bash
   flutter test test/unit/my_service_test.dart
   ```

### Creating a New Widget Test

1. **Create test file** in `test/widget/`:
   ```dart
   // test/widget/my_widget_test.dart
   import 'package:flutter_test/flutter_test.dart';
   import 'package:movita/widgets/my_widget.dart';
   
   void main() {
     testWidgets('should render correctly', (tester) async {
       // Arrange
       await tester.pumpWidget(MaterialApp(
         home: MyWidget(),
       ));
       
       // Assert
       expect(find.text('Expected Text'), findsOneWidget);
     });
   }
   ```

### Creating a New Integration Test

1. **Create test file** in `integration_test/`:
   ```dart
   // integration_test/my_flow_test.dart
   import 'package:flutter_test/flutter_test.dart';
   import 'package:integration_test/integration_test.dart';
   import 'package:movita/main.dart' as app;
   
   void main() {
     IntegrationTestWidgetsFlutterBinding.ensureInitialized();
     
     testWidgets('complete flow test', (tester) async {
       app.main();
       await tester.pumpAndSettle();
       
       // Test your flow...
     });
   }
   ```

2. **Run on device**:
   ```bash
   flutter test integration_test/my_flow_test.dart
   ```

---

## 🎓 Best Practices

### 1. Test Organization

✅ **DO**: Group related tests
```dart
group('Authentication', () {
  group('Sign Up', () {
    test('should succeed with valid data', () { });
    test('should fail with invalid email', () { });
  });
  
  group('Sign In', () {
    test('should succeed with correct credentials', () { });
    test('should fail with wrong password', () { });
  });
});
```

❌ **DON'T**: Put all tests at the same level

### 2. Test Naming

✅ **DO**: Use descriptive names
```dart
test('should return user when authentication succeeds', () { });
test('should throw exception when email already exists', () { });
```

❌ **DON'T**: Use vague names
```dart
test('test1', () { });
test('sign up works', () { });
```

### 3. AAA Pattern

Always structure tests with Arrange-Act-Assert:

```dart
test('example', () {
  // ARRANGE: Set up test data
  final input = createTestData();
  
  // ACT: Execute the code being tested
  final result = functionUnderTest(input);
  
  // ASSERT: Verify the results
  expect(result, expectedValue);
});
```

### 4. Test Independence

✅ **DO**: Make tests independent
```dart
setUp(() {
  // Fresh state for each test
  mockRepo = MockRepository();
});

test('test A', () { /* uses fresh mockRepo */ });
test('test B', () { /* uses fresh mockRepo */ });
```

❌ **DON'T**: Share state between tests
```dart
final sharedData = {}; // ❌ Tests will affect each other

test('test A', () { sharedData['key'] = 'value'; });
test('test B', () { expect(sharedData['key'], 'value'); }); // ❌ Depends on test A
```

### 5. Test Both Paths

Always test both success and failure:

```dart
group('signUp', () {
  test('should create user on success', () { });
  test('should throw error when email exists', () { });
  test('should throw error on network failure', () { });
  test('should validate email format', () { });
});
```

---

## 🐛 Troubleshooting

### Common Issues and Solutions

#### Issue: "No tests found"
```bash
flutter test test/unit/my_test.dart
# Output: No tests ran
```

**Solution**: Make sure:
- File ends with `_test.dart`
- File has `void main() { }`
- Tests are inside `test()` or `testWidgets()` calls

#### Issue: "Mock classes not found"
```dart
// Error: Undefined class 'MockAuthRepository'
```

**Solution**: Generate mocks
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

#### Issue: Widget tests fail with "No MediaQuery found"
```dart
// Error: No MediaQuery widget found
```

**Solution**: Wrap in MaterialApp
```dart
await tester.pumpWidget(MaterialApp(
  home: YourWidget(),
));
```

#### Issue: Integration tests timeout
```bash
# Tests hang and timeout after 30 seconds
```

**Solution**:
1. Check device/emulator is running
2. Increase timeout:
   ```dart
   testWidgets('test', (tester) async {
     await tester.pumpAndSettle(Duration(seconds: 10));
   }, timeout: Timeout(Duration(minutes: 2)));
   ```

#### Issue: Tests pass locally but fail in CI
**Solution**:
1. Check for hardcoded paths
2. Ensure all dependencies in pubspec.yaml
3. Check for timing issues (add pumpAndSettle)
4. Use mock data instead of real API calls

---

## 📊 Understanding Test Output

### Successful Test Run
```
00:01 +1: auth_repository_test.dart: signUp should create user
00:02 +2: auth_provider_test.dart: should update state
00:03 +3: All tests passed!
```

- `+1`, `+2`: Tests passing
- Time shows how long test took
- Green: Success ✅

### Failed Test Run
```
00:01 +1: auth_repository_test.dart: signUp should create user
00:02 +1 -1: auth_provider_test.dart: should update state [E]
  Expected: true
    Actual: false
```

- `-1`: Test failed
- Shows expected vs actual values
- Red: Failure ❌

### Test Coverage Report
```
File                    Coverage
auth_repository.dart    95.2%
auth_provider.dart      87.5%
start_screen.dart       100%
---------------------------------
Overall                 92.3%
```

---

## 🚀 Next Steps

### Improving Test Coverage

1. **Add more unit tests**:
   - Test all repository methods
   - Test all provider state transitions
   - Test error cases

2. **Add more widget tests**:
   - Test all screens
   - Test custom widgets
   - Test form validation

3. **Add more integration tests**:
   - Complete user flows
   - Error recovery flows
   - Edge cases

### Advanced Testing Topics

- **Golden Tests**: Visual regression testing
- **Performance Tests**: Measure rendering speed
- **Accessibility Tests**: Test screen reader support
- **Mocking Network**: Test offline scenarios

---

## 📚 Additional Resources

- [Flutter Testing Documentation](https://docs.flutter.dev/testing)
- [Mockito Package](https://pub.dev/packages/mockito)
- [Riverpod Testing Guide](https://riverpod.dev/docs/cookbooks/testing)
- [Integration Test Package](https://pub.dev/packages/integration_test)

---

## 🎯 Testing Checklist

Before pushing code, ensure:

- [ ] All tests pass: `flutter test`
- [ ] New features have tests
- [ ] Test coverage > 80%
- [ ] No hardcoded test data in production code
- [ ] Integration tests pass on device
- [ ] Tests are documented with comments

---

**Happy Testing! 🧪**

If you have questions, check the comments in test files - they explain each concept in detail!
