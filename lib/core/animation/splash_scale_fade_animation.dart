import 'dart:async';
import 'package:flutter/material.dart';
import 'package:gif/gif.dart';

/// Handles splash animation logic + timer internally.
/// It plays a GIF, runs fade/scale exit, and notifies parent when done.
class SplashAnimation extends StatefulWidget {
  final VoidCallback onAnimationComplete;

  const SplashAnimation({super.key, required this.onAnimationComplete});

  @override
  State<SplashAnimation> createState() => _SplashAnimationState();
}

class _SplashAnimationState extends State<SplashAnimation>
    with TickerProviderStateMixin {
  late final GifController _gifController;
  late final AnimationController _exitController;
  late final Animation<double> _exitAnimation;
  final int _fps = 35;

  @override
  void initState() {
    super.initState();

    _gifController = GifController(vsync: this);

    ///Prepares an animation controller for the exit effect (fade + shrink) that lasts 500ms.
    _exitController = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );

    /*this is smooth transitions from 1.0 → 0.0 using an ease curve.
      This value controls opacity and scale.
      At 1.0 → fully visible, normal size.
      At 0.0 → invisible and shrunk down.
      */
    _exitAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _exitController, curve: Curves.easeInOut),
    );

    // Start the timer to trigger exit effect + notify parent(to navigate after 1.5 seconds)
    Timer(const Duration(milliseconds: 1500), () async {
      // Start exit animation
      await _exitController.forward();

      // Notify parent that animation is complete
      // Navigate to start screen with custom transition
      /*
      So if (mounted) is just a safety check:
      If true → widget is still alive → safe to navigate.
      If false →(SplashScreen has already been disposed (destroyed)
      -maybe because the user backed out of the app, or the widget tree was replaced (nav or hot reload))
      skip navigation, avoid crash.
      */
      if (mounted) widget.onAnimationComplete();
    });
  }

  //Cleans up both controllers when the splash is destroyed, preventing memory leaks.
  @override
  void dispose() {
    _gifController.dispose();
    _exitController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _exitAnimation,
      builder: (context, _) {
        return Transform.scale(
          scale: _exitAnimation.value,
          child: Opacity(
            opacity: _exitAnimation.value,
            child: Gif(
              fps: _fps,
              controller: _gifController,
              autostart: Autostart.loop,
              image: const AssetImage("assets/Movita.gif"),
            ),
          ),
        );
      },
    );
  }
}
