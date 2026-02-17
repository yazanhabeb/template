// bottom_with_switch.dart
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/feature/events/create_event/presention/widgets/item_ctreate_event_widget.dart';
import 'package:flutter/material.dart';

class BottomWithSwitch extends StatelessWidget {
  final String title;
  final Widget icon;
  final bool switchValue;
  final ValueChanged<bool> onSwitchChanged;
  final VoidCallback? onTap;

  const BottomWithSwitch({
    super.key,
    required this.title,
    required this.icon,
    required this.switchValue,
    required this.onSwitchChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 50.h),
      decoration: MyBoxDecoration.b3,
      child: Material(
        borderRadius: BorderRadius.circular(10),
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(10),
          highlightColor: Colors.transparent,
          // يمكن أن يستخدم النقر لقلب قيمة السويتش أيضًا
          onTap: onTap ?? () => onSwitchChanged(!switchValue),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.0.w, vertical: 5.0.h),
            child: Row(
              children: <Widget>[
                SizedBox(
                  width: 15.w,
                  child: FittedBox(child: icon),
                ),
                SizedBox(width: 16.w),
                Expanded(
                  child: Text(
                    title,
                    style: AppTextStyles.s16w500.copyWith(
                      color: AppColors.white,
                    ),
                  ),
                ),

                // زر التبديل (Switch)
                CustomSwitcer(
                  val: switchValue,
                  onTap: onTap ?? () => onSwitchChanged(!switchValue),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
