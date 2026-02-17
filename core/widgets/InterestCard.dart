import 'package:app_name/core/core.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_fonts.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';

import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/theme/app_colors.dart';

class InterestCard extends StatelessWidget {
  final String imagePath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const InterestCard({
    super.key,
    required this.imagePath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    // اللون الذي يظهر عند الاختيار
    const selectedColor = Color(0xFFC72C41);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.r),
          color: Colors.grey.shade800, // لون احتياطي
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12.r),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 1. Image Background
              AppImage(
                path: imagePath,
                fit: BoxFit.cover,
              ),

              // 2. Gradient Overlay
              Container(decoration: MyBoxDecoration.b4),

              // 3. Selection Indicator (Checkmark) -
              Positioned(
                top: 8.h,
                right: 8.w,
                child: Container(
                  width: 24.w,
                  height: 24.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSelected ? selectedColor : Colors.transparent,
                    border: Border.all(
                      color: isSelected ? selectedColor : AppColors.white50,
                      width: 1,
                    ),
                  ),
                  child: isSelected
                      ? Icon(
                          Icons.check,
                          color: AppColors.white,
                          size: 16.w,
                        )
                      : Container(),
                ),
              ),

              // 4. Label (Text) -
              Center(
                child: Padding(
                  padding: EdgeInsets.only(top: 20.h),
                  child: Text(
                    label,
                    style: AppTextStyles.s14w400.copyWith(
                        color: AppColors.white5,
                        fontFamily: AppFonts.secandry,
                        fontSize: 14.w),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
