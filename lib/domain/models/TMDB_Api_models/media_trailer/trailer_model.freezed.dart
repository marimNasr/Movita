// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'trailer_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TrailerModel _$TrailerModelFromJson(Map<String, dynamic> json) {
  return _TrailerModel.fromJson(json);
}

/// @nodoc
mixin _$TrailerModel {
  String get key => throw _privateConstructorUsedError;
  bool get official => throw _privateConstructorUsedError;
  String get site => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TrailerModelCopyWith<TrailerModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TrailerModelCopyWith<$Res> {
  factory $TrailerModelCopyWith(
          TrailerModel value, $Res Function(TrailerModel) then) =
      _$TrailerModelCopyWithImpl<$Res, TrailerModel>;
  @useResult
  $Res call({String key, bool official, String site});
}

/// @nodoc
class _$TrailerModelCopyWithImpl<$Res, $Val extends TrailerModel>
    implements $TrailerModelCopyWith<$Res> {
  _$TrailerModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? official = null,
    Object? site = null,
  }) {
    return _then(_value.copyWith(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      official: null == official
          ? _value.official
          : official // ignore: cast_nullable_to_non_nullable
              as bool,
      site: null == site
          ? _value.site
          : site // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TrailerModelImplCopyWith<$Res>
    implements $TrailerModelCopyWith<$Res> {
  factory _$$TrailerModelImplCopyWith(
          _$TrailerModelImpl value, $Res Function(_$TrailerModelImpl) then) =
      __$$TrailerModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String key, bool official, String site});
}

/// @nodoc
class __$$TrailerModelImplCopyWithImpl<$Res>
    extends _$TrailerModelCopyWithImpl<$Res, _$TrailerModelImpl>
    implements _$$TrailerModelImplCopyWith<$Res> {
  __$$TrailerModelImplCopyWithImpl(
      _$TrailerModelImpl _value, $Res Function(_$TrailerModelImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? key = null,
    Object? official = null,
    Object? site = null,
  }) {
    return _then(_$TrailerModelImpl(
      key: null == key
          ? _value.key
          : key // ignore: cast_nullable_to_non_nullable
              as String,
      official: null == official
          ? _value.official
          : official // ignore: cast_nullable_to_non_nullable
              as bool,
      site: null == site
          ? _value.site
          : site // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TrailerModelImpl implements _TrailerModel {
  const _$TrailerModelImpl(
      {this.key = '', this.official = false, this.site = ''});

  factory _$TrailerModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$TrailerModelImplFromJson(json);

  @override
  @JsonKey()
  final String key;
  @override
  @JsonKey()
  final bool official;
  @override
  @JsonKey()
  final String site;

  @override
  String toString() {
    return 'TrailerModel(key: $key, official: $official, site: $site)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TrailerModelImpl &&
            (identical(other.key, key) || other.key == key) &&
            (identical(other.official, official) ||
                other.official == official) &&
            (identical(other.site, site) || other.site == site));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(runtimeType, key, official, site);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TrailerModelImplCopyWith<_$TrailerModelImpl> get copyWith =>
      __$$TrailerModelImplCopyWithImpl<_$TrailerModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TrailerModelImplToJson(
      this,
    );
  }
}

abstract class _TrailerModel implements TrailerModel {
  const factory _TrailerModel(
      {final String key,
      final bool official,
      final String site}) = _$TrailerModelImpl;

  factory _TrailerModel.fromJson(Map<String, dynamic> json) =
      _$TrailerModelImpl.fromJson;

  @override
  String get key;
  @override
  bool get official;
  @override
  String get site;
  @override
  @JsonKey(ignore: true)
  _$$TrailerModelImplCopyWith<_$TrailerModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
