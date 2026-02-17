import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/edite_event/presention/widets/edite_gifts_widget.dart';
import 'package:app_name/feature/events/event_details/presention/providers/gift_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class GiftSectionWidgget extends ConsumerWidget {
  final bool showheader;
  final String? labeltext;
  const GiftSectionWidgget(
      {super.key, this.model, this.showheader = true, this.labeltext});
  final EventDatum? model;

  String _formatDate(DateTime? dateTime) {
    if (dateTime == null) return "";
    final months = [
      "Jan",
      "Feb",
      "Mar",
      "Apr",
      "May",
      "Jun",
      "Jul",
      "Aug",
      "Sep",
      "Oct",
      "Nov",
      "Dec"
    ];
    return "${months[dateTime.month - 1]} ${dateTime.day}, ${dateTime.year} – ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')} ${dateTime.hour >= 12 ? 'PM' : 'AM'}";
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final eventId = model?.id ?? '';
    bool isMine =
        model?.clientId == StorageOperationService.instance.getUserData()?.id;
    if (!isMine && showheader) {
      return EditeGiftsWidget(eventId: model?.id);
    }
    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Visibility(
            visible: showheader,
            child: BorderWidget(
              borderColor: Colors.transparent,
              radios: 24.r,
              height: 99.h,
              child: Row(
                children: [
                  Gap(30.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          model?.totals?.totalGiftAmount != null
                              ? "\$${model?.totals?.totalGiftAmount}"
                              : "\$0",
                          style: AppTextStyles.s24w700
                              .copyWith(color: AppColors.white),
                        ),
                        Gap(8.h),
                        Text(
                          AppTextConstant.giftsReceived,
                          style: AppTextStyles.s12w400
                              .copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                  ),
                  Assets.images.gif.image(width: 99.w, height: 99.w)
                ],
              ),
            ),
          ),
          Gap(10.h),
          Text(
            labeltext ?? AppTextConstant.giftsList,
            style: AppTextStyles.s20w400.copyWith(color: AppColors.white),
          ),
          Gap(20.h),
          ApplyProviderListWidget(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            asyncValue: ref.watch(giftSectionProvider(eventId)),
            itemBuilder: (context, index, model) {
              final giftItem = model as GiftItem?;
              return ListTile(
                tileColor: AppColors.bgDark,
                title: Text(
                  _formatDate(giftItem?.createdAt),
                  style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
                ),
                subtitle: Text(
                  giftItem?.message ?? "No message",
                  style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                trailing: Text(
                  "\$${giftItem?.amount ?? "0"}",
                  style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
                ),
              );
            },
            onScrollEnd: () {
              final state = ref.read(giftSectionProvider(eventId));
              state.whenData((data) {
                ref.read(giftSectionProvider(eventId).notifier).loadNext();
              });
            },
            retryCallback: () =>
                ref.refresh(giftSectionProvider(eventId).future),
            onRefresh: () => ref.refresh(giftSectionProvider(eventId).future),
          ),
          Gap(20.h)
        ],
      ),
    );
  }
}
