import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/feature/events/a_dialogs/contribution_success_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/gifts/presention/providers/withdraw_request_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class WithdrawNotesDialog extends ConsumerWidget {
  const WithdrawNotesDialog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(withdrawRequestProvider, (previous, next) {
      if (next.isSuccess) {
        context.pop();
        myShowModelBottomSheet(context,
            child: ContributionSuccessDialog(
              img: Assets.images.withdrawalSucssed.path,
              title: AppTextConstant.withdrawalrequest,
              subTitle: AppTextConstant.fundswill,
            ));
      }
    });

    return SingleChildScrollView(
      child: Container(
        margin: EdgeInsets.all(20.w),
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        decoration: BoxDecoration(
          color: AppColors.blackBox,
          borderRadius: BorderRadius.circular(44.r),
          border: Border.all(
            color: AppColors.white.withValues(alpha: 0.12),
            width: 1.5,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(20.h),
            Row(
              children: [
                Expanded(
                  child: Center(
                    child: Text(
                      AppTextConstant.withdrow,
                      style: AppTextStyles.s16w600
                          .copyWith(color: AppColors.white),
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => context.pop(),
                  child: Assets.iconsNew.close.svg(
                    width: 18.w,
                    height: 18.w,
                    colorFilter: const ColorFilter.mode(
                      AppColors.white,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ],
            ),
            Gap(30.h),
            AppTextFormField(
              stringKey: Strings.messageinput,
              hintText: AppTextConstant.writeYourMessageHint,
              labelText: AppTextConstant.xMessage,
              maxLines: 5,
            ),
            Gap(40.h),
            Row(
              children: [
                Expanded(
                  child: CustomBottonWidget(
                    height: 52.h,
                    radios: 12.r,
                    colorbutton: AppColors.white.withValues(alpha: 0.16),
                    onPressed: () => context.pop(),
                    child: Text(
                      AppTextConstant.cancel,
                      style: AppTextStyles.s16w700
                          .copyWith(color: AppColors.white),
                    ),
                  ),
                ),
                Gap(16.w),
                Expanded(
                  child: Consumer(
                    builder: (_, WidgetRef ref, __) {
                      final isLoading = ref.watch(withdrawRequestProvider.select(
                        (value) => value.isLoading,
                      ));

                      return CustomBottonWidget(
                        gradient: MyGradient.coloredGradient,
                        height: 52.h,
                        radios: 12.r,
                        loading: isLoading,
                        onPressed: () {
                          final message = getInput(ref, Strings.messageinput);
                          ref.read(withdrawRequestProvider.notifier).submit(
                                clientNotes: message,
                              );
                        },
                        child: Text(
                          AppTextConstant.confirm,
                          style: AppTextStyles.s16w700
                              .copyWith(color: AppColors.white),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            Gap(30.h),
          ],
        ),
      ),
    );
  }
}
