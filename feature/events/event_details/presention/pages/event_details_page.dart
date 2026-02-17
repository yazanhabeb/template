import 'package:app_name/core/core.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/event_details/presention/providers/create_payment_session_provider.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/gift_section_widgget.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/guest_list_section_widget.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/media_section_widget.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/print_orders_widget.dart';
import 'package:app_name/feature/events/event_details/presention/providers/events_dtail_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/presention/providers/event_provider.dart';
import 'package:app_name/feature/events/events/presention/widgets/event_item_widget.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/events/presention/widgets/qr_bottom_sheet_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class EventDetailsPage extends ConsumerStatefulWidget {
  const EventDetailsPage(
    this.event, {
    super.key,
  });
  final EventDatum event;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EventDetailsPageState();
}

class _EventDetailsPageState extends ConsumerState<EventDetailsPage> {
  @override
  void initState() {
    super.initState();
  }

  String _formatEventTime(DateTime? startTime, DateTime? endTime) {
    if (startTime == null) return "";

    final startFormatted =
        "${startTime.day} ${_getMonthName(startTime.month)}, ${startTime.year} • ${startTime.hour}:${startTime.minute.toString().padLeft(2, '0')}";

    if (endTime == null) return startFormatted;

    return "$startFormatted → ${endTime.hour}:${endTime.minute.toString().padLeft(2, '0')}";
  }

  String _getMonthName(int month) {
    const months = [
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
    return months[month - 1];
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<DataStateModel<String?>>(createPaymentSessionProvider,
        (previous, next) async {
      if (next.isSuccess && next.data != null) {
        final result = await context.push(AppRoutes.webview, extra: {
          "url": next.data!,
          "title": widget.event.eventName ?? "",
        });
        if (result == true) {
          // ignore: unused_result
          Future(() {
            // ignore: unused_result
            ref.refresh(getEventSubscriptionProvider(widget.event.id ?? ""));
          });
        }
      }
    });

    return ref.watch(eventFetchProvider(widget.event.id ?? "")).when(
          data: (event) => _buildBody(context, event),
          error: (error, stackTrace) => _buildBody(context, widget.event),
          loading: () => _buildBody(context, widget.event),
        );
  }

  Widget _buildBody(BuildContext context, EventDatum event) {
    bool isMine =
        event.clientId == StorageOperationService.instance.getUserData()?.id;
    final tabs = [
      AppTextConstant.media,
      if ((event.allowPrintedAlbum ?? false) &&
          event.status == EventStatus.COMPLETED)
        AppTextConstant.printOrders,
      if (event.allowGifts ?? false) AppTextConstant.gifts,
      if (isMine) AppTextConstant.guestsList,
    ];
    int tabCount = tabs.length;
    return DefaultTabController(
        length: tabCount,
        key: ValueKey("${event.id}_$tabCount"),
        child: Scaffold(
          bottomNavigationBar: Visibility(
            visible: isMine,
            replacement: Visibility(
              visible: event.status == EventStatus.COMPLETED,
              child: Container(
                height: 65.h,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: Row(
                  children: [
                    if ((event.totals?.totalMediaCount ?? 0) > 0)
                      Expanded(
                        child: CustomBottonWidget(
                            gradient: MyGradient.coloredGradient,
                            height: 52.h,
                            radios: 12.r,
                            onPressed: () {
                              ref
                                  .read(mediaSectionProvider(event.id ?? "")
                                      .notifier)
                                  .downloadAll();
                            },
                            loading: ref.watch(mediaDownloadLoadingProvider),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  AppTextConstant.downloadAlbum,
                                  style: AppTextStyles.s16w400
                                      .copyWith(color: AppColors.white),
                                ),
                                Gap(5.w),
                                Assets.iconsNew.uplode
                                    .svg(width: 25.w, height: 25.w)
                              ],
                            )),
                      ),
                    if ((event.allowPrintedAlbum ?? false)) Gap(10.w),
                    Visibility(
                      visible: (event.allowPrintedAlbum ?? false),
                      child: CustomBottonWidget(
                          height: 52.h,
                          minWidth: 135.w,
                          radios: 12.r,
                          colorbutton: AppColors.white.withValues(alpha: 0.12),
                          onPressed: () {
                            context.push(AppRoutes.requestPrint,
                                extra: event.id);
                          },
                          child: Text(
                            AppTextConstant.requestPrint,
                            style: AppTextStyles.s14w400
                                .copyWith(color: AppColors.white),
                          )),
                    ),
                  ],
                ),
              ),
            ),
            child: ref.watch(getEventSubscriptionProvider(event.id ?? "")).when(
                  data: (subscription) {
                    if (subscription == null ||
                        (subscription.isPaid ?? false)) {
                      return const SizedBox.shrink();
                    }
                    return Container(
                      height: 65.h,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 10.h),
                      child: Consumer(
                        builder: (_, WidgetRef ref, __) {
                          return CustomBottonWidget(
                              gradient: MyGradient.coloredGradient,
                              height: 52.h,
                              radios: 12.r,
                              loading: ref
                                  .watch(createPaymentSessionProvider)
                                  .isLoading,
                              onPressed: () {
                                ref
                                    .read(createPaymentSessionProvider.notifier)
                                    .submit(
                                      subscriptionId: subscription.id ?? "",
                                      returnUrl:
                                          "https://thikra-ui.heliumcloud.co/payment/success",
                                      cancelUrl:
                                          "https://thikra-ui.heliumcloud.co/payment/cancel",
                                    );
                              },
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    AppTextConstant.continuePay,
                                    style: AppTextStyles.s16w400
                                        .copyWith(color: AppColors.white),
                                  ),
                                ],
                              ));
                        },
                      ),
                    );
                  },
                  error: (e, s) => const SizedBox.shrink(),
                  loading: () => const SizedBox.shrink(),
                ),
          ),
          backgroundColor: AppColors.bgDark,
          body: NestedScrollView(
              headerSliverBuilder:
                  (BuildContext context, bool innerBoxIsScrolled) {
                return <Widget>[
                  DetailsAppBarWidget(innerBoxIsScrolled, event),
                ];
              },
              body: Column(
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(children: [
                      Gap(50.h),
                      HederEventDetilWidget(
                        title: event.eventName ?? "",
                        time: _formatEventTime(
                            event.startDateTime, event.endDateTime),
                        eventStatus: event.status ?? EventStatus.DRAFT,
                      ),
                      Gap(20.h),
                      //---------------- Row --------------------- //
                      Row(
                        children: [
                          Expanded(
                              child: buildItemTitleSubTitleWidget(
                                  AppTextConstant.guestsjoined,
                                  event.totals?.totalGuests?.toString() ?? "0",
                                  iconLeading: Assets.iconsNew.person2
                                      .svg(width: 20.w, height: 20.w))),
                          Expanded(
                              child: buildItemTitleSubTitleWidget(
                                  AppTextConstant.mediaItems,
                                  event.totals?.totalMediaCount?.toString() ??
                                      "0",
                                  iconLeading: Assets.iconsNew.album
                                      .svg(width: 20.w, height: 20.w))),
                          if (isMine && (event.allowGifts ?? false))
                            Expanded(
                                child: buildItemTitleSubTitleWidget(
                                    AppTextConstant.giftsReceived,
                                    "\$${event.totals?.totalGiftAmount?.toString() ?? "0"}",
                                    iconLeading: Assets.iconsNew.gift
                                        .svg(width: 20.w, height: 20.w))),
                        ],
                      ),
                    ]),
                  ),
                  Gap(20.h),
                  Builder(builder: (context) {
                    final controller = DefaultTabController.of(context);
                    return ListenableBuilder(
                      listenable: controller,
                      builder: (context, child) {
                        return TabBar(
                          indicatorColor: AppColors.white,
                          indicatorSize: TabBarIndicatorSize.tab,
                          dividerHeight: 0,
                          labelPadding:
                              EdgeInsetsDirectional.symmetric(vertical: 5),
                          tabs: tabs
                              .asMap()
                              .entries
                              .map(
                                (entry) => Container(
                                  width: 100.h,
                                  decoration: BoxDecoration(
                                      gradient: controller.index == entry.key
                                          ? MyGradient.radicalGradient
                                          : null),
                                  child: Center(
                                    child: Text(
                                      entry.value,
                                      style: controller.index == entry.key
                                          ? AppTextStyles.s14w600
                                              .copyWith(color: AppColors.white)
                                          : AppTextStyles.s14w400
                                              .copyWith(color: AppColors.white),
                                    ),
                                  ),
                                ),
                              )
                              .toList(),
                        );
                      },
                    );
                  }),
                  Expanded(
                      child: TabBarView(children: [
                    MediaSectionWidget(
                      model: event,
                    ),
                    if ((event.allowPrintedAlbum ?? false) &&
                        event.status == EventStatus.COMPLETED)
                      PrintOrdersWidget(model: event),
                    if (event.allowGifts ?? false)
                      GiftSectionWidgget(
                        model: event,
                      ),
                    if (isMine)
                      GuestListSectionWidget(
                        model: event,
                      ),
                  ]))
                ],
              )),
        ));
  }
}

class DetailsAppBarWidget extends StatelessWidget {
  final bool innerBoxIsScrolled;
  final EventDatum event;
  const DetailsAppBarWidget(
    this.innerBoxIsScrolled,
    this.event, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    bool isMine =
        event.clientId == StorageOperationService.instance.getUserData()?.id;

    return SliverAppBar(
        backgroundColor: Colors.transparent,
        foregroundColor: AppColors.bgDark,
        leadingWidth: 60.w,
        centerTitle: false,
        title: Text(
          AppTextConstant.eEventDetails,
          style: AppTextStyles.s24w700.copyWith(color: AppColors.white),
        ),
        leading: BackBtnWidget(),
        actions: [
          Visibility(
            visible: isMine && (event.allowShortMessage ?? true),
            child: Padding(
              padding: EdgeInsetsGeometry.symmetric(horizontal: 10.w),
              child: BorderWidget(
                width: 44.h,
                height: 44.h,
                onTap: () {
                  context.push(AppRoutes.messages, extra: event.id);
                },
                child: Assets.images.msg.image(
                  width: 25.h,
                  height: 25.h,
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsetsGeometry.symmetric(horizontal: 10.w),
            child: BorderWidget(
              width: 44.h,
              height: 44.h,
              onTap: () {
                myShowModelBottomSheet(context,
                    background: AppColors.bgDark,
                    child: QrBottomSheetWidget(event: event));
              },
              child: Assets.iconsNew.share.svg(
                width: 25.h,
                height: 25.h,
              ),
            ),
          ),
        ],
        toolbarHeight: 120.h,
        expandedHeight: 220.h,
        collapsedHeight: 120.h,
        floating: false,
        pinned: true,
        surfaceTintColor: AppColors.bgDark,
        flexibleSpace: innerBoxIsScrolled
            ? Container(
                height: 220.h,
                color: AppColors.bgDark,
              )
            : SizedBox(
                height: 220.h,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: AlignmentGeometry.center,
                  children: [
                    SizedBox(
                      height: 200.h,
                      child: AppImage(
                        path: event.backgroundImageUrl ?? '',
                        width: double.infinity,
                        height: 220.h,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: -40.h,
                      child: CustomContainerWidget(
                          color: AppColors.bgDark,
                          colorBorder: AppColors.bgDark,
                          borderRaduis: 12.r,
                          height: 80.h,
                          width: 80.h,
                          child: AppImage(
                            path: event.icon?['id']?.toString().getFullUrl() ??
                                event.logoUrl?.getFullUrl() ??
                                '',
                            width: double.infinity,
                            height: 220.h,
                            borderRadius: BorderRadius.circular(12.r),
                            fit: BoxFit.cover,
                          )),
                    ),
                  ],
                ),
              ));
  }
}

class BackBtnWidget extends StatelessWidget {
  const BackBtnWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 5.h),
      child: BorderWidget(
        width: 44.h,
        height: 44.h,
        onTap: () => context.pop(),
        child: Assets.iconsNew.backAppar
            .svg(width: 25.h, height: 25.h, matchTextDirection: true),
      ),
    );
  }
}

//===================================================================
class HederEventDetilWidget extends ConsumerWidget {
  final EventStatus eventStatus;
  final String title;
  final String time;
  const HederEventDetilWidget({
    super.key,
    required this.eventStatus,
    this.title = "",
    this.time = "",
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          children: [
            Gap(60.w),
            Expanded(
              child: Center(
                child: Text(
                  title,
                  style: AppTextStyles.s20w400.copyWith(color: AppColors.white),
                ),
              ),
            ),
            Gap(6.w),
            BorderWidget(
              height: 24.h,
              backgroundColor: eventStatus == EventStatus.ACTIVE
                  ? AppColors.greenBox.withValues(alpha: 0.12)
                  : AppColors.white.withValues(alpha: 0.12),
              borderColor: AppColors.white.withValues(alpha: 0.16),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 10.w),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Assets.iconsNew.activ.svg(
                        width: 8.w,
                        height: 8.w,
                        // ignore: deprecated_member_use_from_same_package
                        color: eventStatus == EventStatus.ACTIVE
                            ? AppColors.green2Box
                            : AppColors.white),
                    Gap(5.w),
                    Text(
                      eventStatus.name.toUpperCase(),
                      style: AppTextStyles.s12w400.copyWith(
                          color: eventStatus == EventStatus.ACTIVE
                              ? AppColors.green2Box
                              : AppColors.white),
                    ),
                  ],
                ),
              ),
            )
          ],
        ),
        Gap(10.h),
        Text(
          time,
          style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
        ),
      ],
    );
  }
}
