import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gap/gap.dart';

class BottomNavItem extends StatelessWidget {
  final bool isActive;
  final String? icon;
  final String title;

  const BottomNavItem({
    super.key,
    this.isActive = false,
    this.icon,
    this.title = "",
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
        transitionBuilder: (child, animation) {
          return ScaleTransition(scale: animation, child: child);
        },
        duration: const Duration(milliseconds: 200),
        reverseDuration: const Duration(milliseconds: 100),
        child: Container(
          height: 70.h,
          padding: EdgeInsetsGeometry.zero,
          color: AppColors.bgDark,
          child: Column(
            children: [
              Container(
                height: 2.h,
                color: isActive ? AppColors.white : AppColors.bgDark,
              ),
              Expanded(
                child: Container(
                  padding: EdgeInsetsGeometry.zero,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                      color: !isActive ? AppColors.bgDark : null,
                      gradient: isActive ? MyGradient.radicalGradient : null),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                          child: SizedBox(
                              width: 25.w, height: 23.w, child: _svg())),
                      if (title.isNotEmpty) ...[
                        Gap(10),
                        Text(
                          title,
                          style: AppTextStyles.s10w600
                              .copyWith(color: AppColors.black),
                        )
                      ]
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }

  Widget _svg() {
    return SvgPicture.asset(
      icon!,
      color: isActive ? AppColors.white : AppColors.greyBar,
      height: 25.w,
      width: 25.w,
    );
  }
}
