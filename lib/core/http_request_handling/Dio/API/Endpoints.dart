// ============================================================================
// ENDPOINTS
// ============================================================================
// This file contains all API endpoints used in the application.
// TMDB API endpoints for movies, TV shows, and authentication.
// ============================================================================

class Endpoints {
  // ============================================================================
  // BASE URL
  // ============================================================================
  static const String baseUrl = 'https://api.themoviedb.org/3';

  // ============================================================================
  // AUTHENTICATION ENDPOINTS
  // ============================================================================
  static const String get_token = '/authentication/token/new';
  static const String create_session = '/authentication/session/new';
  static const String accountDetails = '/account';

  // ============================================================================
  // MEDIA ENDPOINTS
  // ============================================================================
  static const String movieList = '/movie/popular';
  static const String tvList = '/tv/popular';
  static const String mediaTrailer = '/{type}/{id}/videos';
  static const String mediaCredits = '/{type}/{id}/credits';
  static const String movieDetails = '/movie/{id}';
  static const String tvShowDetails = '/tv/{id}';
  static const String recommendedMedia = '/{type}/{id}/recommendations';
  static const String similarMedia = '/{type}/{id}/similar';
}
