import 'package:app_name/core/shared_widgets/buttons/custom_botton_widget.dart';
import 'package:app_name/core/shared_widgets/text_field/text_field.dart';
import 'package:app_name/core/theme/app_colors.dart';
import 'package:app_name/core/theme/app_gradient.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart';
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class AddEventWidget extends ConsumerWidget {
  AddEventWidget({super.key});
  final formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.blackBox,
          borderRadius: BorderRadius.circular(44.r),
          border: Border.all(
              color: AppColors.white.withValues(alpha: 0.12), width: 1.5)),
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Gap(10.h),
              Row(
                children: [
                  Expanded(
                      child: Center(
                          child: Text(
                    AppTextConstant.newEvent,
                    style:
                        AppTextStyles.s16w600.copyWith(color: AppColors.white),
                  ))),
                  IconButton(
                      onPressed: () => context.pop(),
                      icon:
                          Assets.iconsNew.close.svg(width: 16.w, height: 16.w))
                ],
              ),
              Divider(
                color: AppColors.white.withValues(alpha: 0.08),
              ),
              Gap(20.h),
              AppTextFormField(
                  stringKey: Strings.eventNameInput,
                  hintText: AppTextConstant.eventname,
                  labelText: AppTextConstant.eventname,
                  validator: FormBuilderValidators.compose([
                    FormBuilderValidators.minLength(3),
                    FormBuilderValidators.required(),
                  ])),
              Gap(40.h),
              CustomBottonWidget(
                  gradient: MyGradient.coloredGradient,
                  height: 52.h,
                  minWidth: double.infinity,
                  radios: 12.r,
                  onPressed: () {
                    if (!formKey.currentState!.validate()) {
                      return;
                    }
                    Navigator.pop(context);
                    context.push(AppRoutes.createEvent,
                        extra: getInput(ref, Strings.eventNameInput));
                    Future(
                      () {
                        FocusManager.instance.primaryFocus?.unfocus();
                      },
                    );
                  },
                  child: Text(
                    AppTextConstant.createEvent,
                    style:
                        AppTextStyles.s16w700.copyWith(color: AppColors.white),
                  )),
              Gap(30.h),
            ],
          ),
        ),
      ),
    );
  }
}
//============
