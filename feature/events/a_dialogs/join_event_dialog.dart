import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:app_name/feature/events/events/presention/providers/join_event_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class JoinEventDialog extends ConsumerStatefulWidget {
  final EventDatum event;
  const JoinEventDialog(this.event, {super.key});

  @override
  ConsumerState<JoinEventDialog> createState() => _JoinEventDialogState();
}

class _JoinEventDialogState extends ConsumerState<JoinEventDialog> {
  final nameController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(joinEventProvider, (previous, next) {
      next.listenerFunction(onSuccess: () {
        context.push(AppRoutes.eventDtaiels, extra: next.data);
      });
    });

    return Container(
      margin: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
          color: AppColors.blackBox.withValues(alpha: 0.8),
          borderRadius: BorderRadius.circular(44.r),
          border: Border.all(
              color: AppColors.white.withValues(alpha: 0.12), width: 1.5)),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Gap(10.h),
            Row(
              children: [
                Expanded(
                    child: Center(
                        child: Text(
                  AppTextConstant.joinEvent,
                  style: AppTextStyles.s16w600.copyWith(color: AppColors.white),
                ))),
                IconButton(
                    onPressed: () => context.pop(),
                    icon: Assets.iconsNew.close.svg(width: 16.w, height: 16.w))
              ],
            ),
            Divider(
              color: AppColors.white.withValues(alpha: 0.12),
            ),
            Gap(20.h),
            AppTextField(
              controller: nameController,
              showTitle: true,
              title: AppTextConstant.addYourNameOptional,
              hint: AppTextConstant.typeYourNameHere,
              color: AppColors.blackBox.withValues(alpha: 0.12),
            ),
            Gap(10.h),
            Text(
              AppTextConstant.helperTextHoinEvent,
              style: AppTextStyles.s11w400.copyWith(color: AppColors.white),
            ),
            Gap(20.h),
            Divider(
              color: AppColors.white.withValues(alpha: 0.08),
            ),
            Gap(40.h),
            CustomBottonWidget(
                loading: ref.watch(joinEventProvider).isLoading,
                gradient: MyGradient.coloredGradient,
                height: 52.h,
                minWidth: double.infinity,
                radios: 12.r,
                onPressed: () {
                  ref.read(joinEventProvider.notifier).submit(
                      eventId: widget.event.id ?? "",
                      name: nameController.text);
                },
                child: Text(
                  AppTextConstant.joinEvent,
                  style: AppTextStyles.s16w700.copyWith(color: AppColors.white),
                )),
            Gap(30.h),
          ],
        ),
      ),
    );
  }
}
