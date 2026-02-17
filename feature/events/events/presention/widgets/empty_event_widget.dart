import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EmptyEventWidget extends StatelessWidget {
  const EmptyEventWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 70.h,
              height: 70.h,
              child: BorderWidget(
                width: 68.h,
                height: 68.h,
                child: Assets.iconsNew.calenderRemov
                    .svg(width: 24.w, height: 24.w),
              ),
            ),
            Gap(15.h),
            Text(AppTextConstant.noEvents,
                style: AppTextStyles.s20w600.copyWith(color: AppColors.white)),
            Gap(10.h),
            Text(AppTextConstant.noEventsText,
                textAlign: TextAlign.center,
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white)),
            Gap(10.h),
           
          ],
        ),
      ),
    );
  }
}
