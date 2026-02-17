import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:pinput/pinput.dart';

class PinCodeWidget extends StatelessWidget {
  final bool autofocus;
  final TextEditingController? controller;
  PinCodeWidget(
      {super.key,
      this.autofocus = true,
      this.isEnabled = true,
      this.errorText,
      this.onChanged,
      this.length,
      this.controller,
      this.onCompleted});
  final bool isEnabled;
  final int? length;
  final String? errorText;
  final void Function(String)? onChanged;
  final void Function(String)? onCompleted;

  final PinTheme defaultPinTheme = PinTheme(
      width: 48.w,
      height: 52.w,
      textStyle: AppTextStyles.s14w400.copyWith(color: AppColors.white),
      decoration: MyBoxDecoration.b7);
  final PinTheme pinTheme = PinTheme(
      width: 48.w,
      height: 52.w,
      textStyle: AppTextStyles.s14w400.copyWith(color: AppColors.white),
      decoration: MyBoxDecoration.b7);
  final PinTheme focusedPinTheme = PinTheme(
      width: 48.w,
      height: 52.w,
      textStyle: AppTextStyles.s14w400.copyWith(color: AppColors.white),
      decoration: MyBoxDecoration.b7);
  final Widget obscuringDotWidget = Container(
    width: 10.w,
    height: 10.w,
    decoration: BoxDecoration(
        color: AppColors.white, // النقطة البيضاء
        shape: BoxShape.circle),
  );
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Pinput(
          // preFilledWidget: const Text(
          //   "-",
          //   style: TextStyle(color: AppColors.green2),
          // ),
          length: length ?? 6,
          autofocus: autofocus,
          onChanged: onChanged,
          enabled: isEnabled,
          onSubmitted: onChanged,
          separatorBuilder: (index) => SizedBox(
            width: 12.w,
          ),
          controller: controller,
          pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
          showCursor: false,
          submittedPinTheme: pinTheme,
          obscureText: true,
          obscuringWidget: Container(
    width: 10.w,
    height: 10.h,
    decoration: BoxDecoration(
        color: AppColors.white, // النقطة البيضاء
        shape: BoxShape.circle),
  ),
          onCompleted: onCompleted,
          defaultPinTheme: defaultPinTheme,
          focusedPinTheme: focusedPinTheme,
          keyboardType: TextInputType.none,

          readOnly: true,
        ),
        errorText != null
            ? Padding(
                padding: const EdgeInsets.all(5.0),
                child: ErrorText(
                  errorText: errorText,
                ),
              )
            : const Padding(
                padding: EdgeInsets.all(5.0),
                child: ErrorText(
                  errorText: '  ',
                  color: Colors.transparent,
                ),
              )
      ],
    );
  }
}
