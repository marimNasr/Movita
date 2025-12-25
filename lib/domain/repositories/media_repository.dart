import 'package:dartz/dartz.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_response.dart';
import 'package:movita/domain/models/TMDB_Api_models/credits/credits_response_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/movies/movie_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/tv/tvShow_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_trailer/trailer_response_model.dart';

abstract class MediaRepository {
  Future<Either<String, MediaResponse>> fetchMoviesList({
    bool includeAdult = false,
    bool includeVideo = true,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  });

  Future<Either<String, MediaResponse>> fetchTVShowsList({
    bool includeAdult = false,
    bool includeNullFirstAirDates = false,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  });

  Future<Either<String, TrailerResponse>> fetchMediaTrailers({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
  });

  Future<Either<String, MovieDetails>> fetchMovieDetails({
    required int movieId,
    String language = 'en-US',
  });

  Future<Either<String, TvshowDetails>> fetchTVShowDetails({
    required int tvShowId,
    String language = 'en-US',
  });

  Future<Either<String, CreditsResponse>> fetchMediaCredits({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
  });

  Future<Either<String, MediaResponse>> similarMedia({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
    int page = 1,
  });

  Future<Either<String, MediaResponse>> recommendedMedia({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
    int page = 1,
  });
}
