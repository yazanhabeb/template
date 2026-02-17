import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/profile_action_button.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import '../../../../core/theme/app_colors.dart';

class AvatarWidget extends StatelessWidget {
  final String? url;
  const AvatarWidget({super.key, this.url});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (_, WidgetRef ref, __) {
        var media = ref.watch(imagePickerProvider(Strings.uploaderavatar));
        return Column(
          children: [
            Visibility(
              visible: media.hasValue && media.value!.isNotEmpty,
              replacement: Visibility(
                visible: url?.isEmpty ?? true,
                replacement: SizedBox(
                  width: 100.w,
                  height: 100.w,
                  child: AppImage(
                      width: 100.w,
                      borderRadius: BorderRadius.circular(24.r),
                      height: 100.w,
                      path: url ?? ''),
                ),
                child: Container(
                    padding: EdgeInsets.all(30.r),
                    width: 100.w,
                    height: 100.w,
                    decoration: BoxDecoration(
                      color: AppColors.fieldBackground,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Assets.icons.userIcon.svg()),
              ),
              child: SizedBox(
                width: 100.w,
                height: 100.w,
                child: AppImage(
                    width: 100.w,
                    type: ImageType.file,
                    borderRadius: BorderRadius.circular(24.r),
                    height: 100.w,
                    path: media.value?.firstOrNull?.path ?? ''),
              ),
            ),
            Gap(15.h),
            Text(
              AppTextConstant.addProfileOptinal,
              style: AppTextStyles.s12w400.copyWith(color: Colors.white),
            ),
            Gap(15.h),
            Visibility(
              replacement: ProfileActionButton(
                  onTap: () {
                    showImageSourceActionSheet(Strings.uploaderavatar,context);
                  },
                  text: AppTextConstant.chooseImage,
                  icon: Assets.icons.cloudUploadIcon.svg()),
              visible: media.hasValue && media.value!.isNotEmpty,
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ProfileActionButton(
                        onTap: () {
                          showImageSourceActionSheet(Strings.uploaderavatar,context);
                        },
                        text: AppTextConstant.replace,
                        icon: Assets.icons.cloudUploadIcon.svg()),
                    ProfileActionButton(
                        color: AppColors.lightRedWithLowOpacity,
                        colortext: AppColors.RemoveRed,
                        onTap: () {
                          // ignore: unused_result
                          ref.refresh(imagePickerProvider(Strings.uploaderavatar));
                        },
                        text: AppTextConstant.remove,
                        icon: Assets.icons.cancelCircle.svg()),
                  ]),
            ),
            Gap(15.h),
          ],
        );
      },
    );
  }
}
