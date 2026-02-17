import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/utils/key_bord/extention/numbers.dart';
import 'package:flutter/material.dart';
 
// import 'package:numpad_layout/extension/numbers.dart';

class NumButton extends StatelessWidget {
  final String number;
  final VoidCallback onTap;
  final Color? highlightColor;
  final TextStyle? numberStyle;
  final double? radius;
  final bool? arabicDigits;

  const NumButton({
    super.key,
    required this.number,
    required this.onTap,
    this.highlightColor,
    this.numberStyle,
    this.radius,
    this.arabicDigits = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(radius ?? 45),
      onTap: onTap,
      highlightColor: highlightColor ?? const Color(0xFFC9C9C9),
      child: Container(
        alignment: Alignment.center,
        width: 100.w,
        height: 71.w,
        decoration: BoxDecoration(
            color: const Color(0xffE5E8EC),
            borderRadius: BorderRadius.circular(18.r,)),
        child: Text(
          arabicDigits == true
              ? number.toArabicNumbers
              : number.toEnglishNumbers,
          style: numberStyle ??
              const TextStyle(
                color: Colors.black,
                fontSize: 25,
                fontWeight: FontWeight.w300,
              ),
        ),
      ),
    );
  }
}
