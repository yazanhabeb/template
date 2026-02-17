import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';

class TabsWidget extends StatelessWidget {
  final List<TabItemWidget> items;
  const TabsWidget({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      margin: EdgeInsets.symmetric(horizontal: 16.w),
      borderRaduis: 16.r,
      minHeight: 52.h,
      color: AppColors.white.withValues(alpha: 0.04),
      colorBorder: AppColors.white.withValues(alpha: 0.08),
      child: Row(
        children: [
          ...List.generate(
            items.length,
            (index) => Expanded(
                child: Padding(
              padding: EdgeInsets.all(5.w),
              child: items[index],
            )),
          )
        ],
      ),
    );
  }
}

//========================================================================
class TabItemWidget extends StatelessWidget {
  final bool isActive;
  final String title;
  final VoidCallback? onTap;
  const TabItemWidget(
      {super.key, this.isActive = false, this.title = "", this.onTap});

  @override
  Widget build(BuildContext context) {
    return CustomContainerWidget(
      onTap: onTap,
      height: 40.h,
      borderRaduis: 16.r,
      color: isActive
          ? AppColors.white.withValues(alpha: 0.14)
          : Colors.transparent,
      colorBorder: Colors.transparent,
      child: Text(
        title,
        style: AppTextStyles.s14w400
            .copyWith(color: isActive ? AppColors.white : AppColors.greyBar),
      ),
    );
  }
}
