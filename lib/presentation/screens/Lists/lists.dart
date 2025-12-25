import 'package:flutter/material.dart';
import 'package:movita/core/theme/app_theme.dart';

/// Lists Screen
///
/// Displays user's watchlist and favorite movies/shows
class ListsScreen extends StatelessWidget {
  const ListsScreen({super.key});

  static const String routeName = '/lists';

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: AppTheme.backgroundColor,
          elevation: 0,
          automaticallyImplyLeading: false,
          title: const Text('My Lists'),
          bottom: TabBar(
            tabs: const [
              Tab(text: 'Watchlist'),
              Tab(text: 'Favorites'),
            ],
            indicatorColor: AppTheme.secondaryColor,
            indicatorWeight: 3,
            labelColor: AppTheme.primaryColor,
            unselectedLabelColor: AppTheme.neutralColor,
            labelStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        body: TabBarView(
          children: [
            _buildEmptyState(
              context,
              icon: Icons.bookmark_outline,
              title: 'No items in watchlist',
              subtitle: 'Add movies and shows to watch later',
            ),
            _buildEmptyState(
              context,
              icon: Icons.favorite_outline,
              title: 'No favorites yet',
              subtitle: 'Mark your favorite movies and shows',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 80, color: Colors.grey[700]),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(
                context,
              ).textTheme.displaySmall?.copyWith(color: Colors.grey[400]),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(color: Colors.grey[600], fontSize: 14),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
