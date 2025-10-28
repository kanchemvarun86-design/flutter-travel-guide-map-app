import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

class CustomAnimations {
  static const Duration defaultDuration = Duration(milliseconds: 800);
  static const Duration fastDuration = Duration(milliseconds: 400);

  static const List<Effect> fadeInSlideUp = [
    const FadeEffect(
      duration: defaultDuration,
      curve: Curves.easeOutCubic,
    ),
    const SlideEffect(
      duration: defaultDuration,
      curve: Curves.easeOutCubic,
      begin: Offset(0, 0.1),
      end: Offset.zero,
    ),
  ];

  static const List<Effect> staggerSlideUp = [
    const SlideEffect(
      duration: defaultDuration,
      curve: Curves.easeOutCubic,
      begin: Offset(0, 0.3),
      end: Offset.zero,
    ),
    const FadeEffect(duration: defaultDuration),
  ];

  static Effect scaleIn = const ScaleEffect(
    duration: defaultDuration,
    curve: Curves.elasticOut,
    begin: Offset(0.8, 0.8),
    end: Offset(1, 1),
  );

  static Effect bounceIn = const ScaleEffect(
    duration: Duration(milliseconds: 600),
    curve: Curves.bounceOut,
    begin: Offset(0.9, 0.9),
    end: Offset(1, 1),
  );
}