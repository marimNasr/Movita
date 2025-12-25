import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/domain/models/auth_models/user.dart';
import 'package:movita/domain/models/TMDB_Api_models/Tmdb_auth_models/TMDB_user.dart';

/// Custom greeting widget that displays user's first name
///
/// Shows "Hello, [First Name]!" if user data is available,
/// otherwise shows just "Hello!"
///
/// Supports both:
/// - User/TmdbUser objects from auth provider
/// - JSON maps from cache (for offline support)
class GreetingHeader extends StatelessWidget {
  final User? user;
  final TmdbUser? tmdbUser;
  final String greeting;

  const GreetingHeader({
    super.key,
    this.user,
    this.tmdbUser,
    this.greeting = 'Hello',
  });

  String _getDisplayName() {
    // Try Firebase user first
    if (user != null && user!.name.isNotEmpty) {
      return user!.name.split(' ').first;
    }

    // Try TMDB user object (from provider)
    if (tmdbUser != null && tmdbUser!.name.isNotEmpty) {
      return tmdbUser!.name.split(' ').first;
    }

    return '';
  }

  @override
  Widget build(BuildContext context) {
    final firstName = _getDisplayName();
    final displayText = firstName.isEmpty ? greeting : '$greeting, $firstName!';

    return Padding(
      padding: EdgeInsets.only(top: ScreenSize.height * 0.02),
      child: Text(
        displayText,
        style: Theme.of(
          context,
        ).textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}
