// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'movie_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

MovieDetails _$MovieDetailsFromJson(Map<String, dynamic> json) {
  return _MovieDetails.fromJson(json);
}

/// @nodoc
mixin _$MovieDetails {
  String get overview => throw _privateConstructorUsedError; //
  String? get backdrop_path =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  String? get release_date =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  bool get adult => throw _privateConstructorUsedError;
  double get vote_average =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  int get vote_count =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  List<Genre> get genres =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  double get popularity => throw _privateConstructorUsedError; //
  String get original_language =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  List<ProductionCompany>? get production_companies =>
      throw _privateConstructorUsedError; // ignore: non_constant_identifier_names
  int? get runtime => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  MovieCollection? get belongs_to_collection =>
      throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $MovieDetailsCopyWith<MovieDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MovieDetailsCopyWith<$Res> {
  factory $MovieDetailsCopyWith(
          MovieDetails value, $Res Function(MovieDetails) then) =
      _$MovieDetailsCopyWithImpl<$Res, MovieDetails>;
  @useResult
  $Res call(
      {String overview,
      String? backdrop_path,
      String? release_date,
      bool adult,
      double vote_average,
      int vote_count,
      List<Genre> genres,
      double popularity,
      String original_language,
      List<ProductionCompany>? production_companies,
      int? runtime,
      String? status,
      MovieCollection? belongs_to_collection});

  $MovieCollectionCopyWith<$Res>? get belongs_to_collection;
}

/// @nodoc
class _$MovieDetailsCopyWithImpl<$Res, $Val extends MovieDetails>
    implements $MovieDetailsCopyWith<$Res> {
  _$MovieDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? backdrop_path = freezed,
    Object? release_date = freezed,
    Object? adult = null,
    Object? vote_average = null,
    Object? vote_count = null,
    Object? genres = null,
    Object? popularity = null,
    Object? original_language = null,
    Object? production_companies = freezed,
    Object? runtime = freezed,
    Object? status = freezed,
    Object? belongs_to_collection = freezed,
  }) {
    return _then(_value.copyWith(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      backdrop_path: freezed == backdrop_path
          ? _value.backdrop_path
          : backdrop_path // ignore: cast_nullable_to_non_nullable
              as String?,
      release_date: freezed == release_date
          ? _value.release_date
          : release_date // ignore: cast_nullable_to_non_nullable
              as String?,
      adult: null == adult
          ? _value.adult
          : adult // ignore: cast_nullable_to_non_nullable
              as bool,
      vote_average: null == vote_average
          ? _value.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double,
      vote_count: null == vote_count
          ? _value.vote_count
          : vote_count // ignore: cast_nullable_to_non_nullable
              as int,
      genres: null == genres
          ? _value.genres
          : genres // ignore: cast_nullable_to_non_nullable
              as List<Genre>,
      popularity: null == popularity
          ? _value.popularity
          : popularity // ignore: cast_nullable_to_non_nullable
              as double,
      original_language: null == original_language
          ? _value.original_language
          : original_language // ignore: cast_nullable_to_non_nullable
              as String,
      production_companies: freezed == production_companies
          ? _value.production_companies
          : production_companies // ignore: cast_nullable_to_non_nullable
              as List<ProductionCompany>?,
      runtime: freezed == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      belongs_to_collection: freezed == belongs_to_collection
          ? _value.belongs_to_collection
          : belongs_to_collection // ignore: cast_nullable_to_non_nullable
              as MovieCollection?,
    ) as $Val);
  }

  @override
  @pragma('vm:prefer-inline')
  $MovieCollectionCopyWith<$Res>? get belongs_to_collection {
    if (_value.belongs_to_collection == null) {
      return null;
    }

    return $MovieCollectionCopyWith<$Res>(_value.belongs_to_collection!,
        (value) {
      return _then(_value.copyWith(belongs_to_collection: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$MovieDetailsImplCopyWith<$Res>
    implements $MovieDetailsCopyWith<$Res> {
  factory _$$MovieDetailsImplCopyWith(
          _$MovieDetailsImpl value, $Res Function(_$MovieDetailsImpl) then) =
      __$$MovieDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String overview,
      String? backdrop_path,
      String? release_date,
      bool adult,
      double vote_average,
      int vote_count,
      List<Genre> genres,
      double popularity,
      String original_language,
      List<ProductionCompany>? production_companies,
      int? runtime,
      String? status,
      MovieCollection? belongs_to_collection});

  @override
  $MovieCollectionCopyWith<$Res>? get belongs_to_collection;
}

/// @nodoc
class __$$MovieDetailsImplCopyWithImpl<$Res>
    extends _$MovieDetailsCopyWithImpl<$Res, _$MovieDetailsImpl>
    implements _$$MovieDetailsImplCopyWith<$Res> {
  __$$MovieDetailsImplCopyWithImpl(
      _$MovieDetailsImpl _value, $Res Function(_$MovieDetailsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? backdrop_path = freezed,
    Object? release_date = freezed,
    Object? adult = null,
    Object? vote_average = null,
    Object? vote_count = null,
    Object? genres = null,
    Object? popularity = null,
    Object? original_language = null,
    Object? production_companies = freezed,
    Object? runtime = freezed,
    Object? status = freezed,
    Object? belongs_to_collection = freezed,
  }) {
    return _then(_$MovieDetailsImpl(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      backdrop_path: freezed == backdrop_path
          ? _value.backdrop_path
          : backdrop_path // ignore: cast_nullable_to_non_nullable
              as String?,
      release_date: freezed == release_date
          ? _value.release_date
          : release_date // ignore: cast_nullable_to_non_nullable
              as String?,
      adult: null == adult
          ? _value.adult
          : adult // ignore: cast_nullable_to_non_nullable
              as bool,
      vote_average: null == vote_average
          ? _value.vote_average
          : vote_average // ignore: cast_nullable_to_non_nullable
              as double,
      vote_count: null == vote_count
          ? _value.vote_count
          : vote_count // ignore: cast_nullable_to_non_nullable
              as int,
      genres: null == genres
          ? _value._genres
          : genres // ignore: cast_nullable_to_non_nullable
              as List<Genre>,
      popularity: null == popularity
          ? _value.popularity
          : popularity // ignore: cast_nullable_to_non_nullable
              as double,
      original_language: null == original_language
          ? _value.original_language
          : original_language // ignore: cast_nullable_to_non_nullable
              as String,
      production_companies: freezed == production_companies
          ? _value._production_companies
          : production_companies // ignore: cast_nullable_to_non_nullable
              as List<ProductionCompany>?,
      runtime: freezed == runtime
          ? _value.runtime
          : runtime // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      belongs_to_collection: freezed == belongs_to_collection
          ? _value.belongs_to_collection
          : belongs_to_collection // ignore: cast_nullable_to_non_nullable
              as MovieCollection?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$MovieDetailsImpl implements _MovieDetails {
  const _$MovieDetailsImpl(
      {this.overview = '',
      this.backdrop_path,
      this.release_date,
      this.adult = false,
      this.vote_average = 0.0,
      this.vote_count = 0,
      final List<Genre> genres = const [],
      this.popularity = 0.0,
      this.original_language = '',
      final List<ProductionCompany>? production_companies,
      this.runtime,
      this.status,
      this.belongs_to_collection})
      : _genres = genres,
        _production_companies = production_companies;

  factory _$MovieDetailsImpl.fromJson(Map<String, dynamic> json) =>
      _$$MovieDetailsImplFromJson(json);

  @override
  @JsonKey()
  final String overview;
//
  @override
  final String? backdrop_path;
// ignore: non_constant_identifier_names
  @override
  final String? release_date;
// ignore: non_constant_identifier_names
  @override
  @JsonKey()
  final bool adult;
  @override
  @JsonKey()
  final double vote_average;
// ignore: non_constant_identifier_names
  @override
  @JsonKey()
  final int vote_count;
// ignore: non_constant_identifier_names
  final List<Genre> _genres;
// ignore: non_constant_identifier_names
  @override
  @JsonKey()
  List<Genre> get genres {
    if (_genres is EqualUnmodifiableListView) return _genres;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genres);
  }

// ignore: non_constant_identifier_names
  @override
  @JsonKey()
  final double popularity;
//
  @override
  @JsonKey()
  final String original_language;
// ignore: non_constant_identifier_names
  final List<ProductionCompany>? _production_companies;
// ignore: non_constant_identifier_names
  @override
  List<ProductionCompany>? get production_companies {
    final value = _production_companies;
    if (value == null) return null;
    if (_production_companies is EqualUnmodifiableListView)
      return _production_companies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

// ignore: non_constant_identifier_names
  @override
  final int? runtime;
  @override
  final String? status;
  @override
  final MovieCollection? belongs_to_collection;

  @override
  String toString() {
    return 'MovieDetails(overview: $overview, backdrop_path: $backdrop_path, release_date: $release_date, adult: $adult, vote_average: $vote_average, vote_count: $vote_count, genres: $genres, popularity: $popularity, original_language: $original_language, production_companies: $production_companies, runtime: $runtime, status: $status, belongs_to_collection: $belongs_to_collection)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MovieDetailsImpl &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.backdrop_path, backdrop_path) ||
                other.backdrop_path == backdrop_path) &&
            (identical(other.release_date, release_date) ||
                other.release_date == release_date) &&
            (identical(other.adult, adult) || other.adult == adult) &&
            (identical(other.vote_average, vote_average) ||
                other.vote_average == vote_average) &&
            (identical(other.vote_count, vote_count) ||
                other.vote_count == vote_count) &&
            const DeepCollectionEquality().equals(other._genres, _genres) &&
            (identical(other.popularity, popularity) ||
                other.popularity == popularity) &&
            (identical(other.original_language, original_language) ||
                other.original_language == original_language) &&
            const DeepCollectionEquality()
                .equals(other._production_companies, _production_companies) &&
            (identical(other.runtime, runtime) || other.runtime == runtime) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.belongs_to_collection, belongs_to_collection) ||
                other.belongs_to_collection == belongs_to_collection));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overview,
      backdrop_path,
      release_date,
      adult,
      vote_average,
      vote_count,
      const DeepCollectionEquality().hash(_genres),
      popularity,
      original_language,
      const DeepCollectionEquality().hash(_production_companies),
      runtime,
      status,
      belongs_to_collection);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$MovieDetailsImplCopyWith<_$MovieDetailsImpl> get copyWith =>
      __$$MovieDetailsImplCopyWithImpl<_$MovieDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$MovieDetailsImplToJson(
      this,
    );
  }
}

abstract class _MovieDetails implements MovieDetails {
  const factory _MovieDetails(
      {final String overview,
      final String? backdrop_path,
      final String? release_date,
      final bool adult,
      final double vote_average,
      final int vote_count,
      final List<Genre> genres,
      final double popularity,
      final String original_language,
      final List<ProductionCompany>? production_companies,
      final int? runtime,
      final String? status,
      final MovieCollection? belongs_to_collection}) = _$MovieDetailsImpl;

  factory _MovieDetails.fromJson(Map<String, dynamic> json) =
      _$MovieDetailsImpl.fromJson;

  @override
  String get overview;
  @override //
  String? get backdrop_path;
  @override // ignore: non_constant_identifier_names
  String? get release_date;
  @override // ignore: non_constant_identifier_names
  bool get adult;
  @override
  double get vote_average;
  @override // ignore: non_constant_identifier_names
  int get vote_count;
  @override // ignore: non_constant_identifier_names
  List<Genre> get genres;
  @override // ignore: non_constant_identifier_names
  double get popularity;
  @override //
  String get original_language;
  @override // ignore: non_constant_identifier_names
  List<ProductionCompany>? get production_companies;
  @override // ignore: non_constant_identifier_names
  int? get runtime;
  @override
  String? get status;
  @override
  MovieCollection? get belongs_to_collection;
  @override
  @JsonKey(ignore: true)
  _$$MovieDetailsImplCopyWith<_$MovieDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
