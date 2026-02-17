import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/a_dialogs/contribution_success_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/succes_event_dialog.dart';
import 'package:app_name/feature/gifts/presention/widgets/withdraw_notes_dialog.dart';
import 'package:app_name/feature/gifts/presention/providers/gifts_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class WalletWidget extends ConsumerWidget {
  const WalletWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final totals = ref.watch(giftsTotalsProvider);
    return Container(
      padding: EdgeInsets.all(20.0.r),
      decoration: BoxDecoration(
        color: AppColors.blackGradient2,
        borderRadius: BorderRadius.circular(16.0.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              //    (Available)
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: <Widget>[
                  Text(
                    '\$${totals?.totalAmount ?? "0"}',
                    style: AppTextStyles.s24w600.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                  SizedBox(width: 40.w),
                  // عرض الرصيد المعلق (Pending)
                  Text(
                    '\$${totals?.totalPending ?? "0"}',
                    style: AppTextStyles.s24w600.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),

              //   (Available & Pending)
              Row(
                children: <Widget>[
                  Text(
                    AppTextConstant.available,
                    style: AppTextStyles.s12w400
                        .copyWith(color: AppColors.white70),
                  ),
                  SizedBox(width: 70.w),
                  Text(
                    AppTextConstant.pending,
                    style: AppTextStyles.s12w400
                        .copyWith(color: AppColors.white70),
                  ),
                ],
              ),

              Gap(20.h),

              //   (Withdraw Button)
              Container(
                decoration: MyBoxDecoration.b1,
                child: ElevatedButton(
                  onPressed: () {
                    myShowModelBottomSheet(context,
                        child: const WithdrawNotesDialog());
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent, //
                    shadowColor: Colors.transparent, //
                    padding:
                        EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0.r),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        AppTextConstant.withdrow,
                        style: AppTextStyles.s14w400.copyWith(
                          color: AppColors.white,
                        ),
                      ),
                      SizedBox(width: 8.w),
                      Icon(
                        Icons.account_balance_wallet_outlined,
                        color: Colors.white,
                        size: 20.r,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          //Gap(5.w),
          Container(
            width: 130.w,
            height: 130.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(),
            child: Assets.images.giftCard.image(),
          ),
        ],
      ),
    );
  }
}
