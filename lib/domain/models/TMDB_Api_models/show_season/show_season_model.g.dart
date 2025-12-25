// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'show_season_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ShowSeasonImpl _$$ShowSeasonImplFromJson(Map<String, dynamic> json) =>
    _$ShowSeasonImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      air_date: json['air_date'] as String?,
      episode_count: (json['episode_count'] as num?)?.toInt(),
      overview: json['overview'] as String?,
      poster_path: json['poster_path'] as String?,
      season_number: (json['season_number'] as num?)?.toInt(),
      vote_average: (json['vote_average'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$ShowSeasonImplToJson(_$ShowSeasonImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'air_date': instance.air_date,
      'episode_count': instance.episode_count,
      'overview': instance.overview,
      'poster_path': instance.poster_path,
      'season_number': instance.season_number,
      'vote_average': instance.vote_average,
    };
