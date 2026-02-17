import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:camerawesome/camerawesome_plugin.dart';

class CameraControlsWidget extends StatefulWidget {
  final Function(CaptureMode) onModeChanged;
  final Function() onCapture;
  final int shotsRemaining;
  final CaptureMode selectedMode;

  const CameraControlsWidget({
    super.key,
    required this.onModeChanged,
    required this.onCapture,
    required this.shotsRemaining,
    required this.selectedMode,
  });

  @override
  State<CameraControlsWidget> createState() => _CameraControlsWidgetState();
}

class _CameraControlsWidgetState extends State<CameraControlsWidget> {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 24.h),
      child: Column(
        children: [
          SizedBox(height: 16.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  if (widget.selectedMode != CaptureMode.video) {
                    widget.onModeChanged(CaptureMode.video);
                  }
                },
                child: Text(
                  'VIDEO',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: widget.selectedMode == CaptureMode.video
                        ? Colors.white
                        : Colors.white70,
                  ),
                ),
              ),
              SizedBox(width: 24.w),
              GestureDetector(
                onTap: () {
                  if (widget.selectedMode != CaptureMode.photo) {
                    widget.onModeChanged(CaptureMode.photo);
                  }
                },
                child: Text(
                  'PHOTO',
                  style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w600,
                    color: widget.selectedMode == CaptureMode.photo
                        ? Colors.amber
                        : Colors.white70,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 32.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 60.w),
              GestureDetector(
                onTap: widget.onCapture,
                child: Container(
                  width: 70.w,
                  height: 70.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Container(
                    margin: EdgeInsets.all(3.w),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white70,
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: Container(
                        width: 50.w,
                        height: 50.w,
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '${widget.shotsRemaining}',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'SHOTS\nREMAINING',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 10.sp,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
