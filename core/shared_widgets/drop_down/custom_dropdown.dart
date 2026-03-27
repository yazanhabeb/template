import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:blurrycontainer/blurrycontainer.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:gap/gap.dart';

class DropDownModel {
  String id;
  String name;
  DropDownModel({required this.name, required this.id});
}

final dropDownProvider =
    StateProvider.family.autoDispose<DropDownModel?, String>((ref, id) {
  return;
});

class CustomDropDown extends ConsumerWidget {
  final String? hint;
  final String title;
  final String stringKey;
  final List<DropDownModel> data;
  const CustomDropDown(this.data,
      {super.key, required this.stringKey, this.hint, this.title = ""});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    var state = ref.watch(dropDownProvider(stringKey));
    final myborder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(12.r),
      borderSide:
          BorderSide(color: AppColors.white.withValues(alpha: 0.08), width: 1),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title.isNotEmpty) ...[
          Text(
            title,
            style: AppTextStyles.s13w600.copyWith(color: AppColors.white),
          ),
          Gap(5.h)
        ],
        BlurryContainer(
          blur: 32,
          height: 52.h,
          padding: EdgeInsetsGeometry.zero,
          borderRadius: BorderRadius.circular(12.r),
          color: AppColors.white.withValues(alpha: 0.08),
          child: DropdownSearch<DropDownModel>(
            items: (filter, infiniteScrollProps) => data,
            onChanged: (value) {
              ref.read(dropDownProvider(stringKey).notifier).state = value;
              FocusManager.instance.primaryFocus?.unfocus();
            },
            selectedItem: state,
            compareFn: (i, s) => i.id == s.id,
            itemAsString: (item) => item.name,
            suffixProps: DropdownSuffixProps(
              clearButtonProps:
                  const ClearButtonProps(isVisible: true, isSelected: true),
              dropdownButtonProps: DropdownButtonProps(
                iconClosed: Icon(
                  Icons.keyboard_arrow_down,
                  size: 20.w,
                  color: AppColors.white,
                ),
                iconOpened: Icon(
                  Icons.keyboard_arrow_up,
                  size: 20.w,
                  color: AppColors.white,
                ),
              ),
            ),
            decoratorProps: DropDownDecoratorProps(
              textAlign: TextAlign.start,
              baseStyle: TextStyle(
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w400,
                  color: AppColors.white),
              decoration: InputDecoration(
                contentPadding:
                    EdgeInsets.symmetric(vertical: 16.w, horizontal: 10.w),
                filled: true,
                fillColor: Colors.transparent,
                // fillColor: AppColors.bgDark,
                constraints: BoxConstraints(minHeight: 52.h, maxHeight: 52.h),
                border: myborder,
                focusedBorder: myborder,
                enabledBorder: myborder,
                hintText: hint ?? 'Please select...',
                hintStyle: TextStyle(
                    fontSize: 12.sp,
                    fontWeight: FontWeight.w400,
                    color: AppColors.white8080),
              ),
            ),
            popupProps: PopupProps.menu(
              fit: FlexFit.loose,
              containerBuilder: (context, popupWidget) => popupWidget,
              menuProps: const MenuProps(
                  elevation: 10,
                  align: MenuAlign.bottomCenter,
                  margin: EdgeInsets.all(30)),
              itemBuilder: (context, item, isDisabled, isSelected) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12.0),
                  child: Text(
                    item.name,
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18.sp),
                    textAlign: TextAlign.center,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
