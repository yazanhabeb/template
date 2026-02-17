import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/extensions/extensions.dart';
import 'package:app_name/core/models/generic_data.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:flutter_touch_ripple/components/touch_ripple_behavior.dart';
import 'package:flutter_touch_ripple/components/touch_ripple_context.dart';
import 'package:flutter_touch_ripple/widgets/touch_ripple_style.dart';

class CustomBottonWidget extends StatelessWidget {
  final void Function()? onPressed;
  final Gradient? gradient;
  final Color? colorbutton;
  final Color? textColor;
  final Color? colorBorderbuton;
  final String? titlebtn;
  final double? minWidth;
  final double? height;
  final double? elevation;
  final double? radios;
  final Widget? child;
  final bool loading;
  final bool enable;
 
  final IconModel? icon;
  final EdgeInsetsGeometry? padding;
  const CustomBottonWidget(
      {super.key,
      this.onPressed,
      this.enable = true,
      this.gradient,
      this.icon,
      this.loading = false,
      this.colorbutton,
      this.radios,
      this.elevation,
      this.colorBorderbuton,
      this.titlebtn,
      this.textColor,
      this.minWidth,
      this.height,
      this.child,
      this.padding});

  @override
  Widget build(BuildContext context) {
    return TouchRippleStyle(
      rippleColor: Colors.blue.withAlpha(50),
      rippleBorderRadius: BorderRadius.circular(radios ?? 0),
      overlapBehavior: TouchRippleOverlapBehavior.ignore,
      cancelBehavior: TouchRippleCancelBehavior.none,
      tapBehavior: const TouchRippleBehavior(),
      onlyMainButton: false,
      // tapBehavior: TouchRippleBehavior(...),
      child: Container(
        height: height ?? 50.h,
        padding: padding,
        decoration: BoxDecoration(
          // color: colorBorderbuton ?? Colors.transparent,
          gradient: gradient,
          borderRadius: BorderRadius.circular(radios ?? 0),
        ),
        child: Visibility(
          visible: !loading,
          replacement: const SpinLoaderWidget(),
          child: GestureDetector(
            onTap: enable ? onPressed : null,
            child: Container(
              height: height ?? 46.h,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              constraints: BoxConstraints(minWidth: minWidth ?? 0),
              decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.grey01.withValues(alpha: 0.06),
                      spreadRadius: 1,
                      blurRadius: 9,
                      //offset: const Offset(0, 4),
                    ),
                  ],
                  color: enable
                      ? colorbutton
                      : AppColors.grey01.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(radios ?? 0),
                  border: Border.all(
                      color: colorBorderbuton ?? Colors.transparent,
                      width: 0.3.w)),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Visibility(
                    visible: icon != null,
                    child: Row(
                      children: [
                        AppImage(
                          path: icon?.fileName?.getFullUrl() ?? '',
                          width: 20.w,
                          fit: BoxFit.contain,
                          height: 25.w,
                        ),
                        SizedBox(
                          width: 10.w,
                        )
                      ],
                    ),
                  ),
                  child ??
                      Text(titlebtn ?? "",
                          style: AppTextStyles.s14w600
                              .copyWith(color: (textColor ?? AppColors.white))),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
