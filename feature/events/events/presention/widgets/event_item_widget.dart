// ignore_for_file: deprecated_member_use

import 'dart:ui';

import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/presention/providers/event_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class EventItemWidget extends StatelessWidget {
  final String title;
  final String? posterImage;
  final String? subPosterImage;
  final String fullTime;
  final String gifts;
  final String guestsjoined;
  final String mediaItems;
  final String shotsPerGuest;
  final String receivingGifts;
  final String photosVideos;
  final VoidCallback? onTapViewEvent;
  final VoidCallback? onTapEditeEvent;
  final EventStatus? status;
  final VoidCallback? onTapShareQr;
  final VoidCallback? onTapMorevert;
  const EventItemWidget(
      {super.key,
      this.title = "",
      this.fullTime = "",
      this.receivingGifts = "",
      this.shotsPerGuest = "",
      this.gifts = "",
      this.status,
      this.photosVideos = "",
      this.guestsjoined = "",
      this.mediaItems = "",
      this.posterImage,
      this.subPosterImage,
      this.onTapViewEvent,
      this.onTapShareQr,
      this.onTapEditeEvent,
      this.onTapMorevert});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapViewEvent,
      child: Container(
        height: 305.h,
        padding: EdgeInsets.all(5.w),
        width: MediaQuery.of(context).size.width - 32.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22.r),
            color: AppColors.white.withValues(alpha: 0.04)),
        child: Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(24.r),
              child: SizedBox(
                  height: 300.h,
                  child: Stack(
                    children: [
                      AppImage(
                        path: posterImage,
                        height: 300.h,
                        borderRadius: BorderRadius.circular(24.r),
                        fit: BoxFit.cover,
                        width: double.infinity,
                      ),

                      // Blur Layer
                      BackdropFilter(
                        filter: ImageFilter.blur(
                          sigmaX: 4.0,
                          sigmaY: 4.0,
                        ),
                        child: Container(
                          color: Colors.black.withOpacity(0),
                        ),
                      ),
                    ],
                  )),
            ),
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24.r),
                    gradient: MyGradient.blackGradient),
              ),
            ),
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                height: 300.h,
                width: MediaQuery.of(context).size.width - 32.w,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(24.r)),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Spacer(),
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                title,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.s20w400
                                    .copyWith(color: AppColors.white),
                              ),
                              Text(
                                fullTime,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.s12w400
                                    .copyWith(color: AppColors.white),
                              ),
                            ],
                          ),
                        ),
                        Gap(5.w),
                        AppImage(
                          path: subPosterImage,
                          height: 44.h,
                          borderRadius: BorderRadius.all(Radius.circular(10)),
                          width: 44.w,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    Gap(15.h),
                    Visibility(
                      visible: status == EventStatus.ACTIVE,
                      child: Row(
                        children: [
                          ...List.generate(
                            3,
                            (index) => Expanded(
                                child: buildItemTitleSubTitleWidget(
                                    [
                                      AppTextConstant.guestsjoined,
                                      AppTextConstant.mediaItems,
                                      AppTextConstant.giftsReceived,
                                    ][index],
                                    [
                                      guestsjoined,
                                      mediaItems,
                                      gifts,
                                    ][index])),
                          )
                        ],
                      ),
                    ),
                    Visibility(
                      visible: status == EventStatus.COMPLETED,
                      child: Row(
                        children: [
                          ...List.generate(
                            3,
                            (index) => Expanded(
                                child: buildItemTitleSubTitleWidget(
                                    [
                                      AppTextConstant.guestsjoined,
                                      AppTextConstant.photosVideos,
                                      AppTextConstant.giftsReceived,
                                    ][index],
                                    [
                                      guestsjoined,
                                      mediaItems,
                                      gifts,
                                    ][index])),
                          )
                        ],
                      ),
                    ),
                    Visibility(
                      visible: status == EventStatus.DRAFT,
                      child: Row(
                        children: [
                          ...List.generate(
                            2,
                            (index) => Expanded(
                                child: buildItemTitleSubTitleWidget(
                                    [
                                      AppTextConstant.shotsPerGuest,
                                      AppTextConstant.receivingGifts,
                                    ][index],
                                    [
                                      shotsPerGuest,
                                      receivingGifts,
                                    ][index])),
                          )
                        ],
                      ),
                    ),
                    Gap(15.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomBottonWidget(
                            gradient: MyGradient.coloredGradient,
                            height: 40.h,
                            radios: 12.r,
                            onPressed: status == EventStatus.ACTIVE ||
                                    status == EventStatus.COMPLETED
                                ? onTapViewEvent
                                : onTapEditeEvent,
                            child: status == EventStatus.ACTIVE ||
                                    status == EventStatus.COMPLETED
                                ? Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppTextConstant.viewEvent,
                                        style: AppTextStyles.s14w400
                                            .copyWith(color: AppColors.white),
                                      ),
                                      Gap(5.w),
                                      Assets.iconsNew.album
                                          .svg(width: 20.w, height: 20.h)
                                    ],
                                  )
                                : Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppTextConstant.editEvent,
                                        style: AppTextStyles.s14w400
                                            .copyWith(color: AppColors.white),
                                      ),
                                      Gap(5.w),
                                      Assets.iconsNew.edite
                                          .svg(width: 20.w, height: 20.h)
                                    ],
                                  ),
                          ),
                        ),
                        Gap(status != EventStatus.COMPLETED ? 10.w : 0),
                        Visibility(
                          visible: status != EventStatus.COMPLETED,
                          child: Expanded(
                            child: CustomBottonWidget(
                              colorbutton:
                                  AppColors.white.withValues(alpha: 0.08),
                              height: 40.h,
                              radios: 12.r,
                              onPressed: onTapShareQr,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    AppTextConstant.shareQR,
                                    style: AppTextStyles.s14w400
                                        .copyWith(color: AppColors.white),
                                  ),
                                  Gap(5.w),
                                  Assets.iconsNew.qr
                                      .svg(width: 20.w, height: 20.h)
                                ],
                              ),
                            ),
                          ),
                        ),
                        Gap(10.w),
                        CustomBottonWidget(
                          colorbutton: AppColors.white.withValues(alpha: 0.08),
                          height: 40.h,
                          minWidth: 40.h,
                          radios: 12.r,
                          onPressed: onTapMorevert,
                          child: Assets.iconsNew.more
                              .svg(width: 20.w, height: 20.h),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//========================================================================================
Widget buildItemTitleSubTitleWidget(
  String title,
  String subTitle, {
  Widget? iconLeading,
  TextStyle? titleSty,
  TextStyle? titleS2ty,
}) {
  if (title.isEmpty) {
    return SizedBox();
  }
  return Row(
    children: [
      if (iconLeading != null) ...[Gap(10.w), iconLeading, Gap(10.w)],
      Expanded(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              subTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleSty ??
                  AppTextStyles.s13w600.copyWith(color: AppColors.white),
            ),
            Gap(5.h),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: titleS2ty ??
                  AppTextStyles.s12w400.copyWith(color: AppColors.white),
            ),
          ],
        ),
      ),
    ],
  );
}
