// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'media_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MovieImpl _$$MovieImplFromJson(Map<String, dynamic> json) => _$MovieImpl(
      id: json['id'] == null ? 0 : _toInt(json['id']),
      original_title: json['original_title'] as String?,
      original_name: json['original_name'] as String?,
      poster_path: json['poster_path'] as String?,
      video: json['video'] as bool?,
      genre_ids: (json['genre_ids'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      title: json['title'] as String?,
      name: json['name'] as String?,
      origin_country: (json['origin_country'] as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$MovieImplToJson(_$MovieImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'original_title': instance.original_title,
      'original_name': instance.original_name,
      'poster_path': instance.poster_path,
      'video': instance.video,
      'genre_ids': instance.genre_ids,
      'title': instance.title,
      'name': instance.name,
      'origin_country': instance.origin_country,
    };
