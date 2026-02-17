import 'package:app_name/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class StatusbarWidget extends StatelessWidget {
  final Widget child;
  final bool top;
  const StatusbarWidget({super.key, required this.child,this.top=true});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle(
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.light,
          statusBarColor: AppColors.bgDark),
      child: SafeArea(top: top,child: child,),
    );
  }
}
