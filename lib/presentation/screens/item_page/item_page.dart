import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/credits/credits_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/movies/movie_details_model.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_Details/tv/tvShow_details_model.dart';
import 'package:movita/presentation/widgets/item_page_widgets/Details_row.dart';
import 'package:movita/presentation/widgets/item_page_widgets/Expanded_overview.dart';
import 'package:movita/presentation/widgets/item_page_widgets/about_media_table.dart';
import 'package:movita/presentation/widgets/item_page_widgets/buttons_row.dart';
import 'package:movita/presentation/widgets/item_page_widgets/scrollable_list.dart';
import 'package:movita/presentation/widgets/item_page_widgets/sections_label.dart';
import 'package:movita/presentation/widgets/item_page_widgets/trailer_container.dart';
import 'package:movita/providers/media_provider.dart';

class ItemPage extends ConsumerStatefulWidget {
  final Movie mediaItem;
  const ItemPage({super.key, required this.mediaItem});
  static const String routeName = '/itemPage';

  @override
  ConsumerState<ItemPage> createState() => _ItemPageState();
}

class _ItemPageState extends ConsumerState<ItemPage> {
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<TrailerContainerState> _trailerKey =
      GlobalKey<TrailerContainerState>();
  bool _isNavigatingBack = false; // flag to prevent duplicate handling
  // Local state for cast data
  bool _isloading = false;
  List<Credits>? _currentCast;
  List<Movie>? _currentSimilarMedia;
  List<Movie>? _currentRecommendedMedia;
  int? _currentMediaId;
  // Local state for details
  bool _isLoadingDetails = false;
  dynamic _currentDetails; // MovieDetails or TvshowDetails

  // How It Works Now:
  // User presses back → onPopInvokedWithResult triggers immediately
  // Video hides instantly → Loading spinner appears
  // Video pauses → Playback stops
  // Navigation proceeds → Smooth slide transition
  // Controller disposes → Cleanup happens after transition

  // Result:
  // Zero flashing: Video disappears the instant back is pressed
  // Immediate feedback: Loading spinner provides visual continuity
  // Smooth transitions: No visual glitches during navigation
  // Proper cleanup: Video controller disposed after transition completes

  @override
  void dispose() {
    // Immediately hide the video player to prevent flashing
    final trailerState = _trailerKey.currentState;
    if (trailerState != null) {
      trailerState.startDisposing();
    }

    // Pause video and dispose controller after UI has updated
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final trailerState = _trailerKey.currentState;
      if (trailerState != null) {
        trailerState.pauseVideo();
        // Dispose controller after a short delay to ensure smooth transition
        Future.delayed(const Duration(milliseconds: 200), () {
          trailerState.disposeController();
        });
      }
    });
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _loadCastData();
    _loadDetailsData();
    _loadSimilarMediaData();
    _loadRecommendedMediaData();
  }

  Future<void> _loadDetailsData() async {
    if (!mounted) return;

    setState(() {
      _isLoadingDetails = true;
      _currentDetails = null;
    });

    try {
      final mediaType = widget.mediaItem.isMovie ? 'movie' : 'tv';
      final API_result = mediaType == 'movie'
          ? await ref
                .read(mediaRepositoryProvider)
                .fetchMovieDetails(movieId: widget.mediaItem.id)
          : await ref
                .read(mediaRepositoryProvider)
                .fetchTVShowDetails(tvShowId: widget.mediaItem.id);

      if (!mounted) return;

      API_result.fold(
        (error) {
          setState(() {
            _isLoadingDetails = false;
            _currentDetails = null;
          });
        },
        (response) {
          setState(() {
            _isLoadingDetails = false;
            _currentDetails = response;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingDetails = false;
          _currentDetails = null;
        });
      }
    }
  }

  Future<void> _loadCastData() async {
    if (!mounted) return;

    setState(() {
      _isloading = true;
      _currentCast = null;
      _currentMediaId = widget.mediaItem.id;
    });

    try {
      final mediaType = widget.mediaItem.isMovie ? 'movie' : 'tv';
      final API_result = await ref
          .read(mediaRepositoryProvider)
          .fetchMediaCredits(
            mediaId: widget.mediaItem.id,
            mediaType: mediaType,
          );

      if (!mounted) return;

      API_result.fold(
        (error) {
          setState(() {
            _isloading = false;
            _currentCast = null;
          });
        },
        (response) {
          setState(() {
            _isloading = false;
            _currentCast = response.cast;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isloading = false;
          _currentCast = null;
        });
      }
    }
  }

  Future<void> _loadSimilarMediaData() async {
    if (!mounted) return;

    setState(() {
      _isloading = true;
      _currentSimilarMedia = null;
      _currentMediaId = widget.mediaItem.id;
    });

    try {
      final mediaType = widget.mediaItem.isMovie ? 'movie' : 'tv';
      final API_result = await ref
          .read(mediaRepositoryProvider)
          .similarMedia(mediaId: widget.mediaItem.id, mediaType: mediaType);

      if (!mounted) return;

      API_result.fold(
        (error) {
          setState(() {
            _isloading = false;
            _currentSimilarMedia = null;
          });
        },
        (response) {
          setState(() {
            _isloading = false;
            _currentSimilarMedia = response.results;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isloading = false;
          _currentSimilarMedia = null;
        });
      }
    }
  }

  Future<void> _loadRecommendedMediaData() async {
    if (!mounted) return;

    setState(() {
      _isloading = true;
      _currentRecommendedMedia = null;
      _currentMediaId = widget.mediaItem.id;
    });

    try {
      final mediaType = widget.mediaItem.isMovie ? 'movie' : 'tv';
      final API_result = await ref
          .read(mediaRepositoryProvider)
          .recommendedMedia(mediaId: widget.mediaItem.id, mediaType: mediaType);

      if (!mounted) return;

      API_result.fold(
        (error) {
          setState(() {
            _isloading = false;
            _currentRecommendedMedia = null;
          });
        },
        (response) {
          setState(() {
            _isloading = false;
            _currentRecommendedMedia = response.results;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isloading = false;
          _currentRecommendedMedia = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final String mediaType = widget.mediaItem.isMovie ? 'movie' : 'tv';

    // Check if details are still loading
    if (_isLoadingDetails || _currentDetails == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final String title = mediaType == 'movie'
        ? widget.mediaItem.title ?? 'Unknown Title'
        : widget.mediaItem.name ?? 'Unknown Title';

    final double rating = widget.mediaItem.isMovie
        ? (_currentDetails as MovieDetails).vote_average
        : (_currentDetails as TvshowDetails).vote_average;

    final String runtimeText;
    if (widget.mediaItem.isMovie) {
      final MovieDetails details = _currentDetails as MovieDetails;
      final int? runtime = details.runtime;
      runtimeText = (runtime != null && runtime > 0)
          ? '${(runtime / 60).floor()}h ${runtime % 60}m'
          : 'N/A';
    } else {
      final TvshowDetails details = _currentDetails as TvshowDetails;
      final int? seasons = details.number_of_seasons;
      final int? episodes = details.number_of_episodes;
      if (seasons != null && episodes != null && seasons > 0 && episodes > 0) {
        runtimeText = 'S: $seasons | E: $episodes';
      } else {
        runtimeText = 'N/A';
      }
    }

    // format rating
    final String ratingText = (rating > 0) ? rating.toStringAsFixed(1) : 'N/A';
    final String overview = widget.mediaItem.isMovie
        ? (_currentDetails as MovieDetails).overview
        : (_currentDetails as TvshowDetails).overview;

    final List<Credits>? cast = _currentCast;
    final List<Movie>? similarMedia = _currentSimilarMedia;
    final List<Movie>? recommendedMedia = _currentRecommendedMedia;

    return PopScope(
      onPopInvokedWithResult: (didPop, result) async {
        //onPopInvokedWithResult to detect when back navigation starts
        if (didPop && !_isNavigatingBack) {
          _isNavigatingBack = true;
          // Immediately hide and pause the video when back navigation starts
          final trailerState = _trailerKey.currentState;
          if (trailerState != null) {
            trailerState.startDisposing();
            trailerState.pauseVideo();
          }
        }
      },
      child: SafeArea(
        child: Scaffold(
          body: SingleChildScrollView(
            controller: _scrollController,
            child: Padding(
              padding: EdgeInsets.all(ScreenSize.width * 0.05),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TrailerContainer(
                    key: _trailerKey,
                    mediaId: widget.mediaItem.id,
                    mediaType: mediaType,
                  ),
                  SizedBox(height: ScreenSize.height * 0.03),
                  Center(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.displayMedium!
                          .copyWith(
                            color: AppTheme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  SizedBox(height: ScreenSize.height * 0.04),
                  DetailsRow(
                    rightIcon: Icon(
                      widget.mediaItem.isMovie ? Icons.access_time : Icons.tv,

                      color: AppTheme.goldenColor,
                      size: ScreenSize.height * 0.026,
                    ),
                    rightDetail: runtimeText,
                    rightDetailColor: AppTheme.goldenColor,
                    leftIcon: Icon(
                      Icons.star,
                      color: AppTheme.goldenColor,
                      size: ScreenSize.height * 0.028,
                    ),
                    leftDetail: ratingText,
                    leftDetailColor: AppTheme.primaryColor,
                  ),

                  SizedBox(height: ScreenSize.height * 0.03),
                  SectionsLabel(label: 'storyline'),
                  SizedBox(height: ScreenSize.height * 0.015),
                  ExpandedOverview(overview: overview),
                  SizedBox(height: ScreenSize.height * 0.03),
                  ButtonsRow(),
                  SizedBox(height: ScreenSize.height * 0.05),

                  SectionsLabel(label: "actors"),
                  SizedBox(height: ScreenSize.height * 0.015),
                  ScrollableList(cast: cast),
                  SizedBox(height: ScreenSize.height * 0.03),
                  SectionsLabel(
                    label:
                        "about the ${mediaType == 'movie' ? 'movie' : 'show'}",
                  ),
                  SizedBox(height: ScreenSize.height * 0.02),
                  AboutMediaTableRow(title: "title", info: title),
                  AboutMediaTableRow(
                    title: "Genre",
                    info: (_currentDetails as dynamic).genres
                        .map((g) => g.name)
                        .join(', '),
                  ),
                  AboutMediaTableRow(
                    title: "release date",
                    info: widget.mediaItem.isMovie
                        ? (_currentDetails as MovieDetails).release_date ??
                              'N/A'
                        : (_currentDetails as TvshowDetails).first_air_date ??
                              'N/A',
                  ),
                  AboutMediaTableRow(
                    title: widget.mediaItem.isMovie
                        ? "production companies"
                        : "production networks",
                    info: (_currentDetails as dynamic).production_companies!
                        .map((pc) => pc.name)
                        .join(', '),
                  ),
                  AboutMediaTableRow(
                    title: "original language",
                    info: (_currentDetails as dynamic).original_language
                        .toUpperCase(),
                  ),
                  AboutMediaTableRow(
                    title: "status",
                    info: (_currentDetails as dynamic).status!,
                  ),

                  if (widget.mediaItem.isMovie)
                    AboutMediaTableRow(
                      title: "collection",
                      info:
                          (_currentDetails as MovieDetails)
                              .belongs_to_collection
                              ?.name ??
                          'N/A',
                    ),
                  if (!widget.mediaItem.isMovie) ...[
                    AboutMediaTableRow(
                      title: "in production",
                      info: (_currentDetails as TvshowDetails).in_production!
                          ? 'Yes'
                          : 'No',
                    ),
                    AboutMediaTableRow(
                      title: "seasons",
                      info: (_currentDetails as TvshowDetails).number_of_seasons
                          .toString(),
                    ),
                    AboutMediaTableRow(
                      title: "episodes",
                      info: (_currentDetails as TvshowDetails)
                          .number_of_episodes
                          .toString(),
                    ),
                    AboutMediaTableRow(
                      title: "episode time",
                      info:
                          (_currentDetails as TvshowDetails).episode_run_time !=
                                  null &&
                              (_currentDetails as TvshowDetails)
                                  .episode_run_time!
                                  .isNotEmpty
                          ? '${(_currentDetails as TvshowDetails).episode_run_time!.first} min'
                          : 'N/A',
                    ),
                  ],
                  SizedBox(height: ScreenSize.height * 0.03),
                  SectionsLabel(
                    label:
                        "Similar ${mediaType == 'movie' ? 'movies' : 'shows'}",
                  ),
                  SizedBox(height: ScreenSize.height * 0.015),
                  ScrollableList(media: similarMedia),
                  SizedBox(height: ScreenSize.height * 0.03),
                  SectionsLabel(
                    label:
                        "Recommended ${mediaType == 'movie' ? 'movies' : 'shows'}",
                  ),
                  SizedBox(height: ScreenSize.height * 0.015),
                  ScrollableList(media: recommendedMedia),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
