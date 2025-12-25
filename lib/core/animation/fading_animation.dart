import 'package:flutter/material.dart';

Route<void> createRouteTransition(Widget child, {Duration? duration}) {
  return PageRouteBuilder(
    pageBuilder: (context, animation, secondaryAnimation) => child,
    transitionDuration: duration ?? const Duration(milliseconds: 650),
    reverseTransitionDuration: duration ?? const Duration(milliseconds: 650),
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
