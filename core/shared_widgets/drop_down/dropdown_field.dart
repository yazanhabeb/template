// ignore_for_file: must_be_immutable

import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/extensions/extensions.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/core/models/generic_data.dart';
import 'package:app_name/core/shared_widgets/other_widgets/image.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as ui;
import 'package:flutter/services.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:flutter_svg/flutter_svg.dart';

class AppDropdwonField extends StatefulWidget {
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
  final Function()? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final bool isEnabled;
  final String? Function(Datum?)? validator;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? showTitleTextStyle;
  final Color? color;
  final TextAlign? textAlign;
  final TextInputAction? textInputAction;
  final Function? onEditingComplete;
  final bool expand;
  final BoxConstraints? constraints;
  final int? maxLines;
  final TextInputFormatter? inputFormatter;
  final InputBorder? border;
  final double? preWidth;
  final List<Datum>? data;
  void Function(Datum)? onChanged;
  void Function(Datum)? onFieldSubmitted;
  final Widget? errorWidget;
  final String? errorText;
  bool showTitle;
  final Widget? prefix, suffix;
  final Color? borderColor;
  final bool showSearchBox;
  final Color? textColor;

  final Datum? selectedItem;

  AppDropdwonField(
      {this.controller,
      this.title,
      this.hint,
      this.textColor,
      this.showSearchBox = true,
      this.selectedItem,
      this.errorText,
      this.data,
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
      this.textAlign,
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
      this.border});

  @override
  State<AppDropdwonField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppDropdwonField> {
  // final FocusNode focusNode = FocusNode();
  bool hasFocus = false;
  bool passwordIsShwon = true;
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
    // controller = widget.controller ?? TextEditingController();
    Future(
      () {
        if (widget.selectedItem != null) {
          widget.onChanged?.call(widget.selectedItem!);
        }
      },
    );
    // Future.delayed(Duration(milliseconds: 100) ,{
    //  controller.setText(widget.initialValue ?? "");
    /// });
    super.initState();
  }

  // @override
  // void didUpdateWidget(covariant AppTextField oldWidget) {
  //   10.milliseconds.delay(() {
  //     controller.setText(widget.initialValue ?? "");
  //   });
  //   super.didUpdateWidget(oldWidget);
  // }

  getOnSubmitted(Datum value) {
    if (widget.textInputAction == TextInputAction.done) {
      FocusScope.of(context).unfocus();
    } else if (widget.textInputAction == TextInputAction.next) {
      FocusScope.of(context).nextFocus();
    }
    widget.onFieldSubmitted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final myBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(100.r),
      borderSide: BorderSide(
          color: widget.borderColor ??
              (hasFocus
                  ? AppColors.plure1
                  : AppColors.white.withValues(alpha: 0.3)),
          width: 1),
    );
    var inputDecoration = InputDecoration(
      // icon: Assets.icons.arrowDown.svg(),

      enabled: true,
      hintText: widget.hint,

      hintStyle: widget.hintStyle ??
          AppTextStyles.s14w500.copyWith(color: Colors.black),
      // alignLabelWithHint: true,
      error: (widget.errorText?.isNotEmpty ?? false)
          ? ErrorText(
              errorText: widget.errorText,
            )
          : widget.errorWidget,

      border: widget.border ?? myBorder,
      enabledBorder: widget.border ?? myBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(100.r),
        borderSide: const BorderSide(color: Colors.black, width: 1),
      ),
      floatingLabelBehavior: FloatingLabelBehavior.always,
      label: Text(widget.title ?? ""),
      disabledBorder: myBorder,
      errorBorder:
          myBorder.copyWith(borderSide: const BorderSide(color: Colors.red)),
      focusedErrorBorder:
          myBorder.copyWith(borderSide: const BorderSide(color: Colors.red)),

      errorText: widget.error,
      fillColor: widget.color ?? Colors.white.withValues(alpha: 0.04),
      //  errorMaxLines: 2,
      filled: true,

      constraints: widget.constraints,
      contentPadding: widget.contentPadding ?? EdgeInsets.all(24.w),
      prefixIconConstraints: BoxConstraints(
          maxWidth: widget.prefix != null ? widget.preWidth?.w ?? 80.w : 25,
          maxHeight: 46,
          minWidth: 10),
      prefixIcon: Visibility(
        visible: widget.prefix != null,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: widget.prefix,
        ),
      )
      //  != null
      // ? Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 0),
      //     child: Row(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         widget.prefix ?? const SizedBox(),
      //         SizedBox(
      //           width: 5.w,
      //         ),
      //       ],
      //     ),
      //   )
      // : Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      //     child: widget.prefixIcon != null
      //         ? SvgPicture.asset(
      //             widget.prefixIcon!,
      //             color: hasFocus ? AppColors.primary : AppColors.lightGrey,
      //           )
      //         : null,
      //   )
      ,
      suffix: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: widget.suffixIcon,
      ),
      // suffixIconConstraints: const BoxConstraints(
      //     maxWidth: 50, maxHeight: 34, minWidth: 45),
      suffixIcon: widget.suffix ??
          (widget.isSecure
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: IconButton(
                      constraints:
                          const BoxConstraints(maxWidth: 40, maxHeight: 40),
                      onPressed: () {
                        setState(() => passwordIsShwon = !passwordIsShwon);
                      },
                      icon: const Icon(Icons.remove_red_eye)
                      // Assets.icons.eye.svg(
                      //     width: 24,
                      //     height: 24,
                      //     color: AppColors.lightGrey)
                      ),
                )
              : widget.icon != null
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(end: 16),
                      child: SvgPicture.asset(
                        widget.icon!,
                        colorFilter: const ColorFilter.mode(
                            AppColors.grey, BlendMode.srcIn),
                      ),
                    )
                  : null),
    );
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.showTitle) ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.title ?? "",
              style: widget.showTitleTextStyle ??
                  AppTextStyles.s16w500.copyWith(color: AppColors.black),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          DropdownSearch<Datum>(
            selectedItem: widget.selectedItem,
            onSaved: (newValue) => getOnSubmitted(newValue!),
            validator: widget.validator,
            enabled: widget.isEnabled,
            autoValidateMode: AutovalidateMode.onUserInteraction,
            onChanged: (_) {
              FocusManager.instance.primaryFocus?.unfocus();
              setState(() {
                widget.error = null;
              });
              if (widget.onChanged != null) widget.onChanged!(_!);
            },
            dropdownBuilder: (context, selectedItem) => Padding(
              padding: EdgeInsets.symmetric(vertical: 5.w, horizontal: 5.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Visibility(
                    visible: selectedItem?.flag != null,
                    child: Row(
                      children: [
                        AppImage(
                          path:
                              selectedItem?.flag?.fileName?.getFullUrl() ?? '',
                          width: 20.w,
                          height: 25.w,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(
                          width: 10.w,
                        )
                      ],
                    ),
                  ),
                  Text(
                    selectedItem?.name ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.s14w400.copyWith(
                        height: 2.5.h,
                        fontWeight: FontWeight.normal,
                        color: widget.textColor ?? Colors.white),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
            ),
            items: (filter, s) => widget.data ?? [],
            compareFn: (i, s) => i.id == s.id,
            itemAsString: (item) => item.name ?? '',
            suffixProps: DropdownSuffixProps(
                dropdownButtonProps: DropdownButtonProps(
              isVisible: true,
              iconOpened: Icon(
                size: 20.w,
                Icons.keyboard_arrow_up_rounded,
                color: AppColors.white,
              ),
              iconClosed: Assets.icons.arrowDown.svg(
                width: 10.w,
                height: 6.w,
              ),
            )),
            decoratorProps: DropDownDecoratorProps(
              decoration: inputDecoration,
              textAlign: widget.textAlign ?? TextAlign.start,
              expands: widget.expand,
              baseStyle: widget.textStyle ??
                  TextStyle(
                      color: widget.textColor ?? Colors.white,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w500),
            ),
            popupProps: PopupPropsMultiSelection.bottomSheet(
              itemBuilder: (context, item, isDisabled, isSelected) {
                return Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 16.w, horizontal: 20.w),
                  child: Row(
                    children: [
                      Visibility(
                        visible: item.flag != null,
                        child: Row(
                          children: [
                            AppImage(
                              path: item.flag?.fileName?.getFullUrl() ?? '',
                              width: 20.w,
                              fit: BoxFit.contain,
                              height: 25.w,
                            ),
                            SizedBox(
                              width: 10.w,
                            )
                          ],
                        ),
                      ),
                      Expanded(
                        child: Text(
                          item.name ?? '',
                          style: AppTextStyles.s14w400.copyWith(
                              fontWeight: FontWeight.normal,
                              color: Colors.black),
                          textAlign: TextAlign.start,
                        ),
                      ),
                    ],
                  ),
                );
              },
              bottomSheetProps: const BottomSheetProps(
                enableDrag: true,
                //  constraints:
                // BoxConstraints(maxHeight: (widget.data?.length ?? 1) * 100),
                backgroundColor: Colors.white,
              ),
              showSearchBox: widget.showSearchBox,
              searchFieldProps: TextFieldProps(
                  decoration: inputDecoration.copyWith(
                      hintText: 'Search',
                      fillColor: AppColors.black.withAlpha(20))),
              suggestedItemProps: SuggestedItemProps(
                showSuggestedItems: false,
                suggestedItems: (us) {
                  return us.where((e) => e.name!.contains("Mrs")).toList();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ErrorText extends StatelessWidget {
  const ErrorText({super.key, this.errorText});

  final String? errorText;

  @override
  Widget build(BuildContext context) {
    if (errorText == null || errorText!.isEmpty) {
      return const SizedBox.shrink();
    }
    return Text(
      errorText!,
      style: const TextStyle(color: Colors.redAccent),
    );
  }
}

//======================================================================
class MultiAppDropdwonField extends StatefulWidget {
  final MultiAppDropdwonField? controller;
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
  final Function()? onTap;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? contentPadding;
  final bool isEnabled;
  final String? Function(Datum?)? validator;
  final TextStyle? textStyle;
  final TextStyle? hintStyle;
  final TextStyle? showTitleTextStyle;
  final Color? color;
  final TextAlign? textAlign;
  final TextInputAction? textInputAction;
  final Function? onEditingComplete;
  final bool expand;
  final BoxConstraints? constraints;
  final int? maxLines;
  final TextInputFormatter? inputFormatter;
  final InputBorder? border;
  final double? preWidth;
  final List<Datum>? data;
  void Function(List<dynamic>)? onChanged;
  void Function(List<Datum>)? onFieldSubmitted;
  final Widget? errorWidget;
  final String? errorText;
  bool showTitle;
  final double? borderRadius;
  final Widget? prefix, suffix;
  final Color? borderColor;
  final bool showSearchBox;

  final List<Datum>? selectedItems;

  MultiAppDropdwonField(
      {this.controller,
      this.title,
      this.hint,
      this.showSearchBox = true,
      this.selectedItems,
      this.errorText,
      this.borderRadius,
      this.data,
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
      this.textAlign,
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
      this.border});

  @override
  createState() => _MultiAppDropdwonFieldState();
}

class _MultiAppDropdwonFieldState extends State<MultiAppDropdwonField> {
  // final FocusNode focusNode = FocusNode();
  bool hasFocus = false;
  bool passwordIsShwon = true;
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
    // controller = widget.controller ?? TextEditingController();
    Future(
      () {
        // if (widget.selectedItem != null) {
        // widget.onChanged?.call(widget.selectedItem!);
        //}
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

  getOnSubmitted(value) {
    if (widget.textInputAction == TextInputAction.done) {
      FocusScope.of(context).unfocus();
    } else if (widget.textInputAction == TextInputAction.next) {
      FocusScope.of(context).nextFocus();
    }
    widget.onFieldSubmitted?.call(value);
  }

  @override
  Widget build(BuildContext context) {
    final myBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(widget.borderRadius ?? 1000.r),
      borderSide: BorderSide(
          color: widget.borderColor ??
              (hasFocus
                  ? AppColors.plure1
                  : AppColors.white.withValues(alpha: 0.3)),
          width: 1),
    );
    var inputDecoration = InputDecoration(
      // icon: Assets.icons.arrowDown.svg(),

      enabled: true,
      hintText: widget.hint,

      hintStyle: widget.hintStyle ??
          AppTextStyles.s14w500.copyWith(color: Colors.black),
      // alignLabelWithHint: true,
      error: (widget.errorText?.isNotEmpty ?? false)
          ? ErrorText(
              errorText: widget.errorText,
            )
          : widget.errorWidget,
      border: widget.border ?? myBorder,
      enabledBorder: widget.border ?? myBorder,
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(widget.borderRadius ?? 100.r),
        borderSide: const BorderSide(color: Colors.black, width: 1),
      ),

      floatingLabelBehavior: FloatingLabelBehavior.always,
      label: Text(widget.title ?? ""),
      disabledBorder: myBorder,
      errorBorder: myBorder.copyWith(
          borderSide: const BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(1000)),
      focusedErrorBorder:
          myBorder.copyWith(borderSide: const BorderSide(color: Colors.red)),

      errorText: widget.error,
      fillColor: widget.color ?? Colors.white.withValues(alpha: 0.04),
      errorMaxLines: 2,
      filled: true,
      constraints: widget.constraints,
      contentPadding: widget.contentPadding ?? const EdgeInsets.all(0),
      prefixIconConstraints: BoxConstraints(
          maxWidth: widget.prefix != null ? widget.preWidth?.w ?? 80.w : 25,
          maxHeight: 46,
          minWidth: 25),
      prefixIcon: Padding(
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: widget.prefix,
      )
      //  != null
      // ? Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 0),
      //     child: Row(
      //       mainAxisAlignment: MainAxisAlignment.center,
      //       children: [
      //         widget.prefix ?? const SizedBox(),
      //         SizedBox(
      //           width: 5.w,
      //         ),
      //       ],
      //     ),
      //   )
      // : Padding(
      //     padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 10),
      //     child: widget.prefixIcon != null
      //         ? SvgPicture.asset(
      //             widget.prefixIcon!,
      //             color: hasFocus ? AppColors.primary : AppColors.lightGrey,
      //           )
      //         : null,
      //   )
      ,
      suffix: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: widget.suffixIcon,
      ),
      // suffixIconConstraints: const BoxConstraints(
      //     maxWidth: 50, maxHeight: 34, minWidth: 45),
      suffixIcon: widget.suffix ??
          (widget.isSecure
              ? Padding(
                  padding: const EdgeInsetsDirectional.only(end: 16),
                  child: IconButton(
                      constraints:
                          const BoxConstraints(maxWidth: 40, maxHeight: 40),
                      onPressed: () {
                        setState(() => passwordIsShwon = !passwordIsShwon);
                      },
                      icon: const Icon(Icons.remove_red_eye)
                      // Assets.icons.eye.svg(
                      //     width: 24,
                      //     height: 24,
                      //     color: AppColors.lightGrey)
                      ),
                )
              : widget.icon != null
                  ? Padding(
                      padding: const EdgeInsetsDirectional.only(end: 16),
                      child: SvgPicture.asset(
                        widget.icon!,
                        colorFilter: const ColorFilter.mode(
                            AppColors.grey, BlendMode.srcIn),
                      ),
                    )
                  : null),
    );
    return Directionality(
      textDirection: ui.TextDirection.ltr,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (widget.showTitle) ...[
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.title ?? "",
              style: widget.showTitleTextStyle ??
                  AppTextStyles.s16w500.copyWith(color: AppColors.black),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
          SizedBox(
            width: widget.width,
            child: DropdownSearch.multiSelection(
              selectedItems: widget.selectedItems ?? [],
              onSaved: (newValue) => getOnSubmitted(newValue!),
              //  validator: widget.validator,
              enabled: widget.isEnabled,
              onChanged: (_) {
                setState(() {
                  widget.error = null;
                });
                if (widget.onChanged != null) widget.onChanged!(_);
              },
              items: (filter, s) => widget.data ?? [],
              compareFn: (i, s) => i.id == s.id,
              itemAsString: (item) => item.name ?? '',
              suffixProps: DropdownSuffixProps(
                  dropdownButtonProps: DropdownButtonProps(
                isVisible: true,
                iconOpened: Icon(
                  size: 20.w,
                  Icons.keyboard_arrow_up_rounded,
                  color: AppColors.black,
                ),
                iconClosed: Assets.icons.arrowDown.svg(
                  width: 10.w,
                  height: 6.w,
                ),
              )),
              decoratorProps: DropDownDecoratorProps(
                decoration: inputDecoration,
                textAlign: widget.textAlign ?? TextAlign.start,
                expands: widget.expand,
                baseStyle: widget.textStyle ??
                    TextStyle(
                        color: Colors.black,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500),
              ),

              popupProps: PopupPropsMultiSelection.bottomSheet(
                bottomSheetProps:
                    const BottomSheetProps(backgroundColor: Colors.white),
                constraints: const BoxConstraints(minHeight: double.infinity),
                showSearchBox: widget.showSearchBox,
                searchFieldProps: TextFieldProps(
                    decoration: inputDecoration.copyWith(
                        hintText: 'Search',
                        floatingLabelBehavior: FloatingLabelBehavior.always)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
