import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/tabs_widget.dart';
import 'package:app_name/feature/camera/presentation/models/camera_models.dart';
import 'package:app_name/feature/events/a_dialogs/contribution_success_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/finihed_shots_dialog.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/succes_event_dialog.dart';
import 'package:app_name/feature/events/event_details/presention/providers/events_dtail_provider.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/event_details/presention/providers/update_media_status_provider.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/item_media_widget.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';

class MediaSectionWidget extends ConsumerStatefulWidget {
  final bool editMode;
  final EventDatum? model;
  const MediaSectionWidget({super.key, this.editMode = false, this.model});

  @override
  ConsumerState<MediaSectionWidget> createState() => _MediaSectionWidgetState();
}

class _MediaSectionWidgetState extends ConsumerState<MediaSectionWidget> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final isMine = widget.model != null &&
          widget.model?.clientId ==
              StorageOperationService.instance.getUserData()?.id;
      ref.read(mediaFilterProvider.notifier).state = MediaFilterState(
        filter: MediaFilter.tap1,
        isMine: isMine,
        status: isMine ? MediaStatus.active : MediaStatus.all,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaFilterState = ref.watch(mediaFilterProvider);
    final mediaFilter = mediaFilterState?.filter;
    final eventId = widget.model?.id ?? '';
    bool isMine = widget.model != null &&
        widget.model?.clientId ==
            StorageOperationService.instance.getUserData()?.id;

    var show2Tap = (!isMine && (widget.model?.allowViewOthersMedia ?? true)) ||
        (isMine && (widget.model?.requireHostApproval ?? true));

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(16.w),
            child:
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Gap(10.h),
              Visibility(
                visible: widget.model?.status == EventStatus.COMPLETED,
                child: Row(
                  children: [
                    Assets.iconsNew.info.svg(width: 25.w, height: 25.w),
                    Gap(5.w),
                    Expanded(
                      child: Center(
                        child: Text(
                          "${AppTextConstant.deleteAuto} 36h:32m",
                          style: AppTextStyles.s12w400
                              .copyWith(color: AppColors.white),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              (show2Tap)
                  ? Visibility(
                      visible: widget.model?.status == EventStatus.ACTIVE,
                      child: TabsWidget(
                        items: [
                          TabItemWidget(
                            onTap: () {
                              ref.read(mediaFilterProvider.notifier).update(
                                    (state) => (state ??
                                            MediaFilterState(
                                                filter: MediaFilter.tap1))
                                        .copyWith(
                                      filter: MediaFilter.tap1,
                                      status:
                                          isMine ? MediaStatus.active : null,
                                    ),
                                  );
                            },
                            isActive: mediaFilter == MediaFilter.tap1,
                            title:
                                !isMine ? 'Buy you' : AppTextConstant.approved,
                          ),
                          if (show2Tap)
                            TabItemWidget(
                              onTap: () {
                                ref.read(mediaFilterProvider.notifier).update(
                                      (state) => (state ??
                                              MediaFilterState(
                                                  filter: MediaFilter.tap1))
                                          .copyWith(
                                        filter: MediaFilter.tap2,
                                        status:
                                            isMine ? MediaStatus.pending : null,
                                      ),
                                    );
                              },
                              isActive: mediaFilter == MediaFilter.tap2,
                              title: !isMine
                                  ? 'By Others'
                                  : AppTextConstant.pPending,
                            ),
                        ],
                      ),
                    )
                  : SizedBox(),
              if (show2Tap) Gap(10.h),
              if (mediaFilter == MediaFilter.tap1)
                ApplyProviderWidget(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  asyncValue: ref.watch(mediaSectionProvider(eventId)),
                  itemBuilder: (context, index, model) {
                    final mediaItem = model as MediaItem?;
                    return ItemMediaWidget(
                      title:
                          mediaItem?.message ?? "${AppTextConstant.by} Unknown",
                      posterImage: mediaItem?.mediaId?.getFullUrl(),
                      onTap: () {
                        context.push(AppRoutes.album, extra: {
                          'eventId': eventId,
                          'mediaId': mediaItem!.id
                        });
                      },
                    );
                  },
                  onScrollEnd: () {
                    final state = ref.read(mediaSectionProvider(eventId));
                    state.whenData((data) {
                      ref
                          .read(mediaSectionProvider(eventId).notifier)
                          .loadNext();
                    });
                  },
                  retryCallback: () =>
                      ref.refresh(mediaSectionProvider(eventId).future),
                  onRefresh: () =>
                      ref.refresh(mediaSectionProvider(eventId).future),
                )
              else
                ApplyProviderDataWidget(
                  getList: true,
                  asyncValue: ref.watch(mediaSectionProvider(eventId)),
                  itemBuilder: (context, data) {
                    return CarouselSlider(
                      options: CarouselOptions(
                        clipBehavior: Clip.none,
                        height: 450.h,
                        enlargeStrategy: CenterPageEnlargeStrategy.zoom,
                        pageSnapping: true,
                        viewportFraction: 0.85,
                        enlargeFactor: 0.1,
                        enlargeCenterPage: false,
                        enableInfiniteScroll: false,
                        autoPlay: false,
                      ),
                      items: data == null
                          ? [
                              Image.asset(
                                Assets.images.background.path,
                                width: 280.w,
                                height: 500.h,
                                fit: BoxFit.fill,
                              )
                            ]
                          : (data?.items?.length ?? 0) == 0
                              ? [EmptyWidget()]
                              : List.generate(
                                  data?.items?.length ?? 0,
                                  (index) {
                                    final mediaItem =
                                        data.items[index] as MediaItem;

                                    return PendingMediaItemWidget(
                                      mediaItem: mediaItem,
                                      eventId: eventId,
                                    );
                                  },
                                ),
                    );
                  },
                  onScrollEnd: () {
                    final state = ref.read(mediaSectionProvider(eventId));
                    state.whenData((data) {
                      ref
                          .read(mediaSectionProvider(eventId).notifier)
                          .loadNext();
                    });
                  },
                  retryCallback: () =>
                      ref.refresh(mediaSectionProvider(eventId).future),
                  onRefresh: () =>
                      ref.refresh(mediaSectionProvider(eventId).future),
                ),
            ]),
          ),
        ),
        Visibility(
          visible:   widget.model?.allowShortVideo != null,
          child: Container(
            height: 70.h,
            width: double.infinity,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            child: CustomBottonWidget(
                gradient: MyGradient.coloredGradient,
                height: 52.h,
                radios: 12.r,
                onPressed: () {
                  final event = EventCamera(
                    eventId: eventId,
                    eventName: widget.model?.eventName ?? '',
                    guestCount: 64,allowMessages: widget.model?.allowShortMessage??false,
                    shotsRemaining: 2,
                  );
                  context.push(AppRoutes.camera, extra: event);

                },
                child: Text(
                  AppTextConstant.photosVideos,
                  style: AppTextStyles.s16w700.copyWith(color: AppColors.white),
                )),
          ),
        ),
      ],
    );
  }
}

class PendingMediaItemWidget extends ConsumerWidget {
  const PendingMediaItemWidget({
    super.key,
    required this.mediaItem,
    required this.eventId,
  });

  final MediaItem mediaItem;
  final String eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return InkWell(
      onTap: () {
        context.push(AppRoutes.album,
            extra: {'eventId': eventId, 'mediaId': mediaItem.id});
      },
      child: Container(
        height: 500.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
        ),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(24.r),
              child: AppImage(
                path: mediaItem.mediaId.getFullUrl(),
                width: 280.w,
                height: 500.h,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              top: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 5.w,
                  vertical: 10.h,
                ),
                alignment: Alignment.bottomCenter,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    colors: [
                      AppColors.bgDark,
                      AppColors.bgDark.withValues(alpha: 0.16),
                      Colors.transparent
                    ],
                  ),
                ),
                child: Column(
                  children: [
                    Spacer(),
                    Consumer(
                      builder: (_, WidgetRef ref, __) {
                        var isLoading =
                            ref.watch(updateMediaStatusProvider.select(
                          (value) => value.isLoading,
                        ));
                        return Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: Text(
                                mediaItem.message ??
                                    "${AppTextConstant.by} Unknown",
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.s14w400.copyWith(
                                  color: AppColors.white,
                                ),
                              ),
                            ),
                            ...isLoading
                                ? [SpinLoaderWidget()]
                                : List.generate(
                                    3,
                                    (btnIndex) => Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 5.w,
                                      ),
                                      child: Consumer(
                                        builder: (_, WidgetRef ref, __) {
                                          return BorderWidget(
                                            width: 44.h,
                                            height: 44.h,
                                            //  backgroundColor: Colors.grey.withOpacity(.5),
                                            child: [
                                              Assets.iconsNew.more.svg(
                                                width: 20.w,
                                                height: 20.w,
                                              ),
                                              Assets.iconsNew.block.svg(
                                                width: 20.w,
                                                height: 20.w,
                                              ),
                                              Assets.iconsNew.chek.svg(
                                                width: 20.w,
                                                height: 20.w,
                                              ),
                                            ][btnIndex],
                                            onTap: () {
                                              if (btnIndex == 0) {
                                              } else if (btnIndex == 1) {
                                                ref
                                                    .read(
                                                        updateMediaStatusProvider
                                                            .notifier)
                                                    .submit(
                                                      eventMediaId:
                                                          mediaItem.id ?? '',
                                                      status: "2",
                                                      eventId: eventId,
                                                    );
                                              } else {
                                                ref
                                                    .read(
                                                        updateMediaStatusProvider
                                                            .notifier)
                                                    .submit(
                                                      eventMediaId:
                                                          mediaItem.id ?? '',
                                                      status: "1",
                                                      eventId: eventId,
                                                    );
                                              }
                                            },
                                          );
                                        },
                                      ),
                                    ),
                                  )
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
