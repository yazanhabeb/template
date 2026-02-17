import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/events/events/presention/widgets/event_item_widget.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/a_dialogs/join_event_dialog.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

final providerThemeScroll = StateProvider.autoDispose<int>(
  (ref) => 0,
);

class ThemeNamePage extends ConsumerWidget {
  const ThemeNamePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    int indexPage = ref.watch(providerThemeScroll);
    return StatusbarWidget(
      child: Scaffold(
        body: Container(
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              gradient: LinearGradient(
                  begin: AlignmentGeometry.topRight,
                  end: AlignmentGeometry.bottomLeft,
                  colors: [
                AppColors.startColor,
                AppColors.middleColor,
                AppColors.endColor,
                AppColors.endColor,
                AppColors.endColor,
              ])),
          padding: EdgeInsetsGeometry.all(16.w),
          child: Column(
            children: [
              Gap(40.h),
              Center(
                child: Text(
                  AppTextConstant.themeName,
                  style: AppTextStyles.s24w700.copyWith(color: AppColors.white),
                ),
              ),
              Gap(20.h),
              Expanded(
                child: CarouselSlider.builder(
                  options: CarouselOptions(
                    height: MediaQuery.of(context).size.height,
                    viewportFraction: 0.8,
                    initialPage: 0,
                    enableInfiniteScroll: true,
                    reverse: false,
                    autoPlay: true,
                    clipBehavior: Clip.none,
                    // aspectRatio: 16 / 20,
                    autoPlayInterval: Duration(seconds: 3),
                    autoPlayAnimationDuration: Duration(milliseconds: 800),
                    autoPlayCurve: Curves.fastOutSlowIn,
                    enlargeCenterPage: true,
                    enlargeFactor: 0.1,
                    enlargeStrategy: CenterPageEnlargeStrategy.height,
                    onPageChanged: (index, v) {
                      ref.read(providerThemeScroll.notifier).update(
                            (state) => index,
                          );
                    },
                  ),
                  itemCount: 1,
                  itemBuilder: (context, index, realIndex) =>
                      SizedBox(width: 260.w, child: EventPreviewWidget()),
                ),
              ),
              Gap(10.h),
              Column(
                children: [
                  SizedBox(
                    height: 10.h,
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(mainAxisSize: MainAxisSize.min, children: [
                        ...List.generate(
                          1,
                          (index) => Container(
                            decoration: BoxDecoration(
                                color: AppColors.white,
                                borderRadius: BorderRadius.circular(1000)),
                            margin: EdgeInsets.symmetric(horizontal: 5.w),
                            height: 4.h,
                            width: indexPage == index ? 20.w : 4.w,
                          ),
                        )
                      ]),
                    ),
                  ),
                  Gap(5.h),
                  Card(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(9.r)),
                    child: CustomBottonWidget(
                        height: 52.h,
                        gradient: LinearGradient(
                            begin: AlignmentGeometry.centerLeft,
                            end: AlignmentGeometry.centerRight,
                            colors: [
                              AppColors.endColor,
                              AppColors.endColor2,
                            ]),
                        minWidth: double.infinity,
                        radios: 9.r,
                        onPressed: () {
                          context.pop();
                        },
                        child: Text(
                          AppTextConstant.done,
                          style: AppTextStyles.s16w400
                              .copyWith(color: AppColors.white),
                        )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class EventPreviewWidget extends StatelessWidget {
  const EventPreviewWidget({
    super.key,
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
                width: 255.w,
                height: 200.h,
                child: Stack(
                  alignment: AlignmentGeometry.center,
                  clipBehavior: Clip.none,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadiusGeometry.circular(16.r),
                      child: Image.asset(
                        Assets.images.background.path,
                        width: 228.w,
                        height: 161.h,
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
                        child: Image.asset(
                          Assets.images.hp.path,
                          width: double.infinity,
                          height: 220.h,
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
              "Kinanalqari’s Birthday Party",
              textAlign: TextAlign.center,
              style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
            ),
            Text(
              "Sep 15, 2025 • 7:00 PM → 11:30 PM",
              textAlign: TextAlign.center,
              style: AppTextStyles.s10w400.copyWith(color: AppColors.white),
            ),
            Gap(10.h),
            Row(
              children: [
                ...List.generate(
                  2,
                  (index) => Expanded(
                    child: buildItemTitleSubTitleWidget(
                        [
                          AppTextConstant.guestsjoined,
                          AppTextConstant.mediaItems,
                        ][index],
                        [
                          "64",
                          "238",
                        ][index],
                        titleSty: AppTextStyles.s10w600
                            .copyWith(color: AppColors.white),
                        titleS2ty: AppTextStyles.s10w400
                            .copyWith(color: AppColors.white)),
                  ),
                )
              ],
            ),
            Gap(10.h),
            ...List.generate(
              2,
              (index) => Padding(
                padding: EdgeInsets.only(bottom: 10.h),
                child: BorderWidget(
                  height: 50.h,
                  width: double.infinity,
                  isCenter: false,
                  child: buildItemTitleSubTitleWidget(
                      [
                        "Sara Ali",
                        "Riyadh, Saudi Arabia",
                      ][index],
                      [
                        AppTextConstant.hostedby,
                        AppTextConstant.location,
                      ][index],
                      iconLeading: [
                        Assets.iconsNew.person2.svg(width: 14.w, height: 14.w),
                        Assets.iconsNew.location.svg(width: 14.w, height: 14.w)
                      ][index],
                      titleS2ty: AppTextStyles.s10w600
                          .copyWith(color: AppColors.white),
                      titleSty: AppTextStyles.s10w400
                          .copyWith(color: AppColors.white)),
                ),
              ),
            ),
            Gap(15.h),
            Text(
              AppTextConstant.themeText,
              style: AppTextStyles.s12w400.copyWith(color: AppColors.white),
            ),
            Gap(15.h),
            Row(
              children: [
                Expanded(
                  child: CustomBottonWidget(
                      gradient: MyGradient.coloredGradient,
                      height: 37.h,
                      radios: 12.r,
                      minWidth: double.infinity,
                      onPressed: () {},
                      child: Text(
                        AppTextConstant.joinEvent,
                        style: AppTextStyles.s12w700
                            .copyWith(color: AppColors.white),
                      )),
                ),
                Gap(5.w),
                Expanded(
                  child: CustomBottonWidget(
                      colorbutton: AppColors.white.withValues(alpha: 0.12),
                      height: 37.h,
                      radios: 12.r,
                      minWidth: double.infinity,
                      onPressed: () {},
                      child: Text(
                        AppTextConstant.cancel,
                        style: AppTextStyles.s12w700
                            .copyWith(color: AppColors.white),
                      )),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
