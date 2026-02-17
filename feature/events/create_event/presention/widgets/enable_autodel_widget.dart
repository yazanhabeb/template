import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

final selectedDuration = StateProvider<int>(
  (ref) => 0,
);

class EnableAutodelWidget extends ConsumerWidget {
  const EnableAutodelWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int duration = ref.watch(selectedDuration);
    return Container(
      decoration: BoxDecoration(
          color: AppColors.bgDark,
          borderRadius: BorderRadius.circular(44.r),
          border: Border.all(color: AppColors.white.withValues(alpha: 0.08))),
      child: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(20.h),
            SizedBox(
              width: 120.w,
              height: 120.w,
              child: Assets.images.autodel
                  .image(width: 120.w, height: 120.w, fit: BoxFit.contain),
            ),
            Gap(20.h),
            Text(
              AppTextConstant.enableAutoDel,
              textAlign: TextAlign.center,
              style: AppTextStyles.s20w700.copyWith(color: AppColors.white),
            ),
            Gap(10.h),
            Text(
              AppTextConstant.enableAutoDelText,
              textAlign: TextAlign.center,
              style: AppTextStyles.s12w400.copyWith(color: AppColors.white8080),
            ),
            Gap(40.h),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  AppTextConstant.atuDElAfter,
                  style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
                ),
                Gap(16.w),
                SizedBox(
                  height: 40.h,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      ...List.generate(
                        3,
                        (index) => BorderWidget(
                          height: 40.h,
                          width: 102.w,
                          onTap: () {
                            ref.read(selectedDuration.notifier).update(
                                  (state) => index,
                                );
                          },
                          borderColor:
                              duration == index ? AppColors.white : null,
                          child: Text(
                            ["24h", "48h", AppTextConstant.other][index],
                            style: AppTextStyles.s12w400
                                .copyWith(color: AppColors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            Gap(30.h),
            Row(
              children: [
                Expanded(
                  child: CustomBottonWidget(
                      height: 52.h,
                      minWidth: double.infinity,
                      colorbutton: AppColors.white.withValues(alpha: 0.16),
                      radios: 12.r,
                      onPressed: () {
                        context.pop();
                      },
                      child: Text(
                        AppTextConstant.cancel,
                        style: AppTextStyles.s16w400
                            .copyWith(color: AppColors.white),
                      )),
                ),
                Gap(10.w),
                Expanded(
                  child: CustomBottonWidget(
                      gradient: MyGradient.coloredGradient,
                      height: 52.h,
                      minWidth: double.infinity,
                      radios: 12.r,
                      onPressed: () {
                      
                      },
                      child: Text(
                        AppTextConstant.confirm,
                        style: AppTextStyles.s16w700
                            .copyWith(color: AppColors.white),
                      )),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
