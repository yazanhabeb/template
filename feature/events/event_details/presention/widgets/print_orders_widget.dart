import 'package:app_name/core/core.dart';
import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/shared_widgets/other_widgets/loaders.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/print_orders_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
// import 'package:carousel_slider/carousel_slider.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

final providerOrderScroll = StateProvider.autoDispose<int>(
  (ref) => 0,
);

class PrintOrdersWidget extends ConsumerWidget {
  final EventDatum? model;
  const PrintOrdersWidget({super.key, this.model});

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
    int indexPage = ref.watch(providerOrderScroll);
    final eventId = model?.id ?? '';

    return ApplyProviderDataWidget(
      getList: true,
      asyncValue: ref.watch(giftSectionProvider(eventId)),
      itemBuilder: (context, data) {
        if (data == null) {
          return SpinLoaderWidget();
        }
        final items = data?.items ?? [];
        return SingleChildScrollView(
          child: Column(
            children: [
              Gap(20.h),
              CarouselSlider.builder(
                options: CarouselOptions(
                  height: 280.h,
                  viewportFraction: 0.6,
                  initialPage: 0,
                  enableInfiniteScroll: items.length > 1,
                  reverse: false,
                  autoPlay: items.length > 1,
                  clipBehavior: Clip.none,
                  // aspectRatio: 16 / 20,
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  autoPlayCurve: Curves.fastOutSlowIn,
                  enlargeCenterPage: true,
                  enlargeFactor: 0.1,
                  enlargeStrategy: CenterPageEnlargeStrategy.height,
                  onPageChanged: (index, v) {
                    ref.read(providerOrderScroll.notifier).update(
                          (state) => index,
                        );
                  },
                ),
                itemCount: items.length,
                itemBuilder: (context, index, realIndex) {
                  final item = items[index] as PrintRequestItem;
                  return InkWell(
                    onTap: () {},
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.only(
                              left: 20.w, right: 20.w, top: 10.h, bottom: 25.h),
                          height: 200.h,
                          width: 200.w,
                          color: AppColors.white,
                          child: AppImage(
                            path: item.eventId.getFullUrl(),
                            width: 200.w,
                            height: 200.h,
                            fit: BoxFit.cover,
                          ),
                        ),
                        Gap(10.h),
                        Text(
                          item.clientName ?? "Unknown Client",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.s13w600
                              .copyWith(color: AppColors.white),
                        ),
                        Text(
                          _formatDate(item.createdAt),
                          textAlign: TextAlign.center,
                          style: AppTextStyles.s12w400
                              .copyWith(color: AppColors.white),
                        ),
                      ],
                    ),
                  );
                },
              ),
              SizedBox(
                height: 15.h,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(mainAxisSize: MainAxisSize.min, children: [
                    ...List.generate(
                      items.length,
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
              Gap(20.h),
            ],
          ),
        );
      },
      onScrollEnd: () {
        final state = ref.read(giftSectionProvider(eventId));
        state.whenData((data) {
          ref.read(giftSectionProvider(eventId).notifier).loadNext();
        });
      },
      retryCallback: () => ref.refresh(giftSectionProvider(eventId).future),
      onRefresh: () => ref.refresh(giftSectionProvider(eventId).future),
    );
  }
}
