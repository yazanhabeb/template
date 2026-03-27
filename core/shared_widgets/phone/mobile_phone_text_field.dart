import 'package:app_name/core/providers/errors_provider.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/shared_widgets/phone/validators.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:gap/gap.dart';

import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';

import 'package:flutter/material.dart' as ui;

class MobilePhoneTextField extends ConsumerWidget {
  final ValueChanged<PhoneNumber>? onChanged;
  final Function(String)? onValidate;
  final String? initialCountryCode;
  final String? Function(String)? validator;
  final TextEditingController? controller;
  final String? initialValue;
  final Function(Country)? onCountryChanged;
  final TextInputAction? textInputAction;
  final bool enabled;
  final bool showSuffix;

  final bool readOnly;

  final Color? fillColor;
  final String? labelText;
  const MobilePhoneTextField(
      {super.key,
      this.onValidate,
      this.labelText,
      this.initialCountryCode,
      this.validator,
      this.initialValue,
      this.readOnly = true,
      this.controller,
      this.onChanged,
      this.onCountryChanged,
      this.textInputAction,
      this.enabled = true,
      this.showSuffix = false,
      this.fillColor});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // var error = ref.watch(apiErrorProvider('phone'));
    var myborder = OutlineInputBorder(
      borderSide: const BorderSide(
        color: AppColors.fieldBackground,
      ),
      borderRadius: BorderRadius.circular(10.r),
    );
    final error = ref.watch(formErrorsProvider.select((e) => e['phone']));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          labelText ?? "",
          style: AppTextStyles.s14w500.copyWith(
            color: AppColors.white,
          ),
        ),
        Gap(8),
        Directionality(
          textDirection: ui.TextDirection.ltr,
          child: IntlPhoneField(
            circulateFlags: false, readOnly: readOnly,
            showCountryFlag: true,
            // autofillHints: const [AutofillHints.telephoneNumber],
            keyboardType: TextInputType.phone,
            showDropdownIcon: !showSuffix,
            textAlign: TextAlign.start,
            textInputAction: textInputAction ?? TextInputAction.next,
            dropdownIconPosition: IconPosition.trailing,
            dropdownIcon: Icon(Icons.keyboard_arrow_down,
                size: 20.w, color: const Color(0xffB0AFC6)),
            style: AppTextStyles.s16w700.copyWith(color: AppColors.white),
            controller: controller, 
            onChanged: (value) {
              print('>>>>>>>>>>>>');
              ref.read(formErrorsProvider.notifier).setField('phone', null);
              
            },

            dropdownTextStyle:
                AppTextStyles.s12w400.copyWith(color: AppColors.white),
            onCountryChanged: onCountryChanged,
            flagSize: 20.w,
            enabled: enabled,
            autofocus: false,
            flagsButtonPadding:
                EdgeInsetsDirectional.symmetric(horizontal: 15.w),
            pickerDialogStyle: null,
            initialValue: initialValue,
            flagsButtonMargin: EdgeInsets.zero,
            // countries: ['EG', 'SY'],
            validator: (value) {
              if (onValidate != null && value != null) {
                return onValidate!(value.number);
              }
              if (value != null) {
                return Validator.nameValidate(value.number);
              }
              return null;
            },

            inputFormatters: [
              FilteringTextInputFormatter.allow((RegExp("[0-9]"))),
            ],

            decoration: InputDecoration(
              helperStyle: TextStyle(color: Colors.transparent),
              errorText: error,
              suffixIcon: showSuffix
                  ? Padding(
                      padding: EdgeInsets.all(0.w),
                      child: InkWell(
                        onTap: () {},
                        child: Assets.icons.arrowDown.svg(),
                      ),
                    )
                  : null,
              isDense: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
              fillColor: fillColor ?? AppColors.grey.withOpacity(0.04),
              filled: true,
              hintText: AppTextConstant.interyourphonenumber.tr(),
              hintStyle: AppTextStyles.s12w400.copyWith(
                color: AppColors.white50,
              ),

              // focusColor: AppColors.grey1 ,
              enabledBorder: (error?.isNotEmpty ?? false) ? myborder : myborder
              // OutlineInputBorder(
              //     borderSide: BorderSide(
              //       color: enabled ? AppColors.grey4 : AppColors.grey4,
              //     ),
              //     borderRadius: BorderRadius.circular(100.r),
              //   )
              ,

              border: myborder,
              focusedBorder: myborder.copyWith(
                  borderSide:
                      const BorderSide(color: AppColors.black, width: 1)),
              disabledBorder: OutlineInputBorder(
                borderSide: BorderSide(
                    color: enabled ? AppColors.grey : AppColors.grey),
                borderRadius: BorderRadius.circular(
                  100.r,
                ),
              ),
            ),
            initialCountryCode: initialCountryCode,
          ),
        ),
      ],
    );
  }
}
