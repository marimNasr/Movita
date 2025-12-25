// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'tvShow_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TvshowDetailsImpl _$$TvshowDetailsImplFromJson(Map<String, dynamic> json) =>
    _$TvshowDetailsImpl(
      overview: json['overview'] as String? ?? '',
      backdrop_path: json['backdrop_path'] as String?,
      first_air_date: json['first_air_date'] as String?,
      adult: json['adult'] as bool? ?? false,
      vote_average: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      vote_count: (json['vote_count'] as num?)?.toInt() ?? 0,
      genres: (json['genres'] as List<dynamic>?)
              ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      original_language: json['original_language'] as String? ?? '',
      episode_run_time: (json['episode_run_time'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      in_production: json['in_production'] as bool?,
      last_air_date: json['last_air_date'] as String?,
      number_of_episodes: (json['number_of_episodes'] as num?)?.toInt(),
      number_of_seasons: (json['number_of_seasons'] as num?)?.toInt(),
      status: json['status'] as String?,
      production_companies: (json['production_companies'] as List<dynamic>?)
          ?.map((e) => ProductionCompany.fromJson(e as Map<String, dynamic>))
          .toList(),
      seasons: (json['seasons'] as List<dynamic>?)
          ?.map((e) => ShowSeason.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$TvshowDetailsImplToJson(_$TvshowDetailsImpl instance) =>
    <String, dynamic>{
      'overview': instance.overview,
      'backdrop_path': instance.backdrop_path,
      'first_air_date': instance.first_air_date,
      'adult': instance.adult,
      'vote_average': instance.vote_average,
      'vote_count': instance.vote_count,
      'genres': instance.genres,
      'popularity': instance.popularity,
      'original_language': instance.original_language,
      'episode_run_time': instance.episode_run_time,
      'in_production': instance.in_production,
      'last_air_date': instance.last_air_date,
      'number_of_episodes': instance.number_of_episodes,
      'number_of_seasons': instance.number_of_seasons,
      'status': instance.status,
      'production_companies': instance.production_companies,
      'seasons': instance.seasons,
    };
