import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:date_field/date_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:gap/gap.dart';

class DateField extends StatefulWidget {
  const DateField(
      {super.key,
      this.hintText,
      this.errorText,
      this.firstDate,
      this.lastDate,
      this.selectedDate,
      this.dateFormat,
      this.title = "",
      this.onChanged});
  final DateTime? selectedDate;

  final String? hintText;
  final DateTime? lastDate;
  final DateTime? firstDate;

  final String? errorText;
  final String title;

  final DateFormat? dateFormat;
  final ValueChanged<DateTime?>? onChanged;

  @override
  State<DateField> createState() => _FieldsState();
}

class _FieldsState extends State<DateField> {
  DateTime? selectedDate;
  DateTime? selectedTime;
  DateTime? selectedDateTime;

  @override
  void initState() {
    Future(
      () {
        if (widget.selectedDate != null) {
          widget.onChanged?.call(widget.selectedDate);
        }
      },
    );
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final myborder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide:
          BorderSide(color: AppColors.white.withValues(alpha: 0.08), width: 1),
    );
    return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (widget.title.isNotEmpty) ...[
            Text(
              widget.title,
              style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
            ),
            Gap(10.h)
          ],
          DateTimeField(
            style: AppTextStyles.s14w700.copyWith(color: AppColors.white),
            hideDefaultSuffixIcon: true,
            decoration: InputDecoration(
              error: (widget.errorText?.isNotEmpty ?? false)
                  ? ErrorText(
                      errorText: widget.errorText,
                    )
                  : null,
              contentPadding: EdgeInsets.all(9.w),
              border: myborder,
              enabledBorder: myborder,
              suffixIcon: Padding(
                padding: EdgeInsets.all(12.w),
                child: Assets.iconsNew.date.svg(width: 24.w, height: 24.w),
              ),
              fillColor: AppColors.white.withValues(alpha: 0.04),
              filled: true,
              hintText: widget.hintText,
              focusedBorder: myborder,
              hintStyle: AppTextStyles.s12w400
                  .copyWith(color: AppColors.white.withValues(alpha: 0.5)),
            ),
            value: selectedDate ?? widget.selectedDate,
            enabled: true,
            dateFormat: widget.dateFormat ?? DateFormat('dd-MM-yyyy', 'en'),
            mode: DateTimeFieldPickerMode.date,
            pickerPlatform: DateTimeFieldPickerPlatform.adaptive,
            lastDate: widget.lastDate,
            firstDate: widget.firstDate,
            initialPickerDateTime: DateTime.now(),
            onChanged: (DateTime? value) {
              widget.onChanged?.call(value);
              setState(() {
                selectedDate = value;
              });
            },
          )
        ]);
  }
}
