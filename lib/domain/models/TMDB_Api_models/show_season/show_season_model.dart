import 'package:freezed_annotation/freezed_annotation.dart';
part 'show_season_model.freezed.dart';
part 'show_season_model.g.dart';

@freezed
class ShowSeason with _$ShowSeason {
  const factory ShowSeason({
    int? id,
    String? name,
    String? air_date,
    int? episode_count,
    String? overview,
    String? poster_path,
    int? season_number,
    double? vote_average,
  }) = _ShowSeason;

  factory ShowSeason.fromJson(Map<String, dynamic> json) =>
      _$ShowSeasonFromJson(json);
}
