import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart'
    as chat;
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MessageItem extends StatelessWidget {
  final chat.MessageItem message;

  // يجب أن تتلقى الويدجت البيانات التي ستعرضها
  const MessageItem({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.symmetric(vertical: 4.h),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      decoration: MyBoxDecoration.b8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // الصف العلوي: المرسل والتاريخ
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              //  sender
              Text(
                (message.isAnonymous ?? false)
                    ? 'Anonymous .'
                    : (message.senderName ?? 'Unknown'),
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
              ),

              // date & time
              Text(
                ' ${message.createdAt ?? ""}',
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
              ),
            ],
          ),

          SizedBox(height: 4.h),

          //  message
          Text(
            message.message ?? "",
            style: AppTextStyles.s14w400.copyWith(color: AppColors.white),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Gap(15.h),
          Divider(
            color: AppColors.white50,
          )
        ],
      ),
    );
  }
}
