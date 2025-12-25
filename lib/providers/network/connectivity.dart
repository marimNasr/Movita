import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
// Plugin that tells us if the device has internet (Wi-Fi, mobile, none)

/// Represents the network state used by the app
/// We keep it simple: either connected or disconnected
enum NetworkStatus {
  connected, // Internet is available (Wi-Fi / mobile data)
  disconnected, // No internet connection
}

/// StreamProvider that continuously emits network status changes
///
/// Why StreamProvider?
/// - Connectivity can change over time
/// - Widgets should react automatically when it changes
final connectivityProvider = StreamProvider<NetworkStatus>((ref) async* {
  final connectivity = Connectivity();
  // Create Connectivity instance (from connectivity_plus)

  // Emit the initial network state when the provider starts
  // This ensures UI knows the status immediately (not waiting for changes)
  final initial = await connectivity.checkConnectivity();
  yield _mapResult(initial);

  // Listen to future connectivity changes
  // This stream emits whenever Wi-Fi/mobile is turned on or off
  await for (final result in connectivity.onConnectivityChanged) {
    yield _mapResult(result); // yield is like return but for streams
    // so here returning the updated network status each time it changes
    // Convert ConnectivityResult into our currrent NetworkStatus enum
  }
});

/// Converts ConnectivityResult (plugin-level)
/// into NetworkStatus (app-level)
///
/// This keeps plugin logic isolated and clean
NetworkStatus _mapResult(List<ConnectivityResult> result) {
  return result.first == ConnectivityResult.none
      ? NetworkStatus
            .disconnected // 👈 No internet
      : NetworkStatus.connected; // 👈 Has internet
}
