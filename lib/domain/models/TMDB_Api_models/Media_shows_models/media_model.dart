/// Movie Model
///
/// Represents a movie from The Movie Database (TMDB) API.
/// This is an immutable data class generated using Freezed package.
///
/// **Features:**
/// - Immutable: All properties are final and cannot be modified after creation
/// - copyWith(): Create modified copies with selected properties changed
/// - Equality: Two Movie objects with same data are considered equal
/// - JSON Serialization: Automatic conversion to/from JSON
/// - toString(): Formatted string representation for debugging
///
/// **Generated Files:**
/// - `media_model.freezed.dart` → Immutable class implementation, copyWith(), equality
/// - `media_model.g.dart` → JSON serialization (fromJson/toJson methods)
///
/// **Usage:**
/// ```dart
/// // Create from JSON (from TMDB API response)
/// final movie = Movie.fromJson(jsonData);
///
/// // Access properties
/// print(movie.original_title);
/// print(movie.vote_average);
///
/// // Create modified copy
/// final updatedMovie = movie.copyWith(vote_average: 8.5);
///
/// // Convert to JSON
/// final json = movie.toJson();
/// ```
///
/// **TMDB API Fields:**
/// - `id`: Unique movie identifier in TMDB
/// - `original_title`: Original movie title (before translation)
/// - `overview`: Movie plot summary/description
/// - `poster_path`: Relative path to poster image (append to TMDB image base URL)
/// - `backdrop_path`: Relative path to backdrop image
/// - `release_date`: Release date in YYYY-MM-DD format
/// - `adult`: Whether movie is adult content
/// - `video`: Whether this is a video (vs theatrical release)
/// - `vote_average`: Average user rating (0-10)
/// - `vote_count`: Number of user votes
/// - `genre_ids`: List of genre IDs (reference TMDB genres API)
library;

import 'package:freezed_annotation/freezed_annotation.dart';

part 'media_model.freezed.dart';
part 'media_model.g.dart';

@freezed
class Movie with _$Movie {
  const factory Movie({
    @JsonKey(fromJson: _toInt) @Default(0) int id,
    String? original_title,
    String? original_name,
    // @Default('') String overview,//
    String? poster_path,
    // String? backdrop_path,//
    // String? release_date,//
    // String? first_air_date,
    // @Default(false) bool adult,
    bool? video,
    // @Default(0.0) double vote_average,//
    // @Default(0) int vote_count,//
    // @Default([]) List<int> genre_ids,
    // @Default(0.0) double popularity,//
    // @Default('') String original_language,//
    String? title,
    String? name,
    @Default([]) List<String> origin_country,
  }) = _Movie;

  factory Movie.fromJson(Map<String, dynamic> json) => _$MovieFromJson(json);
}

extension MovieExtension on Movie {
  String get displayTitle {
    // For TV shows, prioritize 'name', for movies prioritize 'title'
    if (isTVShow) {
      return name ??
          original_name ??
          title ??
          original_title ??
          'Unknown Title';
    } else {
      return title ??
          original_title ??
          name ??
          original_name ??
          'Unknown Title';
    }
  }

  String get displayOriginalTitle =>
      original_title ?? original_name ?? 'Unknown Title';
  // String get displayReleaseDate =>
  //     release_date ?? first_air_date ?? 'Unknown Date';
  bool get isMovie => video != null;
  bool get isTVShow => origin_country.isNotEmpty;
}

// double _toDouble(dynamic value) {
//   if (value == null) return 0.0;
//   if (value is double) return value;
//   if (value is int) return value.toDouble();
//   if (value is num) return value.toDouble();
//   return 0.0;
// }

int _toInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is num) return value.toInt();
  return 0;
}

// List<int> _toIntList(dynamic value) {
//   if (value == null) return [];
//   if (value is List) {
//     return value
//         .where((e) => e != null)
//         .map((e) => e is int ? e : (e as num).toInt())
//         .toList();
//   }
//   return [];
// }

// List<String> _toStringList(dynamic value) {
//   if (value == null) return [];
//   if (value is List) {
//     return value.where((e) => e != null).map((e) => e.toString()).toList();
//   }
//   return [];
// }
