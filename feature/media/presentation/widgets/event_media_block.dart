// lib/feature/help_center/widgets/help_center_item.dart

import 'package:app_name/core/extensions/src/date_time_extention.dart';
import 'package:app_name/core/helper/media/models/uploader_model.dart';
import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/shared_widgets/other_widgets/list_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_fonts.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/media/presentation/models/media_model.dart';
import 'package:app_name/feature/media/presentation/widgets/media_thumb_nail.dart';
import 'package:app_name/resource/app_text_constant.dart';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';

class EventMediaBlock extends ConsumerStatefulWidget {
  final EventDatum event;

  const EventMediaBlock({
    super.key,
    required this.event,
  });

  @override
  createState() => _EventMediaBlockState();
}

class _EventMediaBlockState extends ConsumerState<EventMediaBlock> {
  bool _isExpanded = true; // close / open
  void _toggleExpansion() {
    setState(() {
      _isExpanded = !_isExpanded;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 20.w), //
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Gap(10.h),
          //   (  name & date)
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(
                widget.event.eventName ?? '',
                style: AppTextStyles.s16w600.copyWith(
                    fontFamily: AppFonts.secandry, color: AppColors.white),
              ),
              Gap(4.h),
              Text(
                widget.event.startDateTime?.getDateToUi ?? '',
                style: AppTextStyles.s12w400.copyWith(color: AppColors.white70),
              ),
            ]),

            // زر "View Album"

            Padding(
              padding: EdgeInsetsGeometry.only(right: 15.w),
              child: InkWell(
                onTap: _toggleExpansion,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTextConstant.viewalbom,
                      style: AppTextStyles.s12w600
                          .copyWith(color: AppColors.white),
                    ),
                    Gap(5.w),
                    Icon(
                      _isExpanded
                          ? Icons.keyboard_arrow_right
                          : Icons.keyboard_arrow_down,
                      color: AppColors.white,
                      size: 25.w,
                    ),
                  ],
                ),
              ),
            ),
          ]),
          Gap(10.h),
          if (!_isExpanded)
            SizedBox(
              height: 190.h,
              child: ApplyProviderListWidget(
                scrollDirection: Axis.horizontal,
                asyncValue: ref.watch(mediaSectionProvider(widget.event.id!)),
                itemBuilder: (context, index, model) {
                  final mediaItem = model as MediaItem?;
                  return MediaThumbnail(
                    mediaItem: mediaItem,
                  );
                },
                onScrollEnd: () {
                  final state =
                      ref.read(mediaSectionProvider(widget.event.id!));
                  state.whenData((data) {
                    ref
                        .read(mediaSectionProvider(widget.event.id!).notifier)
                        .loadNext();
                  });
                },
                retryCallback: () =>
                    ref.refresh(mediaSectionProvider(widget.event.id!).future),
                onRefresh: () =>
                    ref.refresh(mediaSectionProvider(widget.event.id!).future),
              ),
            ),
          Divider(
            color: AppColors.borderWhite20,
          )
/*
          // شبكة الصور (Gallery
          if (!_isExpanded)
            Wrap(
              spacing: 8.w, //  hore b image
              runSpacing: 8.h, //    ver b image
              children: widget.event.media.map((mediaItem) {
                return SizedBox(
                  width: imageSize.w,
                  height: imageSize.h,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8.r),
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        // الصورة نفسها (استخدم Image.network أو Image.asset)
                        Image.asset(
                          mediaItem.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) =>
                              Container(color: Colors.grey.shade800),
                        ),

                        // شريط اسم الرافع في الأسفل
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 2.h),
                            child: Text(
                              'by ${mediaItem.uploaderName}',
                              style: AppTextStyles.s10w400
                                  .copyWith(color: AppColors.white),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),*/
        ],
      ),
    );
  }
}
