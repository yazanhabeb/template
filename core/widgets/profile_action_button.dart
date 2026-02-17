import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import 'package:app_name/core/theme/app_text_styles.dart';

class ProfileActionButton extends StatelessWidget {
  final String text;
  final Widget icon;
  final VoidCallback onTap;
  final Color color;
  final bool isDestructive;
  final Color colortext;
  final TextStyle ?textstyle;

  const ProfileActionButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.color = AppColors.fieldBackground,
    this.isDestructive = false,
    this.colortext = AppColors.white,
    this.textstyle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color,
        border: Border.all(color: AppColors.fieldBorder),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10.r),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 8.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                text,
                style: textstyle ?? AppTextStyles.s12w400.copyWith(color: colortext),   
              ),
              Gap(10.w),
              icon
            ],
          ),
        ),
      ),
    );
  }
}
