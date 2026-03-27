import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:gap/gap.dart';
import '../theme/app_colors.dart';

getInput(WidgetRef ref, String key) {
  return ref.read(tEDCProvider(key)).text.trim();
}

final tEDCProvider =
    Provider.autoDispose.family<TextEditingController, String>((ref, key) {
  TextEditingController controller = TextEditingController();
  ref.onDispose(
    () {
      controller.dispose();
    },
  );
  return controller;
});

final obscureTextProvider = StateProvider.autoDispose<bool>((ref) => true);

class AppTextFormField extends ConsumerWidget {
  final String? Function(String?)? onChanged;
  final String hintText;
  final bool obscureText;
  final TextInputAction? textInputAction;

  final String stringKey;
  final String? labelText;
  final bool enabled;
  final double? borderRaduis;
  final TextInputType keyboardType;
  final String? Function(String?)? validator;
  final dynamic prefixIcon;
  final int maxLines;
  final ValueChanged<String>? onFieldSubmitted;
  const AppTextFormField({
    this.onChanged,
    super.key,
    this.onFieldSubmitted,
    required this.stringKey,
    required this.hintText,
    this.enabled = true,
    this.textInputAction,
    this.obscureText = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.labelText,
    this.prefixIcon,
    this.maxLines = 1,
    this.borderRaduis,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final myborder = OutlineInputBorder(
        borderRadius: BorderRadius.circular(borderRaduis ?? 12.r),
        borderSide: BorderSide(
            color: AppColors.white.withValues(alpha: 0.08), width: 1));
    final isObscure = ref.watch(obscureTextProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// -------- Label Text Above Field --------
        Text(
          labelText ?? "",
          style: AppTextStyles.s14w600.copyWith(
            color: AppColors.white,
          ),
        ),
        Gap(8),
        TextFormField(
          onChanged: onChanged,
          style: AppTextStyles.s14w400.copyWith(color: AppColors.white),
          controller: ref.watch(tEDCProvider(stringKey)),
          obscureText: obscureText ? isObscure : false,
          keyboardType: keyboardType,
          validator: validator,
          textInputAction: textInputAction,
          maxLines: maxLines,
          enabled: enabled,
          onFieldSubmitted: onFieldSubmitted,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: AppTextStyles.s12w400.copyWith(
              fontSize: 14.sp,
              color: AppColors.white50,
            ),
            filled: true,
            fillColor: AppColors.bgbottom,
            contentPadding:
                EdgeInsets.symmetric(vertical: 16.h, horizontal: 20.w),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: AppColors.fieldBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: AppColors.fieldBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.r),
              borderSide: const BorderSide(color: AppColors.grey01),
            ),

            /// -------- PREFIX ICON (LEFT ICON) --------
            prefixIcon: prefixIcon != null
                ? Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    child: prefixIcon is IconData
                        ? Icon(
                            prefixIcon,
                            size: 22.sp,
                            color: AppColors.grey,
                          )
                        : prefixIcon,
                  )
                : null,

            suffixIcon: obscureText
                ? IconButton(
                    icon: Icon(
                        isObscure ? Icons.visibility_off : Icons.visibility),
                    color: AppColors.grey,
                    onPressed: () {
                      ref.read(obscureTextProvider.notifier).state = !isObscure;
                    },
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
