// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_collection_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MovieCollectionImpl _$$MovieCollectionImplFromJson(
        Map<String, dynamic> json) =>
    _$MovieCollectionImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      poster_path: json['poster_path'] as String?,
      backdrop_path: json['backdrop_path'] as String?,
    );

Map<String, dynamic> _$$MovieCollectionImplToJson(
        _$MovieCollectionImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'poster_path': instance.poster_path,
      'backdrop_path': instance.backdrop_path,
    };
