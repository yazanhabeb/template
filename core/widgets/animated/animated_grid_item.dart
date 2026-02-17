import 'package:app_name/core/shared_widgets/flutter_staggered_animations/animation_configuration.dart';
import 'package:app_name/core/shared_widgets/flutter_staggered_animations/fade_in_animation.dart';
import 'package:app_name/core/shared_widgets/flutter_staggered_animations/scale_animation.dart';
import 'package:flutter/material.dart';

class AnimatedGridItem extends StatelessWidget {
  const AnimatedGridItem(
      {super.key,
      required this.index,
      required this.child,
      this.withFadeAnimation = false,
      this.duration});

  final int index;
  final Widget child;
  final bool withFadeAnimation;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.staggeredGrid(
        position: index,
        duration: duration ?? const Duration(milliseconds: 250),
        columnCount: 2,
        child: ScaleAnimation(
            scale: 0.5,
            child: FadeInAnimation(
              child: child,
            )));
  }
}
