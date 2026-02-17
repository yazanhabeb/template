import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

class CapturedPhotosWidget extends StatelessWidget {
  final List<String> capturedPaths;

  const CapturedPhotosWidget({
    super.key,
    required this.capturedPaths,
  });

  @override
  Widget build(BuildContext context) {
    if (capturedPaths.isEmpty) {
      return SizedBox.shrink();
    }

    return Container(
      padding: EdgeInsets.only(right: 16.w, bottom: 16.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: capturedPaths.take(3).map((path) {
          return Container(
            width: 50.w,
            height: 50.w,
            margin: EdgeInsets.only(left: 8.w),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(
                color: Colors.white24,
              ),
              image: DecorationImage(
                image: AssetImage(path),
                fit: BoxFit.cover,
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
