import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TypeFilterWidget extends StatelessWidget {
  final String title;

  final List<String> itemsLabels;

  final String selectedItemLabel;

  final ValueChanged<String>? onItemSelect;

  const TypeFilterWidget({
    Key? key,
    required this.title,
    required this.itemsLabels,
    required this.selectedItemLabel,
    this.onItemSelect,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // تنسيق العنوان
    final titleStyle = AppTextStyles.s12w600.copyWith(
      color: Colors.white,
    );

    return SizedBox(width: 330.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1.  ( title)
          Padding(
            padding: EdgeInsets.only(bottom: 12.h,top: 12.h),
            child: Text(
              title,
              style: titleStyle,
            ),
          ),
      
          // 2.  / ( itemsLabels)
          Wrap(
            spacing: 15.0.w,
            children: itemsLabels.map((label) {
              final bool isSelected = label == selectedItemLabel;
      
              return _FilterButton(
                label: label,
                isSelected: isSelected,
                onPressed: () => onItemSelect?.call(label),
              );
            }).toList(),
          ),
          //Gap(5.h),
        ],
        
      ),
    );
  }
}

// filter bottom
class _FilterButton extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onPressed;

  const _FilterButton({
    Key? key,
    required this.label,
    required this.isSelected,
    required this.onPressed,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //      colors
    final Color backgroundColor =
        isSelected ? AppColors.veryLowOpacityWhite : AppColors.bgCountBottom;
    final Color textColor = isSelected ? AppColors.white : Colors.white;

    return SizedBox(width: 100.w,
      child: OutlinedButton(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          backgroundColor: backgroundColor,
          side: BorderSide.none, //   
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.r), //  
          ),
        ),
        child: Text(
          label, //   
          style: AppTextStyles.s12w400.copyWith(color: textColor),
        ),
      ),
    );
  }
}
