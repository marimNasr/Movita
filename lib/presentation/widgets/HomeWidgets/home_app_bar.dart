import 'package:flutter/material.dart';
import 'package:movita/core/constants/screen_size.dart';
import 'package:movita/core/theme/app_theme.dart';

/// Custom AppBar for Home Screen
///
/// Provides a consistent header with proper spacing
class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppTheme.backgroundColor,
      elevation: 0,
      automaticallyImplyLeading: false,
      toolbarHeight: ScreenSize.height * 0.005,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(ScreenSize.height * 0.005);
}
