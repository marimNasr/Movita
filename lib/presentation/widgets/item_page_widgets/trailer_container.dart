import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';
import 'package:movita/domain/models/TMDB_Api_models/media_trailer/trailer_model.dart';
import 'package:movita/providers/media_provider.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class TrailerContainer extends ConsumerStatefulWidget {
  final int mediaId;
  final String mediaType; // 'movie' or 'tv'
  const TrailerContainer({
    super.key,
    required this.mediaId,
    required this.mediaType,
  });

  @override
  TrailerContainerState createState() => TrailerContainerState();
}

class TrailerContainerState extends ConsumerState<TrailerContainer> {
  YoutubePlayerController? _youtubePlayerController;
  bool _isDisposing = false; // Flag to hide video during disposal
  bool _isLoadingTrailers = false;
  List<TrailerModel>? _currentTrailers;
  int? _currentMediaId;

  // Public methods to control the video from parent widget
  void pauseVideo() {
    if (_youtubePlayerController != null) {
      _youtubePlayerController!.pause();
    }
  }

  void startDisposing() {
    _isDisposing = true;
    if (mounted) {
      setState(() {});
    }
  }

  void disposeController() {
    if (_youtubePlayerController != null) {
      _youtubePlayerController!.pause();
      _youtubePlayerController!.dispose();
      _youtubePlayerController = null;
    }
  }

  @override
  void initState() {
    super.initState();
    _loadTrailers();
  }

  Future<void> _loadTrailers() async {
    if (!mounted) return;

    setState(() {
      _isLoadingTrailers = true;
      _currentTrailers = null;
      _currentMediaId = widget.mediaId;
    });

    try {
      final API_result = await ref
          .read(mediaRepositoryProvider)
          .fetchMediaTrailers(
            mediaId: widget.mediaId,
            mediaType: widget.mediaType,
          );

      if (!mounted) return;

      API_result.fold(
        (error) {
          setState(() {
            _isLoadingTrailers = false;
            _currentTrailers = null;
          });
        },
        (response) {
          setState(() {
            _isLoadingTrailers = false;
            _currentTrailers = response.results.isNotEmpty
                ? response.results
                : null;
          });
        },
      );
    } catch (e) {
      if (mounted) {
        setState(() {
          _isLoadingTrailers = false;
          _currentTrailers = null;
        });
      }
    }
  }

  @override
  void didUpdateWidget(TrailerContainer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.mediaId != widget.mediaId) {
      // Dispose the old controller and reset for new media
      _youtubePlayerController?.dispose();
      _youtubePlayerController = null;
      // Load trailers for new media
      _loadTrailers();
    }
  }

  @override
  void dispose() {
    // Controller disposal is now handled by the parent ItemPage
    // to ensure proper timing during navigation
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // If disposing, show loading indicator to hide video immediately
    if (_isDisposing) {
      return SizedBox(
        height: ScreenSize.width * 9 / 16,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    // Show loading while fetching trailers
    if (_isLoadingTrailers) {
      return SizedBox(
        height: ScreenSize.width * 9 / 16,
        child: const Center(child: CircularProgressIndicator()),
      );
    }

    // Show trailers if available
    final trailers = _currentTrailers;
    if (trailers != null && trailers.isNotEmpty) {
      TrailerModel? officialTrailer = trailers.firstWhere(
        (trailer) => trailer.official && trailer.site == 'YouTube',
        orElse: () => trailers.first,
      );
      final expectedVideoId = officialTrailer.key;

      // Check if controller exists and has the correct video
      if (_youtubePlayerController == null ||
          _youtubePlayerController!.initialVideoId != expectedVideoId) {
        // Dispose old controller asynchronously to avoid disposing during build
        final oldController = _youtubePlayerController;
        if (oldController != null) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            oldController.dispose();
          });
        }
        // Create new controller with correct video
        _youtubePlayerController = YoutubePlayerController(
          initialVideoId: expectedVideoId,
          flags: const YoutubePlayerFlags(autoPlay: false, mute: false),
        );
      }
      return Container(
        height: ScreenSize.width * 9 / 16, // 16:9 aspect ratio
        decoration: BoxDecoration(
          //make thik border with secondary color
          border: Border.all(
            color: AppTheme.neutralColor,
            width: ScreenSize.width * 0.008,
          ),
          borderRadius: BorderRadius.circular(ScreenSize.width * 0.02),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ScreenSize.width * 0.02),
          child: YoutubePlayer(
            controller: _youtubePlayerController!,
            showVideoProgressIndicator: true,
            progressColors: const ProgressBarColors(
              playedColor: AppTheme.secondaryColor,
              handleColor: AppTheme.neutralColor,
            ),
          ),
        ),
      );
    } else {
      // No trailers available
      return Container(
        height: ScreenSize.width * 9 / 16, // 16:9 aspect ratio
        decoration: BoxDecoration(
          //make thik border with secondary color
          border: Border.all(
            color: AppTheme.neutralColor,
            width: ScreenSize.width * 0.008,
          ),
          borderRadius: BorderRadius.circular(ScreenSize.width * 0.02),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(ScreenSize.width * 0.02),
          child: const Center(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.videocam_off, color: AppTheme.neutralColor),
                SizedBox(width: 8),
                Text('No trailers available'),
              ],
            ),
          ),
        ),
      );
    }
  }
}
