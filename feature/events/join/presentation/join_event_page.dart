import 'package:app_name/core/core.dart';
import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/context_extensions.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/events_dtail_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/presention/widgets/event_item_widget.dart';
import 'package:app_name/route/app_router.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/join_event_dialog.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

@immutable
class JoinEventPage extends ConsumerWidget {
  final String eventId;
  const JoinEventPage(this.eventId, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var boxDecoration = BoxDecoration(
        gradient: LinearGradient(
            begin: AlignmentGeometry.topRight,
            end: AlignmentGeometry.bottomLeft,
            colors: [
          AppColors.startColor,
          AppColors.middleColor,
          AppColors.endColor,
          AppColors.endColor,
          AppColors.endColor,
        ]));

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
          statusBarColor: Colors.transparent),
      child: Scaffold(
        extendBodyBehindAppBar: true,
        body: Container(
          width: MediaQuery.of(context).size.width,
          decoration: boxDecoration,
          padding: EdgeInsetsGeometry.all(16.w),
          child: ApplyProviderDataWidget(
            expanded: true,
            onRefresh: () => ref.refresh(eventFetchProvider(eventId).future),
            retryCallback: () =>
                ref.refresh(eventFetchProvider(eventId).future),
            asyncValue: ref.watch(eventFetchProvider(eventId)),
            itemBuilder: (context, eventModel) => Column(
              children: [
                Gap(40.h),
                Expanded(
                    child: SingleChildScrollView(
                        child: EventPreviewWidget(eventModel: eventModel))),
                Text(
                  AppTextConstant.themeText,
                  style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
                ),
                Gap(15.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomBottonWidget(
                          colorbutton: AppColors.white.withValues(alpha: 0.12),
                          height: 40.h,
                          radios: 12.r,
                          minWidth: double.infinity,
                          onPressed: () {
                            GoRouterHelper(context).pop();
                          },
                          child: Text(
                            AppTextConstant.cancel,
                            style: AppTextStyles.s12w700
                                .copyWith(color: AppColors.white),
                          )),
                    ),
                    Gap(10.w),
                    Expanded(
                      child: CustomBottonWidget(
                          gradient: MyGradient.coloredGradient,
                          height: 40.h,
                          radios: 12.r,
                          minWidth: double.infinity,
                          onPressed: () {
                            if (!StorageOperationService.instance.isAuth()) {
                              context.push(AppRoutes.login);
                              return;
                            }
                            myShowModelBottomSheet(context,
                                child: JoinEventDialog(eventModel));
                          },
                          child: Text(
                            AppTextConstant.joinEvent,
                            style: AppTextStyles.s12w700
                                .copyWith(color: AppColors.white),
                          )),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class EventPreviewWidget extends StatelessWidget {
  final EventDatum? eventModel;
  const EventPreviewWidget({
    super.key,
    required this.eventModel,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height,

      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          color: AppColors.white.withValues(alpha: 0.12)),
      child: InkWell(
        onTap: () {},
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(16.r),
              child: SizedBox(
                height: 230.h,
                child: Stack(
                  alignment: AlignmentGeometry.center,
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(16.r),
                      child: AppImage(
                        path: eventModel?.backgroundImageUrl
                            ?.toString()
                            .getFullUrl(),
                        height: 181.h,
                        width: double.infinity,
                        fit: BoxFit.cover,
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      child: CustomContainerWidget(
                        color: AppColors.bgDark,
                        colorBorder: AppColors.bgDark,
                        borderRaduis: 12.r,
                        height: 59.h,
                        width: 59.h,
                        child: AppImage(
                          path: eventModel?.icon?['id']?.getFullUrl() ??
                              eventModel?.logoUrl?.toString().getFullUrl(),
                          width: double.infinity,
                          height: 240.h,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(10.h),
            Text(
              eventModel?.eventName ?? "",
              textAlign: TextAlign.center,
              style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
            ),
            Text(
              "${eventModel?.startDateTime != null ? DateFormat('MMM dd, yyyy • h:mm a', context.locale.languageCode).format(eventModel?.startDateTime ?? DateTime.now()) : ""} ${eventModel?.endDateTime != null ? " → ${DateFormat('h:mm a').format(eventModel!.endDateTime!)}" : ""}",
              textAlign: TextAlign.center,
              style: AppTextStyles.s10w400.copyWith(color: AppColors.white),
            ),
            Gap(10.h),
            Row(
              children: [
                ...[
                  (
                    title: AppTextConstant.guestsjoined,
                    value: "${eventModel?.totalGuests ?? 0}"
                  ),
                  (
                    title: AppTextConstant.mediaItems,
                    value: "${eventModel?.totalMedia ?? 0}"
                  ),
                ].map(
                  (item) => Expanded(
                    child: buildItemTitleSubTitleWidget(
                      item.title,
                      item.value,
                      titleSty:
                          AppTextStyles.s10w600.copyWith(color: AppColors.white),
                      titleS2ty:
                          AppTextStyles.s10w400.copyWith(color: AppColors.white),
                    ),
                  ),
                ),
              ],
            ),
            Gap(10.h),
            ...[
              (
                title: eventModel?.client?.name ?? "",
                subtitle: AppTextConstant.hostedby,
                icon: Assets.iconsNew.person2.svg(width: 14.w, height: 14.w),
              ),
              (
                title: eventModel?.location ?? "",
                subtitle: AppTextConstant.location,
                icon: Assets.iconsNew.location.svg(width: 14.w, height: 14.w),
              ),
            ].map(
              (item) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: BorderWidget(
                  height: 50.h,
                  width: double.infinity,
                  isCenter: false,
                  child: buildItemTitleSubTitleWidget(
                    item.title,
                    item.subtitle,
                    iconLeading: item.icon,
                    titleS2ty:
                        AppTextStyles.s10w600.copyWith(color: AppColors.white),
                    titleSty:
                        AppTextStyles.s10w400.copyWith(color: AppColors.white),
                  ),
                ),
              ),
            ),
            Gap(15.h),
          ],
        ),
      ),
    );
  }
}
