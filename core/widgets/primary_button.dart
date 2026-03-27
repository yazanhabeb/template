import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

class PrimaryButton extends ConsumerWidget {
  final VoidCallback? onPressed;
  final Widget? child;
  final String? text;
  final bool isLoading;
  final BoxDecoration? decoration;
  final TextStyle? textStyle;
  final double height;
  final double width;
  final EdgeInsets? padding;
  const PrimaryButton({
    super.key,
    this.isLoading = false,
    this.padding,
    this.onPressed,
    this.child,
    this.text,
    this.textStyle,
    this.height = 52, //
    this.width = double.infinity,
    this.decoration,
  }) : assert(child != null || text != null,
            "Either child or text must be provided");

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: padding ?? EdgeInsets.symmetric(horizontal: 20.w),
      child: SizedBox(
        height: height.h,
        width: width,
        child: Visibility(
          visible: !isLoading,
          replacement: const SpinLoaderWidget(),
          child: DecoratedBox(
            decoration: decoration ?? BoxDecoration(),
            child: ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                backgroundColor: Colors.transparent,
                shadowColor: Colors.transparent,
                padding: EdgeInsets.symmetric(horizontal: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: child ??
                  Text(
                    text!,
                    style: textStyle ??
                        AppTextStyles.s14w600.copyWith(
                          fontSize: 14.sp,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
