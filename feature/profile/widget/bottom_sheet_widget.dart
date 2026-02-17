import 'package:app_name/core/shared_widgets/my_widgets/pin_code/pin_code_widget.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

//      (required String)
void showChangePhoneSheet({
  final Color? backgroundColor,
  required BuildContext context,
  required String sheetTitle,
  required String titlebottom,
  required Widget contentWidget,
  String? optionalSubtitle,
  VoidCallback? onTap,
  String? optionalSubtitle1,
  final Widget? bottom,
}) {
  showModalBottomSheet(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height,
      minWidth: MediaQuery.of(context).size.width,
      maxWidth: MediaQuery.of(context).size.width,
    ),
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      //final Widget finalbottom = bottom ?? PrimaryButton();
      final Color finalColor = backgroundColor ?? AppColors.bgDark;
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
              color: finalColor, //    Bottom Sheet
              borderRadius: BorderRadius.circular(44.r),
              border: Border.all(color: AppColors.borderWhite20)),
          padding: EdgeInsets.all(20.r), //
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                 
                  Text(
                    sheetTitle,
                    style: AppTextStyles.s16w600.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  Gap(50.w),
                  // زر الإغلاق (X)
                  IconButton(
                    iconSize: 20.r,
                    icon: const Icon(Icons.close, color: AppColors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
              Gap(10.h), // مسافة بين العنوان والحقل
              Divider(
                color: AppColors.borderWhite20,
              ),
              if (optionalSubtitle != null) ...[
                Gap(10.h),
                Text(
                  optionalSubtitle,
                  style: AppTextStyles.s24w600.copyWith(
                    color: AppColors.white,
                  ),
                  maxLines: 2,
                ),
                Text(
                  optionalSubtitle1!,
                  style: AppTextStyles.s12w400.copyWith(
                    color: AppColors.white50,
                  ),
                  maxLines: 2,
                ),
                Gap(10.h),
              ],
              Gap(10.h),
              contentWidget,
              Gap(10.h),

              Divider(
                color: AppColors.borderWhite20,
              ),
              Gap(15.h),
              //  "Send Code"
              bottom ??
              PrimaryButton(
                padding: EdgeInsets.zero,
                decoration: MyBoxDecoration.b1.copyWith(
                    border: Border.all(
                  color: AppColors.primary,
                  width: 0,
                )),
                text: titlebottom,
                onPressed:onTap?? () {
                  showChangePhoneSheet(
                    context: context,
                    sheetTitle: AppTextConstant.verifyphonenumber,
                    titlebottom: AppTextConstant.verify,
                    contentWidget: PinCodeWidget(),
                    optionalSubtitle: AppTextConstant.verifyyourphonenumber,
                    optionalSubtitle1: AppTextConstant.entercode,
                  );
                  return;
                  /*  if (formKey.currentState!.validate()) {
                                        ref.read(loginProvider.notifier).submit(
                                              email: getInput(ref,
                                                  Strings.loginfieldinputemail),
                                              password: getInput(ref,
                                                  Strings.loginfieldinputpassword),
                                            );
                                      }*/
                },
              ),
              // مساحة للمؤشر السفلي (Home Indicator)
            ],
          ),
        ),
      );
    },
  );
}
