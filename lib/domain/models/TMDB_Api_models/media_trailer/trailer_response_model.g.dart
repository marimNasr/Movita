// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'trailer_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TrailerResponseImpl _$$TrailerResponseImplFromJson(
        Map<String, dynamic> json) =>
    _$TrailerResponseImpl(
      id: (json['id'] as num?)?.toInt() ?? 0,
      results: (json['results'] as List<dynamic>?)
              ?.map((e) => TrailerModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$$TrailerResponseImplToJson(
        _$TrailerResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'results': instance.results,
    };
