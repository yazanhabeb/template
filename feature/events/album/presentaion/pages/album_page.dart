import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/context_extensions.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:carousel_slider_plus/carousel_slider_plus.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

final providerScroll = StateProvider<int>(
  (ref) => 0,
);

class AlbumViewPage extends ConsumerStatefulWidget {
  final String eventId;
  final String mediaId;
  const AlbumViewPage(
      {required this.eventId, required this.mediaId, super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EventsViewPageState();
}

class _EventsViewPageState extends ConsumerState<AlbumViewPage> {
  late CarouselSliderController _controller;
  bool _isInitialized = false;

  @override
  void initState() {
    super.initState();
    _controller = CarouselSliderController();
  }

  @override
  Widget build(BuildContext context) {
    final mediaAsync = ref.watch(mediaSectionProvider(widget.eventId));
    int indexPage = ref.watch(providerScroll);

    return Scaffold(
      backgroundColor: AppColors.bgDark,
      body: mediaAsync.when(
        data: (data) {
          final items = data.items;
          if (!_isInitialized) {
            final initialIndex =
                items.indexWhere((element) => element.id == widget.mediaId);
            if (initialIndex != -1) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                ref.read(providerScroll.notifier).state = initialIndex;
                _isInitialized = true;
              });
            } else {
              _isInitialized = true;
            }
          }

          return SizedBox(
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            child: Stack(
              children: [
                Positioned(
                  left: 0,
                  right: 0,
                  top: 0,
                  bottom: 50.h,
                  child: Container(
                    color: AppColors.bgDark,
                    child: CarouselSlider.builder(
                      controller: _controller,
                      itemCount: items.length,
                      options: CarouselOptions(
                        height: MediaQuery.of(context).size.height,
                        viewportFraction: 1.0,
                        enlargeCenterPage: false,
                        initialPage: items.indexWhere(
                            (element) => element.id == widget.mediaId),
                        onPageChanged: (index, reason) {
                          ref.read(providerScroll.notifier).update(
                                (state) => index,
                              );
                          if (index >= items.length - 2) {
                            ref
                                .read(mediaSectionProvider(widget.eventId)
                                    .notifier)
                                .loadNext();
                          }
                        },
                      ),
                      itemBuilder: (context, index, realIndex) {
                        final item = items[index];
                        return ClipRRect(
                            borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(34.r),
                                bottomRight: Radius.circular(32.r)),
                            child: AppImage(
                              path: item.mediaId.getFullUrl(),
                              fit: BoxFit.cover,
                              height: MediaQuery.of(context).size.height,
                              width: MediaQuery.of(context).size.width,
                            ));
                      },
                    ),
                  ),
                ),
                Positioned(
                    bottom: 10,
                    left: 0.w,
                    right: 0.w,
                    child: Container(
                      height: 100.h,
                      alignment: Alignment.bottomCenter,
                      padding:
                          EdgeInsets.symmetric(horizontal: 10.w, vertical: 0),
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: AlignmentGeometry.bottomCenter,
                              end: AlignmentGeometry.topCenter,
                              colors: [
                            AppColors.bgDark,
                            AppColors.bgDark.withValues(alpha: 0.16)
                          ])),
                      child: Column(
                        children: [
                          Spacer(),
                          Row(
                            children: [
                              ...List.generate(
                                items.length > 5 ? 5 : items.length,
                                (index) => Container(
                                  decoration: BoxDecoration(
                                      color: AppColors.white,
                                      borderRadius:
                                          BorderRadius.circular(1000)),
                                  margin: EdgeInsets.symmetric(horizontal: 5.w),
                                  height: 4.h,
                                  width: indexPage == index ? 20.w : 4.w,
                                ),
                              ),
                              Expanded(child: SizedBox()),
                              ...List.generate(
                                2,
                                (index) => Padding(
                                  padding: EdgeInsetsGeometry.symmetric(
                                      horizontal: 10.w),
                                  child: BorderWidget(
                                      width: 44.h,
                                      height: 44.h,
                                      onTap: () async {
                                        final currentItem = items[indexPage];
                                        final url =
                                            currentItem.mediaId.getFullUrl();
                                        if (index == 1) {
                                          // Download
                                          if (await canLaunchUrl(
                                              Uri.parse(url))) {
                                            await launchUrl(Uri.parse(url),
                                                mode: LaunchMode
                                                    .externalApplication);
                                          }
                                        } else {
                                          // Share
                                          await Share.share(url);
                                        }
                                      },
                                      child: [
                                        Assets.iconsNew.share.svg(
                                          width: 25.h,
                                          height: 25.h,
                                        ),
                                        Assets.iconsNew.uplode.svg(
                                          width: 25.h,
                                          height: 25.h,
                                        ),
                                      ][index]),
                                ),
                              )
                            ],
                          ),
                        ],
                      ),
                    )),
                Positioned(
                    bottom: 80.h,
                    left: 25.w,
                    right: 25.w,
                    child: Text(
                      "${AppTextConstant.by} ${items[indexPage].message ?? 'Unknown'}  ",
                      style: AppTextStyles.s13w400
                          .copyWith(color: AppColors.white),
                    )),
                Positioned(
                    top: 40.w,
                    left: 40.w,
                    child: BorderWidget(
                      width: 44.w,
                      height: 44.w,
                      onTap: () => context.pop(),
                      child:
                          Assets.iconsNew.close.svg(width: 16.w, height: 16.w),
                    )),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, s) => Center(child: Text(e.toString())),
      ),
    );
  }
}
