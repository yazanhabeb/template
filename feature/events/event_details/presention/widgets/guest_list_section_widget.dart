import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/guest_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class GuestListSectionWidget extends ConsumerWidget {
  const GuestListSectionWidget({super.key, this.model});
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
    final guestCount = model?.totals?.totalGuests ?? 0;

    return SingleChildScrollView(
      padding: EdgeInsets.all(16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$guestCount ${AppTextConstant.guestsjoined2}",
            style: AppTextStyles.s20w400.copyWith(color: AppColors.white),
          ),
          Gap(10.h),
          ApplyProviderListWidget(
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            asyncValue: ref.watch(guestSectionProvider(eventId)),
            itemBuilder: (context, index, model) {
              final guestItem = model as GuestItem?;
              return ListTile(
                tileColor: AppColors.bgDark,
                title: Text(
                  guestItem?.name ?? "Unknown",
                  style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
                ),
                subtitle: Text(
                  _formatDate(guestItem?.createdAt),
                  style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
                ),
              );
            },
            onScrollEnd: () {
              final state = ref.read(guestSectionProvider(eventId));
              state.whenData((data) {
                ref.read(guestSectionProvider(eventId).notifier).loadNext();
              });
            },
            retryCallback: () =>
                ref.refresh(guestSectionProvider(eventId).future),
            onRefresh: () => ref.refresh(guestSectionProvider(eventId).future),
          ),
          Gap(20.h)
        ],
      ),
    );
  }
}
