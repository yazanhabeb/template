import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';

class LanguageSelectionItem extends StatelessWidget {
  final String title;
  final Widget icon;
  final VoidCallback onTap;
  final bool isSelected;
  final String? languageCode;

  const LanguageSelectionItem({
    super.key,
    required this.title,
    required this.icon,
    required this.onTap,
    required this.isSelected,
    this.languageCode,
  });

  @override
  Widget build(BuildContext context) {
    final Color itemBorderColor =
        isSelected ? AppColors.white : AppColors.borderWhite20;

    final Color itemBackgroundColor = isSelected
        ? AppColors.blackGradient2.withOpacity(0.9) //
        : AppColors.fieldBackground.withOpacity(0.04);

    final Color checkIconColor =
        isSelected ? AppColors.white : AppColors.borderWhite20;

    return Container(
      constraints: BoxConstraints(minHeight: 48.h),

      //  :  BoxDecoration
      decoration: BoxDecoration(
        color: itemBackgroundColor,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: itemBorderColor, width: 1.w), //
      ),

      child: Material(
        borderRadius: BorderRadius.circular(16.r),
        color: Colors.transparent,
        child: InkWell(
          highlightColor: Colors.transparent,
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0.w, vertical: 12.0.h),
            child: Row(
              children: <Widget>[
                // 1.  ( flag)
                SizedBox(
                  width: 24.w,
                  height: 24.h,
                  child: FittedBox(child: icon),
                ),
                SizedBox(width: 12.w),

                // 2.  (title)
                Expanded(
                  child: Text(title,
                      style: AppTextStyles.s16w400
                          .copyWith(color: AppColors.white)),
                ),

                // 3.   (Selection Circle/Checkmark)
                Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected
                        ? AppColors.white
                        : Colors.transparent, // تعبئة بيضاء إذا مختار
                    border: Border.all(
                      color: checkIconColor,
                      width: 1.5.w,
                    ),
                  ),
                  child: isSelected
                      ? Center(
                          child: Icon(Icons.check,
                              size: 12.w, color: AppColors.bgDark //   Checkmark
                              ),
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
