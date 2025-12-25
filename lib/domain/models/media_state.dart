import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/credits/credits_response_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/movies/movie_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/tv/tvShow_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_trailer/trailer_model.dart';

class MediaState {
  final List<Movie> movies;
  final List<Movie> tvShows;
  final int totalPages;
  // trailer
  final List<TrailerModel>? trailers;
  // movie details
  final MovieDetails? movieDetails;
  // tv show details
  final TvshowDetails? tvShowDetails;
  // media credits
  final CreditsResponse? mediaCredits;
  // similar media
  final List<Movie>? similarMedia;
  // recommended media
  final List<Movie>? recommendedMedia;

  const MediaState({
    this.movies = const [],
    this.tvShows = const [],
    this.totalPages = 0,
    this.trailers,
    this.movieDetails,
    this.tvShowDetails,
    this.mediaCredits,
    this.similarMedia,
    this.recommendedMedia,
  });

  MediaState copyWith({
    List<Movie>? movies,
    List<Movie>? tvShows,
    int? totalPages,
    List<TrailerModel>? trailers,
    MovieDetails? movieDetails,
    TvshowDetails? tvShowDetails,
    CreditsResponse? mediaCredits,
    List<Movie>? similarMedia,
    List<Movie>? recommendedMedia,
  }) {
    return MediaState(
      movies: movies ?? this.movies,
      tvShows: tvShows ?? this.tvShows,
      totalPages: totalPages ?? this.totalPages,
      trailers: trailers ?? this.trailers,
      movieDetails: movieDetails ?? this.movieDetails,
      tvShowDetails: tvShowDetails ?? this.tvShowDetails,
      mediaCredits: mediaCredits ?? this.mediaCredits,
      similarMedia: similarMedia ?? this.similarMedia,
      recommendedMedia: recommendedMedia ?? this.recommendedMedia,
    );
  }
}
