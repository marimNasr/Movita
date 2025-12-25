// ============================================================================
// USER MODEL
// ============================================================================
// This file defines the User model which represents a user in the application.
// It uses manual implementation for immutability and copyWith.
//
// WHY IMMUTABILITY?
// - Immutable objects are easier to reason about
// - They prevent accidental state mutations
// - They work well with Riverpod's state management
// - They're easier to test and debug
// ============================================================================

/// Represents a user in the Movita application
///
/// This is an immutable data class that contains all user information.
/// Any modification creates a new instance rather than mutating the existing one.
class User {
  // ============================================================================
  // PROPERTIES
  // ============================================================================

  /// Unique identifier for the user (from backend/Firebase)
  final String id;

  /// User's full name
  final String name;

  /// User's email address (used for authentication)
  final String email;

  /// URL to user's profile picture (optional)
  // final String? photoUrl;

  /// Timestamp when the user account was created
  final DateTime createdAt;

  /// Timestamp when the user last logged in (optional)
  final DateTime? lastLoginAt;

  /// Whether the user's email has been verified
  final bool isEmailVerified;

  /// User's preferred theme (light/dark)
  // final String? preferredTheme;

  // ============================================================================
  // CONSTRUCTOR
  // ============================================================================

  /// Creates a new User instance
  ///
  /// All fields except optional ones are required to ensure data integrity.
  const User({
    required this.id,
    required this.name,
    required this.email,
    // this.photoUrl,
    required this.createdAt,
    this.lastLoginAt,
    this.isEmailVerified = false,
    // this.preferredTheme,
  });

  // ============================================================================
  // COPY WITH METHOD
  // ============================================================================

  /// Creates a copy of this User with the given fields replaced with new values.
  ///
  /// This is essential for immutable updates in Riverpod. Instead of modifying
  /// the user object, we create a new one with updated values.
  ///
  /// Example:
  /// ```dart
  /// final updatedUser = currentUser.copyWith(name: 'New Name');
  /// ```
  User copyWith({
    String? id,
    String? name,
    String? email,
    // String? photoUrl,
    DateTime? createdAt,
    DateTime? lastLoginAt,
    bool? isEmailVerified,
    // String? preferredTheme,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      // photoUrl: photoUrl ?? this.photoUrl,
      createdAt: createdAt ?? this.createdAt,
      lastLoginAt: lastLoginAt ?? this.lastLoginAt,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      // preferredTheme: preferredTheme ?? this.preferredTheme,
    );
  }

  // ============================================================================
  // JSON SERIALIZATION
  // ============================================================================

  /// Creates a User instance from a JSON map
  ///
  /// This is used when receiving user data from an API or database.
  ///
  /// Example JSON:
  /// ```json
  /// {
  ///   "id": "123",
  ///   "name": "John Doe",
  ///   "email": "john@example.com",
  ///   "created_at": "2024-01-01T00:00:00Z"
  /// }
  /// ```
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      // photoUrl: json['photo_url'] as String?,
      createdAt: DateTime.parse(json['created_at'] as String),
      lastLoginAt: json['last_login_at'] != null
          ? DateTime.parse(json['last_login_at'] as String)
          : null,
      isEmailVerified: json['is_email_verified'] as bool? ?? false,
      // preferredTheme: json['preferred_theme'] as String?,
    );
  }

  /// Converts this User instance to a JSON map
  ///
  /// This is used when sending user data to an API or saving to database.
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      // 'photo_url': photoUrl,
      'created_at': createdAt.toIso8601String(),
      'last_login_at': lastLoginAt?.toIso8601String(),
      'is_email_verified': isEmailVerified,
      // 'preferred_theme': preferredTheme,
    };
  }

  // ============================================================================
  // EQUALITY AND HASH CODE
  // ============================================================================

  /// Two users are equal if they have the same id
  ///
  /// This is important for Riverpod to detect when state has actually changed.
  /// Without proper equality, widgets might rebuild unnecessarily.
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is User &&
        other.id == id &&
        other.name == name &&
        other.email == email &&
        // other.photoUrl == photoUrl &&
        other.createdAt == createdAt &&
        other.lastLoginAt == lastLoginAt &&
        other.isEmailVerified == isEmailVerified;
    // other.preferredTheme == preferredTheme;
  }

  /// Hash code based on all properties
  ///
  /// Must be overridden when overriding == operator
  @override
  int get hashCode {
    return Object.hash(
      id,
      name,
      email,
      // photoUrl,
      createdAt,
      lastLoginAt,
      isEmailVerified,
      // preferredTheme,
    );
  }

  // ============================================================================
  // STRING REPRESENTATION
  // ============================================================================

  /// Returns a string representation of this User
  ///
  /// Useful for debugging and logging
  @override
  String toString() {
    return 'User(id: $id, name: $name, email: $email,'
        'createdAt: $createdAt, lastLoginAt: $lastLoginAt, '
        'isEmailVerified: $isEmailVerified)';
  }
}
