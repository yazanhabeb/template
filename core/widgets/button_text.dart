import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart' show AppTextStyles;
import 'package:app_name/core/widgets/animated/animated_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
 
class ButtonText extends StatelessWidget {
  const ButtonText(
      {super.key, required this.text, this.textColor = AppColors.black});
  final String text;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedText(
      text.tr(),
      style: AppTextStyles.s14w400.copyWith(
        color: textColor,
      ),
    );
  }
}
