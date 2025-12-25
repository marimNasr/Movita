// ============================================================================
// RIVERPOD EXAMPLES - ALL PROVIDER TYPES
// ============================================================================
// This file demonstrates ALL types of providers in Riverpod with real-world
// examples and detailed explanations.
//
// PROVIDER TYPES COVERED:
// 1. Provider - Immutable values, computed values, dependency injection
// 2. StateProvider - Simple mutable state (counters, toggles, filters)
// 3. StateNotifierProvider - Complex state with business logic
// 4. FutureProvider - Async read-only data (API calls)
// 5. StreamProvider - Realtime data (WebSocket, Firebase)
// 6. ChangeNotifierProvider - Legacy support (not recommended for new code)
// 7. Family Modifier - Parameterized providers
// 8. AutoDispose Modifier - Auto-cleanup providers
//
// HOW TO USE THIS FILE:
// - Read through each section
// - Copy examples to your own code
// - Modify for your use cases
// ============================================================================

import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// ============================================================================
// 1. PROVIDER - IMMUTABLE VALUES
// ============================================================================

/// PROVIDER: For values that don't change or are computed from other providers
///
/// CHARACTERISTICS:
/// - Immutable after creation
/// - Lazy: Only created when first read
/// - Cached: Value persists for app lifetime
/// - No way to modify from UI
///
/// USE CASES:
/// - Configuration values
/// - Constants
/// - Dependency injection (repositories, services)
/// - Computed values from other providers

// Example 1: Simple constant value
final appVersionProvider = Provider<String>((ref) {
  return '1.0.0';
});

// Example 2: Configuration object
class AppConfig {
  final String apiUrl;
  final int timeout;
  final bool debugMode;

  const AppConfig({
    required this.apiUrl,
    required this.timeout,
    required this.debugMode,
  });
}

final appConfigProvider = Provider<AppConfig>((ref) {
  return const AppConfig(
    apiUrl: 'https://api.movita.com',
    timeout: 30,
    debugMode: true,
  );
});

// Example 3: Dependency injection - providing a service
class LoggerService {
  void log(String message) {
    print('[LOG] $message');
  }

  void error(String message) {
    print('[ERROR] $message');
  }
}

final loggerProvider = Provider<LoggerService>((ref) {
  return LoggerService();
});

// Example 4: Computed value from other providers
final userNameProvider = Provider<String>((ref) {
  // This provider depends on another provider
  // When authProvider changes, this automatically recomputes
  // Uncomment when authProvider is available:
  // final user = ref.watch(authProvider).user;
  // return user?.name ?? 'Guest';
  return 'Guest'; // Placeholder
});

// Example 5: Provider with cleanup
final databaseProvider = Provider<String>((ref) {
  final db = 'DatabaseConnection'; // Placeholder

  // Cleanup when provider is disposed
  ref.onDispose(() {
    print('Closing database connection');
    // db.close();
  });

  return db;
});

/// HOW TO USE PROVIDER IN WIDGETS:
/// ```dart
/// class MyWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     // Read the value
///     final version = ref.watch(appVersionProvider);
///     final config = ref.watch(appConfigProvider);
///
///     return Text('Version: $version, API: ${config.apiUrl}');
///   }
/// }
/// ```

// ============================================================================
// 2. STATEPROVIDER - SIMPLE MUTABLE STATE
// ============================================================================

/// STATEPROVIDER: For simple state that can be modified from UI
///
/// CHARACTERISTICS:
/// - Mutable via .state property
/// - Simple to use (no custom classes needed)
/// - Best for primitive types or simple objects
/// - Exposes StateController via .notifier
///
/// USE CASES:
/// - Counters
/// - Toggle switches
/// - Selected items
/// - Filter values
/// - Search queries

// Example 1: Simple counter
final counterProvider = StateProvider<int>((ref) {
  return 0; // Initial value
});

/// USAGE:
/// ```dart
/// // In widget:
/// final count = ref.watch(counterProvider);
/// Text('Count: $count');
///
/// // Modify:
/// ElevatedButton(
///   onPressed: () {
///     // Increment
///     ref.read(counterProvider.notifier).state++;
///
///     // OR
///     ref.read(counterProvider.notifier).update((state) => state + 1);
///   },
///   child: Text('Increment'),
/// )
/// ```

// Example 2: Toggle switch
final isDarkModeProvider = StateProvider<bool>((ref) {
  return false; // Light mode by default
});

// Example 3: Selected item
final selectedMovieIdProvider = StateProvider<int?>((ref) {
  return null; // No selection initially
});

// Example 4: Search query
final searchQueryProvider = StateProvider<String>((ref) {
  return '';
});

// Example 5: Filter/Sort options
enum SortOption { nameAsc, nameDesc, dateAsc, dateDesc }

final sortOptionProvider = StateProvider<SortOption>((ref) {
  return SortOption.nameAsc;
});

// Example 6: Multiple selections
final selectedTagsProvider = StateProvider<Set<String>>((ref) {
  return {};
});

/// EXAMPLE WIDGET USING STATEPROVIDER:
/// ```dart
/// class CounterWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final count = ref.watch(counterProvider);
///
///     return Column(
///       children: [
///         Text('Count: $count'),
///         Row(
///           children: [
///             ElevatedButton(
///               onPressed: () => ref.read(counterProvider.notifier).state++,
///               child: Text('+'),
///             ),
///             ElevatedButton(
///               onPressed: () => ref.read(counterProvider.notifier).state--,
///               child: Text('-'),
///             ),
///             ElevatedButton(
///               onPressed: () => ref.read(counterProvider.notifier).state = 0,
///               child: Text('Reset'),
///             ),
///           ],
///         ),
///       ],
///     );
///   }
/// }
/// ```

// ============================================================================
// 3. STATENOTIFIERPROVIDER - COMPLEX STATE
// ============================================================================

/// STATENOTIFIERPROVIDER: For complex state with business logic
///
/// CHARACTERISTICS:
/// - Immutable state updates (must create new state)
/// - Encapsulates business logic in StateNotifier class
/// - Type-safe
/// - Testable
///
/// USE CASES:
/// - Forms with validation
/// - Shopping cart
/// - Todo list
/// - Any state with complex logic

// Example 1: Todo list state
class Todo {
  final String id;
  final String title;
  final bool isCompleted;

  const Todo({required this.id, required this.title, this.isCompleted = false});

  Todo copyWith({String? id, String? title, bool? isCompleted}) {
    return Todo(
      id: id ?? this.id,
      title: title ?? this.title,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}

// StateNotifier for managing todo list
class TodoListNotifier extends StateNotifier<List<Todo>> {
  TodoListNotifier() : super([]);

  // Add a todo
  void addTodo(String title) {
    final newTodo = Todo(id: DateTime.now().toString(), title: title);
    // Create NEW list with added todo (immutable update)
    state = [...state, newTodo];
  }

  // Toggle todo completion
  void toggleTodo(String id) {
    state = [
      for (final todo in state)
        if (todo.id == id)
          todo.copyWith(isCompleted: !todo.isCompleted)
        else
          todo,
    ];
  }

  // Remove a todo
  void removeTodo(String id) {
    state = state.where((todo) => todo.id != id).toList();
  }

  // Clear completed todos
  void clearCompleted() {
    state = state.where((todo) => !todo.isCompleted).toList();
  }
}

// Provider
final todoListProvider = StateNotifierProvider<TodoListNotifier, List<Todo>>((
  ref,
) {
  return TodoListNotifier();
});

// Computed providers for todo statistics
final todoStatsProvider = Provider<Map<String, int>>((ref) {
  final todos = ref.watch(todoListProvider);
  final total = todos.length;
  final completed = todos.where((t) => t.isCompleted).length;
  final active = total - completed;

  return {'total': total, 'completed': completed, 'active': active};
});

/// USAGE:
/// ```dart
/// class TodoListWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final todos = ref.watch(todoListProvider);
///     final stats = ref.watch(todoStatsProvider);
///
///     return Column(
///       children: [
///         Text('Total: ${stats['total']}, Active: ${stats['active']}'),
///         ...todos.map((todo) => CheckboxListTile(
///           value: todo.isCompleted,
///           onChanged: (_) => ref.read(todoListProvider.notifier).toggleTodo(todo.id),
///           title: Text(todo.title),
///         )),
///         ElevatedButton(
///           onPressed: () {
///             // Show dialog to add todo
///             final controller = TextEditingController();
///             showDialog(
///               context: context,
///               builder: (context) => AlertDialog(
///                 title: Text('Add Todo'),
///                 content: TextField(controller: controller),
///                 actions: [
///                   TextButton(
///                     onPressed: () {
///                       ref.read(todoListProvider.notifier).addTodo(controller.text);
///                       Navigator.pop(context);
///                     },
///                     child: Text('Add'),
///                   ),
///                 ],
///               ),
///             );
///           },
///           child: Text('Add Todo'),
///         ),
///       ],
///     );
///   }
/// }
/// ```

// ============================================================================
// 4. FUTUREPROVIDER - ASYNC READ-ONLY DATA
// ============================================================================

/// FUTUREPROVIDER: For async data that is fetched and cached
///
/// CHARACTERISTICS:
/// - Returns AsyncValue<T> (handles loading, data, error)
/// - Automatically caches result
/// - Can be invalidated to refetch
/// - Perfect for API calls
///
/// USE CASES:
/// - Fetching user profile
/// - Loading app configuration
/// - One-time data fetches
/// - API calls that don't update frequently

// Example 1: Fetch user profile
Future<Map<String, dynamic>> _fetchUserProfile() async {
  await Future.delayed(const Duration(seconds: 2)); // Simulate API call
  return {
    'name': 'John Doe',
    'email': 'john@example.com',
    'avatar': 'https://example.com/avatar.png',
  };
}

final userProfileProvider = FutureProvider<Map<String, dynamic>>((ref) async {
  return await _fetchUserProfile();
});

// Example 2: Fetch movies list
Future<List<String>> _fetchMovies() async {
  await Future.delayed(const Duration(seconds: 1));
  return ['Inception', 'Interstellar', 'The Dark Knight'];
}

final moviesProvider = FutureProvider<List<String>>((ref) async {
  // Can watch other providers
  // final config = ref.watch(appConfigProvider);
  return await _fetchMovies();
});

// Example 3: Fetch with parameters (using family)
final movieDetailsProvider = FutureProvider.family<Map<String, dynamic>, int>((
  ref,
  movieId,
) async {
  await Future.delayed(const Duration(seconds: 1));
  return {'id': movieId, 'title': 'Movie $movieId', 'rating': 4.5};
});

/// USAGE:
/// ```dart
/// class ProfileWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final profileAsync = ref.watch(userProfileProvider);
///
///     // Method 1: Using when
///     return profileAsync.when(
///       data: (profile) => Column(
///         children: [
///           Text('Name: ${profile['name']}'),
///           Text('Email: ${profile['email']}'),
///         ],
///       ),
///       loading: () => CircularProgressIndicator(),
///       error: (error, stack) => Text('Error: $error'),
///     );
///
///     // Method 2: Using map
///     return profileAsync.map(
///       data: (data) => Text(data.value['name']),
///       loading: (_) => CircularProgressIndicator(),
///       error: (error) => Text('Error: ${error.error}'),
///     );
///
///     // Method 3: Manual checking
///     if (profileAsync.isLoading) {
///       return CircularProgressIndicator();
///     }
///     if (profileAsync.hasError) {
///       return Text('Error: ${profileAsync.error}');
///     }
///     final profile = profileAsync.value!;
///     return Text('Name: ${profile['name']}');
///   }
/// }
///
/// // Refresh data
/// ElevatedButton(
///   onPressed: () {
///     ref.invalidate(userProfileProvider); // Refetch
///   },
///   child: Text('Refresh'),
/// )
/// ```

// ============================================================================
// 5. STREAMPROVIDER - REALTIME DATA
// ============================================================================

/// STREAMPROVIDER: For realtime data streams
///
/// CHARACTERISTICS:
/// - Returns AsyncValue<T>
/// - Automatically subscribes/unsubscribes
/// - Updates in realtime
/// - Perfect for live data
///
/// USE CASES:
/// - Firebase realtime database
/// - WebSocket connections
/// - Database listeners
/// - Server-sent events

// Example 1: Timer stream
final timerProvider = StreamProvider<int>((ref) {
  // Create a stream that emits every second
  return Stream.periodic(const Duration(seconds: 1), (count) => count);
});

// Example 2: Simulated chat messages
final chatMessagesProvider = StreamProvider<List<String>>((ref) {
  // Simulate new messages arriving
  return Stream.periodic(
    const Duration(seconds: 3),
    (count) => ['Message 1', 'Message 2', 'Message ${count + 3}'],
  );
});

// Example 3: Auth state changes (Firebase-style)
final authStateChangesProvider = StreamProvider<String?>((ref) {
  // Simulate auth state stream
  final controller = StreamController<String?>();

  // Simulate login after 5 seconds
  Future.delayed(const Duration(seconds: 5), () {
    controller.add('user@example.com');
  });

  // Cleanup
  ref.onDispose(() {
    controller.close();
  });

  return controller.stream;
});

/// USAGE:
/// ```dart
/// class TimerWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final timerAsync = ref.watch(timerProvider);
///
///     return timerAsync.when(
///       data: (count) => Text('Seconds: $count'),
///       loading: () => Text('Starting...'),
///       error: (error, stack) => Text('Error: $error'),
///     );
///   }
/// }
///
/// // Auth state example
/// class AuthStatusWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     final authAsync = ref.watch(authStateChangesProvider);
///
///     return authAsync.when(
///       data: (email) {
///         if (email == null) {
///           return Text('Not logged in');
///         }
///         return Text('Logged in as: $email');
///       },
///       loading: () => CircularProgressIndicator(),
///       error: (error, stack) => Text('Error: $error'),
///     );
///   }
/// }
/// ```

// ============================================================================
// 6. FAMILY MODIFIER - PARAMETERIZED PROVIDERS
// ============================================================================

/// FAMILY: Creates providers that accept parameters
///
/// CHARACTERISTICS:
/// - Provider takes a parameter
/// - Creates separate provider instance for each parameter value
/// - Cached per parameter
///
/// USE CASES:
/// - Fetch specific item by ID
/// - Filter data by parameter
/// - Localized data

// Example 1: Movie by ID
final movieByIdProvider = FutureProvider.family<Map<String, dynamic>, int>((
  ref,
  movieId,
) async {
  await Future.delayed(const Duration(seconds: 1));
  return {
    'id': movieId,
    'title': 'Movie $movieId',
    'description': 'Description for movie $movieId',
  };
});

// Example 2: Filtered todos
final filteredTodosProvider = Provider.family<List<Todo>, bool>((
  ref,
  showCompleted,
) {
  final todos = ref.watch(todoListProvider);
  return todos.where((todo) => todo.isCompleted == showCompleted).toList();
});

// Example 3: User by ID
final userByIdProvider = FutureProvider.family<String, String>((
  ref,
  userId,
) async {
  await Future.delayed(const Duration(milliseconds: 500));
  return 'User $userId';
});

/// USAGE:
/// ```dart
/// class MovieDetailsScreen extends ConsumerWidget {
///   final int movieId;
///
///   const MovieDetailsScreen({required this.movieId});
///
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     // Pass parameter to provider
///     final movieAsync = ref.watch(movieByIdProvider(movieId));
///
///     return movieAsync.when(
///       data: (movie) => Column(
///         children: [
///           Text(movie['title']),
///           Text(movie['description']),
///         ],
///       ),
///       loading: () => CircularProgressIndicator(),
///       error: (error, stack) => Text('Error: $error'),
///     );
///   }
/// }
/// ```

// ============================================================================
// 7. AUTODISPOSE MODIFIER - AUTO-CLEANUP
// ============================================================================

/// AUTODISPOSE: Automatically dispose provider when not watched
///
/// CHARACTERISTICS:
/// - Provider is disposed when no widgets watch it
/// - Saves memory
/// - Perfect for temporary data
///
/// USE CASES:
/// - Screen-specific data
/// - Temporary cached data
/// - Search results

// Example 1: Auto-dispose state
final tempCounterProvider = StateProvider.autoDispose<int>((ref) {
  print('Counter provider created');

  ref.onDispose(() {
    print('Counter provider disposed');
  });

  return 0;
});

// Example 2: Auto-dispose async data
final searchResultsProvider = FutureProvider.autoDispose
    .family<List<String>, String>((ref, query) async {
      if (query.isEmpty) return [];

      await Future.delayed(const Duration(seconds: 1));
      return ['Result 1 for $query', 'Result 2 for $query'];
    });

/// USAGE:
/// When you navigate away from a screen that uses autoDispose providers,
/// they are automatically disposed, freeing up memory.

// ============================================================================
// 8. REF.LISTEN - SIDE EFFECTS
// ============================================================================

/// ref.listen: Execute side effects when provider changes
/// 
/// USE CASES:
/// - Show SnackBar on error
/// - Navigate on state change
/// - Log events
/// - Any side effect

/// EXAMPLE:
/// ```dart
/// class MyWidget extends ConsumerWidget {
///   @override
///   Widget build(BuildContext context, WidgetRef ref) {
///     // Listen for errors and show SnackBar
///     ref.listen(userProfileProvider, (previous, next) {
///       next.whenOrNull(
///         error: (error, stack) {
///           ScaffoldMessenger.of(context).showSnackBar(
///             SnackBar(content: Text('Error: $error')),
///           );
///         },
///       );
///     });
///     
///     // Listen for auth changes and navigate
///     ref.listen(authStateChangesProvider, (previous, next) {
///       next.whenData((user) {
///         if (user != null) {
///           Navigator.of(context).pushReplacementNamed('/home');
///         } else {
///           Navigator.of(context).pushReplacementNamed('/login');
///         }
///       });
///     });
///     
///     return Container();
///   }
/// }
/// ```

// ============================================================================
// SUMMARY
// ============================================================================

/// CHOOSING THE RIGHT PROVIDER:
/// 
/// 1. PROVIDER
///    - Constant values
///    - Computed values
///    - Services/Repositories
///    - No modification needed
/// 
/// 2. STATEPROVIDER
///    - Simple state (int, bool, String)
///    - Can be modified from UI
///    - No complex logic
/// 
/// 3. STATENOTIFIERPROVIDER
///    - Complex state
///    - Business logic
///    - Validation
///    - Multiple operations
/// 
/// 4. FUTUREPROVIDER
///    - Async data (API calls)
///    - One-time fetch
///    - Cached result
/// 
/// 5. STREAMPROVIDER
///    - Realtime data
///    - WebSocket/Firebase
///    - Continuous updates
/// 
/// 6. FAMILY
///    - Need parameters
///    - Different data per param
/// 
/// 7. AUTODISPOSE
///    - Screen-specific data
///    - Temporary data
///    - Memory optimization
