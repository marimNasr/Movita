// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tvShow_details_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

TvshowDetails _$TvshowDetailsFromJson(Map<String, dynamic> json) {
  return _TvshowDetails.fromJson(json);
}

/// @nodoc
mixin _$TvshowDetails {
  String get overview => throw _privateConstructorUsedError; //
  String? get backdrop_path => throw _privateConstructorUsedError; //
  String? get first_air_date => throw _privateConstructorUsedError; //
  bool get adult => throw _privateConstructorUsedError;
  double get vote_average => throw _privateConstructorUsedError; //
  int get vote_count => throw _privateConstructorUsedError; //
  List<Genre> get genres => throw _privateConstructorUsedError;
  double get popularity => throw _privateConstructorUsedError; //
  String get original_language => throw _privateConstructorUsedError; //
  List<int>? get episode_run_time => throw _privateConstructorUsedError;
  bool? get in_production => throw _privateConstructorUsedError;
  String? get last_air_date => throw _privateConstructorUsedError;
  int? get number_of_episodes => throw _privateConstructorUsedError;
  int? get number_of_seasons => throw _privateConstructorUsedError;
  String? get status => throw _privateConstructorUsedError;
  List<ProductionCompany>? get production_companies =>
      throw _privateConstructorUsedError;
  List<ShowSeason>? get seasons => throw _privateConstructorUsedError;

  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;
  @JsonKey(ignore: true)
  $TvshowDetailsCopyWith<TvshowDetails> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TvshowDetailsCopyWith<$Res> {
  factory $TvshowDetailsCopyWith(
          TvshowDetails value, $Res Function(TvshowDetails) then) =
      _$TvshowDetailsCopyWithImpl<$Res, TvshowDetails>;
  @useResult
  $Res call(
      {String overview,
      String? backdrop_path,
      String? first_air_date,
      bool adult,
      double vote_average,
      int vote_count,
      List<Genre> genres,
      double popularity,
      String original_language,
      List<int>? episode_run_time,
      bool? in_production,
      String? last_air_date,
      int? number_of_episodes,
      int? number_of_seasons,
      String? status,
      List<ProductionCompany>? production_companies,
      List<ShowSeason>? seasons});
}

/// @nodoc
class _$TvshowDetailsCopyWithImpl<$Res, $Val extends TvshowDetails>
    implements $TvshowDetailsCopyWith<$Res> {
  _$TvshowDetailsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? backdrop_path = freezed,
    Object? first_air_date = freezed,
    Object? adult = null,
    Object? vote_average = null,
    Object? vote_count = null,
    Object? genres = null,
    Object? popularity = null,
    Object? original_language = null,
    Object? episode_run_time = freezed,
    Object? in_production = freezed,
    Object? last_air_date = freezed,
    Object? number_of_episodes = freezed,
    Object? number_of_seasons = freezed,
    Object? status = freezed,
    Object? production_companies = freezed,
    Object? seasons = freezed,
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
      first_air_date: freezed == first_air_date
          ? _value.first_air_date
          : first_air_date // ignore: cast_nullable_to_non_nullable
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
      episode_run_time: freezed == episode_run_time
          ? _value.episode_run_time
          : episode_run_time // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      in_production: freezed == in_production
          ? _value.in_production
          : in_production // ignore: cast_nullable_to_non_nullable
              as bool?,
      last_air_date: freezed == last_air_date
          ? _value.last_air_date
          : last_air_date // ignore: cast_nullable_to_non_nullable
              as String?,
      number_of_episodes: freezed == number_of_episodes
          ? _value.number_of_episodes
          : number_of_episodes // ignore: cast_nullable_to_non_nullable
              as int?,
      number_of_seasons: freezed == number_of_seasons
          ? _value.number_of_seasons
          : number_of_seasons // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      production_companies: freezed == production_companies
          ? _value.production_companies
          : production_companies // ignore: cast_nullable_to_non_nullable
              as List<ProductionCompany>?,
      seasons: freezed == seasons
          ? _value.seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<ShowSeason>?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$TvshowDetailsImplCopyWith<$Res>
    implements $TvshowDetailsCopyWith<$Res> {
  factory _$$TvshowDetailsImplCopyWith(
          _$TvshowDetailsImpl value, $Res Function(_$TvshowDetailsImpl) then) =
      __$$TvshowDetailsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String overview,
      String? backdrop_path,
      String? first_air_date,
      bool adult,
      double vote_average,
      int vote_count,
      List<Genre> genres,
      double popularity,
      String original_language,
      List<int>? episode_run_time,
      bool? in_production,
      String? last_air_date,
      int? number_of_episodes,
      int? number_of_seasons,
      String? status,
      List<ProductionCompany>? production_companies,
      List<ShowSeason>? seasons});
}

/// @nodoc
class __$$TvshowDetailsImplCopyWithImpl<$Res>
    extends _$TvshowDetailsCopyWithImpl<$Res, _$TvshowDetailsImpl>
    implements _$$TvshowDetailsImplCopyWith<$Res> {
  __$$TvshowDetailsImplCopyWithImpl(
      _$TvshowDetailsImpl _value, $Res Function(_$TvshowDetailsImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? overview = null,
    Object? backdrop_path = freezed,
    Object? first_air_date = freezed,
    Object? adult = null,
    Object? vote_average = null,
    Object? vote_count = null,
    Object? genres = null,
    Object? popularity = null,
    Object? original_language = null,
    Object? episode_run_time = freezed,
    Object? in_production = freezed,
    Object? last_air_date = freezed,
    Object? number_of_episodes = freezed,
    Object? number_of_seasons = freezed,
    Object? status = freezed,
    Object? production_companies = freezed,
    Object? seasons = freezed,
  }) {
    return _then(_$TvshowDetailsImpl(
      overview: null == overview
          ? _value.overview
          : overview // ignore: cast_nullable_to_non_nullable
              as String,
      backdrop_path: freezed == backdrop_path
          ? _value.backdrop_path
          : backdrop_path // ignore: cast_nullable_to_non_nullable
              as String?,
      first_air_date: freezed == first_air_date
          ? _value.first_air_date
          : first_air_date // ignore: cast_nullable_to_non_nullable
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
      episode_run_time: freezed == episode_run_time
          ? _value._episode_run_time
          : episode_run_time // ignore: cast_nullable_to_non_nullable
              as List<int>?,
      in_production: freezed == in_production
          ? _value.in_production
          : in_production // ignore: cast_nullable_to_non_nullable
              as bool?,
      last_air_date: freezed == last_air_date
          ? _value.last_air_date
          : last_air_date // ignore: cast_nullable_to_non_nullable
              as String?,
      number_of_episodes: freezed == number_of_episodes
          ? _value.number_of_episodes
          : number_of_episodes // ignore: cast_nullable_to_non_nullable
              as int?,
      number_of_seasons: freezed == number_of_seasons
          ? _value.number_of_seasons
          : number_of_seasons // ignore: cast_nullable_to_non_nullable
              as int?,
      status: freezed == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as String?,
      production_companies: freezed == production_companies
          ? _value._production_companies
          : production_companies // ignore: cast_nullable_to_non_nullable
              as List<ProductionCompany>?,
      seasons: freezed == seasons
          ? _value._seasons
          : seasons // ignore: cast_nullable_to_non_nullable
              as List<ShowSeason>?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$TvshowDetailsImpl implements _TvshowDetails {
  const _$TvshowDetailsImpl(
      {this.overview = '',
      this.backdrop_path,
      this.first_air_date,
      this.adult = false,
      this.vote_average = 0.0,
      this.vote_count = 0,
      final List<Genre> genres = const [],
      this.popularity = 0.0,
      this.original_language = '',
      final List<int>? episode_run_time,
      this.in_production,
      this.last_air_date,
      this.number_of_episodes,
      this.number_of_seasons,
      this.status,
      final List<ProductionCompany>? production_companies,
      final List<ShowSeason>? seasons})
      : _genres = genres,
        _episode_run_time = episode_run_time,
        _production_companies = production_companies,
        _seasons = seasons;

  factory _$TvshowDetailsImpl.fromJson(Map<String, dynamic> json) =>
      _$$TvshowDetailsImplFromJson(json);

  @override
  @JsonKey()
  final String overview;
//
  @override
  final String? backdrop_path;
//
  @override
  final String? first_air_date;
//
  @override
  @JsonKey()
  final bool adult;
  @override
  @JsonKey()
  final double vote_average;
//
  @override
  @JsonKey()
  final int vote_count;
//
  final List<Genre> _genres;
//
  @override
  @JsonKey()
  List<Genre> get genres {
    if (_genres is EqualUnmodifiableListView) return _genres;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genres);
  }

  @override
  @JsonKey()
  final double popularity;
//
  @override
  @JsonKey()
  final String original_language;
//
  final List<int>? _episode_run_time;
//
  @override
  List<int>? get episode_run_time {
    final value = _episode_run_time;
    if (value == null) return null;
    if (_episode_run_time is EqualUnmodifiableListView)
      return _episode_run_time;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final bool? in_production;
  @override
  final String? last_air_date;
  @override
  final int? number_of_episodes;
  @override
  final int? number_of_seasons;
  @override
  final String? status;
  final List<ProductionCompany>? _production_companies;
  @override
  List<ProductionCompany>? get production_companies {
    final value = _production_companies;
    if (value == null) return null;
    if (_production_companies is EqualUnmodifiableListView)
      return _production_companies;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<ShowSeason>? _seasons;
  @override
  List<ShowSeason>? get seasons {
    final value = _seasons;
    if (value == null) return null;
    if (_seasons is EqualUnmodifiableListView) return _seasons;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'TvshowDetails(overview: $overview, backdrop_path: $backdrop_path, first_air_date: $first_air_date, adult: $adult, vote_average: $vote_average, vote_count: $vote_count, genres: $genres, popularity: $popularity, original_language: $original_language, episode_run_time: $episode_run_time, in_production: $in_production, last_air_date: $last_air_date, number_of_episodes: $number_of_episodes, number_of_seasons: $number_of_seasons, status: $status, production_companies: $production_companies, seasons: $seasons)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TvshowDetailsImpl &&
            (identical(other.overview, overview) ||
                other.overview == overview) &&
            (identical(other.backdrop_path, backdrop_path) ||
                other.backdrop_path == backdrop_path) &&
            (identical(other.first_air_date, first_air_date) ||
                other.first_air_date == first_air_date) &&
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
                .equals(other._episode_run_time, _episode_run_time) &&
            (identical(other.in_production, in_production) ||
                other.in_production == in_production) &&
            (identical(other.last_air_date, last_air_date) ||
                other.last_air_date == last_air_date) &&
            (identical(other.number_of_episodes, number_of_episodes) ||
                other.number_of_episodes == number_of_episodes) &&
            (identical(other.number_of_seasons, number_of_seasons) ||
                other.number_of_seasons == number_of_seasons) &&
            (identical(other.status, status) || other.status == status) &&
            const DeepCollectionEquality()
                .equals(other._production_companies, _production_companies) &&
            const DeepCollectionEquality().equals(other._seasons, _seasons));
  }

  @JsonKey(ignore: true)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      overview,
      backdrop_path,
      first_air_date,
      adult,
      vote_average,
      vote_count,
      const DeepCollectionEquality().hash(_genres),
      popularity,
      original_language,
      const DeepCollectionEquality().hash(_episode_run_time),
      in_production,
      last_air_date,
      number_of_episodes,
      number_of_seasons,
      status,
      const DeepCollectionEquality().hash(_production_companies),
      const DeepCollectionEquality().hash(_seasons));

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$TvshowDetailsImplCopyWith<_$TvshowDetailsImpl> get copyWith =>
      __$$TvshowDetailsImplCopyWithImpl<_$TvshowDetailsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$TvshowDetailsImplToJson(
      this,
    );
  }
}

abstract class _TvshowDetails implements TvshowDetails {
  const factory _TvshowDetails(
      {final String overview,
      final String? backdrop_path,
      final String? first_air_date,
      final bool adult,
      final double vote_average,
      final int vote_count,
      final List<Genre> genres,
      final double popularity,
      final String original_language,
      final List<int>? episode_run_time,
      final bool? in_production,
      final String? last_air_date,
      final int? number_of_episodes,
      final int? number_of_seasons,
      final String? status,
      final List<ProductionCompany>? production_companies,
      final List<ShowSeason>? seasons}) = _$TvshowDetailsImpl;

  factory _TvshowDetails.fromJson(Map<String, dynamic> json) =
      _$TvshowDetailsImpl.fromJson;

  @override
  String get overview;
  @override //
  String? get backdrop_path;
  @override //
  String? get first_air_date;
  @override //
  bool get adult;
  @override
  double get vote_average;
  @override //
  int get vote_count;
  @override //
  List<Genre> get genres;
  @override
  double get popularity;
  @override //
  String get original_language;
  @override //
  List<int>? get episode_run_time;
  @override
  bool? get in_production;
  @override
  String? get last_air_date;
  @override
  int? get number_of_episodes;
  @override
  int? get number_of_seasons;
  @override
  String? get status;
  @override
  List<ProductionCompany>? get production_companies;
  @override
  List<ShowSeason>? get seasons;
  @override
  @JsonKey(ignore: true)
  _$$TvshowDetailsImplCopyWith<_$TvshowDetailsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
