// ============================================================================
// SIGN UP REQUEST MODEL
// ============================================================================
// This file defines the SignUpRequest class used when creating a new user account.
//
// WHY A SEPARATE REQUEST MODEL?
// - Separates API request data from domain models
// - Includes only the data needed for sign-up (not all user fields)
// - Makes validation easier
// - Clear contract with the backend API
// ============================================================================

import 'package:movita/domain/models/auth_models/Auth_requests.dart';

/// Represents the data needed to create a new user account
///
/// This is a Data Transfer Object (DTO) used specifically for the sign-up API call.
///
/// EXAMPLE USAGE:
/// ```dart
/// final request = SignUpRequest(
///   name: 'John Doe',
///   email: 'john@example.com',
///   password: 'SecurePass123',
/// );
///
/// final user = await authRepository.signUp(request);
/// ```
class SignUpRequest extends AuthRequest {
  // ============================================================================
  // PROPERTIES
  // ============================================================================

  /// The user's full name
  ///
  /// VALIDATION RULES (typically enforced in UI or repository):
  /// - Required field
  /// - Minimum length: 2 characters
  /// - Maximum length: 100 characters
  final String name;

  // ============================================================================
  // CONSTRUCTOR
  // ============================================================================

  /// Creates a new SignUpRequest
  ///
  /// All fields are required as they're essential for creating an account.
  const SignUpRequest({
    required this.name,
    required super.email,
    required super.password,
  });

  // ============================================================================
  // VALIDATION
  // ============================================================================

  /// Validates the sign-up request data
  ///
  /// Returns null if valid, otherwise returns error message.
  ///
  /// USAGE:
  /// ```dart
  /// final request = SignUpRequest(...);
  /// final error = request.validate();
  ///
  /// if (error != null) {
  ///   showError(error);
  ///   return;
  /// }
  /// ```
  ///
  /// This is a simple validation. In production, you might want to use
  /// a package like `formz` or `dartz` for more sophisticated validation.
  // String? validate() {
  //   // Validate name

  //   // Validate email
  //   if (email.trim().isEmpty) {
  //     return 'Email is required';
  //   }
  //   // Simple email regex - in production, use a more robust validation
  //   final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  //   if (!emailRegex.hasMatch(email.trim())) {
  //     return 'Please enter a valid email address';
  //   }

  //   // Validate password
  //   if (password.isEmpty) {
  //     return 'Password is required';
  //   }
  //   if (password.length < 8) {
  //     return 'Password must be at least 8 characters';
  //   }

  //   // Optional: Check for password strength
  //   final hasUppercase = password.contains(RegExp(r'[A-Z]'));
  //   final hasLowercase = password.contains(RegExp(r'[a-z]'));
  //   final hasDigit = password.contains(RegExp(r'[0-9]'));

  //   if (!hasUppercase || !hasLowercase || !hasDigit) {
  //     return 'Password must contain uppercase, lowercase, and number';
  //   }

  //   // All validations passed
  //   return null;
  // }

  /// Quick check if the request is valid
  ///
  /// USAGE:
  /// ```dart
  /// if (request.isValid) {
  ///   // Proceed with sign-up
  /// }
  /// ```
  // bool get isValid => validate() == null;

  @override
  Map<String, dynamic> toJson() {
    return {
      'name': name.trim(),
      'email': email.trim().toLowerCase(), // Email should be lowercase
      'password': password, // Don't modify password
    };
  }

  @override
  factory SignUpRequest.fromJson(Map<String, dynamic> json) {
    return SignUpRequest(
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
    );
  }

  @override
  SignUpRequest copyWith({String? name, String? email, String? password}) {
    return SignUpRequest(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  // ============================================================================
  // EQUALITY AND HASH CODE
  // ============================================================================

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SignUpRequest &&
        other.name == name &&
        other.email == email &&
        other.password == password;
  }

  @override
  int get hashCode {
    return Object.hash(name, email, password);
  }

  // ============================================================================
  // STRING REPRESENTATION
  // ============================================================================

  /// Returns string representation (without password for security!)
  ///
  /// SECURITY: Never include the password in toString or logs!
  @override
  String toString() {
    return 'SignUpRequest(name: $name, email: $email, password: [HIDDEN])';
  }
}
