import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
// يجب افتراض أن هذا الاستيراد موجود في بيئة العمل بعد تثبيت المكتبة
import 'package:slide_countdown/slide_countdown.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

class CountdownResendButton extends StatelessWidget {
  final int countdownDuration;
  final VoidCallback onResend;
  final ValueNotifier<bool> isCountingNotifier;
  final bool isLoading;

  final ValueNotifier<Key> keyNotifier;

  CountdownResendButton({
    super.key,
    this.countdownDuration = 45,
    required this.onResend,
    this.isLoading = false,
    ValueNotifier<bool>? isCountingNotifier,
    ValueNotifier<Key>? keyNotifier,
  })  : this.isCountingNotifier = isCountingNotifier ?? ValueNotifier(true),
        this.keyNotifier = keyNotifier ?? ValueNotifier(UniqueKey());

  void _onCountdownFinished() {
    isCountingNotifier.value = false;
  }

  void _handleResend() {
    if (!isCountingNotifier.value) {
      onResend();
      keyNotifier.value = UniqueKey();
      isCountingNotifier.value = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: isCountingNotifier,
      builder: (context, isCounting, child) {
        final bool isEnabled = !isCounting;

        final Color textColor =
            isEnabled ? AppColors.white : AppColors.white.withOpacity(0.5);

        Widget childWidget;

        if (isLoading) {
          childWidget = const Center(
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: AppColors.white,
              ),
            ),
          );
        } else if (isCounting) {
          childWidget = ValueListenableBuilder<Key>(
            valueListenable: keyNotifier,
            builder: (context, key, _) {
              return SlideCountdown(
                key: key,
                duration: Duration(seconds: countdownDuration),
                onDone: _onCountdownFinished,
                style: AppTextStyles.s16w700.copyWith(color: textColor),
                slideDirection: SlideDirection.down,
                showZeroValue:false,
                separator: ' ',

                ///text//
                icon: Text(
                  AppTextConstant.resndin,
                  style: AppTextStyles.s16w700.copyWith(color: textColor),
                ),
                suffixIcon: Text(
                  's',
                  style: AppTextStyles.s16w700.copyWith(color: textColor),
                ),
                padding: EdgeInsets.zero,
                decoration: const BoxDecoration(color: Colors.transparent),
              );
            },
          );
        } else {
          childWidget = Text(
            AppTextConstant.resendcode,
            style: AppTextStyles.s16w700.copyWith(color: textColor),
          );
        }

        return GestureDetector(
          onTap: isEnabled ? _handleResend : null,
          child: Container(
            height: 52.h,
            alignment: Alignment.center,
            decoration: MyBoxDecoration.b6,
            child: childWidget,
          ),
        );
      },
    );
  }
}
