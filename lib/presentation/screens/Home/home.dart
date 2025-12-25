import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';
import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/presentation/widgets/HomeWidgets/greeting_header.dart';
import 'package:movita/presentation/widgets/HomeWidgets/home_app_bar.dart';
import 'package:movita/presentation/widgets/HomeWidgets/home_tab_bar.dart';
import 'package:movita/presentation/widgets/HomeWidgets/media_tab_view.dart';
import 'package:movita/providers/auth_provider.dart';

/// Home Screen with Movies and TV Shows tabs
///
/// Displays user greeting and provides tab navigation
/// between Movies and TV Shows content
class Home extends ConsumerStatefulWidget {
  const Home({super.key});

  static const String routeName = '/home';

  @override
  ConsumerState<Home> createState() => HomeState();
}

class HomeState extends ConsumerState<Home> with TickerProviderStateMixin {
  late TabController _tabController;
  //what is the use of _tabKeys
  // _tabKeys holds GlobalKeys for each MediaTabView, allowing access to their state
  // so we can call methods like scrollToTop() on the currently active tab.
  //what is their state?
  // the state of each MediaTabView includes its scroll position and paging controller.
  // This lets us control scrolling and data loading for each tab individually.
  // why we need to access their state?
  // we need to access their state to implement features like scrolling to the top
  // when the home icon is tapped again, ensuring a smooth user experience.
  // what is GlobalKey?
  // GlobalKey is a unique identifier for a widget in Flutter,
  // allowing access to its state and properties from outside the widget tree.
  final List<GlobalKey<MediaTabViewState>> _tabKeys = [
    GlobalKey(),
    GlobalKey(),
  ];

  // 🏠 Public getter for tab controller
  // why?
  // This allows other parts of the app to access the TabController,
  // for example, to determine the current tab index or programmatically change tabs.
  TabController get tabController => _tabController;

  // 🏠 Scroll current tab to top
  // what does it do?
  // This method scrolls the currently active tab's content to the top.
  // It retrieves the active MediaTabView using its GlobalKey, this means
  // it gets the key corresponding to the current tab index from the TabController.
  // Then, it calls the scrollToTop() method defined in MediaTabViewState,
  void scrollCurrentTabToTop() {
    final key =
        _tabKeys[_tabController
            .index]; // Get key for current tab to access its state
    final state =
        key.currentState; // Access the MediaTabViewState to call scrollToTop
    state
        ?.scrollToTop(); // Call scrollToTop method to scroll the content to the top
    //what is scrollToTop method?
    // scrollToTop is a method defined in MediaTabViewState
    // that animates the scroll controller to the top position (0).
    // means return to the top of the list when called.
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    // // 🏠 Update current tab index
    // //can i remove this?
    // // Yes, you can remove this listener if you're not using the tab index elsewhere.
    // _tabController.addListener(() {
    //   if (!_tabController.indexIsChanging) {
    //     // No longer needed since we access directly
    //   }
    // });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final cacheService = ref.read(cacheServiceProvider);

    // Use authState users first (from provider)
    // If null, FutureBuilder will fetch from cache
    final user = authState.user;
    final tmdbUser = authState.tmdbUser;

    return Scaffold(
      appBar: const HomeAppBar(),
      body: Column(
        children: [
          // Greeting section below AppBar
          Padding(
            padding: EdgeInsets.only(
              left: ScreenSize.width * 0.05,
              right: ScreenSize.width * 0.05,
              top: ScreenSize.height * 0.02,
              bottom: ScreenSize.height * 0.03,
            ),
            child: Align(
              alignment: Alignment.centerLeft,
              child: user != null || tmdbUser != null
                  ? GreetingHeader(
                      user: user,
                      tmdbUser: tmdbUser,
                      greeting: 'Hello',
                    )
                  : FutureBuilder<List<dynamic>>(
                      future: Future.wait([
                        cacheService.getCachedUser(),
                        cacheService.getCachedTMDBUser(),
                      ]),
                      builder: (context, snapshot) {
                        if (snapshot.hasData) {
                          final cachedUser = snapshot.data![0] as User?;
                          final cachedTmdbUserJson =
                              snapshot.data![1] as TmdbUser?;
                          return GreetingHeader(
                            user: cachedUser,
                            tmdbUser: cachedTmdbUserJson,
                            greeting: 'Hello',
                          );
                        }
                        return const GreetingHeader(greeting: 'Hello');
                      },
                    ),
            ),
          ),
          HomeTabBar(
            controller:
                _tabController, // Tab controller for tab navigation, it manages the state and behavior of the tabs
            tabs: const ['Movies', 'TV Shows'],
          ),
          Expanded(
            child: TabBarView(
              controller:
                  _tabController, // Tab controller to sync with HomeTabBar, it ensures the correct tab content is displayed when a tab is selected
              children: [
                MediaTabView(key: _tabKeys[0], isMovies: true),
                MediaTabView(key: _tabKeys[1], isMovies: false),
              ],
            ),
            //   ),
          ),
        ],
      ),
    );
  }
}
