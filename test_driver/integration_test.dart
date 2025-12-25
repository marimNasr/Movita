// ============================================================================
// INTEGRATION TEST DRIVER
// ============================================================================
//
// WHAT IS THIS FILE?
// - Entry point for running integration tests
// - Connects test runner to the app on device/emulator
// - Required for flutter drive command
//
// WHY DO WE NEED THIS?
// - integration_test package requires a driver
// - This file tells Flutter how to run integration tests
// - Enables test reporting and debugging
//
// HOW TO USE:
// ```bash
// flutter drive \
//   --driver=test_driver/integration_test.dart \
//   --target=integration_test/auth_flow_test.dart
// ```
//
// OR (simpler, using default behavior):
// ```bash
// flutter test integration_test/auth_flow_test.dart
// ```
// ============================================================================

import 'package:integration_test/integration_test_driver.dart';

// ============================================================================
// DRIVER MAIN FUNCTION
// ============================================================================
//
// This function:
// 1. Launches the app on device/emulator
// 2. Runs the integration tests
// 3. Collects test results
// 4. Reports pass/fail status
//
// You can customize this to:
// - Enable performance profiling
// - Take screenshots
// - Generate test reports
// - Add custom test configurations
// ============================================================================

Future<void> main() => integrationDriver();

// ============================================================================
// ADVANCED DRIVER CONFIGURATION (OPTIONAL)
// ============================================================================
//
// For more control, you can use extended configuration:
//
// ```dart
// Future<void> main() => integrationDriver(
//   // Callback to process test output
//   responseDataCallback: (data) async {
//     if (data != null) {
//       final timeline = Timeline.fromJson(data['timeline']);
//       final summary = TimelineSummary.summarize(timeline);
//       
//       // Save timeline to file
//       await summary.writeTimelineToFile(
//         'integration_test_timeline',
//         pretty: true,
//       );
//       
//       // Generate performance report
//       await summary.writeSummaryToFile(
//         'integration_test_summary',
//         pretty: true,
//       );
//     }
//   },
// );
// ```
//
// This enables:
// - Performance profiling
// - Timeline analysis
// - Frame rate monitoring
// - Memory usage tracking
//
// ============================================================================
// HOW INTEGRATION TESTS WORK
// ============================================================================
//
// 1. START:
//    - flutter drive command runs this file
//    - Driver launches app on device/emulator
//
// 2. CONNECT:
//    - Driver connects to running app
//    - Establishes communication channel
//
// 3. EXECUTE:
//    - Driver sends test commands to app
//    - App performs actions (tap, scroll, etc.)
//    - App reports results back to driver
//
// 4. REPORT:
//    - Driver collects all test results
//    - Generates pass/fail report
//    - Optionally creates performance data
//
// 5. CLEANUP:
//    - Driver closes app
//    - Returns exit code (0 = success, non-zero = failure)
//
// ============================================================================
