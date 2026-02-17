// ignore_for_file: must_be_immutable

import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:blurrycontainer/blurrycontainer.dart';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:flutter_svg/flutter_svg.dart';

class AppTextField extends StatefulWidget {
  final TextEditingController? controller;
  final String? title;
  final String? hint;
  final String? icon;
  final String? prefixIcon;
  final Widget? suffixIcon;
  String? error;
  final String? initialValue;
  final TextInputType? keyboardType;
  final bool isSecure;
  final double? height;
  final double? width;
  final double? borderRaduis;
  final Function()? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final bool isEnabled;
  final String? Function(String?)? validator;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? showTitleTextStyle;
  final Color? color;
  final TextAlign textAlign;
  final TextInputAction? textInputAction;
  final Function? onEditingComplete;
  final bool expand;
  final BoxConstraints? constraints;
  final int? maxLines;
  final List<TextInputFormatter>? inputFormatter;
  final InputBorder? border;
  final double? preWidth;

  void Function(String)? onChanged;
  void Function(String)? onFieldSubmitted;
  final Widget? errorWidget;
  final String? errorText;
  bool showTitle;
  final String? value;
  late final bool supportBorder;
  final int? maxLength;
  final Widget? prefix, suffix;
  final Color? borderColor;
  final InputDecoration? decoration;
  final bool? autofocus;
  final bool? supportErrorSpace;

  AppTextField(
      {this.controller,
      this.title,
      this.supportErrorSpace = false,
      this.borderRaduis,
      this.value,
      this.supportBorder = true,
      this.maxLength,
      this.hint,
      this.errorText,
      this.errorWidget,
      this.preWidth,
      this.padding,
      this.height,
      this.textInputAction,
      this.onEditingComplete,
      this.suffixIcon,
      this.width,
      this.onTap,
      this.textStyle,
      this.prefix,
      this.suffix,
      this.error,
      this.borderColor,
      this.maxLines = 1,
      this.isEnabled = true,
      this.contentPadding,
      this.isSecure = false,
      this.expand = false,
      this.showTitle = false,
      this.constraints,
      this.keyboardType,
      this.textAlign = TextAlign.start,
      this.icon,
      this.color,
      this.prefixIcon,
      this.initialValue,
      this.validator,
      this.inputFormatter,
      this.onFieldSubmitted,
      this.onChanged,
      super.key,
      this.showTitleTextStyle,
      this.hintStyle,
      this.border,
      this.decoration,
      this.autofocus = false});

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  // final FocusNode focusNode = FocusNode();
  bool hasFocus = false;
  bool passwordIsShwon = true;
  late TextEditingController controller;
  @override
  void initState() {
    if (widget.isSecure) {
      passwordIsShwon = false;
    }
    // focusNode.addListener(() {
    //   setState(() {
    //     hasFocus = focusNode.hasFocus;
    //   });
    // });
    controller = widget.controller ?? TextEditingController(text: widget.value);

    Future(
      () {
        if (widget.value?.isNotEmpty ?? false) {
          widget.onChanged?.call(widget.value!);
        }
      },
    );
    // 10.milliseconds.delay(() {
    //   controller.setText(widget.initialValue ?? "");
    // });
    super.initState();
  }

  // @override
  // void didUpdateWidget(covariant AppTextField oldWidget) {
  //   10.milliseconds.delay(() {
  //     controller.setText(widget.initialValue ?? "");
  //   });
  //   super.didUpdateWidget(oldWidget);
  // }

  getOnSubmitted(String value) {
    if (widget.textInputAction == TextInputAction.done) {
      FocusScope.of(context).unfocus();
    } else if (widget.textInputAction == TextInputAction.next) {
      FocusScope.of(context).nextFocus();
    } else {
      FocusScope.of(context).unfocus();
    }
    widget.onFieldSubmitted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final myborder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRaduis ?? 12.r),
      borderSide: BorderSide(
          color: widget.borderColor ??
              (hasFocus
                  ? AppColors.white.withValues(alpha: 0.08)
                  : Color(0xffB0AFC6).withValues(alpha: 0.2)),
          width: 1),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.showTitle) ...[
          const SizedBox(
            height: 5,
          ),
          Text(
            widget.title ?? "",
            style: widget.showTitleTextStyle ??
                AppTextStyles.s13w600.copyWith(color: AppColors.white),
          ),
          const SizedBox(
            height: 5,
          ),
        ],
        BlurryContainer(
          blur: 32,
          padding: EdgeInsetsGeometry.zero,
          borderRadius: BorderRadius.circular(widget.borderRaduis ?? 12.r),
          color: AppColors.white.withValues(alpha: 0.08),
          child: TextFormField(
            autofocus: widget.autofocus ?? false,
            textDirection: TextInputType.emailAddress == widget.keyboardType
                ? TextDirection.ltr
                : null,
            autovalidateMode: AutovalidateMode.onUserInteraction,

            maxLength: widget.maxLength,
            enabled: widget.isEnabled,
            controller: controller,

            onFieldSubmitted: (value) => getOnSubmitted(value),
            validator: widget.validator,
            textInputAction: widget.textInputAction ?? TextInputAction.done,
            keyboardType: widget.keyboardType,
            obscureText: !passwordIsShwon,
            readOnly: !widget.isEnabled,

            // enabled: widget.isEnabled,
            // focusNode: focusNode,
            onEditingComplete: () => widget.onEditingComplete?.call(),
            onTap: widget.onTap,
            style: widget.textStyle ??
                TextStyle(color: Colors.white, fontSize: 14.sp),
            textAlign: widget.textAlign,
            expands: widget.expand,
            maxLines: widget.maxLines,
            inputFormatters: widget.inputFormatter,
            onChanged: (_) {
              setState(() {
                widget.error = null;
              });
              if (widget.onChanged != null) widget.onChanged!(_);
            },

            decoration: widget.decoration ??
                InputDecoration(
                  enabled: true,
                  hintText: widget.hint,

                  hintStyle: widget.hintStyle ??
                      AppTextStyles.s12w400
                          .copyWith(color: AppColors.white8080),
                  // alignLabelWithHint: true,
                  error: (widget.errorText?.isNotEmpty ?? false)
                      ? ErrorText(
                          errorText: widget.errorText,
                        )
                      : widget.supportErrorSpace!
                          ? const ErrorText(
                              errorText: ' ',
                              color: Colors.transparent,
                            )
                          : null,
                  border: widget.border ?? myborder,
                  enabledBorder: widget.supportBorder
                      ? (widget.border ?? myborder)
                      : InputBorder.none,
                  focusedBorder: widget.supportBorder
                      ? widget.border ??
                          myborder.copyWith(
                              borderSide: BorderSide(color: AppColors.white))
                      : InputBorder.none,
                  floatingLabelBehavior: FloatingLabelBehavior.always,
                  label: Text(""),
                  disabledBorder:
                      widget.supportBorder ? myborder : InputBorder.none,
                  errorBorder: widget.supportBorder
                      ? myborder.copyWith(
                          borderSide: const BorderSide(color: Colors.red))
                      : InputBorder.none,
                  focusedErrorBorder: widget.supportBorder
                      ? myborder.copyWith(
                          borderSide: const BorderSide(color: Colors.red))
                      : InputBorder.none,

                  errorText: widget.error,
                  fillColor: widget.color ?? Colors.transparent,
                  errorMaxLines: 1,
                  filled: true,
                  constraints: widget.constraints,
                  contentPadding: widget.contentPadding ??
                      EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: (widget.maxLines ?? 1) > 1 ? 16.h : 16.h),
                  prefixIconConstraints: BoxConstraints(
                      maxWidth: widget.prefix != null
                          ? widget.preWidth?.w ?? 80.w
                          : 25,
                      maxHeight: 46.w,
                      minWidth: 0),

                  prefixIcon: widget.prefix != null
                      ? Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              widget.prefix ?? const SizedBox(),
                              SizedBox(
                                width: 5.w,
                              ),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8.0, vertical: 10),
                          child: widget.prefixIcon != null
                              ? SvgPicture.asset(
                                  widget.prefixIcon!,
                                  color: hasFocus
                                      ? AppColors.primary
                                      : AppColors.grey,
                                )
                              : null,
                        ),
                  suffix: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: widget.suffixIcon,
                  ),
                  // suffixIconConstraints: const BoxConstraints(
                  //     maxWidth: 50, maxHeight: 34, minWidth: 45),
                  suffixIcon: widget.suffix ??
                      (widget.isSecure
                          ? Padding(
                              padding:
                                  const EdgeInsetsDirectional.only(end: 16),
                              child: IconButton(
                                  constraints: const BoxConstraints(
                                      maxWidth: 40, maxHeight: 40),
                                  onPressed: () {
                                    setState(() =>
                                        passwordIsShwon = !passwordIsShwon);
                                  },
                                  icon: Icon(Icons.remove_red_eye)
                                  // Assets.icons.eye.svg(
                                  //     width: 24,
                                  //     height: 24,
                                  //     color: AppColors.lightGrey)
                                  ),
                            )
                          : widget.icon != null
                              ? Padding(
                                  padding:
                                      const EdgeInsetsDirectional.only(end: 16),
                                  child: SvgPicture.asset(
                                    widget.icon!,
                                    colorFilter: const ColorFilter.mode(
                                        AppColors.grey, BlendMode.srcIn),
                                  ),
                                )
                              : null),
                ),
          ),
        ),
      ],
    );
  }
}

class ErrorText extends StatelessWidget {
  const ErrorText({super.key, this.errorText, this.color});
  final Color? color;
  final String? errorText;

  @override
  Widget build(BuildContext context) {
    if (errorText == null || errorText!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Text(
      errorText!,
      style: AppTextStyles.s14w400
          .copyWith(color: color ?? Colors.redAccent, fontSize: 9.sp),
    );
  }
}
