import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/helper/media/image_picker.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/avatar_widget.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/update_profile_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/widgets/file_upload_widget.dart' hide Gap;
import 'package:app_name/gen/assets.gen.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/widgets/app_text_form_field.dart';

@immutable
class CompletAccountPage extends ConsumerWidget {
  CompletAccountPage({super.key});
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Listen to provider state changes
    ref.listen<DataStateModel<AuthResponseModel>>(updateProfileProvider,
        (previous, next) {
      if (next.isSuccess) {
        // Handle success - maybe show success message and navigate back
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Profile updated successfully!')),
        );
        context.go(AppRoutes.selectintersted);
      }
    });

    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        bottomNavigationBar: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              PrimaryButton(
                padding: EdgeInsets.zero,
                decoration: MyBoxDecoration.b1.copyWith(
                    border: Border.all(
                  color: AppColors.primary,
                  width: 0,
                )),
                isLoading: ref.watch(
                  updateProfileProvider.select((value) => value.isLoading),
                ),
                text: AppTextConstant.containee,
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    ref.read(updateProfileProvider.notifier).submit(
                          name: getInput(ref, Strings.profilefieldinputname),
                        );
                  }
                },
              ),
              Gap(15.h),
              PrimaryButton(
                padding: EdgeInsets.zero,
                decoration: MyBoxDecoration.b3.copyWith(
                    color: AppColors.primary,
                    border: Border.all(
                      color: AppColors.primary,
                      width: 0,
                    )),
                text: AppTextConstant.skipStep,
                onPressed: () {
                  context.go(AppRoutes.selectintersted);
                  return;
                },
              ),
            ],
          ),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Gap(10.h),

                  /// ---------- Title ----------
                  Text(
                    AppTextConstant.setupAccount,
                    style:
                        AppTextStyles.s24w600.copyWith(color: AppColors.white),
                  ),
                  Gap(8.h),

                  Text(
                    AppTextConstant.tellUsText,
                    style: AppTextStyles.s12w400.copyWith(
                      color: Colors.white60,
                    ),
                  ),

                  Gap(40.h),
                  SizedBox(
                    width: double.infinity,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          FileUploadWidget(
                              id: Strings.uploaderavatar, child: AvatarWidget())
                        ]),
                  ),

                  /// ----------- Email Field -----------
                  AppTextFormField(
                    labelText: AppTextConstant.name,
                    hintText: AppTextConstant.yourNmaeHint,
                    prefixIcon: Assets.icons.personalIcon.svg(),
                    stringKey: Strings.profilefieldinputname,
                    keyboardType: TextInputType.name,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),

                  Gap(40.h),

                  /// --------- username Field ---------
                  /*  AppTextFormField(
                    labelText: AppTextConstant.userName,
                    stringKey: Strings.loginfieldinputpassword,
                    hintText: AppTextConstant.userNameHint,
                    prefixIcon: Assets.icons.atIcon.svg(),
                    enabled: !isLoading,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                    ]),
                  ),*/
                  Gap(10.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
