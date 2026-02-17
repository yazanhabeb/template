import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/payment/presention/widgets/payment_item_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

final providerPaySelected = StateProvider<int>(
  (ref) => 0,
);

class PaymentPage extends ConsumerWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int selected = ref.watch(providerPaySelected);
    return StatusbarWidget(
        child: Scaffold(
            appBar: CustomAppBar(
              showBack: true,
              title: AppTextConstant.payment,
              colorTitle: AppColors.white8080,
              colorback: AppColors.white8080,
            ),
            backgroundColor: AppColors.bgDark,
            body: Padding(
              padding: EdgeInsets.all(16.w),
              child: Column(children: [
                Gap(20.h),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        ...List.generate(
                          3,
                          (index) => Padding(
                            padding: EdgeInsets.only(bottom: 15.h),
                            child: PaymentItemWidget(
                              iconLeading: [
                                Assets.iconsNew.apple.svg(
                                  width: 32.w,
                                  height: 32.w,
                                ),
                                Assets.iconsNew.visa.svg(
                                  width: 32.w,
                                  height: 32.w,
                                ),
                                Assets.iconsNew.masetercard.svg(
                                  width: 32.w,
                                  height: 32.w,
                                ),
                              ][index],
                              title: [
                                AppTextConstant.applePay,
                                AppTextConstant.visa,
                                AppTextConstant.masetercard,
                              ][index],
                              subtitle: [
                                "",
                                "xxx xxx xxx x000",
                                "xxx xxx xxx x000"
                              ][index],
                              isSelected: selected == index,
                              onTap: () {
                                ref.read(providerPaySelected.notifier).update(
                                      (state) => index,
                                    );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Gap(12.h),
                Center(
                  child: TextButton.icon(
                    onPressed: () {},
                    iconAlignment: IconAlignment.start,
                    icon: Icon(
                      Icons.add,
                      color: AppColors.white8080,
                      size: 22.w,
                    ),
                    label: Text(
                      AppTextConstant.addNewCard,
                      textAlign: TextAlign.center,
                      style: AppTextStyles.s12w600
                          .copyWith(color: AppColors.white8080),
                    ),
                  ),
                ),
                Gap(20.h),

                
              ]),
            )));
  }
}
