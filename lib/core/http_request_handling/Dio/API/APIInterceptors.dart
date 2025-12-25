// ============================================================================
// API INTERCEPTORS
// ============================================================================
// This file contains Dio interceptors for API requests.
// Adds authentication headers and handles common request/response logic.
// ============================================================================

import 'package:dio/dio.dart';
import 'package:movita/core/http_request_handling/Dio/API/ApiKeys.dart';

class ApiInterceptors extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add API key to all requests
    options.queryParameters['api_key'] = ApiKeys.apiKey;
    // Add session ID if available
    if (ApiKeys.session_id != null && ApiKeys.session_id!.isNotEmpty) {
      options.queryParameters['session_id'] = ApiKeys.session_id;
    }

    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    // Handle successful responses
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Handle errors globally
    super.onError(err, handler);
  }
}
