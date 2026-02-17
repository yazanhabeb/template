import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class SuccesEventDialog extends ConsumerWidget {
  final String? title;
  final String? subTitle;
  final bool supportTowBtn;

  final String? img;
  final String? btn1Title;
  final String? btn2Title;
  final VoidCallback? onTap1;
  final VoidCallback? onTap2;
  final Color? backgroundColor;
  final Widget? childInstedButtons;
  const SuccesEventDialog({
    super.key,
    this.title,
    this.childInstedButtons,
    this.subTitle,
    this.img,
    this.supportTowBtn = true,
    this.btn1Title,
    this.btn2Title,
    this.onTap1,
    this.onTap2,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
          color: backgroundColor ?? AppColors.blackBox.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(44.r),
          border: Border.all(
              color: AppColors.white.withValues(
                alpha: 0.12,
              ),
              width: 1.5)),
      child: BlurryContainer(
        blur: 32,
        color: backgroundColor ?? AppColors.blackBox.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(44.r),
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(10.h),
              SizedBox(
                width: 120.w,
                height: 120.w,
                child: Image.asset(img ?? Assets.images.succesEv.path,
                    width: 120.w, height: 120.w, fit: BoxFit.contain),
              ),
              Gap(20.h),
              Text(
                title ?? AppTextConstant.eventSucces,
                textAlign: TextAlign.center,
                style: AppTextStyles.s20w700.copyWith(color: AppColors.white),
              ),
              Gap(10.h),
              Text(
                subTitle ?? AppTextConstant.eventSuccesText,
                textAlign: TextAlign.center,
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
              ),
              Gap(20.h),
              childInstedButtons ??
                  Row(
                    children: [
                      Expanded(
                        child: CustomBottonWidget(
                            height: 52.h,
                            minWidth: double.infinity,
                            colorbutton:
                                AppColors.white.withValues(alpha: 0.16),
                            radios: 12.r,
                            onPressed: onTap1 ?? () {},
                            child: Text(
                              btn1Title ?? AppTextConstant.shareEvent,
                              style: AppTextStyles.s16w400
                                  .copyWith(color: AppColors.white),
                            )),
                      ),
                      if (supportTowBtn) Gap(10.w),
                      if (supportTowBtn)
                        Expanded(
                          child: CustomBottonWidget(
                              gradient: MyGradient.coloredGradient,
                              height: 52.h,
                              minWidth: double.infinity,
                              radios: 12.r,
                              onPressed: onTap2 ?? () {},
                              child: Text(
                                btn2Title ?? AppTextConstant.viewMyEvents,
                                style: AppTextStyles.s16w700
                                    .copyWith(color: AppColors.white),
                              )),
                        ),
                    ],
                  ),
              Gap(10.h),
            ],
          ),
        ),
      ),
    );
  }
}
