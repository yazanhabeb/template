import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/camera/presentation/models/camera_models.dart';
import 'package:app_name/feature/events/a_dialogs/add_event_widget.dart';
import 'package:app_name/feature/events/a_dialogs/model_bottom_sheet.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/home/presention/providers/home_provider.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  @override
  Widget build(BuildContext context) {
    TypesMainHome selectedTab = ref.watch(typesMainHomeProvider);
    return StatusbarWidget(
      child: Scaffold(
        appBar: CustomAppBar(
          showBack: false,
          actions: [
            BorderWidget(
              width: 44.w,
              height: 44.w,
              child: Assets.iconsNew.notification.svg(),
              onTap: () {
                context.push(AppRoutes.notification);
              },
            )
          ],
        ),
        backgroundColor: AppColors.bgDark,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppTextConstant.scheduleShoot,
                      style: AppTextStyles.s24w700
                          .copyWith(color: AppColors.white),
                    ),
                    Gap(10.h),
                    Text(
                      AppTextConstant.scheduleShootText,
                      style: AppTextStyles.s12w400
                          .copyWith(color: AppColors.white),
                    ),
                  ],
                ),
              ),
              Gap(20.h),
              BorderWidget(
                height: 300.h,
                width: double.infinity,
                child: Padding(
                    padding:
                        EdgeInsets.only(left: 20.w, right: 20.w, bottom: 0),
                    child: SizedBox.expand(
                      child: Assets.images.main.image(width: 250.w),
                    )),
              ),
              Gap(20.h),
              ...List.generate(
                2,
                (index) => Container(
                  alignment: Alignment.center,
                  margin: EdgeInsets.symmetric(vertical: 8.h),
                  constraints: BoxConstraints(minHeight: 60.h),
                  decoration: BoxDecoration(
                    color: selectedTab != TypesMainHome.values[index]
                        ? AppColors.white.withValues(alpha: 0.08)
                        : null,
                    gradient: selectedTab == TypesMainHome.values[index]
                        ? MyGradient.coloredGradient
                        : null,
                    borderRadius: BorderRadiusGeometry.circular(16.r),
                  ),
                  child: Stack(
                    children: [
                      ListTile(
                        minTileHeight: 60.h,
                        onTap: () {
                          if (index == 1) {
                            final event = EventCamera(
                              eventId: "7cc84988-c0bc-4bf2-b8ab-9b927f967a45",
                              eventName: "Kinanalqari's Birthday Party",
                              guestCount: 64,
                              shotsRemaining: 8,
                            );

                            context.push(AppRoutes.joinEvent,
                                extra: '9d3add28-5aa3-4062-b8b8-bceb18cda6a9');
                            //context.push(AppRoutes.camera, extra: event);
                            return;
                          }
                          myShowModelBottomSheet(context,
                              child: AddEventWidget());
                        },
                        isThreeLine: false,
                        trailing:
                            Assets.iconsNew.back.svg(matchTextDirection: true),
                        tileColor: Colors.transparent,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadiusGeometry.circular(16.r)),
                        leading: [
                          Assets.iconsNew.addScedule.svg(width: 20.w),
                          Assets.iconsNew.cameraIns.svg(width: 20.w),
                        ][index],
                        title: Text(
                          [
                            AppTextConstant.scheduleTHIKRA,
                            AppTextConstant.instantCamera,
                          ][index],
                          style: AppTextStyles.s12w600
                              .copyWith(color: AppColors.white),
                        ),
                        subtitle: Text(
                          [
                            AppTextConstant.scheduleTHIKRAText,
                            AppTextConstant.instantCameraText,
                          ][index],
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.s12w400
                              .copyWith(color: AppColors.white50),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Gap(20.h)
            ],
          ),
        ),
      ),
    );
  }
}
