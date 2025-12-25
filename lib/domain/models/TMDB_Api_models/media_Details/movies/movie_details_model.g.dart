// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_details_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MovieDetailsImpl _$$MovieDetailsImplFromJson(Map<String, dynamic> json) =>
    _$MovieDetailsImpl(
      overview: json['overview'] as String? ?? '',
      backdrop_path: json['backdrop_path'] as String?,
      release_date: json['release_date'] as String?,
      adult: json['adult'] as bool? ?? false,
      vote_average: (json['vote_average'] as num?)?.toDouble() ?? 0.0,
      vote_count: (json['vote_count'] as num?)?.toInt() ?? 0,
      genres: (json['genres'] as List<dynamic>?)
              ?.map((e) => Genre.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      popularity: (json['popularity'] as num?)?.toDouble() ?? 0.0,
      original_language: json['original_language'] as String? ?? '',
      production_companies: (json['production_companies'] as List<dynamic>?)
          ?.map((e) => ProductionCompany.fromJson(e as Map<String, dynamic>))
          .toList(),
      runtime: (json['runtime'] as num?)?.toInt(),
      status: json['status'] as String?,
      belongs_to_collection: json['belongs_to_collection'] == null
          ? null
          : MovieCollection.fromJson(
              json['belongs_to_collection'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$MovieDetailsImplToJson(_$MovieDetailsImpl instance) =>
    <String, dynamic>{
      'overview': instance.overview,
      'backdrop_path': instance.backdrop_path,
      'release_date': instance.release_date,
      'adult': instance.adult,
      'vote_average': instance.vote_average,
      'vote_count': instance.vote_count,
      'genres': instance.genres,
      'popularity': instance.popularity,
      'original_language': instance.original_language,
      'production_companies': instance.production_companies,
      'runtime': instance.runtime,
      'status': instance.status,
      'belongs_to_collection': instance.belongs_to_collection,
    };
