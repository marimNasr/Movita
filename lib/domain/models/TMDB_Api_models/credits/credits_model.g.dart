// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credits_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CreditsImpl _$$CreditsImplFromJson(Map<String, dynamic> json) =>
    _$CreditsImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      adult: json['adult'] as bool,
      gender: (json['gender'] as num).toInt(),
      known_for_department: json['known_for_department'] as String?,
      original_name: json['original_name'] as String?,
      popularity: (json['popularity'] as num).toDouble(),
      profile_path: json['profile_path'] as String?,
      cast_id: (json['cast_id'] as num?)?.toInt(),
      character: json['character'] as String?,
      credit_id: json['credit_id'] as String?,
      order: (json['order'] as num?)?.toInt(),
      department: json['department'] as String?,
      job: json['job'] as String?,
    );

Map<String, dynamic> _$$CreditsImplToJson(_$CreditsImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'adult': instance.adult,
      'gender': instance.gender,
      'known_for_department': instance.known_for_department,
      'original_name': instance.original_name,
      'popularity': instance.popularity,
      'profile_path': instance.profile_path,
      'cast_id': instance.cast_id,
      'character': instance.character,
      'credit_id': instance.credit_id,
      'order': instance.order,
      'department': instance.department,
      'job': instance.job,
    };
