import 'package:dartz/dartz.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:movita/core/Http_request_handling/Dio/API/Endpoints.dart';
import 'package:movita/core/http_request_handling/Dio/API/ApiKeys.dart';
import 'package:movita/core/http_request_handling/Dio/API/api_consumer.dart';
import 'package:movita/core/storage/cache_service.dart';
import 'package:movita/core/storage/flutter_secure_storage.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/session_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/token_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';
import 'package:movita/domain/repositories/TMDB_auth_repository.dart';

class TMDBAuthRepositoryImpl implements TMDBAuthRepository {
  final APIConsumer api;
  final secureStorage = SecureStorage(
    FlutterSecureStorage(),
    'tmdb_session_id_key',
  );
  final cacheService = CacheService();

  TMDBAuthRepositoryImpl({required this.api});

  @override
  Future<Either<String, TokenResponse>> getTMDBToken() async {
    try {
      final response = await api.get(Endpoints.get_token);
      final tokenResponse = TokenResponse.fromJson(response);
      return Right(tokenResponse);
    } catch (e) {
      return Left("Error getting TMDB token: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, SessionResponse>> createTMDBSession(
    String requestToken,
  ) async {
    try {
      final response = await api.post(
        Endpoints.create_session,
        data: {"request_token": requestToken},
      );
      final sessionResponse = SessionResponse.fromJson(response);

      // Automatically save session ID securely after successful creation
      if (sessionResponse.success == true &&
          sessionResponse.sessionId != null) {
        await secureStorage.saveSessionId(sessionResponse.sessionId!);
      }

      return Right(sessionResponse);
    } catch (e) {
      return Left("Error creating TMDB session: ${e.toString()}");
    }
  }

  @override
  Future<void> signOutTMDB() async {
    // Clear secure session ID
    await secureStorage.deleteSessionId();
    // Clear cached user data
    await cacheService.clearTMDBUser();
  }

  @override
  Future<Either<String, TmdbUser>> getCurrentTMDBUser() async {
    try {
      // Check if session exists
      final sessionId = await secureStorage.getSessionId();
      if (sessionId == null) {
        // No session - check if we have cached user for offline access
        final tmdbUser = await cacheService.getCachedTMDBUser();
        if (tmdbUser != null) {
          return Right(tmdbUser);
        }
        return Left("No TMDB session ID found. User not signed in.");
      }

      // Fetch fresh data from TMDB API
      final response = await api.get(
        Endpoints.accountDetails,
        queryParameters: {ApiKeys.session_id: sessionId},
      );
      final tmdbUser = TmdbUser.fromJson(response);

      // Cache the user data for offline access and faster startup
      // This allows showing user name immediately on next app launch
      await cacheService.saveTMDBUser(tmdbUser);

      return Right(tmdbUser);
    } catch (e) {
      // If API call fails (no internet), try returning cached user
      // This provides offline support
      final tmdbUser = await cacheService.getCachedTMDBUser();
      if (tmdbUser != null) {
        return Right(tmdbUser); // Return cached user (offline mode)
      }
      return Left("Error getting current TMDB user: ${e.toString()}");
    }
  }
}
