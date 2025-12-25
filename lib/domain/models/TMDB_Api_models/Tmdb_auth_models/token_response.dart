import 'package:movita/core/http_request_handling/Dio/API/ApiKeys.dart';

class TokenResponse {
  final String? success;
  final String? expiresAt;
  final String? requestToken;
  TokenResponse({this.success, this.expiresAt, this.requestToken});
  factory TokenResponse.fromJson(Map<String, dynamic> json) {
    return TokenResponse(
      success: json[ApiKeys.success].toString(),
      expiresAt: json[ApiKeys.expires_at],
      requestToken: json[ApiKeys.request_token],
    );
  }
}
