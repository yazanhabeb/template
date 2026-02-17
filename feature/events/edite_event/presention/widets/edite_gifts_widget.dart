import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/a_dialogs/contribution_success_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/edite_event/presention/providers/edite_event_providers.dart';
import 'package:app_name/feature/events/edite_event/presention/providers/update_gift_provider.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

class EditeGiftsWidget extends ConsumerStatefulWidget {
  final String? eventId;
  const EditeGiftsWidget({super.key, this.eventId});

  @override
  ConsumerState<EditeGiftsWidget> createState() => _EditeGiftsWidgetState();
}

class _EditeGiftsWidgetState extends ConsumerState<EditeGiftsWidget> {
  final TextEditingController amountController = TextEditingController();
  final TextEditingController messageController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    amountController.dispose();
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<DataStateModel<GiftItem>>(addGiftProvider,
        (previous, next) async {
      if (next.isSuccess) {
        final result = await context.push(AppRoutes.webview, extra: {
          "url": next.data.paymentUrl,
          "title": "",
        });
        if (result == true) {
          amountController.clear();
          messageController.clear();
          ref.read(amountGiftProvider.notifier).state = 0;
          if (context.mounted) {
            myShowModelBottomSheet(context, child: ContributionSuccessDialog());
          }
        }
      }
    });

    int amountIndex = ref.watch(amountGiftProvider);

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
              padding: EdgeInsets.all(10.w),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTextConstant.textSendGift,
                      style: AppTextStyles.s16w700
                          .copyWith(color: AppColors.white),
                    ),
                    Gap(15.h),
                    Text(
                      AppTextConstant.amount,
                      style: AppTextStyles.s13w600
                          .copyWith(color: AppColors.white),
                    ),
                    Gap(10.h),
                    SizedBox(
                      height: 50.h,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        child: Row(
                          children: [
                            ...List.generate(
                              5,
                              (index) => CustomContainerWidget(
                                onTap: () {
                                  ref.read(amountGiftProvider.notifier).update(
                                        (state) => index,
                                      );
                                  amountController.clear();
                                },
                                height: 40.h,
                                width: 60.w,
                                widthBorder: 2,
                                margin: EdgeInsets.symmetric(horizontal: 10.w),
                                padding: EdgeInsets.all(8.w),
                                colorBorder: amountIndex == index &&
                                        amountController.text.isEmpty
                                    ? AppColors.white
                                    : Colors.transparent,
                                child: Text(
                                  "\$${50 * (index + 1)}",
                                  style: AppTextStyles.s12w400
                                      .copyWith(color: AppColors.white),
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ),
                    Gap(15.h),
                    AppTextField(
                      showTitle: false,
                      hint: AppTextConstant.amountHint,
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      onChanged: (val) {
                        if (val.isNotEmpty) {
                          ref.read(amountGiftProvider.notifier).state = -1;
                        }
                      },
                      validator: (val) {
                        if (amountIndex == -1 && (val == null || val.isEmpty)) {
                          return "";
                        }
                        return null;
                      },
                    ),
                    Gap(15.h),
                    AppTextField(
                      showTitle: true,
                      title: AppTextConstant.xMessage,
                      hint: AppTextConstant.xMessageHint,
                      controller: messageController,
                      maxLines: 5,
                    ),
                  ],
                ),
              )),
        ),
        Container(
          height: 70.h,
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Consumer(
            builder: (_, WidgetRef ref, __) {
              final updateGiftState = ref.watch(addGiftProvider.select(
                (value) => value.isLoading,
              ));

              return CustomBottonWidget(
                  gradient: MyGradient.coloredGradient,
                  height: 52.h,
                  radios: 12.r,
                  loading: updateGiftState,
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }
                    double amount = 0;
                    if (amountController.text.isNotEmpty) {
                      amount = double.tryParse(amountController.text) ?? 0;
                    } else if (amountIndex != -1) {
                      amount = (50 * (amountIndex + 1)).toDouble();
                    }

                    if (amount <= 0) {
                      // Show error or return
                      return;
                    }

                    await ref.read(addGiftProvider.notifier).submit(
                          eventId: widget.eventId ?? "",
                          amount: amount,
                          message: messageController.text,
                        );
                  },
                  child: Text(
                    AppTextConstant.continuePay,
                    style:
                        AppTextStyles.s16w700.copyWith(color: AppColors.white),
                  ));
            },
          ),
        ),
      ],
    );
  }
}
