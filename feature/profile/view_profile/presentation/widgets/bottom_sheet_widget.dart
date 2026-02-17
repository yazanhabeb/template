import 'package:app_name/core/shared_widgets/my_widgets/pin_code/pin_code_widget.dart';
import 'package:app_name/core/shared_widgets/phone/mobile_phone_text_field.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/feature/auth/presentation/providers/signup_provider.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

//      (required String)
void showmodelsheet({
  required BuildContext context,
  required String sheetTitle,
  String? titlebottom,
  required Widget contentWidget,
  String? optionalSubtitle,
  String? optionalSubtitle1,
  List<Widget>? selectionItems,
}) {
  showModalBottomSheet(
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height,
      minWidth: MediaQuery.of(context).size.width,
      maxWidth: MediaQuery.of(context).size.width,
    ),
    useSafeArea: true,
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Container(
          decoration: BoxDecoration(
              color: AppColors.bgDark, //    Bottom Sheet
              borderRadius: BorderRadius.circular(44.r),
              border: Border.all(color: AppColors.borderWhite20)),
          padding: EdgeInsets.all(20.r), //
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      sheetTitle,
                      style: AppTextStyles.s16w600.copyWith(
                        color: Colors.white,
                      ),
                    ),

                    // زر الإغلاق (X)
                    IconButton(
                      iconSize: 20.r,
                      icon: const Icon(Icons.close, color: AppColors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
              ),
              Gap(10.h), // مسافة بين العنوان والحقل
              Divider(
                color: AppColors.borderWhite20,
              ),
              if (optionalSubtitle != null) ...[
                Gap(10.h),
                Text(
                  optionalSubtitle!,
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
              ///// languge bottom/////
              if (selectionItems != null) ...[
                Gap(10.h),
                ...selectionItems,
              ],
              contentWidget,

              //  "Send Code"
              if (titlebottom != null) ...[
                Divider(
                  color: AppColors.borderWhite20,
                ),
                Gap(15.h),
                PrimaryButton(
                  padding: EdgeInsets.zero,
                  decoration: MyBoxDecoration.b1.copyWith(
                      border: Border.all(
                    color: AppColors.primary,
                    width: 0,
                  )),
                  text: titlebottom,
                  onPressed: () {
                    showmodelsheet(
                        context: context,
                        sheetTitle: AppTextConstant.verifyphonenumber,
                        titlebottom: AppTextConstant.verify,
                        contentWidget: PinCodeWidget(),
                        optionalSubtitle: AppTextConstant.verifyyourphonenumber,
                        optionalSubtitle1: AppTextConstant.entercode);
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
              ]
              // مساحة للمؤشر السفلي (Home Indicator)
            ],
          ),
        ),
      );
    },
  );
}
