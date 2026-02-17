import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/drop_down/custom_dropdown.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/events_filter.dart';
import 'package:app_name/feature/events/events/presention/providers/event_provider.dart';
import 'package:app_name/feature/events/events/presention/widgets/empty_event_widget.dart';
import 'package:app_name/feature/media/presentation/models/media_model.dart';
import 'package:app_name/feature/media/presentation/widgets/event_drop_down.dart';
import 'package:app_name/feature/media/presentation/widgets/event_media_block.dart';
import 'package:app_name/feature/media/presentation/widgets/type_filter_widget.dart';
import 'package:app_name/feature/profile/widget/bottom_sheet_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_colors.dart';

class MediaPage extends ConsumerStatefulWidget {
  const MediaPage({super.key});

  @override
  ConsumerState<MediaPage> createState() => _MediaPageState();
}

class _MediaPageState extends ConsumerState<MediaPage> {
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(eventsFilterProvider.notifier).update(
            (state) => state.copyWith(
              status: '3',
            ),
          );
      // ignore: unused_result
      ref.read(typesEventesProvider.notifier).state = TypesEvents.upcoming;
      ref.read(mediaFilterProvider.notifier).state = MediaFilterState(
          filter: MediaFilter.tap1,
          status: MediaStatus.all,
          type: MediaType.all);
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(
      mediaFilterProvider,
      (previous, next) {},
    );
    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: true,
          title: AppTextConstant.media,
          actions: [
            InkWell(
              onTap: () {
                buildFilterDialog(context);
              },
              child: Container(
                height: 44.w,
                width: 44.w,
                padding: EdgeInsets.all(8.r),
                decoration: BoxDecoration(
                    color: AppColors.myLowOpacityWhite,
                    borderRadius: BorderRadius.circular(10.r),
                    border: Border.all(color: AppColors.lowOpacityWhiteBorder)),
                child: Assets.icons.filterHorizontalIcon.svg(),
              ),
            )
          ],
        ),
        backgroundColor: AppColors.bgDark,
        body: Consumer(
          builder: (context, ref, child) {
            final selectedEvent =
                ref.watch(dropDownProvider("media_event_filter"));
            final eventsAsync = ref.watch(eventsProvider);

            return ApplyProviderListWidget(
              padding: EdgeInsets.symmetric(vertical: 10.h),
              emptyWidget: EmptyEventWidget(),
              supportEmpty: true,
              retryCallback: () => ref.refresh(eventsProvider.future),
              onRefresh: () => ref.refresh(eventsProvider.future),
              getLoaderModel: () => EventDatum(),
              itemBuilder: (context, index, model) {
                final event = model as EventDatum;
                return EventMediaBlock(
                  event: event,
                );
              },
              asyncValue: eventsAsync.whenData((data) {
                if (selectedEvent != null) {
                  return data.copyWith(
                    items: data.items
                        .where((e) => e.id == selectedEvent.id)
                        .toList(),
                  );
                }
                return data;
              }),
              separatorBuilder: (context, index) => Gap(10.h),
            );
          },
        ),
      ),
    );
  }

  void buildFilterDialog(BuildContext context) {
    return showChangePhoneSheet(
      bottom: PrimaryButton(
        text: AppTextConstant.apply,
        onPressed: () {
          Navigator.pop(context);
        },
      ),

      //backgroundColor: AppColors.myDynamicColor,
      titlebottom: AppTextConstant.apply,
      context: context,
      sheetTitle: AppTextConstant.filter,
      contentWidget: _FilterWidget(),
    );
  }
}

class _FilterWidget extends ConsumerWidget {
  const _FilterWidget();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var filterState = ref.watch(mediaFilterProvider);
    filterState = filterState ??
        MediaFilterState(
            filter: MediaFilter.tap1,
            status: MediaStatus.all,
            type: MediaType.all);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Column(
        children: [
          EventDropdown(
            hintText: AppTextConstant.eventname,
            labelText: AppTextConstant.event,
          ),
          Gap(5.h),
          TypeFilterWidget(
            title: AppTextConstant.typefilter,
            itemsLabels: [
              AppTextConstant.all,
              AppTextConstant.photo,
              AppTextConstant.videos,
            ],
            selectedItemLabel: filterState.type == MediaType.all
                ? AppTextConstant.all
                : filterState.type == MediaType.photo
                    ? AppTextConstant.photo
                    : AppTextConstant.videos,
            onItemSelect: (newType) {
              final type = newType == AppTextConstant.photo
                  ? MediaType.photo
                  : newType == AppTextConstant.videos
                      ? MediaType.video
                      : MediaType.all;
              ref.read(mediaFilterProvider.notifier).update(
                    (state) => (state ?? filterState)!.copyWith(type: type),
                  );
            },
          ),
          Gap(10.h),
          TypeFilterWidget(
            title: AppTextConstant.status,
            itemsLabels: [
              AppTextConstant.all,
              AppTextConstant.approved,
              AppTextConstant.pending
            ],
            selectedItemLabel: filterState.status == MediaStatus.all
                ? AppTextConstant.all
                : filterState.status == MediaStatus.active
                    ? AppTextConstant.approved
                    : AppTextConstant.pending,
            onItemSelect: (newType) {
              final status = newType == AppTextConstant.approved
                  ? MediaStatus.active
                  : newType == AppTextConstant.pending
                      ? MediaStatus.pending
                      : MediaStatus.all;
              ref.read(mediaFilterProvider.notifier).update(
                    (state) => (state ?? filterState)!.copyWith(status: status),
                  );
            },
          ),
        ],
      ),
    );
  }
}
