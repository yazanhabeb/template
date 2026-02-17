// lib/feature/help_center/widgets/help_center_item.dart

 import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';

import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class HelpCenterItem extends StatefulWidget {
  final FaqItem faq;

  const HelpCenterItem({
    super.key,
    required this.faq,
  });

  @override
  State<HelpCenterItem> createState() => _HelpCenterItemState();
}

class _HelpCenterItemState extends State<HelpCenterItem> {
  bool _isExpanded = false; // close / open

  @override
  Widget build(BuildContext context) {
    final Color itemBorderColor =
        _isExpanded ? AppColors.borderWhite20 : AppColors.borderWhite20;

    // لون خلفية العنصر
    const Color itemBackgroundColor = AppColors.bgbottom;

    return Container(
      margin: EdgeInsets.symmetric(vertical: 15.h),
      decoration: BoxDecoration(
        color: itemBackgroundColor,
        borderRadius: BorderRadius.circular(10.r), // زوايا مستديرة
        border: Border.all(width: 1.w),
      ),
      child: InkWell(
        onTap: () {
          setState(() {
            _isExpanded = !_isExpanded; //  open /close
          });
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ///////////////////////  quistion:icon
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  //////////////// guestion
                  Expanded(
                    child: Text(
                      widget.faq.question ?? '....',
                      style: AppTextStyles.s12w600
                          .copyWith(color: AppColors.white),
                    ),
                  ),

                  /////////////// arrow icon///////////////
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_right
                        : Icons.keyboard_arrow_down,
                    color: AppColors.white50,
                    size: 24.w,
                  ),
                ],
              ),
////////////////// answer///////////////////
              if (_isExpanded) ...[
                Gap(10.h),
                Text(
                  widget.faq.answer ?? '......',
                  style:
                      AppTextStyles.s12w400.copyWith(color: AppColors.white70),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
