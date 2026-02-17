import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class TermSectionItem extends StatelessWidget {
  final String title; // : 1. Eligibility
  final String content;

  const TermSectionItem({
    super.key,
    required this.title,
    required this.content,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h), //   
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //   ( title  Bold)
          Text(
            title,
            style: AppTextStyles.s14w500.copyWith(color: AppColors.white),
          ),
          Gap(8.h),

          Text(
            content,
            style: AppTextStyles.s12w400.copyWith(
              color: AppColors.white70,    
              height: 1.5,      
            ),
          ),
        ],
      ),
    );
  }
}