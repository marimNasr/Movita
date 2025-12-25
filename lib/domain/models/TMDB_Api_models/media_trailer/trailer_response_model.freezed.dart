// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trailer_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrailerResponse _$TrailerResponseFromJson(Map<String, dynamic> json) {
  return _TrailerResponse.fromJson(json);
}

/// @nodoc
mixin _$TrailerResponse {
  int get id => throw _privateConstructorUsedError;
  List<TrailerModel> get results => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TrailerResponseCopyWith<TrailerResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrailerResponseCopyWith<$Res> {
  factory $TrailerResponseCopyWith(
          TrailerResponse value, $Res Function(TrailerResponse) then) =
      _$TrailerResponseCopyWithImpl<$Res, TrailerResponse>;
  @useResult
  $Res call({int id, List<TrailerModel> results});
}

/// @nodoc
class _$TrailerResponseCopyWithImpl<$Res, $Val extends TrailerResponse>
    implements $TrailerResponseCopyWith<$Res> {
  _$TrailerResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? results = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<TrailerModel>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TrailerResponseImplCopyWith<$Res>
    implements $TrailerResponseCopyWith<$Res> {
  factory _$$TrailerResponseImplCopyWith(_$TrailerResponseImpl value,
          $Res Function(_$TrailerResponseImpl) then) =
      __$$TrailerResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, List<TrailerModel> results});
}

/// @nodoc
class __$$TrailerResponseImplCopyWithImpl<$Res>
    extends _$TrailerResponseCopyWithImpl<$Res, _$TrailerResponseImpl>
    implements _$$TrailerResponseImplCopyWith<$Res> {
  __$$TrailerResponseImplCopyWithImpl(
      _$TrailerResponseImpl _value, $Res Function(_$TrailerResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? results = null,
  }) {
    return _then(_$TrailerResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<TrailerModel>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrailerResponseImpl implements _TrailerResponse {
  const _$TrailerResponseImpl(
      {this.id = 0, final List<TrailerModel> results = const []})
      : _results = results;

  factory _$TrailerResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrailerResponseImplFromJson(json);

  @override
  @JsonKey()
  final int id;
  final List<TrailerModel> _results;
  @override
  @JsonKey()
  List<TrailerModel> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'TrailerResponse(id: $id, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrailerResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType, id, const DeepCollectionEquality().hash(_results));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TrailerResponseImplCopyWith<_$TrailerResponseImpl> get copyWith =>
      __$$TrailerResponseImplCopyWithImpl<_$TrailerResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrailerResponseImplToJson(
      this,
    );
  }
}

abstract class _TrailerResponse implements TrailerResponse {
  const factory _TrailerResponse(
      {final int id, final List<TrailerModel> results}) = _$TrailerResponseImpl;

  factory _TrailerResponse.fromJson(Map<String, dynamic> json) =
      _$TrailerResponseImpl.fromJson;

  @override
  int get id;
  @override
  List<TrailerModel> get results;
  @override
  @JsonKey(ignore: true)
  _$$TrailerResponseImplCopyWith<_$TrailerResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
