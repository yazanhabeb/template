import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart' show Gap;

class NotificationItemWidget extends StatelessWidget {
  final NotificationItem notification;

  const NotificationItemWidget({
    super.key,
    required this.notification,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  notification.title ?? '....',
                  style: AppTextStyles.s14w600.copyWith(color: AppColors.white),
                ),
                Gap(4.h),
                Text(
                  notification.body ?? '.........',
                  style: AppTextStyles.s12w400.copyWith(color: AppColors.white70),
                ),
                Gap(8.h),
                Text(
                  notification.createdAt ?? '',
                  style: AppTextStyles.s10w400.copyWith(color: 
                  AppColors.white8080),
                ),
              ],
            ),
          ),
          if (!(notification.isRead ?? true))
            Container(
              width: 8.w,
              height: 8.w,
              decoration: const BoxDecoration(
                color: AppColors.green05,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}
