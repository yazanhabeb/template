import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
 
class CustomButtonContainer extends StatelessWidget {
  const CustomButtonContainer(
      {super.key,
      this.child = const SizedBox.shrink(),
      this.color = AppColors.primary,
      this.border,
      required this.gradient,
      this.height, this.radius = 8});
  final Widget child;
  final Color color;
  final Border? border;
  final Gradient? gradient;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.hardEdge,
      height: height,
      decoration: BoxDecoration(
        gradient: gradient,
        border: border,
        color: color,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Center(
        child: child,
      ),
    );
  }
}
