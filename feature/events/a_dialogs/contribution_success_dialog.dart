import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/a_dialogs/succes_event_dialog.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ContributionSuccessDialog extends ConsumerWidget {
  final String? img;
  final String? title;
  final String? subTitle;

  const ContributionSuccessDialog(
      {super.key, this.img, this.title, this.subTitle});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return SuccesEventDialog(
      img: img ?? Assets.images.coloredGift.path,
      backgroundColor: AppColors.blackBox.withValues(alpha: 0.12),
      title: title ?? AppTextConstant.contributionSuccess,
      subTitle: subTitle ?? AppTextConstant.contributionSuccessText,
      childInstedButtons: CustomBottonWidget(
          height: 52.h,
          minWidth: double.infinity,
          gradient: MyGradient.coloredGradient.withOpacity(0.5),
          radios: 12.r,
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text(
            AppTextConstant.gotIt,
            style: AppTextStyles.s16w400.copyWith(color: AppColors.white),
          )),
    );
  }
}
