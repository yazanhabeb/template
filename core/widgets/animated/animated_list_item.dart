import 'package:app_name/core/shared_widgets/flutter_staggered_animations/animation_configuration.dart';
import 'package:app_name/core/shared_widgets/flutter_staggered_animations/fade_in_animation.dart';
import 'package:app_name/core/shared_widgets/flutter_staggered_animations/slide_animation.dart';
import 'package:flutter/material.dart';

class AnimatedListItem extends StatelessWidget {
  const AnimatedListItem({
    super.key,
    required this.index,
    required this.child,
    this.withHorizontalOffset = false,
    this.duration,
  });

  final int index;
  final Widget child;
  final Duration? duration;
  final bool withHorizontalOffset;

  @override
  Widget build(BuildContext context) {
    return AnimationConfiguration.staggeredList(
        position: index,
        duration: duration ?? const Duration(milliseconds: 250),
        child: SlideAnimation(
            horizontalOffset: withHorizontalOffset ? 100.0 : null,
            verticalOffset: 100.0,
            child: FadeInAnimation(child: child)));
  }
}
