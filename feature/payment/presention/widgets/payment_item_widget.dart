import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class PaymentItemWidget extends StatelessWidget {
  final String title;
  final bool isSelected;
  final String subtitle;
  final VoidCallback? onTap;
  final Widget? iconLeading;
  const PaymentItemWidget(
      {super.key,
      this.title = "",
      this.subtitle = "",
      this.onTap,
      this.isSelected = false,
      this.iconLeading});

  @override
  Widget build(BuildContext context) {
    return BorderWidget(
      onTap: onTap,
      height: 58.h,
      borderColor: isSelected ? AppColors.white8080 : null,
      child: Row(
        children: [
          Gap(10.w),
          iconLeading ?? Container(),
          Gap(15.w),
          Expanded(
              child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style:
                    AppTextStyles.s12w600.copyWith(color: AppColors.white8080),
              ),
              if (subtitle.isNotEmpty)
                Padding(
                  padding: EdgeInsets.only(top: 3.h),
                  child: Text(subtitle,
                      style: AppTextStyles.s12w400
                          .copyWith(color: AppColors.white8080)),
                ),
            ],
          )),
          Gap(10.w),
          Checkbox(
              side: BorderSide(width: 1, color: AppColors.white8080),
              checkColor: AppColors.bgDark,
              activeColor: AppColors.white8080,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(1000)),
              value: isSelected,
              onChanged: (val) => val)
        ],
      ),
    );
  }
}
