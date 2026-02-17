import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:carousel_slider_plus/carousel_controller.dart';
import 'package:carousel_slider_plus/carousel_options.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:skeletonizer/skeletonizer.dart';

typedef BannerDataBuilder = Widget? Function(BuildContext context, int index);

class CustomBannerWidget extends StatefulWidget {
  const CustomBannerWidget({
    super.key,
    this.itemCount = 5,
    this.onRefresh,
    this.height,
    required this.itemBuilder,
  });
  final BannerDataBuilder itemBuilder;
  final int? itemCount;
  final double? height;
  final RefreshCallback? onRefresh;

  @override
  State<CustomBannerWidget> createState() => _BannerWidgetState();
}

class _BannerWidgetState extends State<CustomBannerWidget> {
  late CarouselSliderController innerCarouselController;
  late CarouselSliderController outerCarouselController;
  int innerCurrentPage = 0;
  int outerCurrentPage = 0;

  @override
  void initState() {
    innerCarouselController = CarouselSliderController();
    outerCarouselController = CarouselSliderController();

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    Size size;
    double width;

    size = MediaQuery.of(context).size;
    width = size.width;

    return RefreshIndicator(
        onRefresh: () {
          widget.onRefresh?.call();
          // ignore: void_checks
          return Future.value(true);
        },
        child: _innerBannerSlider(widget.height ?? 200.h, width));
  }

  /// Inner Style Indicators Banner Slider
  Widget _innerBannerSlider(double height, double width) {
    return Stack(
      children: [
        SizedBox(
          height: height,
          width: width,
          child: Stack(
            alignment: Alignment.center,
            children: [
              /// Carouse lSlider
              SizedBox.expand(
                child: CarouselSlider(
                  controller: innerCarouselController,

                  /// It's options
                  options: CarouselOptions(
                    autoPlay: false,
                    height: height,
                    enlargeCenterPage: true,
                    enableInfiniteScroll: true,
                    viewportFraction: 1,
                    onPageChanged: (index, reason) {
                      setState(() {
                        innerCurrentPage = index;
                      });
                    },
                  ),

                  /// Items
                  items: List.generate(
                    widget.itemCount ?? 0,
                    (index) => Builder(
                      builder: (context) =>
                          widget.itemBuilder.call(context, index) ??
                          const SizedBox.shrink(),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: 30.h,
          left: 10,
          right: 10,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(
              widget.itemCount ?? 5,
              (index) {
                bool isSelected = innerCurrentPage == index;
                return GestureDetector(
                  onTap: () {
                    innerCarouselController.animateToPage(index);
                  },
                  child: AnimatedContainer(
                    width: isSelected ? 55.w : 17.w,
                    height: 5.w,
                    margin: EdgeInsets.symmetric(
                        horizontal: isSelected ? 6.w : 3.w),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppColors.primary : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(
                        40.r,
                      ),
                    ),
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class ApplySliderProviderWidget extends ConsumerWidget {
  const ApplySliderProviderWidget(
      {super.key,
      required this.itemBuilder,
      this.onScrollEnd,
      this.retryCallback,
      this.onRefresh,
      required this.asyncValue});
  final VoidCallback? onScrollEnd;
  final VoidCallback? retryCallback;
  final RefreshCallback? onRefresh;
  final AsyncValue asyncValue;
  final Widget? Function(BuildContext context, int index, dynamic model)
      itemBuilder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return asyncValue.whenPlus(
      data: (data, hasError) {
        final endItem = data.hasMore && !hasError
            ? BottomWidget(onScrollEnd: () => onScrollEnd)
            : data.hasMore && hasError
                ? ErrorPagingWidget(retryCallback: () => retryCallback)
                : null;
        return CustomBannerWidget(
            onRefresh: onRefresh,
            itemCount: data.items.length + (endItem != null ? 1 : 0),
            itemBuilder: (context, index) {
              if (endItem != null && index == data.items.length) {
                return endItem;
              }
              return itemBuilder.call(context, index, data.items[index]);
            });
      },
      loading: () => Skeletonizer(
          enabled: true,
          child: CustomBannerWidget(
              itemCount: 5,
              itemBuilder: (context, index) {
                return itemBuilder.call(context, index, null);
              })),
      error: (e, st) => Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: retryCallback,
              icon: const Icon(Icons.refresh),
            ),
            Text(e.toString()),
          ],
        ),
      ),
      skipErrorOnHasValue: true,
    );
  }
}
