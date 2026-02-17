import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/grid_view.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/context_extensions.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/event_details/presention/widgets/item_media_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/request_print/presention/providers/request_print_provider.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class RequestPrintPage extends ConsumerWidget {
  final String eventId;
  const RequestPrintPage(this.eventId, {super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(requestPrintProvider(eventId));
    final notifier = ref.read(requestPrintProvider(eventId).notifier);

    return StatusbarWidget(
        child: Scaffold(
      backgroundColor: AppColors.bgDark,
      bottomNavigationBar: Visibility(
        visible: state.selectedMediaIds.isNotEmpty,
        child: Container(
          height: 70.h,
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: CustomBottonWidget(
              gradient: MyGradient.coloredGradient,
              height: 52.h,
              radios: 12.r,
              loading: state.submitStatus.isLoading,
              onPressed: () {
                if (state.selectedMediaIds.isEmpty) {
                  return;
                }
                notifier.submit(
                  onSuccess: () => GoRouterHelper(context).pop(),
                );
              },
              child: Text(
                AppTextConstant.sendRequest,
                style: AppTextStyles.s16w700.copyWith(color: AppColors.white),
              )),
        ),
      ),
      appBar: CustomAppBar(
        titleWidget: Text(
          AppTextConstant.requestPrint,
          style: AppTextStyles.s24w700.copyWith(color: AppColors.white),
        ),
        leading: IconButton(
            onPressed: () => GoRouterHelper(context).pop(),
            icon: Assets.iconsNew.close.svg(width: 16.w, height: 16.w)),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            ApplyProviderWidget(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              asyncValue: ref.watch(mediaSectionProvider(eventId)),
              itemBuilder: (context, index, model) {
                final mediaItem = model as MediaItem?;
                final isSelected =
                    state.selectedMediaIds.contains(mediaItem?.id);

                return ItemMediaWidget(
                  title: mediaItem?.message ?? "${AppTextConstant.by} Unknown",
                  posterImage: mediaItem?.mediaId?.getFullUrl(),
                  colorBorder: isSelected ? AppColors.white : null,
                  icon: Padding(
                    padding: const EdgeInsets.only(top: 8.0),
                    child: Checkbox(
                      checkColor: isSelected ? AppColors.black : null,
                      activeColor: AppColors.white,
                      value: isSelected,
                      onChanged: (val) {
                        notifier.toggleMediaSelection(mediaItem?.id ?? "");
                      },
                      shape: RoundedRectangleBorder(
                          side: BorderSide(color: AppColors.white),
                          borderRadius: BorderRadiusGeometry.circular(1000)),
                    ),
                  ),
                  onTap: () {
                    notifier.toggleMediaSelection(mediaItem?.id ?? "");
                  },
                );
              },
              onScrollEnd: () {
                final state = ref.read(mediaSectionProvider(eventId));
                state.whenData((data) {
                  ref.read(mediaSectionProvider(eventId).notifier).loadNext();
                });
              },
              retryCallback: () =>
                  ref.refresh(mediaSectionProvider(eventId).future),
              onRefresh: () =>
                  ref.refresh(mediaSectionProvider(eventId).future),
            ),
          ],
        ),
      ),
    ));
  }
}
