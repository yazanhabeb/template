import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/other_widgets/shimmer_loading.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:skeletonizer/skeletonizer.dart';

class SpinLoaderWidget extends StatelessWidget {
  final Color? color;
  const SpinLoaderWidget({super.key, this.color, this.size});
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Center(
        child: SpinKitWaveSpinner(
      color: color ?? AppColors.white,
      size: size ?? 50.w,
    ));
  }
}

class CustomLoaderWidget extends StatelessWidget {
  const CustomLoaderWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Card(
      elevation: 6,
      margin: EdgeInsets.all(20.w),
      child: Stack(
        children: [
          Padding(
              padding: EdgeInsets.all(20.w),
              child: Assets.icons.logo.svg(color: Colors.black)),
          Shimmered(
            colors: (
              AppColors.white.withOpacity(0.1),
              Colors.white.withOpacity(0.4)
            ),
            child: Padding(
                padding: EdgeInsets.all(20.w),
                child: Assets.icons.logo.svg(color: Colors.black)),
          ),
        ],
      ),
    ));
  }
}

class RetryWidget extends StatelessWidget {
  final VoidCallback? onRetry;
  const RetryWidget({super.key, this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: Card(
      elevation: 6,
      margin: EdgeInsets.all(20.w),
      child: Padding(
        padding: EdgeInsets.all(20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Assets.lotties.cards.lottie(height: 100.w),
            SizedBox(
              height: 10.h,
            ),
            CustomBottonWidget(
              textColor: AppColors.white,
              onPressed: onRetry,
              colorBorderbuton: AppColors.primary,
              titlebtn: 'Retry',
              colorbutton: AppColors.primary,
            ),
          ],
        ),
      ),
    ));
  }
}
