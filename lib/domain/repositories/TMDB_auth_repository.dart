import 'package:dartz/dartz.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/session_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/token_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';

abstract class TMDBAuthRepository {
  // ============================================================================
  // TMDB AUTHENTICATION
  // ============================================================================

  /// Gets a new TMDB request token
  Future<Either<String, TokenResponse>> getTMDBToken();

  /// Creates TMDB session with approved request token
  Future<Either<String, SessionResponse>> createTMDBSession(
    String requestToken,
  );

  // sign out by deleting stored session ID
  Future<void> signOutTMDB();

  // get current user account details
  Future<Either<String, TmdbUser>> getCurrentTMDBUser();
}
