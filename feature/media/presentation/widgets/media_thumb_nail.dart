import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/media/presentation/models/media_model.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class MediaThumbnail extends StatelessWidget {
  final MediaItem? mediaItem;

  const MediaThumbnail({super.key, required this.mediaItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 183.w,
      width: 150.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.r),
      ),
      margin: EdgeInsets.all(5.r),
      child: Stack(
        fit: StackFit.expand,
        children: [
          //  images
          AppImage(
            borderRadius: BorderRadius.circular(10.r),
            path: mediaItem?.mediaId?.getFullUrl(),
            fit: BoxFit.cover,
            type: ImageType.asset,
          ),
          //     uploadername
          Positioned(
            left: 0.w,
            bottom: 0.h,
            child: Container(
              width: 150.w,
              padding: EdgeInsets.all(10.r),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    const Color.fromRGBO(0, 3, 10, 0.0), // rgba(0, 3, 10, 0)
                    const Color.fromRGBO(
                        0, 3, 10, 0.88), // rgba(0, 3, 10, 0.88)
                  ],
                  stops: [0.0, 1.0],
                ),
              ),
              child: Text(
                'by. ${mediaItem?.message ?? ''}',
                style: AppTextStyles.s10w400.copyWith(
                  color: AppColors.white,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
