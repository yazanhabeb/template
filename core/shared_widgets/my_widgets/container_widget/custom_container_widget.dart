import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_fonts.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/animated/animated_text.dart';
import 'package:flutter/material.dart';

import 'package:flutter_touch_ripple/components/touch_ripple_behavior.dart';
import 'package:flutter_touch_ripple/components/touch_ripple_context.dart';
import 'package:flutter_touch_ripple/widgets/touch_ripple_style.dart';
import 'package:gap/gap.dart';

class CustomContainerWidget extends StatelessWidget {
  const CustomContainerWidget(
      {super.key,
      this.width,
      this.height,
      this.borderRaduis,
      this.color,
      this.colorBorder,
      this.pathImage,
      this.minHeight,
      this.child,
      this.titleUnder,
      this.title = "",
      this.fontSize,
      this.supportFlex = false,
      this.textcolor,
      this.fit = false,
      this.onTap,
      this.padding,
      this.widthBorder,
      this.opacityImage = 1.0,
      this.margin,
      this.border,
      this.borderRadiuss,
      this.gradient});
  final double? width;
  final double? widthBorder;
  final double? height;
  final double? borderRaduis;
  final double? fontSize;
  final double opacityImage;
  final Color? color;
  final Color? colorBorder;
  final Color? textcolor;
  final String? pathImage;
  final String? titleUnder;
  final String title;
  final bool fit;

  final double? minHeight;

  final Gradient? gradient;
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final BoxBorder? border;
  final BorderRadiusGeometry? borderRadiuss;
  final void Function()? onTap;
  final bool? supportFlex;

  @override
  Widget build(BuildContext context) {
    return TouchRippleStyle(
      rippleColor: Colors.blue.withAlpha(50),
      rippleBorderRadius: BorderRadius.circular(10),
      overlapBehavior: TouchRippleOverlapBehavior.ignore,
      cancelBehavior: TouchRippleCancelBehavior.none,
      tapBehavior: const TouchRippleBehavior(),
      onlyMainButton: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          (supportFlex ?? false)
              ? Flexible(
                  child: newMethod(),
                )
              : newMethod(),
          if (titleUnder != null) ...[
            Gap(10.w),
            AnimatedText(
              titleUnder!,
              style: AppTextStyles.s16w500.copyWith(color: AppColors.black),
            ),
          ]
        ],
      ),
    );
  }

  InkWell newMethod() {
    return InkWell(
      onTap: onTap,
      focusColor: Colors.transparent,
      hoverColor: Colors.transparent,
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Container(
        height: height,
        width: width,
        constraints: BoxConstraints(
          minHeight: minHeight ?? 0,
        ),
        alignment: Alignment.center,
        margin: margin ?? EdgeInsets.zero,
        padding: padding ?? EdgeInsets.zero,
        decoration: BoxDecoration(
            color: color,
            gradient: gradient,
            border: border ??
                Border.all(
                    color: colorBorder ?? AppColors.white,
                    width: widthBorder ?? 1),
            borderRadius:
                borderRadiuss ?? BorderRadius.circular(borderRaduis ?? 8.r),
            image: pathImage != null
                ? DecorationImage(
                    opacity: opacityImage,
                    fit: fit ? BoxFit.cover : BoxFit.fill,
                    image: AssetImage(pathImage!))
                : null),
        child: child ??
            AnimatedText(
              title,
              style: TextStyle(
                  color: textcolor,
                  fontFamily: AppFonts.primary,
                  fontSize: fontSize ?? 11.sp,
                  fontWeight: FontWeight.w500),
            ),
      ),
    );
  }
}
