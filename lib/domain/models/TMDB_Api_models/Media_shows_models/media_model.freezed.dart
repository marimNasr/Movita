// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'media_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

Movie _$MovieFromJson(Map<String, dynamic> json) {
  return _Movie.fromJson(json);
}

/// @nodoc
mixin _$Movie {
  @JsonKey(fromJson: _toInt)
  int get id => throw _privateConstructorUsedError;
  String? get original_title => throw _privateConstructorUsedError;
  String? get original_name =>
      throw _privateConstructorUsedError; // @Default('') String overview,//
  String? get poster_path =>
      throw _privateConstructorUsedError; // String? backdrop_path,//
// String? release_date,//
// String? first_air_date,
// @Default(false) bool adult,
  bool? get video =>
      throw _privateConstructorUsedError; // @Default(0.0) double vote_average,//
// @Default(0) int vote_count,//
  List<int> get genre_ids =>
      throw _privateConstructorUsedError; // @Default(0.0) double popularity,//
// @Default('') String original_language,//
  String? get title => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  List<String> get origin_country => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MovieCopyWith<Movie> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MovieCopyWith<$Res> {
  factory $MovieCopyWith(Movie value, $Res Function(Movie) then) =
      _$MovieCopyWithImpl<$Res, Movie>;
  @useResult
  $Res call(
      {@JsonKey(fromJson: _toInt) int id,
      String? original_title,
      String? original_name,
      String? poster_path,
      bool? video,
      List<int> genre_ids,
      String? title,
      String? name,
      List<String> origin_country});
}

/// @nodoc
class _$MovieCopyWithImpl<$Res, $Val extends Movie>
    implements $MovieCopyWith<$Res> {
  _$MovieCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? original_title = freezed,
    Object? original_name = freezed,
    Object? poster_path = freezed,
    Object? video = freezed,
    Object? genre_ids = null,
    Object? title = freezed,
    Object? name = freezed,
    Object? origin_country = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      original_title: freezed == original_title
          ? _value.original_title
          : original_title // ignore: cast_nullable_to_non_nullable
              as String?,
      original_name: freezed == original_name
          ? _value.original_name
          : original_name // ignore: cast_nullable_to_non_nullable
              as String?,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as bool?,
      genre_ids: null == genre_ids
          ? _value.genre_ids
          : genre_ids // ignore: cast_nullable_to_non_nullable
              as List<int>,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      origin_country: null == origin_country
          ? _value.origin_country
          : origin_country // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MovieImplCopyWith<$Res> implements $MovieCopyWith<$Res> {
  factory _$$MovieImplCopyWith(
          _$MovieImpl value, $Res Function(_$MovieImpl) then) =
      __$$MovieImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(fromJson: _toInt) int id,
      String? original_title,
      String? original_name,
      String? poster_path,
      bool? video,
      List<int> genre_ids,
      String? title,
      String? name,
      List<String> origin_country});
}

/// @nodoc
class __$$MovieImplCopyWithImpl<$Res>
    extends _$MovieCopyWithImpl<$Res, _$MovieImpl>
    implements _$$MovieImplCopyWith<$Res> {
  __$$MovieImplCopyWithImpl(
      _$MovieImpl _value, $Res Function(_$MovieImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? original_title = freezed,
    Object? original_name = freezed,
    Object? poster_path = freezed,
    Object? video = freezed,
    Object? genre_ids = null,
    Object? title = freezed,
    Object? name = freezed,
    Object? origin_country = null,
  }) {
    return _then(_$MovieImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      original_title: freezed == original_title
          ? _value.original_title
          : original_title // ignore: cast_nullable_to_non_nullable
              as String?,
      original_name: freezed == original_name
          ? _value.original_name
          : original_name // ignore: cast_nullable_to_non_nullable
              as String?,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      video: freezed == video
          ? _value.video
          : video // ignore: cast_nullable_to_non_nullable
              as bool?,
      genre_ids: null == genre_ids
          ? _value._genre_ids
          : genre_ids // ignore: cast_nullable_to_non_nullable
              as List<int>,
      title: freezed == title
          ? _value.title
          : title // ignore: cast_nullable_to_non_nullable
              as String?,
      name: freezed == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String?,
      origin_country: null == origin_country
          ? _value._origin_country
          : origin_country // ignore: cast_nullable_to_non_nullable
              as List<String>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MovieImpl implements _Movie {
  const _$MovieImpl(
      {@JsonKey(fromJson: _toInt) this.id = 0,
      this.original_title,
      this.original_name,
      this.poster_path,
      this.video,
      final List<int> genre_ids = const [],
      this.title,
      this.name,
      final List<String> origin_country = const []})
      : _genre_ids = genre_ids,
        _origin_country = origin_country;

  factory _$MovieImpl.fromJson(Map<String, dynamic> json) =>
      _$$MovieImplFromJson(json);

  @override
  @JsonKey(fromJson: _toInt)
  final int id;
  @override
  final String? original_title;
  @override
  final String? original_name;
// @Default('') String overview,//
  @override
  final String? poster_path;
// String? backdrop_path,//
// String? release_date,//
// String? first_air_date,
// @Default(false) bool adult,
  @override
  final bool? video;
// @Default(0.0) double vote_average,//
// @Default(0) int vote_count,//
  final List<int> _genre_ids;
// @Default(0.0) double vote_average,//
// @Default(0) int vote_count,//
  @override
  @JsonKey()
  List<int> get genre_ids {
    if (_genre_ids is EqualUnmodifiableListView) return _genre_ids;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genre_ids);
  }

// @Default(0.0) double popularity,//
// @Default('') String original_language,//
  @override
  final String? title;
  @override
  final String? name;
  final List<String> _origin_country;
  @override
  @JsonKey()
  List<String> get origin_country {
    if (_origin_country is EqualUnmodifiableListView) return _origin_country;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_origin_country);
  }

  @override
  String toString() {
    return 'Movie(id: $id, original_title: $original_title, original_name: $original_name, poster_path: $poster_path, video: $video, genre_ids: $genre_ids, title: $title, name: $name, origin_country: $origin_country)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MovieImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.original_title, original_title) ||
                other.original_title == original_title) &&
            (identical(other.original_name, original_name) ||
                other.original_name == original_name) &&
            (identical(other.poster_path, poster_path) ||
                other.poster_path == poster_path) &&
            (identical(other.video, video) || other.video == video) &&
            const DeepCollectionEquality()
                .equals(other._genre_ids, _genre_ids) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._origin_country, _origin_country));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      original_title,
      original_name,
      poster_path,
      video,
      const DeepCollectionEquality().hash(_genre_ids),
      title,
      name,
      const DeepCollectionEquality().hash(_origin_country));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MovieImplCopyWith<_$MovieImpl> get copyWith =>
      __$$MovieImplCopyWithImpl<_$MovieImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MovieImplToJson(
      this,
    );
  }
}

abstract class _Movie implements Movie {
  const factory _Movie(
      {@JsonKey(fromJson: _toInt) final int id,
      final String? original_title,
      final String? original_name,
      final String? poster_path,
      final bool? video,
      final List<int> genre_ids,
      final String? title,
      final String? name,
      final List<String> origin_country}) = _$MovieImpl;

  factory _Movie.fromJson(Map<String, dynamic> json) = _$MovieImpl.fromJson;

  @override
  @JsonKey(fromJson: _toInt)
  int get id;
  @override
  String? get original_title;
  @override
  String? get original_name;
  @override // @Default('') String overview,//
  String? get poster_path;
  @override // String? backdrop_path,//
// String? release_date,//
// String? first_air_date,
// @Default(false) bool adult,
  bool? get video;
  @override // @Default(0.0) double vote_average,//
// @Default(0) int vote_count,//
  List<int> get genre_ids;
  @override // @Default(0.0) double popularity,//
// @Default('') String original_language,//
  String? get title;
  @override
  String? get name;
  @override
  List<String> get origin_country;
  @override
  @JsonKey(ignore: true)
  _$$MovieImplCopyWith<_$MovieImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
