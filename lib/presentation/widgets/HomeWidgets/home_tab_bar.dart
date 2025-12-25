import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

/// Custom TabBar widget with consistent styling
///
/// Provides a styled tab bar with proper spacing and colors
class HomeTabBar extends StatelessWidget implements PreferredSizeWidget {
  final List<String> tabs;
  final TabController? controller; // Optional TabController
  // what is TabController?
  // TabController is a controller that manages the state and behavior of a TabBar and its associated TabBarView.
  // It coordinates the selected tab and handles animation and user input.
  // why we need TabController?
  // We need TabController to control which tab is currently selected,
  // respond to tab changes, and synchronize the TabBar with the TabBarView.
  // it links the TabBar with the TabBarView to ensure they stay in sync.
  // why is it optional?
  // It is optional to allow the TabBar to be used without a controller,
  // in which case it will manage its own state internally.

  const HomeTabBar({super.key, required this.tabs, this.controller});

  @override
  Widget build(BuildContext context) {
    return TabBar(
      controller: controller,
      tabs: tabs.map((title) => Tab(text: title)).toList(),
      isScrollable: false,
      indicatorColor: AppTheme.secondaryColor,
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: AppTheme.primaryColor,
      unselectedLabelColor: AppTheme.neutralColor,
      labelStyle: Theme.of(
        context,
      ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w500),
      unselectedLabelStyle: Theme.of(
        context,
      ).textTheme.displaySmall?.copyWith(fontWeight: FontWeight.w400),
      dividerColor: Colors.transparent,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(ScreenSize.height * 0.06);
}
