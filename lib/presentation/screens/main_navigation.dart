import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movita/presentation/screens/Home/home.dart';
import 'package:movita/presentation/screens/Lists/lists.dart';
import 'package:movita/presentation/screens/profile/profile.dart';
import 'package:movita/presentation/screens/search/search.dart';
import 'package:movita/presentation/widgets/HomeWidgets/bottom_nav_bar.dart';

/// Main Navigation Screen
///
/// Manages bottom navigation and screen switching
/// between Home, Search, Lists, and Profile screens
/// using IndexedStack to preserve state
/// and a custom BottomNavBar for navigation.
///
class MainNavigation extends ConsumerStatefulWidget {
  const MainNavigation({super.key});

  static const String routeName = '/mainNavigation';

  @override
  ConsumerState<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends ConsumerState<MainNavigation> {
  int _currentIndex = 0; // Current selected screen index
  final GlobalKey<HomeState> _homeKey =
      GlobalKey<HomeState>(); // Key to access Home screen state
  late final List<Widget> _screens; // List of screens for navigation

  @override
  void initState() {
    super.initState();
    _screens = [
      Home(key: _homeKey),
      SearchScreen(),
      ListsScreen(),
      ProfileScreen(),
    ];
  }

  // 🏠 Handle bottom navigation tap
  // what does it do?
  // It updates the current selected tab index
  // or if the selected tab is the Home tab, it scrolls the home tab to top.
  void _onTabTapped(int index) {
    if (index == _currentIndex && index == 0) {
      // If Home tab is tapped again
      // 🏠 Scroll to top of current home tab
      //how?
      // It accesses the Home screen's state using the GlobalKey
      // and calls the scrollCurrentTabToTop() method defined in HomeState.
      final homeState = _homeKey.currentState;
      homeState?.scrollCurrentTabToTop(); // Scroll the current home tab to top
    } else {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  // how do it knows which scrren to which index
  // the _screens list defines the order of the screens
  // so index 0 corresponds to Home(), index 1 to SearchScreen(), and so on.
  // when a tab is tapped, _onTabTapped updates _currentIndex
  // and the IndexedStack displays the screen at that index.

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Display the current screen based on the selected index
      //what IndexStack does is it keeps the state of each screen intact while switching between them.
      //means that when you navigate away from a screen and then return to it, the screen will be in the same state as you left it.
      body: IndexedStack(index: _currentIndex, children: _screens),
      //bottom navigation bar to switch between screens
      bottomNavigationBar: BottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
      ),
    );
  }
}
