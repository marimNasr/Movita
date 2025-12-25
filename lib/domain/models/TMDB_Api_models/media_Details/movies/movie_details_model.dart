import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movita/domain/models/TMDB_Api_models/Genres/genre_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/movie_collection/movie_collection_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/production_company/production_company_model.dart';
part 'movie_details_model.freezed.dart';
part 'movie_details_model.g.dart';

@freezed
class MovieDetails with _$MovieDetails {
  const factory MovieDetails({
    @Default('') String overview, //
    String? backdrop_path, // ignore: non_constant_identifier_names
    String? release_date, // ignore: non_constant_identifier_names
    @Default(false) bool adult,
    @Default(0.0) double vote_average, // ignore: non_constant_identifier_names
    @Default(0) int vote_count, // ignore: non_constant_identifier_names
    @Default([]) List<Genre> genres, // ignore: non_constant_identifier_names
    @Default(0.0) double popularity, //
    @Default('')
    String original_language, // ignore: non_constant_identifier_names
    List<ProductionCompany>?
    production_companies, // ignore: non_constant_identifier_names
    int? runtime,
    String? status,
    MovieCollection?
    belongs_to_collection, // ignore: non_constant_identifier_names
  }) = _MovieDetails;

  factory MovieDetails.fromJson(Map<String, dynamic> json) =>
      _$MovieDetailsFromJson(json);
}
