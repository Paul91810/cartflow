import 'package:flutter/material.dart';

Route animatedRoute(
  Widget page, {
  RouteAnimation animationType = RouteAnimation.slide,
}) {
  switch (animationType) {
    case RouteAnimation.slide:
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) => SlideTransition(
          position: Tween(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(animation),
          child: FadeTransition(opacity: animation, child: child),
        ),
      );

    case RouteAnimation.scale:
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) => ScaleTransition(
          scale: CurvedAnimation(parent: animation, curve: Curves.easeInOut),
          child: child,
        ),
      );

    case RouteAnimation.fade:
      return PageRouteBuilder(
        pageBuilder: (_, __, ___) => page,
        transitionsBuilder: (_, animation, __, child) =>
            FadeTransition(opacity: animation, child: child),
      );
  }
}

enum RouteAnimation { slide, scale, fade }
