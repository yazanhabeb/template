import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/presention/providers/event_provider.dart';
import 'package:app_name/feature/events/events/presention/widgets/empty_event_widget.dart';
import 'package:app_name/feature/events/events/presention/widgets/event_item_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/core/widgets/tabs_widget.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/events/presention/widgets/qr_bottom_sheet_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class EventsPage extends ConsumerStatefulWidget {
  const EventsPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EventsPageState();
}

class _EventsPageState extends ConsumerState<EventsPage> {
  final statusMap = {'active': '1', 'upcoming': '2', 'past': '3'};
  
  @override
  Widget build(BuildContext context) {
    TypesEvents tab = ref.watch(typesEventesProvider);

    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: false,
          title: AppTextConstant.events,
          actions: [
            BorderWidget(
              width: 44.w,
              height: 44.w,
              child: Assets.iconsNew.notification.svg(
                width: 25.w,
                height: 25.w,
              ),
              onTap: () {
                context.push(AppRoutes.notification);
              },
            )
          ],
        ),
        backgroundColor: AppColors.bgDark,
        body: Column(
          children: [
            TabsWidget(
              items: [
                ...List.generate(
                  3,
                  (index) => TabItemWidget(
                    onTap: () {
                      ref
                          .read(typesEventesProvider.notifier)
                          .update((state) => TypesEvents.values[index]);

                      ref.read(eventsFilterProvider.notifier).update((state) =>
                          state.copyWith(
                              status:
                                  statusMap[TypesEvents.values[index].name]));
                    },
                    isActive: tab == TypesEvents.values[index],
                    title: [
                      AppTextConstant.upComming,
                      AppTextConstant.active,
                      AppTextConstant.past
                    ][index],
                  ),
                )
              ],
            ),
            Expanded(
              child: ApplyProviderListWidget(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                emptyWidget: EmptyEventWidget(),
                supportEmpty: true,
                retryCallback: () => ref.refresh(eventsProvider.future),
                onRefresh: () => ref.refresh(eventsProvider.future),
                getLoaderModel: () => EventDatum(),
                itemBuilder: (context, index, model) {
                  final event = model as EventDatum;
                  return EventItemWidget(
                    status: event.status,
                    title: event.eventName ?? '',
                    fullTime:
                        "${event.startDateTime?.toLocal().toString().split('.')[0]} → ${event.endDateTime?.toLocal().toString().split('.')[0]}",
                    posterImage:
                        event.backgroundImageUrl.toString().getFullUrl(),
                    subPosterImage: event.icon?['id']?.toString().getFullUrl(),
                    onTapShareQr: () {
                      myShowModelBottomSheet(context,
                          background: AppColors.bgDark,
                          child: QrBottomSheetWidget(event: event));
                    },
                    onTapMorevert: () {},
                    gifts: event.totals?.totalGiftAmount?.toString() ?? '0',
                    guestsjoined: event.totalGuests?.toString() ?? '0',
                    onTapViewEvent: () {
                      context.push(AppRoutes.eventDtaiels, extra: event);
                    },
                    mediaItems: event.totalMedia?.toString() ?? '0',
                    photosVideos: "0",
                    shotsPerGuest: "0",
                    receivingGifts: (event.allowGifts ?? false) ? 'On' : "Off",
                    onTapEditeEvent: () {
                      context.push(AppRoutes.editeEvent, extra: event).then(
                        (value) {
                          // ignore: unused_result
                          ref.refresh(eventsProvider);
                        },
                      );
                    },
                  );
                },
                asyncValue: ref.watch(eventsProvider),
                separatorBuilder: (context, index) => Gap(10.h),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
