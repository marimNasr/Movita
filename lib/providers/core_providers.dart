// ============================================================================
// CORE PROVIDERS
// ============================================================================
// This file contains core providers used throughout the application.
// Includes Dio, Firebase, and cache service providers.
// ============================================================================

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/http_request_handling/Dio/API/dioConsumer.dart';
import 'package:movita/core/storage/cache_service.dart';

// ============================================================================
// DIO PROVIDER
// ============================================================================
final dioProvider = Provider<Dio>((ref) {
  final dio = Dio();
  return dio;
});

// ============================================================================
// API CONSUMER PROVIDER
// ============================================================================
final apiConsumerProvider = Provider<DioConsumer>((ref) {
  final dio = ref.watch(dioProvider);
  return DioConsumer(dio: dio);
});

// ============================================================================
// CACHE SERVICE PROVIDER
// ============================================================================
final cacheServiceProvider = Provider<CacheService>((ref) {
  final cacheService = CacheService();
  cacheService.init();
  return cacheService;
});
