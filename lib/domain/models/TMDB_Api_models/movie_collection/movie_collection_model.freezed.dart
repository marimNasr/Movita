// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_collection_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MovieCollection _$MovieCollectionFromJson(Map<String, dynamic> json) {
  return _MovieCollection.fromJson(json);
}

/// @nodoc
mixin _$MovieCollection {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String? get poster_path =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  String? get backdrop_path => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MovieCollectionCopyWith<MovieCollection> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MovieCollectionCopyWith<$Res> {
  factory $MovieCollectionCopyWith(
          MovieCollection value, $Res Function(MovieCollection) then) =
      _$MovieCollectionCopyWithImpl<$Res, MovieCollection>;
  @useResult
  $Res call({int id, String name, String? poster_path, String? backdrop_path});
}

/// @nodoc
class _$MovieCollectionCopyWithImpl<$Res, $Val extends MovieCollection>
    implements $MovieCollectionCopyWith<$Res> {
  _$MovieCollectionCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? poster_path = freezed,
    Object? backdrop_path = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      backdrop_path: freezed == backdrop_path
          ? _value.backdrop_path
          : backdrop_path // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$MovieCollectionImplCopyWith<$Res>
    implements $MovieCollectionCopyWith<$Res> {
  factory _$$MovieCollectionImplCopyWith(_$MovieCollectionImpl value,
          $Res Function(_$MovieCollectionImpl) then) =
      __$$MovieCollectionImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String? poster_path, String? backdrop_path});
}

/// @nodoc
class __$$MovieCollectionImplCopyWithImpl<$Res>
    extends _$MovieCollectionCopyWithImpl<$Res, _$MovieCollectionImpl>
    implements _$$MovieCollectionImplCopyWith<$Res> {
  __$$MovieCollectionImplCopyWithImpl(
      _$MovieCollectionImpl _value, $Res Function(_$MovieCollectionImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? poster_path = freezed,
    Object? backdrop_path = freezed,
  }) {
    return _then(_$MovieCollectionImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      poster_path: freezed == poster_path
          ? _value.poster_path
          : poster_path // ignore: cast_nullable_to_non_nullable
              as String?,
      backdrop_path: freezed == backdrop_path
          ? _value.backdrop_path
          : backdrop_path // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MovieCollectionImpl implements _MovieCollection {
  const _$MovieCollectionImpl(
      {required this.id,
      required this.name,
      this.poster_path,
      this.backdrop_path});

  factory _$MovieCollectionImpl.fromJson(Map<String, dynamic> json) =>
      _$$MovieCollectionImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final String? poster_path;
// ignore: non_constant_identifier_names
  @override
  final String? backdrop_path;

  @override
  String toString() {
    return 'MovieCollection(id: $id, name: $name, poster_path: $poster_path, backdrop_path: $backdrop_path)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MovieCollectionImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.poster_path, poster_path) ||
                other.poster_path == poster_path) &&
            (identical(other.backdrop_path, backdrop_path) ||
                other.backdrop_path == backdrop_path));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, name, poster_path, backdrop_path);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MovieCollectionImplCopyWith<_$MovieCollectionImpl> get copyWith =>
      __$$MovieCollectionImplCopyWithImpl<_$MovieCollectionImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MovieCollectionImplToJson(
      this,
    );
  }
}

abstract class _MovieCollection implements MovieCollection {
  const factory _MovieCollection(
      {required final int id,
      required final String name,
      final String? poster_path,
      final String? backdrop_path}) = _$MovieCollectionImpl;

  factory _MovieCollection.fromJson(Map<String, dynamic> json) =
      _$MovieCollectionImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  String? get poster_path;
  @override // ignore: non_constant_identifier_names
  String? get backdrop_path;
  @override
  @JsonKey(ignore: true)
  _$$MovieCollectionImplCopyWith<_$MovieCollectionImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
