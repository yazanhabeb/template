import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/gift_section_widgget.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';
import 'package:app_name/feature/gifts/presention/providers/gifts_provider.dart';
import 'package:app_name/feature/gifts/presention/widgets/gift_wallet_widget.dart';
import 'package:app_name/feature/home/presention/providers/home_provider.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

class GiftsPage extends ConsumerStatefulWidget {
  const GiftsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _GiftsPageState();
}

class _GiftsPageState extends ConsumerState<GiftsPage> {
  @override
  Widget build(BuildContext context) {
    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.gifts,
          actions: [
            BorderWidget(
              width: 44.w,
              height: 44.w,
              child: Assets.icons.notificationIcon.svg(),
              onTap: () {},
            )
          ],
        ),
        backgroundColor: AppColors.bgDark,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Gap(10.h),
              WalletWidget(),
              Gap(20.h),
              Text(
                AppTextConstant.history,
                style: AppTextStyles.s20w400.copyWith(color: AppColors.white),
              ),
              Gap(20.h),
              Expanded(
                child: ApplyProviderListWidget(
                  asyncValue: ref.watch(giftsProvider),
                  itemBuilder: (context, index, model) {
                    final giftItem = model as GiftItem?;
                    return ListTile(
                      tileColor: AppColors.bgDark,
                      title: Text(
                        giftItem?.createdAt != null
                            ? DateFormat(
                                    'yyyy-MM-dd', context.locale.languageCode)
                                .format(giftItem!.createdAt!)
                            : 'N/A',
                        style: AppTextStyles.s12w400
                            .copyWith(color: AppColors.white),
                      ),
                      subtitle: Text(
                        giftItem?.message ?? "No message",
                        style: AppTextStyles.s13w600
                            .copyWith(color: AppColors.white),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(
                        "\$${giftItem?.amount ?? "0"}",
                        style: AppTextStyles.s13w600
                            .copyWith(color: AppColors.white),
                      ),
                    );
                  },
                  onScrollEnd: () {
                    final state = ref.read(giftsProvider);
                    state.whenData((data) {
                      ref.read(giftsProvider.notifier).loadNext();
                    });
                  },
                  retryCallback: () => ref.refresh(giftsProvider.future),
                  onRefresh: () => ref.refresh(giftsProvider.future),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
