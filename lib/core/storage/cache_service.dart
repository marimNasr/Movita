// ============================================================================
// CACHE SERVICE - LOCAL STORAGE FOR APP DATA
// ============================================================================
// This service provides a centralized way to cache important data locally
// using SharedPreferences. It follows the Repository pattern and supports
// the entire authentication flow and other cacheable data.
//
// ARCHITECTURE PLACEMENT:
// Located in core/storage/ because:
// - It's infrastructure/utility code (not domain or presentation)
// - Can be used by multiple repositories
// - Separates caching logic from business logic
//
// WHY USE THIS SERVICE?
// 1. OFFLINE SUPPORT: Users can see cached data without network
// 2. PERFORMANCE: Faster app startup by loading cached data
// 3. USER EXPERIENCE: Remember login state, preferences, etc.
// 4. REDUCED API CALLS: Less network usage and server load
//
// WHAT SHOULD BE CACHED?
// ✅ Login state (user logged in or not)
// ✅ User profile data (name, email, preferences)
// ✅ Auth tokens (for automatic re-authentication)
// ✅ App settings (theme, language, etc.)
// ✅ Last sync timestamps
// ❌ Sensitive passwords (use FlutterSecureStorage instead)
// ❌ Large binary data (use file system instead)
// ============================================================================

import 'dart:convert';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:movita/domain/models/auth_models/user.dart';

/// Service for caching application data locally using SharedPreferences
///
/// This class provides type-safe methods for storing and retrieving
/// various types of cached data. All keys are defined as constants
/// to prevent typos and make refactoring easier.
///
/// USAGE PATTERN:
/// ```dart
/// final cacheService = CacheService();
/// await cacheService.init(); // Initialize once at app startup
///
/// // Save login state
/// await cacheService.saveLoginState(isLoggedIn: true);
///
/// // Check if user is logged in
/// final isLoggedIn = await cacheService.isLoggedIn();
/// ```
class CacheService {
  // ============================================================================
  // SINGLETON PATTERN
  // ============================================================================
  // We use singleton here (instead of Riverpod provider) because SharedPreferences
  // itself is essentially a singleton, and this service is a thin wrapper.
  // However, this can still be provided via Riverpod for better dependency injection.

  static CacheService? _instance;
  SharedPreferences? _prefs;

  /// Private constructor for singleton pattern
  CacheService._();

  /// Factory constructor to return singleton instance
  factory CacheService() {
    _instance ??= CacheService._();
    return _instance!;
  }

  // ============================================================================
  // CACHE KEYS - CENTRALIZED KEY MANAGEMENT
  // ============================================================================
  // All cache keys are defined here as constants. This approach:
  // - Prevents typos
  // - Makes refactoring easier (change in one place)
  // - Self-documenting (clear what data is being cached)
  // - Type-safe (compile-time checks)

  // Auth-related keys
  static const String _keyIsLoggedIn = 'is_logged_in';
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserName = 'user_name';
  static const String _keyIsEmailVerified = 'is_email_verified';
  static const String _keyUserJson = 'user_json'; // Store entire user object
  static const String _keyAuthToken = 'auth_token'; // For API authentication
  static const String _keyLastLoginTimestamp = 'last_login_timestamp';

  // App settings keys
  static const String _keyThemeMode = 'theme_mode'; // 'light', 'dark', 'system'
  static const String _keyLanguage = 'language'; // 'en', 'ar', etc.
  static const String _keyOnboardingCompleted = 'onboarding_completed';

  // NOTE: TMDB session data is stored in FlutterSecureStorage (encrypted)
  // because session IDs are sensitive credentials.
  // See: lib/core/storage/flutter_secure_storage.dart
  // See: lib/data/repositories/TMDB_auth_repository_impl.dart

  // TMDB user data keys (non-sensitive profile information)
  static const String _keyTMDBUserId = 'tmdb_user_id';
  static const String _keyTMDBUsername = 'tmdb_username';
  static const String _keyTMDBName = 'tmdb_name';
  static const String _keyTMDBUserJson =
      'tmdb_user_json'; // Store entire TMDB user object

  // Cache metadata keys
  static const String _keyLastSyncTimestamp = 'last_sync_timestamp';
  static const String _keyCacheVersion = 'cache_version'; // For cache migration

  // TMDB movies and shows lists keys
  static const String _keyTMDBMoviesList = 'tmdb_movies_list';
  static const String _keyTMDBShowsList = 'tmdb_shows_list';

  // ============================================================================
  // INITIALIZATION
  // ============================================================================

  /// Initializes the cache service by getting SharedPreferences instance
  ///
  /// IMPORTANT: Call this method once at app startup (in main.dart) before
  /// using any other cache methods.
  ///
  /// Example in main.dart:
  /// ```dart
  /// void main() async {
  ///   WidgetsFlutterBinding.ensureInitialized();
  ///   await CacheService().init();
  ///   runApp(MyApp());
  /// }
  /// ```
  ///
  /// THROWS: Exception if SharedPreferences initialization fails
  Future<void> init() async {
    try {
      _prefs = await SharedPreferences.getInstance();
    } catch (e) {
      throw Exception('Failed to initialize cache service: $e');
    }
  }

  /// Ensures SharedPreferences is initialized before use
  ///
  /// This is a safety check called by all public methods.
  /// If you forget to call init(), you'll get a clear error message.
  void _ensureInitialized() {
    if (_prefs == null) {
      throw Exception(
        'CacheService not initialized. Call CacheService().init() first.',
      );
    }
  }

  // ============================================================================
  // USER AUTHENTICATION CACHING
  // ============================================================================

  /// Saves the complete login state when user successfully authenticates
  ///
  /// This is typically called after successful sign-in or sign-up.
  /// It stores all essential user information for quick app startup.
  ///
  /// PARAMETERS:
  /// - user: The authenticated user object
  /// - authToken: Optional authentication token for API calls
  ///
  /// USAGE:
  /// ```dart
  /// // In AuthRepository after successful login
  /// await cacheService.saveLoginState(
  ///   user: user,
  ///   authToken: response.token,
  /// );
  /// ```
  Future<void> saveLoginState({required User user, String? authToken}) async {
    _ensureInitialized();

    try {
      // Save login flag
      await _prefs!.setBool(_keyIsLoggedIn, true);

      // Save individual user fields (for quick access without parsing JSON)
      await _prefs!.setString(_keyUserId, user.id);
      await _prefs!.setString(_keyUserEmail, user.email);
      await _prefs!.setString(_keyUserName, user.name);
      await _prefs!.setBool(_keyIsEmailVerified, user.isEmailVerified);

      // Save complete user object as JSON (for full user reconstruction)
      final userJson = jsonEncode(user.toJson());
      await _prefs!.setString(_keyUserJson, userJson);

      // Save auth token if provided
      if (authToken != null) {
        await _prefs!.setString(_keyAuthToken, authToken);
      }

      // Save last login timestamp
      await _prefs!.setInt(
        _keyLastLoginTimestamp,
        DateTime.now().millisecondsSinceEpoch,
      );
    } catch (e) {
      throw Exception('Failed to save login state: $e');
    }
  }

  /// Checks if user is currently logged in based on cached data
  ///
  /// This is the first check on app startup to determine which screen
  /// to show (login screen vs home screen).
  ///
  /// RETURNS: true if user was previously logged in, false otherwise
  ///
  /// USAGE:
  /// ```dart
  /// // In SplashScreen or main app initialization
  /// final isLoggedIn = await cacheService.isLoggedIn();
  /// if (isLoggedIn) {
  ///   navigateToHome();
  /// } else {
  ///   navigateToLogin();
  /// }
  /// ```
  Future<bool> isLoggedIn() async {
    _ensureInitialized();
    // User is logged in if either Firebase user OR TMDB user is cached
    final hasFirebaseUser = _prefs!.getBool(_keyIsLoggedIn) ?? false;
    final hasTMDBUser = _prefs!.getString(_keyTMDBUserJson) != null;
    return hasFirebaseUser || hasTMDBUser;
  }

  /// Retrieves the cached user object
  ///
  /// Returns null if no user is cached or if cache is corrupted.
  /// This is useful for showing user data immediately on app startup.
  ///
  /// RETURNS: User object if cached, null otherwise
  ///
  /// USAGE:
  /// ```dart
  /// final cachedUser = await cacheService.getCachedUser();
  /// if (cachedUser != null) {
  ///   // Show user profile with cached data
  ///   // Optionally fetch fresh data in background
  /// }
  /// ```
  Future<User?> getCachedUser() async {
    _ensureInitialized();

    try {
      final userJson = _prefs!.getString(_keyUserJson);
      if (userJson == null) return null;

      final userMap = jsonDecode(userJson) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } catch (e) {
      // If JSON parsing fails, return null
      // This can happen if User model structure changed
      return null;
    }
  }

  /// Gets the cached authentication token
  ///
  /// This token can be used for API authentication without requiring
  /// the user to log in again.
  ///
  /// RETURNS: Auth token if available, null otherwise
  ///
  /// SECURITY NOTE: For sensitive tokens, consider using FlutterSecureStorage
  /// instead of SharedPreferences.
  Future<String?> getAuthToken() async {
    _ensureInitialized();
    return _prefs!.getString(_keyAuthToken);
  }

  /// Gets the user ID from cache (faster than parsing full user object)
  ///
  /// Useful when you only need the user ID without full user details.
  Future<String?> getUserId() async {
    _ensureInitialized();
    return _prefs!.getString(_keyUserId);
  }

  /// Gets the user email from cache
  Future<String?> getUserEmail() async {
    _ensureInitialized();
    return _prefs!.getString(_keyUserEmail);
  }

  /// Gets the user name from cache
  Future<String?> getUserName() async {
    _ensureInitialized();
    return _prefs!.getString(_keyUserName);
  }

  /// Checks if user's email is verified from cache
  Future<bool> isEmailVerified() async {
    _ensureInitialized();
    return _prefs!.getBool(_keyIsEmailVerified) ?? false;
  }

  /// Gets the timestamp of last login
  ///
  /// Useful for:
  /// - Showing "last active" time
  /// - Forcing re-authentication after certain period
  /// - Analytics and usage patterns
  Future<DateTime?> getLastLoginTime() async {
    _ensureInitialized();
    final timestamp = _prefs!.getInt(_keyLastLoginTimestamp);
    if (timestamp == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  /// Clears all login-related data when user logs out
  ///
  /// This should be called when user explicitly logs out.
  /// It removes all cached user data but preserves app settings.
  ///
  /// USAGE:
  /// ```dart
  /// // In AuthRepository signOut method
  /// await cacheService.clearLoginState();
  /// ```
  Future<void> clearLoginState() async {
    _ensureInitialized();

    try {
      // Remove all auth-related keys
      await _prefs!.remove(_keyIsLoggedIn);
      await _prefs!.remove(_keyUserId);
      await _prefs!.remove(_keyUserEmail);
      await _prefs!.remove(_keyUserName);
      await _prefs!.remove(_keyIsEmailVerified);
      await _prefs!.remove(_keyUserJson);
      await _prefs!.remove(_keyAuthToken);
      await _prefs!.remove(_keyLastLoginTimestamp);

      // Remove TMDB user cache (non-sensitive data)
      await clearTMDBUser();

      // Note: TMDB session ID is stored in FlutterSecureStorage separately
      // and is cleared by TMDB repository's signOutTMDB() method
    } catch (e) {
      throw Exception('Failed to clear login state: $e');
    }
  }

  // ============================================================================
  // TMDB (The Movie Database) USER CACHING
  // ============================================================================
  // SECURITY NOTE:
  // - TMDB session IDs are stored in FlutterSecureStorage (encrypted)
  // - TMDB user profile data is stored here (non-sensitive, public info)
  //
  // WHY CACHE TMDB USER?
  // 1. Show username in UI immediately ("Welcome, MovieFan!")
  // 2. Offline support - app works without network
  // 3. Reduced API calls - only sync when needed
  // 4. Better UX - instant personalization

  /// Saves TMDB user data to cache after successful authentication
  ///
  /// This caches non-sensitive user profile information for:
  /// - Instant UI personalization ("Welcome, MovieFan!")
  /// - Offline support
  /// - Reduced API calls
  ///
  /// PARAMETERS:
  /// - user: TmdbUser object from TMDB API
  ///
  /// USAGE:
  /// ```dart
  /// // After fetching from TMDB API
  /// await cacheService.saveTMDBUser(tmdbUser);
  /// ```
  Future<void> saveTMDBUser(dynamic tmdbUser) async {
    _ensureInitialized();

    try {
      // Save individual fields for quick access
      await _prefs!.setInt(_keyTMDBUserId, tmdbUser.accountId);
      await _prefs!.setString(_keyTMDBUsername, tmdbUser.username);
      await _prefs!.setString(_keyTMDBName, tmdbUser.name);

      // Save complete user object as JSON
      final userJson = jsonEncode(tmdbUser.toJson());
      await _prefs!.setString(_keyTMDBUserJson, userJson);
    } catch (e) {
      throw Exception('Failed to save TMDB user: $e');
    }
  }

  /// Retrieves cached TMDB user object
  ///
  /// Returns null if no TMDB user is cached or if cache is corrupted.
  /// Use this to show TMDB user data immediately on app startup.
  ///
  /// RETURNS: TmdbUser JSON map if cached, null otherwise
  ///
  /// USAGE:
  /// ```dart
  /// final tmdbUserJson = await cacheService.getCachedTMDBUser();
  /// if (tmdbUserJson != null) {
  ///   final tmdbUser = TmdbUser.fromJson(tmdbUserJson);
  ///   showGreeting(tmdbUser.name); // Instant display!
  /// }
  /// ```
  Future<TmdbUser?> getCachedTMDBUser() async {
    _ensureInitialized();

    try {
      final userJson = _prefs!.getString(_keyTMDBUserJson);
      if (userJson == null) return null;

      return TmdbUser.fromJson(jsonDecode(userJson) as Map<String, dynamic>);
    } catch (e) {
      // If JSON parsing fails, return null
      return null;
    }
  }

  /// Gets the TMDB user ID from cache (fast access)
  Future<int?> getTMDBUserId() async {
    _ensureInitialized();
    return _prefs!.getInt(_keyTMDBUserId);
  }

  /// Gets the TMDB username from cache
  Future<String?> getTMDBUsername() async {
    _ensureInitialized();
    return _prefs!.getString(_keyTMDBUsername);
  }

  /// Gets the TMDB user's display name from cache
  Future<String?> getTMDBName() async {
    _ensureInitialized();
    return _prefs!.getString(_keyTMDBName);
  }

  /// Checks if TMDB user data is cached
  ///
  /// RETURNS: true if TMDB user is cached, false otherwise
  Future<bool> hasTMDBUser() async {
    _ensureInitialized();
    return _prefs!.getString(_keyTMDBUserJson) != null;
  }

  /// Clears TMDB user cache (called on logout)
  ///
  /// Note: This only clears cached user data.
  /// TMDB session ID is stored in FlutterSecureStorage
  /// and must be cleared separately via signOutTMDB()
  Future<void> clearTMDBUser() async {
    _ensureInitialized();
    await _prefs!.remove(_keyTMDBUserId);
    await _prefs!.remove(_keyTMDBUsername);
    await _prefs!.remove(_keyTMDBName);
    await _prefs!.remove(_keyTMDBUserJson);
  }

  // ============================================================================
  // APP SETTINGS CACHING
  // ============================================================================

  /// Saves user's preferred theme mode
  ///
  /// PARAMETERS:
  /// - themeMode: 'light', 'dark', or 'system'
  Future<void> saveThemeMode(String themeMode) async {
    _ensureInitialized();
    await _prefs!.setString(_keyThemeMode, themeMode);
  }

  /// Gets user's preferred theme mode
  ///
  /// RETURNS: 'light', 'dark', 'system', or null if not set
  Future<String?> getThemeMode() async {
    _ensureInitialized();
    return _prefs!.getString(_keyThemeMode);
  }

  /// Saves user's preferred language
  ///
  /// PARAMETERS:
  /// - languageCode: Language code like 'en', 'ar', 'es', etc.
  Future<void> saveLanguage(String languageCode) async {
    _ensureInitialized();
    await _prefs!.setString(_keyLanguage, languageCode);
  }

  /// Gets user's preferred language
  Future<String?> getLanguage() async {
    _ensureInitialized();
    return _prefs!.getString(_keyLanguage);
  }

  /// Marks onboarding as completed
  ///
  /// Use this to skip onboarding screens on subsequent app launches.
  Future<void> setOnboardingCompleted(bool completed) async {
    _ensureInitialized();
    await _prefs!.setBool(_keyOnboardingCompleted, completed);
  }

  /// Checks if user has completed onboarding
  Future<bool> hasCompletedOnboarding() async {
    _ensureInitialized();
    return _prefs!.getBool(_keyOnboardingCompleted) ?? false;
  }

  // ============================================================================
  // CACHE METADATA & MAINTENANCE
  // ============================================================================

  /// Saves the last sync timestamp
  ///
  /// Useful for implementing sync strategies like:
  /// - Only sync if last sync was more than 1 hour ago
  /// - Show "last synced X minutes ago" message
  Future<void> saveLastSyncTime() async {
    _ensureInitialized();
    await _prefs!.setInt(
      _keyLastSyncTimestamp,
      DateTime.now().millisecondsSinceEpoch,
    );
  }

  /// Gets the last sync timestamp
  Future<DateTime?> getLastSyncTime() async {
    _ensureInitialized();
    final timestamp = _prefs!.getInt(_keyLastSyncTimestamp);
    if (timestamp == null) return null;
    return DateTime.fromMillisecondsSinceEpoch(timestamp);
  }

  /// Saves cache version for migration purposes
  ///
  /// When you change your data structure, increment this version
  /// and implement migration logic.
  Future<void> setCacheVersion(int version) async {
    _ensureInitialized();
    await _prefs!.setInt(_keyCacheVersion, version);
  }

  /// Gets current cache version
  Future<int> getCacheVersion() async {
    _ensureInitialized();
    return _prefs!.getInt(_keyCacheVersion) ?? 1;
  }

  // ============================================================================
  // UTILITY METHODS
  // ============================================================================

  /// Clears ALL cached data (use with caution!)
  ///
  /// This is useful for:
  /// - "Clear app data" feature
  /// - Testing and debugging
  /// - Forcing fresh start
  ///
  /// WARNING: This removes everything including app settings
  Future<void> clearAllCache() async {
    _ensureInitialized();
    await _prefs!.clear();
  }

  /// Checks if cache contains a specific key
  ///
  /// Useful for debugging or conditional logic
  Future<bool> containsKey(String key) async {
    _ensureInitialized();
    return _prefs!.containsKey(key);
  }

  /// Gets all stored keys (for debugging)
  ///
  /// WARNING: Use only for debugging, not in production code
  Set<String> getAllKeys() {
    _ensureInitialized();
    return _prefs!.getKeys();
  }

  //===========================================================================
  // TMDB (The Movie Database) MOVIES AND SHOWS LISTS CACHING
  //===========================================================================
  /// Saves TMDB movies list to cache
  Future<void> saveTMDBMoviesList(List<dynamic> moviesList) async {
    _ensureInitialized();

    try {
      final moviesJson = jsonEncode(moviesList);
      await _prefs!.setString(_keyTMDBMoviesList, moviesJson);
    } catch (e) {
      throw Exception('Failed to save TMDB movies list: $e');
    }
  }

  /// Saves TMDB shows list to cache
  Future<void> saveTMDBShowsList(List<dynamic> showsList) async {
    _ensureInitialized();

    try {
      final showsJson = jsonEncode(showsList);
      await _prefs!.setString(_keyTMDBShowsList, showsJson);
    } catch (e) {
      throw Exception('Failed to save TMDB shows list: $e');
    }
  }

  /// Retrieves cached TMDB movies list
  Future<List<dynamic>?> getCachedTMDBMoviesList() async {
    _ensureInitialized();

    try {
      final moviesJson = _prefs!.getString(_keyTMDBMoviesList);
      if (moviesJson == null) return null;

      return jsonDecode(moviesJson) as List<dynamic>;
    } catch (e) {
      // If JSON parsing fails, return null
      return null;
    }
  }

  /// Retrieves cached TMDB shows list
  Future<List<dynamic>?> getCachedTMDBShowsList() async {
    _ensureInitialized();

    try {
      final showsJson = _prefs!.getString(_keyTMDBShowsList);
      if (showsJson == null) return null;

      return jsonDecode(showsJson) as List<dynamic>;
    } catch (e) {
      // If JSON parsing fails, return null
      return null;
    }
  }

  //clear cached TMDB movies and shows lists
  Future<void> clearTMDBMediaLists() async {
    _ensureInitialized();
    await _prefs!.remove(_keyTMDBMoviesList);
    await _prefs!.remove(_keyTMDBShowsList);
  }
}
