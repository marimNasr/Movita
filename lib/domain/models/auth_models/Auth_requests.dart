abstract class AuthRequest {
  // ============================================================================
  // FIELDS
  // ============================================================================

  /// The user's email address
  ///
  /// VALIDATION RULES:
  /// - Required field
  /// - Must be valid email format (xxx@xxx.xxx)
  /// - Must be unique (checked by backend)
  final String email;

  /// The user's password
  ///
  /// VALIDATION RULES:
  /// - Required field
  /// - Minimum length: 8 characters
  /// - Should contain: uppercase, lowercase, number, special char
  ///
  /// SECURITY NOTE: Never log or store passwords in plain text!
  final String password;

  // ============================================================================

  // CONSTRUCTOR
  // ============================================================================
  const AuthRequest({required this.email, required this.password});

  // ============================================================================
  // JSON SERIALIZATION
  // ============================================================================

  /// Converts this request to JSON for API call
  ///
  /// USAGE:
  /// ```dart
  /// final json = request.toJson();
  /// final response = await http.post(
  ///   '/auth/signup',
  ///   body: jsonEncode(json),
  /// );
  /// ```
  ///
  /// Expected JSON format:
  /// ```json
  /// {
  ///   "email": "john@example.com",
  ///   "password": "SecurePass123"
  /// }
  /// ```
  Map<String, dynamic> toJson();

  /// Creates a AuthRequest from JSON
  ///
  /// This is rarely needed for request objects, but included for completeness.
  factory AuthRequest.fromJson(Map<String, dynamic> json) {
    throw UnimplementedError(
      'fromJson must be implemented in subclasses of AuthRequest',
    );
  }

  // ============================================================================
  // COPY WITH
  // ============================================================================

  /// Creates a copy with modified fields
  ///
  /// USAGE:
  /// ```dart
  /// final updatedRequest = originalRequest.copyWith(
  ///   email: 'newemail@example.com',
  /// );
  /// ```
  AuthRequest copyWith({String? email, String? password});
}
