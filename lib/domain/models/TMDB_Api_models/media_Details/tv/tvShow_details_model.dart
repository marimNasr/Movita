import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:movita/domain/models/TMDB_Api_models/Genres/genre_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/production_company/production_company_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/show_season/show_season_model.dart';
part 'tvShow_details_model.freezed.dart';
part 'tvShow_details_model.g.dart';

// Test comment

@freezed
class TvshowDetails with _$TvshowDetails {
  const factory TvshowDetails({
    @Default('') String overview, //
    String? backdrop_path, //
    String? first_air_date, //
    @Default(false) bool adult,
    @Default(0.0) double vote_average, //
    @Default(0) int vote_count, //
    @Default([]) List<Genre> genres,
    @Default(0.0) double popularity, //
    @Default('') String original_language, //
    List<int>? episode_run_time,
    bool? in_production,
    String? last_air_date,
    int? number_of_episodes,
    int? number_of_seasons,
    String? status,
    List<ProductionCompany>? production_companies,
    List<ShowSeason>? seasons,
  }) = _TvshowDetails;

  factory TvshowDetails.fromJson(Map<String, dynamic> json) =>
      _$TvshowDetailsFromJson(json);
}
