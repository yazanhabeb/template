import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/presentation/providers/login_provider.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/resource/strings.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:form_builder_validators/form_builder_validators.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_text_form_field.dart';

@immutable
class LoginWithEmailPage extends ConsumerWidget {
  LoginWithEmailPage({super.key});
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen<DataStateModel<AuthResponseModel>>(loginProvider,
        (previous, next) {
      if (next.isSuccess) {
        var result = next.data;
        result = result.copyWith(
            data: result.data?.copyWith(
                user: UserModel(
                    email: getInput(ref, Strings.loginfieldinputemail))));
        context.push(AppRoutes.verifyphonenumber, extra: result);
      }
    });
    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        appBar: AppBarTemplate.withBackWidget(context),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    AppTextConstant.continuewithemail,
                    style:
                        AppTextStyles.s24w600.copyWith(color: AppColors.white),
                  ),
                  Gap(8.h),

                  Text(
                    AppTextConstant.signuporlogin,
                    style: AppTextStyles.s14w400.copyWith(
                      color: Colors.white60,
                      fontSize: 14.sp,
                    ),
                  ),

                  Gap(40.h),

                  /// ----------- Email Field -----------
                  AppTextFormField(
                    labelText: AppTextConstant.emailaddress,
                    stringKey: Strings.loginfieldinputemail,
                    validator: FormBuilderValidators.compose([
                      FormBuilderValidators.required(),
                      FormBuilderValidators.email()
                    ]),
                    hintText: AppTextConstant.emailaddress,
                    prefixIcon: Icons.email_outlined,
                  ),

                  Gap(20.h),

                  Gap(28.h),

                  /// --------- Login Button ---------
                  Consumer(
                    builder: (_, WidgetRef ref, __) {
                      return PrimaryButton(
                        padding: EdgeInsets.zero,
                        decoration: MyBoxDecoration.b1.copyWith(
                            border: Border.all(
                          color: AppColors.primary,
                          width: 0,
                        )),
                        text: AppTextConstant.send,
                        isLoading: ref.watch(
                          loginProvider.select((value) => value.isLoading),
                        ),
                        onPressed: () {
                          FocusManager.instance.primaryFocus?.unfocus();
                          if (formKey.currentState!.validate()) {
                            ref.read(loginProvider.notifier).submit(
                                  identifier: getInput(
                                      ref, Strings.loginfieldinputemail),
                                );
                          }
                        },
                      );
                    },
                  ),

                  Gap(40.h),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
