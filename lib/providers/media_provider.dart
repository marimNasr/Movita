import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/http_request_handling/Dio/API/dioConsumer.dart';
import 'package:movita/core/storage/cache_service.dart';
import 'package:movita/data/repositories/media_repository_impl.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/domain/models/media_state.dart';
import 'package:movita/domain/repositories/media_repository.dart';
import 'package:movita/providers/core_providers.dart';

final mediaProvider = AsyncNotifierProvider<MediaNotifier, MediaState>(
  MediaNotifier.new,
);

final mediaCacheServiceProvider = Provider<CacheService>((ref) {
  final cacheService = CacheService(); // Initialize the cache service
  cacheService.init();
  return cacheService;
});

// Current home tab index
// what does it do?
// This provider holds the index of the currently selected tab in the home screen.
final homeTabIndexProvider = StateProvider<int>((ref) => 0);

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  final repository = MediaRepositoryImpl(api: ref.watch(apiConsumerProvider));
  return repository;
});

class MediaNotifier extends AsyncNotifier<MediaState> {
  late final MediaRepository _repo;
  late final CacheService _cache;
  //build method to initialize the state
  // what does it means?
  // it means that when the MediaNotifier is created, the build method is called to set up the initial state of the MediaState.
  @override
  Future<MediaState> build() async {
    // Initialize repository and cache service
    _repo = ref.read(mediaRepositoryProvider);
    _cache = ref.read(mediaCacheServiceProvider);

    // Load cached data first
    final cachedMovies = await _cache.getCachedTMDBMoviesList();
    final cachedTVShows = await _cache.getCachedTMDBShowsList();

    final moviesList = cachedMovies != null
        ? cachedMovies.map((e) => Movie.fromJson(e)).toList()
        : <Movie>[];
    final tvShowsList = cachedTVShows != null
        ? cachedTVShows.map((e) => Movie.fromJson(e)).toList()
        : <Movie>[];

    // If no cached movies, load from API
    if (moviesList.isEmpty) {
      try {
        final API_result = await _repo.fetchMoviesList(
          includeAdult: true,
          includeVideo: true,
          language: 'en-US',
          page: 1,
          sortBy: 'popularity.desc',
        );

        await API_result.fold(
          (error) async {
            // Return cached state even if API fails
            return;
          },
          (response) async {
            await _cache.saveTMDBMoviesList(response.results);
            // Update movies list with API data
            moviesList.clear();
            moviesList.addAll(response.results);
          },
        );
      } catch (e) {
        // If API fails, continue with cached data (empty or not)
      }
    }

    // Return state with data ready
    return MediaState(movies: moviesList, tvShows: tvShowsList);
  }

  Future<List<Movie>> loadMovies({
    bool includeAdult = false,
    bool includeVideo = true,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  }) async {
    // Get current state or initialize an empty MediaState if null
    // what currentstate could be?
    // currentState could be the existing list of movies and tv shows already loaded in the state
    // or an empty MediaState if nothing has been loaded yet.
    final currentState = state.valueOrNull ?? const MediaState();
    // state = const AsyncLoading();

    try {
      // Call API to fetch movies for the requested page
      final API_result = await _repo.fetchMoviesList(page: page);

      // This will hold only the new items for the current page
      List<Movie> newItems = [];

      // Fold handles success or error from API
      API_result.fold(
        (error) async {
          // fallback to cache
          final cached = await _cache.getCachedTMDBMoviesList();
          if (cached != null && cached.isNotEmpty) {
            state = AsyncData(
              currentState.copyWith(
                movies: cached.map((e) => Movie.fromJson(e)).toList(),
              ),
            );
            newItems = cached.map((e) => Movie.fromJson(e)).toList();
          } else {
            state = AsyncError(error, StackTrace.current);
          }
        },
        (response) {
          // Append the new items to the already loaded movies in state
          final updatedMovies = [...currentState.movies, ...response.results];
          // Save the new page to cache
          _cache.saveTMDBMoviesList(updatedMovies);

          // Update provider state with the full accumulated list
          state = AsyncData(
            currentState.copyWith(
              movies: updatedMovies,
              totalPages: response.totalPages,
            ),
          );

          // Return only the new items for PagingController
          newItems = response.results;
        },
      );

      // Important: PagingController expects only the new page items
      return newItems;
    } catch (e, st) {
      // If an exception occurs, set state as AsyncError
      state = AsyncError(e, st);

      // Return empty list to avoid breaking PagingController
      return [];
    }
  }

  Future<List<Movie>> loadTVShows({
    bool includeAdult = false,
    bool includeNullFirstAirDates = false,
    String language = 'en-US',
    int page = 1,
    String sortBy = 'popularity.desc',
  }) async {
    // Get current state or initialize an empty MediaState if null
    final currentState = state.valueOrNull ?? const MediaState();

    try {
      // Call API to fetch TV shows for the requested page
      final API_result = await _repo.fetchTVShowsList(page: page);

      // This will hold only the new items for the current page
      List<Movie> newItems = [];

      // Handle success or error from API
      API_result.fold(
        (error) async {
          // fallback to cache
          final cached = await _cache.getCachedTMDBShowsList();
          if (cached != null && cached.isNotEmpty) {
            state = AsyncData(
              currentState.copyWith(
                tvShows: cached.map((e) => Movie.fromJson(e)).toList(),
              ),
            );
            newItems = cached.map((e) => Movie.fromJson(e)).toList();
          } else {
            state = AsyncError(error, StackTrace.current);
          }
        },
        (response) {
          // Save new TV show page to cache
          _cache.saveTMDBShowsList(response.results);

          // Append new items to already loaded tvShows
          final updatedTV = [...currentState.tvShows, ...response.results];

          // Update provider state with accumulated list
          state = AsyncData(
            currentState.copyWith(
              tvShows: updatedTV,
              totalPages: response.totalPages,
            ),
          );

          // Return only new items for PagingController
          newItems = response.results;
        },
      );

      // Only new page items are returned
      return newItems;
    } catch (e, st) {
      // Exception → update state
      state = AsyncError(e, st);

      // Return empty list for PagingController safety
      return [];
    }
  }

  Future<void> getMediaTrailer({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.fetchMediaTrailers(
        mediaId: mediaId,
        mediaType: mediaType,
      );

      API_result.fold(
        (error) {
          state = AsyncError(error, StackTrace.current);
        },
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(
            currentState.copyWith(
              trailers: response.results.isNotEmpty ? response.results : null,
            ),
          );
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> getMovieDetails({
    required int movieId,
    String language = 'en-US',
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.fetchMovieDetails(movieId: movieId);

      API_result.fold(
        (error) => state = AsyncError(error, StackTrace.current),
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(currentState.copyWith(movieDetails: response));
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> getTVShowDetails({
    required int tvShowId,
    String language = 'en-US',
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.fetchTVShowDetails(tvShowId: tvShowId);

      API_result.fold(
        (error) {
          state = AsyncError(error, StackTrace.current);
        },
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(currentState.copyWith(tvShowDetails: response));
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> getMediaCredits({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.fetchMediaCredits(
        mediaId: mediaId,
        mediaType: mediaType,
      );

      API_result.fold(
        (error) {
          state = AsyncError(error, StackTrace.current);
        },
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(currentState.copyWith(mediaCredits: response));
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> getSimilarMedia({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
    int page = 1,
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.similarMedia(
        mediaId: mediaId,
        mediaType: mediaType,
        page: page,
      );

      API_result.fold(
        (error) {
          state = AsyncError(error, StackTrace.current);
        },
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(
            currentState.copyWith(similarMedia: response.results),
          );
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  Future<void> getRecommendedMedia({
    required int mediaId,
    required String mediaType, // 'movie' or 'tv'
    String language = 'en-US',
    int page = 1,
  }) async {
    state = const AsyncLoading();
    try {
      final API_result = await _repo.recommendedMedia(
        mediaId: mediaId,
        mediaType: mediaType,
        page: page,
      );

      API_result.fold(
        (error) {
          state = AsyncError(error, StackTrace.current);
        },
        (response) {
          final currentState = state.valueOrNull ?? const MediaState();
          state = AsyncData(
            currentState.copyWith(recommendedMedia: response.results),
          );
        },
      );
    } catch (e, st) {
      state = AsyncError(e, st);
    }
  }

  void clearMediaCredits() {
    final currentState = state.valueOrNull ?? const MediaState();
    state = AsyncData(currentState.copyWith(mediaCredits: null));
  }
}
