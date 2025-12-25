import 'package:dartz/dartz.dart';
import 'package:movita/core/http_request_handling/Dio/API/api_consumer.dart';
import 'package:movita/core/http_request_handling/Dio/API/Endpoints.dart';
import 'package:movita/core/storage/cache_service.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/credits/credits_response_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/movies/movie_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/tv/tvShow_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_trailer/trailer_response_model.dart';
import 'package:movita/domain/repositories/media_repository.dart';

class MediaRepositoryImpl implements MediaRepository {
  final APIConsumer api;
  final cacheService = CacheService();

  MediaRepositoryImpl({required this.api});

  @override
  Future<Either<String, MediaResponse>> fetchMoviesList({
    bool includeAdult = false,
    bool includeVideo = true,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  }) async {
    try {
      final response = await api.get(
        Endpoints.movieList,
        queryParameters: {
          'include_adult': includeAdult,
          'include_video': includeVideo,
          'language': language,
          'page': page,
          'sort_by': sortBy,
        },
      );
      final mediaResponse = MediaResponse.fromJson(response);
      if (mediaResponse.results.isNotEmpty) {
        await cacheService.saveTMDBMoviesList(mediaResponse.results);
      }
      return Right(mediaResponse);
    } catch (e) {
      return Left("Error loading movies list: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, MediaResponse>> fetchTVShowsList({
    bool includeAdult = false,
    bool includeNullFirstAirDates = false,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  }) async {
    try {
      final response = await api.get(
        Endpoints.tvList,
        queryParameters: {
          'include_adult': includeAdult,
          'include_null_first_air_dates': includeNullFirstAirDates,
          'language': language,
          'page': page,
          'sort_by': sortBy,
        },
      );

      final mediaResponse = MediaResponse.fromJson(response);
      if (mediaResponse.results.isNotEmpty) {
        await cacheService.saveTMDBShowsList(mediaResponse.results);
      }
      return Right(mediaResponse);
    } catch (e) {
      return Left("Error loading TV shows list: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, TrailerResponse>> fetchMediaTrailers({
    required int mediaId,
    required String mediaType,
    String language = 'en-US',
  }) async {
    try {
      final endpoint = Endpoints.mediaTrailer
          .replaceFirst("{type}", mediaType)
          .replaceFirst("{id}", mediaId.toString());

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final trailerResponse = TrailerResponse.fromJson(response);
      return Right(trailerResponse);
    } catch (e) {
      return Left("Error loading media trailers: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, CreditsResponse>> fetchMediaCredits({
    required int mediaId,
    required String mediaType,
    String language = 'en-US',
  }) async {
    try {
      final endpoint = Endpoints.mediaCredits
          .replaceFirst("{type}", mediaType)
          .replaceFirst("{id}", mediaId.toString());

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final mediaCredits = CreditsResponse.fromJson(response);
      return Right(mediaCredits);
    } catch (e) {
      return Left("Error loading media credits: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, MovieDetails>> fetchMovieDetails({
    required int movieId,
    String language = 'en-US',
  }) async {
    try {
      final endpoint = Endpoints.movieDetails.replaceFirst(
        "{id}",
        movieId.toString(),
      );

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final movieDetails = MovieDetails.fromJson(response);
      return Right(movieDetails);
    } catch (e) {
      return Left("Error loading movie details: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, TvshowDetails>> fetchTVShowDetails({
    required int tvShowId,
    String language = 'en-US',
  }) async {
    try {
      final endpoint = Endpoints.tvShowDetails.replaceFirst(
        "{id}",
        tvShowId.toString(),
      );

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final tvshowDetails = TvshowDetails.fromJson(response);
      return Right(tvshowDetails);
    } catch (e) {
      return Left("Error loading TV show details: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, MediaResponse>> recommendedMedia({
    required int mediaId,
    required String mediaType,
    String language = 'en-US',
    int page = 1,
  }) async {
    try {
      final endpoint = Endpoints.recommendedMedia
          .replaceFirst("{type}", mediaType)
          .replaceFirst("{id}", mediaId.toString());

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final recommendedMedia = MediaResponse.fromJson(response);
      return Right(recommendedMedia);
    } catch (e) {
      return Left("Error loading recommended media: ${e.toString()}");
    }
  }

  @override
  Future<Either<String, MediaResponse>> similarMedia({
    required int mediaId,
    required String mediaType,
    String language = 'en-US',
    int page = 1,
  }) async {
    try {
      final endpoint = Endpoints.similarMedia
          .replaceFirst("{type}", mediaType)
          .replaceFirst("{id}", mediaId.toString());

      final response = await api.get(
        endpoint,
        queryParameters: {'language': language},
      );

      final similarMedia = MediaResponse.fromJson(response);
      return Right(similarMedia);
    } catch (e) {
      return Left("Error loading similar media: ${e.toString()}");
    }
  }
}
