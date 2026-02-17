import 'package:app_name/core/shared_widgets/flutter_staggered_animations/animation_limiter.dart';
import 'package:flutter/cupertino.dart';

import 'animated_list_item.dart';

class AnimatedListView extends ListView {
  AnimatedListView({
    super.key,
    super.addAutomaticKeepAlives,
    super.addRepaintBoundaries,
    super.addSemanticIndexes,
    super.cacheExtent,
    super.clipBehavior,
    super.controller,
    super.dragStartBehavior,
    super.keyboardDismissBehavior,
    super.padding,
    super.physics,
    super.primary,
    super.restorationId,
    super.reverse,
    super.scrollDirection,
    super.shrinkWrap,
    super.semanticChildCount,
    this.withHorizontalOffset = false,
    required this.itemBuilder,
    required this.separatorBuilder,
    required this.itemCount,
  });

  final IndexedWidgetBuilder itemBuilder;
  final IndexedWidgetBuilder separatorBuilder;
  final int itemCount;
  final bool withHorizontalOffset;

  @override
  Widget build(BuildContext context) {
    return AnimationLimiter(
      child: ListView.separated(
          reverse: reverse,
          shrinkWrap: shrinkWrap,
          padding: padding,
          clipBehavior: clipBehavior,
          scrollDirection: scrollDirection,
          primary: primary,
          controller: controller,
          key: key,
          physics: physics,
          cacheExtent: cacheExtent,
          dragStartBehavior: dragStartBehavior,
          itemBuilder: (context, index) => AnimatedListItem(
              withHorizontalOffset: withHorizontalOffset,
              index: index,
              child: itemBuilder(context, index)),
          separatorBuilder: separatorBuilder,
          itemCount: itemCount),
    );
  }
}
