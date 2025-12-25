import 'package:movita/domain/models/auth_models/Auth_requests.dart';

class SignInRequest extends AuthRequest {
  SignInRequest({required super.email, required super.password});

  @override
  Map<String, dynamic> toJson() {
    return {
      'email': email.trim().toLowerCase(), // Email should be lowercase
      'password': password, // Don't modify password
    };
  }

  @override
  factory SignInRequest.fromJson(Map<String, dynamic> json) {
    return SignInRequest(
      email: json['email'] as String,
      password: json["password"] as String,
    );
  }

  @override
  AuthRequest copyWith({String? email, String? password}) {
    return SignInRequest(
      email: email ?? this.email,
      password: password ?? this.password,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is SignInRequest &&
        other.email == email &&
        other.password == password;
  }

  @override
  int get hashCode {
    return Object.hash(email, password);
  }

  @override
  String toString() {
    return 'SignInRequest(email: $email, password: [HIDDEN])';
  }
}
