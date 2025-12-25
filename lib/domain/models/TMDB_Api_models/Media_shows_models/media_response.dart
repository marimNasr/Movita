/// Media Response Model
///
/// Represents a paginated response from TMDB API containing a list of movies.
/// This is an immutable data class generated using Freezed package.
///
/// **TMDB API Response Structure:**
/// When you query TMDB for movies (e.g., popular, top-rated, search),
/// the API returns paginated results with metadata about pagination.
///
/// **Features:**
/// - Immutable: All properties are final
/// - copyWith(): Create modified copies
/// - Equality: Value-based equality comparison
/// - JSON Serialization: Automatic conversion to/from JSON
/// - Snake Case Mapping: `total_pages` → `totalPages`, `total_results` → `totalResults`
///
/// **Generated Files:**
/// - `media_response.freezed.dart` → Immutable class implementation
/// - `media_response.g.dart` → JSON serialization methods
///
/// **Usage:**
/// ```dart
/// // Parse TMDB API response
/// final response = MediaResponse.fromJson(apiData);
///
/// // Access movies list
/// for (final movie in response.results) {
///   print(movie.original_title);
/// }
///
/// // Check pagination
/// if (response.page < (response.totalPages ?? 1)) {
///   // Load next page
/// }
/// ```
///
/// **Properties:**
/// - `page`: Current page number (1-based)
/// - `results`: List of Movie objects returned for this page (typically 20 items)
/// - `totalPages`: Total number of pages available (nullable)
/// - `totalResults`: Total number of movies matching query (nullable)
///
/// **Example API Response:**
/// ```json
/// {
///   "page": 1,
///   "results": [{ /* movie objects */ }],
///   "total_pages": 500,
///   "total_results": 10000
/// }
/// ```
library;

import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_response.freezed.dart';
part 'media_response.g.dart';

@freezed
class MediaResponse with _$MediaResponse {
  const factory MediaResponse({
    required int page,
    required List<Movie> results,
    @JsonKey(name: 'total_pages') required int totalPages,
    @JsonKey(name: 'total_results') required int totalResults,
  }) = _MediaResponse;

  factory MediaResponse.fromJson(Map<String, dynamic> json) =>
      _$MediaResponseFromJson(json);
}
