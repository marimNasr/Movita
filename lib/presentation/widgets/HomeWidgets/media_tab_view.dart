import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/domain/models/TMDB_Api_models/Media_shows_models/media_model.dart';
import 'package:movita/presentation/widgets/HomeWidgets/clickable_media_container.dart';
import 'package:movita/providers/media_provider.dart';
import 'package:movita/providers/network/connectivity.dart';

class MediaTabView extends ConsumerStatefulWidget {
  final bool isMovies;

  const MediaTabView({super.key, required this.isMovies});

  @override
  ConsumerState<MediaTabView> createState() => MediaTabViewState();
}

// Keep state alive when switching tabs
// This prevents reloading data when switching between Movies and TV Shows tabs
// by preserving the widget state in memory.
class MediaTabViewState extends ConsumerState<MediaTabView>
    with AutomaticKeepAliveClientMixin {
  late final PagingController<int, Movie>
  _pagingController; // Paging controller for infinite scrolling
  late final ScrollController
  _scrollController; // Scroll controller for scrolling to top
  late final Map<int, List<Movie>> _genreMovies;

  // Genre map for TMDB
  static const Map<int, String> _genreMap = {
    28: 'Action',
    12: 'Adventure',
    16: 'Animation',
    35: 'Comedy',
    80: 'Crime',
    99: 'Documentary',
    18: 'Drama',
    10751: 'Family',
    14: 'Fantasy',
    36: 'History',
    27: 'Horror',
    10402: 'Music',
    9648: 'Mystery',
    10749: 'Romance',
    878: 'Science Fiction',
    10770: 'TV Movie',
    53: 'Thriller',
    10752: 'War',
    37: 'Western',
  };

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    _genreMovies = {};

    _pagingController = PagingController<int, Movie>(
      //explain how is getNextPageKey works
      // It determines the key for the next page to be fetched based on the current state.
      // If the last page fetched was empty, it returns null to indicate no more pages.
      // Otherwise, it returns the next page key to continue pagination.
      // what it does if it returns null?
      // If it returns null, the pagination will stop and no further pages will be fetched.
      getNextPageKey: (state) =>
          state.lastPageIsEmpty ? null : state.nextIntPageKey,

      fetchPage: (pageKey) async {
        final notifier = ref.read(mediaProvider.notifier);

        final newItems = widget.isMovies
            ? await notifier.loadMovies(page: pageKey)
            : await notifier.loadTVShows(page: pageKey);

        // Group new items by genre
        for (var movie in newItems) {
          for (var genreId in movie.genre_ids) {
            _genreMovies.putIfAbsent(genreId, () => []).add(movie);
          }
        }
        setState(() {});

        return newItems;
      },
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _pagingController.dispose();
    super.dispose();
  }

  // Scroll to top method for home icon
  void scrollToTop() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  // override wantKeepAlive to true
  @override
  bool get wantKeepAlive => true; // Keep state alive when switching tabs

  @override
  Widget build(BuildContext context) {
    // it ensures that the keep-alive functionality works correctly.
    // without this line, the widget might not retain its state as expected.
    //how?
    // By calling super.build(context), it integrates the keep-alive mechanism
    // into the widget's build process, ensuring that the state is preserved.
    super.build(context); // Important for AutomaticKeepAliveClientMixin

    // 🔄 No longer watching mediaProvider to avoid shared error states between tabs
    // The paging controller handles data and errors independently

    final connectivityStatus = ref.watch(connectivityProvider);

    ref.listen<AsyncValue<NetworkStatus>>(connectivityProvider, (
      previous,
      next,
    ) {
      final prev = previous?.valueOrNull;
      final curr = next.valueOrNull;

      if (prev == NetworkStatus.disconnected &&
          curr == NetworkStatus.connected) {
        /// 👈 ONLY if nothing is loaded yet
        _pagingController.refresh();
      }
    });

    return connectivityStatus.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text('Error: $error')),
      data: (data) {
        // Your data handling widget here
        return PagingListener(
          controller: _pagingController,
          builder: (context, state, fetchNextPage) {
            return RefreshIndicator(
              // 🔄 Pull to refresh functionality
              onRefresh: () async {
                _pagingController
                    .refresh(); // this cancels ongoing requests and fetches first page again
              },
              child: PagedGridView<int, Movie>(
                // 🏠 Scroll controller for home icon navigation
                // This allows scrolling to top when home icon is tapped
                scrollController: _scrollController,
                state: state,
                fetchNextPage: fetchNextPage,
                padding: EdgeInsets.only(
                  left: ScreenSize.width * 0.02,
                  right: ScreenSize.width * 0.02,
                  top: ScreenSize.height * 0.04,
                  bottom: ScreenSize.height * 0.02,
                ),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: ScreenSize.height * 0.03,
                  crossAxisSpacing: ScreenSize.width * 0.1,
                  childAspectRatio: 0.7,
                ),
                builderDelegate: PagedChildBuilderDelegate<Movie>(
                  itemBuilder: (context, item, index) {
                    return ClickableMediaContainer(media: item);
                  },

                  newPageProgressIndicatorBuilder: (_) =>
                      const Center(child: CircularProgressIndicator()),

                  newPageErrorIndicatorBuilder: (_) =>
                      const Center(child: Text('Failed to load more')),

                  // 🚫 No items found indicator with retry button
                  // This shows when there are no items in the list
                  noItemsFoundIndicatorBuilder: (_) => Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.inbox,
                          size: ScreenSize.height * 0.08,
                          color: Colors.grey,
                        ),
                        SizedBox(height: ScreenSize.height * 0.02),
                        const Text('No items found'),
                        SizedBox(height: ScreenSize.height * 0.02),
                        ElevatedButton(
                          onPressed: () {
                            _pagingController.refresh();
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
