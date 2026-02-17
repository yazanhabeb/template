import 'package:app_name/feature/nav/presentation/pages/nav_page.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'bottom_nav_item.dart';

class AnimatedBottomNav extends ConsumerStatefulWidget {
  final Function(int)? onChange;

  const AnimatedBottomNav({
    super.key,
    this.onChange,
  });

  @override
  createState() => _AnimatedBottomNavState();
}

class _AnimatedBottomNavState extends ConsumerState<AnimatedBottomNav> {
  @override
  Widget build(BuildContext context) {
    var pageIndex = ref.watch(pageIndexProvider);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ...List.generate(
            3,
            (index) => Expanded(
                  child: InkWell(
                    focusColor: Colors.transparent,
                    onTap: () => widget.onChange!(index),
                    child: BottomNavItem(
                      icon: [
                        Assets.iconsNew.barAddF.path,
                        Assets.iconsNew.barDate.path,
                        Assets.iconsNew.barSetting.path
                      ][index],
                      isActive: index == pageIndex,
                    ),
                  ),
                )),
      ],
    );
  }
}
