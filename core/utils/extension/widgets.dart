 import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

 
extension WidgetProperties on Widget {
  Widget scale(double scale) {
    return AnimatedScale(scale: scale, duration: Duration.zero, child: this);
  }

  Padding padding({double? all, double? hor, double? ver}) => Padding(
      padding: all != null
          ? EdgeInsets.all(all)
          : EdgeInsets.symmetric(horizontal: hor ?? 0, vertical: ver ?? 0),
      child: this);

  Widget sized({double? width, double? height, double? size}) => size != null
      ? SizedBox.square(
          dimension: size,
          child: this,
        )
      : SizedBox(width: width, height: height, child: this);

  InkWell onTap(void Function()? onIt) => InkWell(onTap: onIt, child: this);

  //Shimmered get shimmered => Shimmered(child: this);

  Material get material => Material(
        elevation: 3,
        shadowColor: AppColors.black,
        borderRadius: BorderRadius.circular(7),
        child: this,
      );
}
