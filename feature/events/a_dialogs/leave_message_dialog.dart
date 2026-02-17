import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/feature/events/events/presention/providers/leave_message_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class LeaveMessageDialog extends ConsumerStatefulWidget {
  final String eventId;
  const LeaveMessageDialog(this.eventId, {super.key});

  @override
  ConsumerState<LeaveMessageDialog> createState() => _LeaveMessageDialogState();
}

class _LeaveMessageDialogState extends ConsumerState<LeaveMessageDialog> {
  bool isAnonymous = false;

  @override
  Widget build(BuildContext context) {
    ref.listen(leaveMessageProvider, (previous, next) {
      if (next.isSuccess) {
        context.pop();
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
                      AppTextConstant.leaveMessage,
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
            Gap(20.h),
            GestureDetector(
              onTap: () {
                setState(() {
                  isAnonymous = !isAnonymous;
                });
              },
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 24.w,
                    height: 24.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.r),
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.5),
                        width: 1.5,
                      ),
                      color: isAnonymous ? AppColors.white : Colors.transparent,
                    ),
                    child: isAnonymous
                        ? Icon(
                            Icons.check,
                            size: 16.w,
                            color: AppColors.black,
                          )
                        : null,
                  ),
                  Gap(10.w),
                  Text(
                    AppTextConstant.postAsAnonymous,
                    style:
                        AppTextStyles.s14w400.copyWith(color: AppColors.white),
                  ),
                ],
              ),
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
                      AppTextConstant.skip,
                      style: AppTextStyles.s16w700
                          .copyWith(color: AppColors.white),
                    ),
                  ),
                ),
                Gap(16.w),
                Expanded(
                  child: Consumer(
                    builder: (_, WidgetRef ref, __) {
                      final isLoading = ref.watch(leaveMessageProvider.select(
                        (value) => value.isLoading,
                      ));

                      return CustomBottonWidget(
                        gradient: MyGradient.coloredGradient,
                        height: 52.h,
                        radios: 12.r,
                        loading: isLoading,
                        onPressed: () {
                          final message = getInput(ref, Strings.messageinput);
                          if (message.isNotEmpty) {
                            ref.read(leaveMessageProvider.notifier).submit(
                                  eventId: widget.eventId,
                                  message: message,
                                  isAnonymous: isAnonymous,
                                );
                          }
                        },
                        child: Text(
                          AppTextConstant.sendMessage,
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
