import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class ItemMediaWidget extends StatelessWidget {
  final String title;
  final String? posterImage;
  final BoxBorder? border;
  final VoidCallback? onTap;
  final Widget? icon;
  final Color? colorBorder;
  const ItemMediaWidget({
    super.key,
    this.title = "",
    this.posterImage = "",
    this.onTap,
    this.border,
    this.colorBorder,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      radius: 12.r,
      child: Container(
        height: 170.h,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(
                width: 1.5, color: colorBorder ?? Colors.transparent)),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(12.r),
              child: AppImage(
                path: posterImage ?? '',
                height: 170.h,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                height: 170.h,
                padding: EdgeInsets.zero,
                width: double.maxFinite,
                decoration: BoxDecoration(
                    border: border,
                    gradient: LinearGradient(
                        colors: [
                          AppColors.bgDark.withValues(alpha: 0.8),
                          AppColors.bgDark.withValues(alpha: .5),
                          AppColors.bgDark.withValues(alpha: .5),
                          Colors.transparent,
                        ],
                        begin: AlignmentGeometry.bottomCenter,
                        end: AlignmentGeometry.topCenter),
                    borderRadius: BorderRadius.circular(12.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    icon ??
                        Assets.iconsNew.whiteTatongle
                            .svg(width: 16.w, height: 16.w),
                    Spacer(),
                    Center(
                      child: Text(
                        title,
                        style: AppTextStyles.s10w400
                            .copyWith(color: AppColors.white),
                      ),
                    ),
                    Gap(10.h),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
