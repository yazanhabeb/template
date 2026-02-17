// bottom_with_arrow.dart
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/theme/app_text_styles.dart';

class BottomWithArrow extends StatelessWidget {
  final String title;
  final Widget icon;
  final String? subtitle;
  final VoidCallback onTap; //  onTap

  const BottomWithArrow({
    super.key,
    required this.title,
    required this.icon,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 50.h),
      decoration: MyBoxDecoration.b3,
      child: Material(
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(10),
          highlightColor: Colors.transparent,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 16.0.h),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 15.w,
                  child: FittedBox(child: icon),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(title,
                      style: AppTextStyles.s14w600
                          .copyWith(color: AppColors.white)),
                ),
                //   subtitle
                if (subtitle != null)
                  Text(
                    subtitle!,
                    style:
                        AppTextStyles.s16w400.copyWith(color: AppColors.white),
                  ),
                SizedBox(width: 8.w),
                // arrow icon
                Icon(Icons.arrow_forward_ios,
                    color: AppColors.white70, size: 16.w),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
