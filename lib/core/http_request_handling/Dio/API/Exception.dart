// ============================================================================
// EXCEPTION HANDLING
// ============================================================================
// This file contains exception handling logic for API requests.
// Converts Dio exceptions into user-friendly error messages.
// ============================================================================

import 'package:dio/dio.dart';

/// Handles Dio exceptions and throws user-friendly error messages
void handelException(DioException e) {
  switch (e.type) {
    case DioExceptionType.connectionTimeout:
      throw Exception(
        'Connection timeout. Please check your internet connection.',
      );
    case DioExceptionType.sendTimeout:
      throw Exception('Send timeout. Please try again.');
    case DioExceptionType.receiveTimeout:
      throw Exception('Receive timeout. Please try again.');
    case DioExceptionType.badCertificate:
      throw Exception('Bad certificate. Please contact support.');
    case DioExceptionType.badResponse:
      _handleBadResponse(e);
      break;
    case DioExceptionType.cancel:
      throw Exception('Request cancelled.');
    case DioExceptionType.connectionError:
      throw Exception(
        'Connection error. Please check your internet connection.',
      );
    case DioExceptionType.unknown:
      throw Exception('Unknown error occurred. Please try again.');
  }
}

/// Handles bad response errors (4xx, 5xx status codes)
void _handleBadResponse(DioException e) {
  final statusCode = e.response?.statusCode;
  final responseData = e.response?.data;

  switch (statusCode) {
    case 400:
      throw Exception('Bad request. Please check your input.');
    case 401:
      throw Exception('Unauthorized. Please check your credentials.');
    case 403:
      throw Exception(
        'Forbidden. You do not have permission to access this resource.',
      );
    case 404:
      throw Exception('Not found. The requested resource was not found.');
    case 409:
      throw Exception(
        'Conflict. The request conflicts with the current state.',
      );
    case 422:
      throw Exception('Unprocessable entity. Please check your input.');
    case 500:
      throw Exception('Internal server error. Please try again later.');
    case 502:
      throw Exception('Bad gateway. Please try again later.');
    case 503:
      throw Exception('Service unavailable. Please try again later.');
    default:
      if (responseData != null &&
          responseData is Map &&
          responseData.containsKey('message')) {
        throw Exception(responseData['message']);
      } else {
        throw Exception('An error occurred. Please try again.');
      }
  }
}
