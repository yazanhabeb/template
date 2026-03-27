// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/widgets/button_text.dart';
import 'package:app_name/core/widgets/custom_button_container.dart';

class CustomButton extends HookConsumerWidget {
  const CustomButton({
    super.key,
    this.child,
    this.color = AppColors.white,
    this.text,
    this.enabled = true,
    this.height = 52,
    this.border,
    required this.onTap,
    this.useGradient = true,
    this.horizontal,
    this.gradient = const LinearGradient(
      colors: [AppColors.blueDarkPurple, AppColors.amber2],
    ),
    this.radius,
    this.disabledGradient,
  });

  final Widget? child;
  final Color color;
  final String? text;
  final double height;
  final Future<void> Function() onTap; // تأكد أنها Future
  final double? horizontal;
  final Border? border;
  final Gradient gradient;
  final bool useGradient;
  final double? radius;
  final bool enabled;
  final Gradient? disabledGradient;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 💡 استخدام Hook لإدارة حالة التحميل تلقائياً
    // الـ Hook يتكفل بالـ dispose والـ rebuild بكفاءة عالية
    final isLoading = useState(false);
// 💡 هذا الـ Hook يراقب هل الـ Widget لا تزال حية أم تم إغلاق الصفحة
    final isMounted = useIsMounted();
    // تجهيز الـ Gradient الافتراضي للتعطيل
    final effectiveDisabledGradient = disabledGradient ??
        LinearGradient(colors: [
          AppColors.blueDarkPurple.withOpacity(0.5),
          AppColors.amber2.withOpacity(0.5),
        ]);

    return InkWell(
      borderRadius: BorderRadius.circular(radius ?? 12),
      onTap: (enabled && !isLoading.value)
          ? () async {
              if (isMounted()) {
                isLoading.value = true;
              }
              try {
                await onTap();
              } catch (e, s) {
                log("Button Error: $e");
                log(s.toString());
              } finally {
                if (isMounted()) {
                  isLoading.value = false;
                }
              }
            }
          : null,
      child: isLoading.value
          ? _buildShimmer(effectiveDisabledGradient)
          : _buildButtonBody(effectiveDisabledGradient),
    );
  }

  Widget _buildButtonBody(Gradient disabledG) {
    return CustomButtonContainer(
      radius: radius ?? 8,
      height: height,
      border: border,
      color: color,
      gradient: useGradient ? (enabled ? gradient : disabledG) : null,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: horizontal ?? 0),
        child: child ??
            (text != null
                ? ButtonText(text: text!, textColor: AppColors.white)
                : const SizedBox.shrink()),
      ),
    );
  }

  Widget _buildShimmer(Gradient disabledG) {
    return Shimmer.fromColors(
      period: const Duration(seconds: 1),
      baseColor: AppColors.blueDarkPurple,
      highlightColor: AppColors.amber2,
      child: CustomButtonContainer(
        radius: radius ?? 8,
        height: height,
        border: border,
        color: color,
        gradient: useGradient ? gradient : null,
        child: child ??
            (text != null
                ? ButtonText(text: text!, textColor: AppColors.white)
                : const SizedBox.shrink()),
      ),
    );
  }
}
