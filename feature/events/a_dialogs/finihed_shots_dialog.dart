import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/feature/events/a_dialogs/leave_message_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/succes_event_dialog.dart';
import 'package:app_name/feature/events/event_details/presention/providers/update_event_media_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class FinihedShotsDialog extends ConsumerWidget {
  final String eventId;
  final VoidCallback? onFinish;
  final bool? allowMessages;

  const FinihedShotsDialog(this.eventId,
      {super.key, this.onFinish, this.allowMessages = false});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var isLoading = ref.watch(updateEventMediaProvider.select(
      (value) => value.isLoading,
    ));

    final uploaderId = 'uploader.event.media.$eventId';
    final isUploading = ref.watch(fileUploadProvider(uploaderId).select(
      (value) => value.isLoading,
    ));
    return SuccesEventDialog(
        img: Assets.images.coloredCamera.path,
        backgroundColor: AppColors.blackBox.withValues(alpha: 0.12),
        title: AppTextConstant.finishShots,
        subTitle: AppTextConstant.finishShotsText,
        btn1Title: isUploading
            ? 'Uploading ...'
            : isLoading
                ? 'Sending ...'
                : AppTextConstant.skip,
        onTap1: () {
          onFinish?.call();
        },
        supportTowBtn: (allowMessages ?? false),
        btn2Title: AppTextConstant.leaveMessage,
        onTap2: () {
          myShowModelBottomSheet(context,
              child: LeaveMessageDialog(eventId), onFinish: onFinish);
        });
  }
}
