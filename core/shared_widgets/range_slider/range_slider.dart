import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/shared_widgets/my_widgets/container_widget/custom_container_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import 'package:syncfusion_flutter_sliders/sliders.dart' as sliders;

final rangeValuesProvider = StateProvider<sliders.SfRangeValues?>((ref) {
  return;
});

class RangeSliderWidget extends ConsumerStatefulWidget {
  final num max;
  final num min;
  const RangeSliderWidget({super.key, required this.max, required this.min});

  @override
  createState() => _RangeSliderWidgetState();
}

class _RangeSliderWidgetState extends ConsumerState<RangeSliderWidget> {
  @override
  Widget build(BuildContext context) {
    var values = ref.watch(rangeValuesProvider);
    return Column(children: [
      SizedBox(
        height: 40.w,
        child: sliders.SfRangeSlider(
          thumbShape: const sliders.SfThumbShape(),
          min: widget.min,
          max: widget.max,
          values: values ?? sliders.SfRangeValues(widget.min, widget.max),
          interval: 100,
          showTicks: true,
          showLabels: false,
          enableTooltip: false,
          inactiveColor: AppColors.grey,
          startThumbIcon: CustomContainerWidget(
            width: 20.h,
            height: 20.h,
            borderRaduis: 100.r,
            color: AppColors.white,
            border: Border.all(color: AppColors.black, width: 2),
          ),
          endThumbIcon: CustomContainerWidget(
            width: 20.h,
            height: 20.h,
            borderRaduis: 100.r,
            color: AppColors.white,
            border: Border.all(color: AppColors.black, width: 2),
          ),
          minorTicksPerInterval: 1,
          onChanged: (sliders.SfRangeValues values) {
            ref.read(rangeValuesProvider.notifier).state = values;
          },
        ),
      ),
      Row(children: [
        Gap(15.w),
        Text("${widget.min}",
            style: AppTextStyles.s14w500.copyWith(color: AppColors.grey)),
        const Spacer(),
        Text("${widget.max} k",
            style: AppTextStyles.s14w500.copyWith(color: AppColors.grey)),
        Gap(15.w),
      ])
    ]);
  }
}
