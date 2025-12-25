// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credits_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

CreditsResponse _$CreditsResponseFromJson(Map<String, dynamic> json) {
  return _CreditsResponse.fromJson(json);
}

/// @nodoc
mixin _$CreditsResponse {
  int get id => throw _privateConstructorUsedError;
  List<Credits> get cast => throw _privateConstructorUsedError;
  List<Credits> get crew => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $CreditsResponseCopyWith<CreditsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CreditsResponseCopyWith<$Res> {
  factory $CreditsResponseCopyWith(
          CreditsResponse value, $Res Function(CreditsResponse) then) =
      _$CreditsResponseCopyWithImpl<$Res, CreditsResponse>;
  @useResult
  $Res call({int id, List<Credits> cast, List<Credits> crew});
}

/// @nodoc
class _$CreditsResponseCopyWithImpl<$Res, $Val extends CreditsResponse>
    implements $CreditsResponseCopyWith<$Res> {
  _$CreditsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cast = null,
    Object? crew = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      cast: null == cast
          ? _value.cast
          : cast // ignore: cast_nullable_to_non_nullable
              as List<Credits>,
      crew: null == crew
          ? _value.crew
          : crew // ignore: cast_nullable_to_non_nullable
              as List<Credits>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$CreditsResponseImplCopyWith<$Res>
    implements $CreditsResponseCopyWith<$Res> {
  factory _$$CreditsResponseImplCopyWith(_$CreditsResponseImpl value,
          $Res Function(_$CreditsResponseImpl) then) =
      __$$CreditsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, List<Credits> cast, List<Credits> crew});
}

/// @nodoc
class __$$CreditsResponseImplCopyWithImpl<$Res>
    extends _$CreditsResponseCopyWithImpl<$Res, _$CreditsResponseImpl>
    implements _$$CreditsResponseImplCopyWith<$Res> {
  __$$CreditsResponseImplCopyWithImpl(
      _$CreditsResponseImpl _value, $Res Function(_$CreditsResponseImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? cast = null,
    Object? crew = null,
  }) {
    return _then(_$CreditsResponseImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      cast: null == cast
          ? _value._cast
          : cast // ignore: cast_nullable_to_non_nullable
              as List<Credits>,
      crew: null == crew
          ? _value._crew
          : crew // ignore: cast_nullable_to_non_nullable
              as List<Credits>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$CreditsResponseImpl implements _CreditsResponse {
  const _$CreditsResponseImpl(
      {required this.id,
      required final List<Credits> cast,
      required final List<Credits> crew})
      : _cast = cast,
        _crew = crew;

  factory _$CreditsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$CreditsResponseImplFromJson(json);

  @override
  final int id;
  final List<Credits> _cast;
  @override
  List<Credits> get cast {
    if (_cast is EqualUnmodifiableListView) return _cast;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_cast);
  }

  final List<Credits> _crew;
  @override
  List<Credits> get crew {
    if (_crew is EqualUnmodifiableListView) return _crew;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_crew);
  }

  @override
  String toString() {
    return 'CreditsResponse(id: $id, cast: $cast, crew: $crew)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CreditsResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            const DeepCollectionEquality().equals(other._cast, _cast) &&
            const DeepCollectionEquality().equals(other._crew, _crew));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      const DeepCollectionEquality().hash(_cast),
      const DeepCollectionEquality().hash(_crew));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$CreditsResponseImplCopyWith<_$CreditsResponseImpl> get copyWith =>
      __$$CreditsResponseImplCopyWithImpl<_$CreditsResponseImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CreditsResponseImplToJson(
      this,
    );
  }
}

abstract class _CreditsResponse implements CreditsResponse {
  const factory _CreditsResponse(
      {required final int id,
      required final List<Credits> cast,
      required final List<Credits> crew}) = _$CreditsResponseImpl;

  factory _CreditsResponse.fromJson(Map<String, dynamic> json) =
      _$CreditsResponseImpl.fromJson;

  @override
  int get id;
  @override
  List<Credits> get cast;
  @override
  List<Credits> get crew;
  @override
  @JsonKey(ignore: true)
  _$$CreditsResponseImplCopyWith<_$CreditsResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
