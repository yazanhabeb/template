import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
// 1. Import flutter_riverpod
import 'package:flutter_riverpod/flutter_riverpod.dart';

// --- Global Constants ---
const double _minSliderValue = 1.0;
const double _maxSliderValue = 10.0;
const int _maxGuests = 25;
const double _initialSliderValue = 5.0;

final sliderValueProvider = StateProvider<double>((ref) => _initialSliderValue);

final guestCountProvider = Provider<int>((ref) {
  final value = ref.watch(sliderValueProvider);

  return 5 +
      ((value - _minSliderValue) *
              ((_maxGuests - 5) / (_maxSliderValue - _minSliderValue)))
          .round();
});

final priceProvider = Provider<String>((ref) {
  final value = ref.watch(sliderValueProvider);
  // Map value (1-10) to price ($1.99 - $4.99)
  // $1.99 is the starting price. Total range is $3.00 over 9 steps.
  double price = 1.99 +
      ((value - _minSliderValue) * 3.00 / (_maxSliderValue - _minSliderValue));
  return price.toStringAsFixed(2);
});

final shotsLimitProvider = Provider<int>((ref) {
  final value = ref.watch(sliderValueProvider);
  // Map value (1-10) to shots limit (10 - 100)
  // Starting at 10 shots, ending at 100 shots
  int shotsLimit = 10 +
      ((value - _minSliderValue) *
              ((100 - 10) / (_maxSliderValue - _minSliderValue)))
          .round();
  return shotsLimit;
});

class PartySizeSelector extends ConsumerWidget {
  const PartySizeSelector({super.key});

  Widget _buildDots() {
    // Total dots = max value (10) + 1 (for the end position)
    final List<Widget> dots =
        List.generate(_maxSliderValue.toInt() + 1, (index) {
      return Expanded(
        child: Center(
          child: Container(
            width: 5.0,
            height: 5.0,
            decoration: const BoxDecoration(
              color: Colors.white24,
              shape: BoxShape.circle,
            ),
          ),
        ),
      );
    });

    // We only display the internal markers between the start and end point
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: dots.sublist(0, dots.length - 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 7. Watch the core and derived state providers
    final currentSliderValue = ref.watch(sliderValueProvider);
    final currentGuests = ref.watch(guestCountProvider);
    final currentPrice = ref.watch(priceProvider);
    final currentShotsLimit = ref.watch(shotsLimitProvider);

    // Custom gradient for the active part of the track
    const LinearGradient trackGradient = LinearGradient(
      colors: [
        Color(0xFF6B47FF), // Purple start
        Color(0xFF47E3FF), // Blue end
      ],
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
    );

    // Custom theme data for the slider's appearance
    final sliderTheme = SliderThemeData(
      trackHeight: 6.h,
      thumbShape: const RoundSliderThumbShape(
        enabledThumbRadius: 10.0,
      ),
      activeTickMarkColor: AppColors.white,
      padding: EdgeInsets.zero,
      // Set to transparent so the ShaderMask can handle the color
      activeTrackColor: Colors.transparent,
      inactiveTrackColor: Colors.white12, // Color for the unselected track
      thumbColor: Colors.white, // Color for the thumb circle
      overlayColor: Colors.white12,
      showValueIndicator: ShowValueIndicator.never,
    );

    return BorderWidget(
        child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(AppTextConstant.sizeParty,
                      style: AppTextStyles.s13w600
                          .copyWith(color: AppColors.white)),
                  SizedBox(height: 20.h),
                  SizedBox(
                    height: 40.h,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        _buildDots(),
                        SliderTheme(
                          data: sliderTheme,
                          child: ShaderMask(
                            // ShaderMask applies the gradient only to the active track area
                            shaderCallback: (Rect bounds) {
                              // Calculate the width of the active track based on the current value
                              final double activeWidth = bounds.width *
                                  ((currentSliderValue - _minSliderValue) /
                                      (_maxSliderValue - _minSliderValue));

                              final Rect activeRect = Rect.fromLTWH(
                                  0, 0, activeWidth, bounds.height);

                              // Create the gradient shader over the active area
                              return trackGradient.createShader(activeRect);
                            },
                            // BlendMode.srcATop ensures the gradient only colors the area defined by the active color
                            blendMode: BlendMode.srcATop,
                            child: Slider(
                              value: currentSliderValue,
                              min: _minSliderValue,
                              max: _maxSliderValue,
                              /*
                              // Divisions make the slider snap to integer steps (1, 2, 3, ...)
                              divisions:
                                  (_maxSliderValue - _minSliderValue).toInt(),
                              // The activeColor is set to white so the ShaderMask can effectively color it
                              */
                              activeColor: Colors.white,
                              onChanged: (double value) {
                                // 8. Update state using ref.read and the .notifier property
                                ref.read(sliderValueProvider.notifier).state =
                                    value;
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Row(
                    children: <Widget>[
                      Assets.iconsNew.person2.svg(width: 16.w, height: 16.w),
                      SizedBox(width: 12.w),
                      Expanded(
                        child: Text(
                            '${AppTextConstant.upTo} $currentGuests ${AppTextConstant.guests}',
                            style: AppTextStyles.s12w400
                                .copyWith(color: AppColors.white)),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text('\$$currentPrice',
                              style: AppTextStyles.s12w400
                                  .copyWith(color: AppColors.white)),
                          SizedBox(height: 4.h),
                          Text('Shots: $currentShotsLimit',
                              style: AppTextStyles.s12w400
                                  .copyWith(color: AppColors.white70)),
                        ],
                      ),
                    ],
                  )
                ])));
  }
}
