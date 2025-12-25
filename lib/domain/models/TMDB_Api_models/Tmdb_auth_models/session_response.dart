import 'package:movita/core/http_request_handling/Dio/API/ApiKeys.dart';

class SessionResponse {
  final bool? success;
  final String? _sessionId;
  SessionResponse({this.success, String? sessionId}) : _sessionId = sessionId;

  factory SessionResponse.fromJson(Map<String, dynamic> json) {
    return SessionResponse(
      success: json[ApiKeys.success],
      sessionId: json[ApiKeys.session_id],
    );
  }
  String? get sessionId => _sessionId;
}
