import 'package:app_name/core/helper/media/image_picker.dart'; // الهيلبر الخاص بمشروعك
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart'; // لمراقبة حالة الرفع
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class AttachmentsButton extends ConsumerWidget {
  const AttachmentsButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          AppTextConstant.attachments,
          style: AppTextStyles.s14w600.copyWith(color: AppColors.white),
        ),
        Gap(4.h),
        Container(
          width: double.infinity,
          padding: EdgeInsets.all(20.r),
          decoration: MyBoxDecoration.b9,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildPlaceholder(),
            ],
          ),
        ),
      ],
    );
  }

  // معاينة الصورة المرفوعة بنجاح
  Widget _buildImagePreview(String url) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8.r),
          child: Image.network(
            url,
            height: 120.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Gap(8.h),
        Text(
          "Image uploaded successfully",
          style: AppTextStyles.s12w400.copyWith(color: AppColors.primary),
        ),
      ],
    );
  }

  // التصميم الافتراضي قبل اختيار الصورة
  Widget _buildPlaceholder() {
    return Column(
      children: [
        Gap(20.h),
        Assets.icons.fileUploadIcon.svg(color: AppColors.white),
        Gap(10.h),
        Text(
          AppTextConstant.addscreenshotorfile,
          style: AppTextStyles.s14w600.copyWith(color: AppColors.white),
        ),
        Gap(10.h),
        Text(
          AppTextConstant.screenshotsorfileshoulddisplayissue,
          textAlign: TextAlign.center,
          style: AppTextStyles.s12w400.copyWith(color: AppColors.white50),
        ),
        Gap(25.h)
      ],
    );
  }
}
