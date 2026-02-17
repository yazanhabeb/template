import 'package:app_name/core/shared_widgets/app_switcher/app_switcher.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ItemCtreateEventWidget extends StatelessWidget {
  final String title;
  final double? paddingVetical;
  // final void Function(bool) onChanged;
  final void Function()? onTap;
  const ItemCtreateEventWidget(
      {super.key,
      required this.title,
      required this.onTap,
      this.paddingVetical});

  @override
  Widget build(BuildContext context) {
    return BorderWidget(
      backgroundColor: AppColors.white.withValues(alpha: 0.04),
      borderColor: AppColors.white.withValues(alpha: 0.12),
      child: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: 10.w, vertical: paddingVetical ?? 0),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.s12w600.copyWith(color: AppColors.white),
              ),
            ),
            Gap(10.w),
            // AppSwitcher(onChanged: onChanged)
            CustomSwitcer(
              val: false,
              onTap: onTap,
            )
          ],
        ),
      ),
    );
  }
}

class CustomSwitcer extends StatefulWidget {
  final void Function()? onTap;
  final bool val;
  const CustomSwitcer({super.key, this.onTap, required this.val});

  @override
  State<CustomSwitcer> createState() => _CustomSwitcerState();
}

class _CustomSwitcerState extends State<CustomSwitcer> {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      highlightColor: Colors.transparent,
      splashColor: Colors.transparent,
      radius: 1000,
      onTap: () {
        widget.onTap?.call();
      },
      child: SizedBox(
        width: 50.w,
        height: 30.h,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              child: ClipRRect(
                borderRadius: BorderRadiusGeometry.circular(1000),
                child: Image.asset(
                  Assets.images.coloredbg.path,
                  width: 50.w,
                  height: 30.h,
                  color: !widget.val
                      ? AppColors.white.withValues(alpha: 0.16)
                      : null,
                  fit: BoxFit.fill,
                ),
              ),
            ),
            AnimatedPositioned(
                right: widget.val ? 0 : null,
                left: !widget.val ? 0 : null,
                duration: Duration(milliseconds: 3000),
                curve: Curves.bounceInOut,
                child: Container(
                  width: 25.h,
                  height: 25.h,
                  decoration: BoxDecoration(
                      color: AppColors.white, shape: BoxShape.circle),
                ))
          ],
        ),
      ),
    );
  }
}
