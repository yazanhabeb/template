import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';

myShowbottomSheet(BuildContext context,
    {Widget? child,
    Widget? childWithoutBack,
    Function(dynamic)? onEnd,
    String? title,
    bool isDismissible = true,
    String? subTitle,
    bool isSkip = false,
    Function()? onPressedSkip}) {
  showModalBottomSheet(
    isDismissible: isDismissible,
    backgroundColor: Colors.transparent,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height,
      minWidth: MediaQuery.of(context).size.width,
      maxWidth: MediaQuery.of(context).size.width,
    ),
    elevation: 0,
    useSafeArea: false,
    isScrollControlled: true,
    context: context,
    builder: (context) => Padding(
      padding: EdgeInsets.all(0.w),
      child: childWithoutBack ??
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CustomContainerWidget(
                    onTap: () => Navigator.of(context).pop(),
                    width: 42.w,
                    height: 42.w,
                    color: AppColors.grey01.withValues(alpha: 0.1),
                    borderRaduis: 1000.r,
                    child: Assets.icons.arrowIcon.svg(),
                  ),
                  const Spacer(),
                  isSkip
                      ? CustomBottonWidget(
                          minWidth: 200.w,
                          onPressed: onPressedSkip,
                          child: Text(
                            "Skip this Step",
                            style: AppTextStyles.s17w400
                                .copyWith(color: AppColors.black),
                          ),
                        )
                      : const Text(""),
                ],
              ),
              Gap(15.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title ?? "",
                    style:
                        AppTextStyles.s24w700.copyWith(color: AppColors.black),
                  ),
                  Gap(10.w),
                  Text(
                    subTitle ?? "",
                    style:
                        AppTextStyles.s14w400.copyWith(color: AppColors.grey01),
                  ),
                  Gap(10.w),
                  child ?? const Text("")
                ],
              )
            ],
          ),
    ),
  ).then(
    (value) => onEnd?.call(value),
  );
}
