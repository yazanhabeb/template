import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/interestedgrid.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/presentation/providers/save_interests_provider.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/data_state_model.dart';

@immutable
class SelectInterstedPage extends ConsumerWidget {
  SelectInterstedPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(10.h),
              SaveBottonWidget(),
              Gap(10.h),
              PrimaryButton(
                padding: EdgeInsets.zero,
                decoration: MyBoxDecoration.b3.copyWith(
                    color: AppColors.primary,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 0,
                    )),
                text: AppTextConstant.skipStep,
                onPressed: () {
                  context.go(AppRoutes.nav);
                  return;
                },
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(10.h),

                /// ---------- Title ----------
                Text(
                  AppTextConstant.whatareyouinterested,
                  style: AppTextStyles.s24w600.copyWith(color: AppColors.white),
                ),
                Gap(8.h),

                Text(
                  AppTextConstant.selectallaplly,
                  style: AppTextStyles.s12w400.copyWith(
                    color: Colors.white70,
                  ),
                ),

                Gap(20.h),
                Expanded(
                  child: InterestsGrid(),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class SaveBottonWidget extends ConsumerWidget {
  const SaveBottonWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<DataStateModel<InterestsResponseModel>>(saveInterestsProvider,
        (previous, next) {
      if (next.isSuccess) {
        context.go(AppRoutes.nav);
      }
    });
    // داخل دالة build
    final saveState = ref.watch(saveInterestsProvider);
    final selectedIds = ref.watch(selectedInterestIdsProvider);
    return
// في الـ bottomNavigationBar
        PrimaryButton(
      padding: EdgeInsets.zero,
      decoration: MyBoxDecoration.b3.copyWith(
          color: AppColors.primary,
          border: Border.all(
            color: AppColors.primary,
            width: 0,
          )),

      isLoading: saveState.isLoading,
      // إذا كان هناك عملية حفظ جارية، يظهر اللودر أو يُعطل الزر
      onPressed: () {
        if (selectedIds.isEmpty) {
          LazyToastSingleton.instance
              .showCustomToast(AppTextConstant.selectallaplly, context);
          return;
        }
        ref.read(saveInterestsProvider.notifier).submit(selectedIds);
      },
      text: AppTextConstant.confirm,
    );
  }
}
