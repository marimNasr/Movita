// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'show_season_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

ShowSeason _$ShowSeasonFromJson(Map<String, dynamic> json) {
  return _ShowSeason.fromJson(json);
}

/// @nodoc
mixin _$ShowSeason {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get air_date => throw _privateConstructorUsedError;
  int? get episode_count => throw _privateConstructorUsedError;
  String? get overview => throw _privateConstructorUsedError;
  String? get poster_path => throw _privateConstructorUsedError;
  int? get season_number => throw _privateConstructorUsedError;
  double? get vote_average => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $ShowSeasonCopyWith<ShowSeason> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ShowSeasonCopyWith<$Res> {
  factory $ShowSeasonCopyWith(
          ShowSeason value, $Res Function(ShowSeason) then) =
      _$ShowSeasonCopyWithImpl<$Res, ShowSeason>;
  @useResult
  $Res call(
      {int? id,
      String? name,
      String? air_date,
      int? episode_count,
      String? overview,
      String? poster_path,
      int? season_number,
      double? vote_average});
}

/// @nodoc
class _$ShowSeasonCopyWithImpl<$Res, $Val extends ShowSeason>
    implements $ShowSeasonCopyWith<$Res> {
  _$ShowSeasonCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? air_date = freezed,
    Object? episode_count = freezed,
    Object? overview = freezed,
    Object? poster_path = freezed,
    Object? season_number = freezed,
    Object? vote_average = freezed,
  }) {
    return _then(_value.copyWith(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      air_date: freezed == air_date
          ? _value.air_date
          : air_date // ignore: cast_nullable_to_non_nullable
              as String?,
      episode_count: freezed == episode_count
          ? _value.episode_count
          : episode_count // ignore: cast_nullable_to_non_nullable
              as int?,
      overview: freezed == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String?,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      season_number: freezed == season_number
          ? _value.season_number
          : season_number // ignore: cast_nullable_to_non_nullable
              as int?,
      vote_average: freezed == vote_average
          ? _value.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ShowSeasonImplCopyWith<$Res>
    implements $ShowSeasonCopyWith<$Res> {
  factory _$$ShowSeasonImplCopyWith(
          _$ShowSeasonImpl value, $Res Function(_$ShowSeasonImpl) then) =
      __$$ShowSeasonImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int? id,
      String? name,
      String? air_date,
      int? episode_count,
      String? overview,
      String? poster_path,
      int? season_number,
      double? vote_average});
}

/// @nodoc
class __$$ShowSeasonImplCopyWithImpl<$Res>
    extends _$ShowSeasonCopyWithImpl<$Res, _$ShowSeasonImpl>
    implements _$$ShowSeasonImplCopyWith<$Res> {
  __$$ShowSeasonImplCopyWithImpl(
      _$ShowSeasonImpl _value, $Res Function(_$ShowSeasonImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? air_date = freezed,
    Object? episode_count = freezed,
    Object? overview = freezed,
    Object? poster_path = freezed,
    Object? season_number = freezed,
    Object? vote_average = freezed,
  }) {
    return _then(_$ShowSeasonImpl(
      id: freezed == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      air_date: freezed == air_date
          ? _value.air_date
          : air_date // ignore: cast_nullable_to_non_nullable
              as String?,
      episode_count: freezed == episode_count
          ? _value.episode_count
          : episode_count // ignore: cast_nullable_to_non_nullable
              as int?,
      overview: freezed == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String?,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      season_number: freezed == season_number
          ? _value.season_number
          : season_number // ignore: cast_nullable_to_non_nullable
              as int?,
      vote_average: freezed == vote_average
          ? _value.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$ShowSeasonImpl implements _ShowSeason {
  const _$ShowSeasonImpl(
      {this.id,
      this.name,
      this.air_date,
      this.episode_count,
      this.overview,
      this.poster_path,
      this.season_number,
      this.vote_average});

  factory _$ShowSeasonImpl.fromJson(Map<String, dynamic> json) =>
      _$$ShowSeasonImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? air_date;
  @override
  final int? episode_count;
  @override
  final String? overview;
  @override
  final String? poster_path;
  @override
  final int? season_number;
  @override
  final double? vote_average;

  @override
  String toString() {
    return 'ShowSeason(id: $id, name: $name, air_date: $air_date, episode_count: $episode_count, overview: $overview, poster_path: $poster_path, season_number: $season_number, vote_average: $vote_average)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ShowSeasonImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.air_date, air_date) ||
                other.air_date == air_date) &&
            (identical(other.episode_count, episode_count) ||
                other.episode_count == episode_count) &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.poster_path, poster_path) ||
                other.poster_path == poster_path) &&
            (identical(other.season_number, season_number) ||
                other.season_number == season_number) &&
            (identical(other.vote_average, vote_average) ||
                other.vote_average == vote_average));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, air_date,
      episode_count, overview, poster_path, season_number, vote_average);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ShowSeasonImplCopyWith<_$ShowSeasonImpl> get copyWith =>
      __$$ShowSeasonImplCopyWithImpl<_$ShowSeasonImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ShowSeasonImplToJson(
      this,
    );
  }
}

abstract class _ShowSeason implements ShowSeason {
  const factory _ShowSeason(
      {final int? id,
      final String? name,
      final String? air_date,
      final int? episode_count,
      final String? overview,
      final String? poster_path,
      final int? season_number,
      final double? vote_average}) = _$ShowSeasonImpl;

  factory _ShowSeason.fromJson(Map<String, dynamic> json) =
      _$ShowSeasonImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get air_date;
  @override
  int? get episode_count;
  @override
  String? get overview;
  @override
  String? get poster_path;
  @override
  int? get season_number;
  @override
  double? get vote_average;
  @override
  @JsonKey(ignore: true)
  _$$ShowSeasonImplCopyWith<_$ShowSeasonImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
