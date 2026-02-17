import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';

class NumberKeyBoard extends StatelessWidget {
  final Function(String) onKeyPress;
  final VoidCallback onDelete;

  const NumberKeyBoard({
    super.key,
    required this.onKeyPress,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 400.h,
      //width: 350.w,
      //margin: EdgeInsets.only(top: 30.h,),
      padding: EdgeInsets.symmetric(
          //horizontal: 20.w,
          ),
      decoration: BoxDecoration(
        color: AppColors.bgDark, // الخلفية الداكنة
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 12, // 1-9 ، فراغ ، 0 ، حذف
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              crossAxisSpacing: 10.w,
              //mainAxisSpacing: 1.h,
              childAspectRatio: 1.8,
            ),
            itemBuilder: (context, index) {
              // ترتيب الأرقام
              final keys = [
                "1",
                "2",
                "3",
                "4",
                "5",
                "6",
                "7",
                "8",
                "9",
                "",
                "0",
                "del"
              ];

              final value = keys[index];

              // زر فارغ
              if (value.isEmpty) {
                return const SizedBox.shrink();
              }

              // زر الحذف
              if (value == "del") {
                return _buildDeleteButton();
              }

              // زر رقم
              return _buildNumberButton(value);
            },
          ),
        ],
      ),
    );
  }

  /// زر الرقم
  Widget _buildNumberButton(String number) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      child: Material(
        color: AppColors.grey001,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: () => onKeyPress(number),
          borderRadius: BorderRadius.circular(12.r),
          child: Center(
            child: Text(
              number,
              style: AppTextStyles.s16w600.copyWith(
                fontSize: 22.sp,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// زر الحذف
  Widget _buildDeleteButton() {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 5.h),
      child: Material(
        color: AppColors.grey001,
        borderRadius: BorderRadius.circular(12.r),
        child: InkWell(
          onTap: onDelete,
          borderRadius: BorderRadius.circular(12.r),
          child: Center(
            child: Icon(
              Icons.backspace_outlined,
              color: Colors.white,
              size: 22.w,
            ),
          ),
        ),
      ),
    );
  }
}
