import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/phone/mobile_phone_text_field.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:app_name/core/widgets/number_key_board.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/feature/auth/presentation/providers/login_provider.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/auth_response_model.dart';
import '../../../../core/data_state_model.dart';

@immutable
class LoginWithPhonePage extends ConsumerStatefulWidget {
  const LoginWithPhonePage({super.key});

  @override
  ConsumerState<LoginWithPhonePage> createState() => _LoginWithPhonePageState();
}

class _LoginWithPhonePageState extends ConsumerState<LoginWithPhonePage> {
  late TextEditingController phoneController;
  String selectedCountryCode = '+971';

  @override
  void initState() {
    super.initState();
    phoneController = TextEditingController();
  }

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final ref = this.ref;
    ref.listen<DataStateModel<AuthResponseModel>>(loginProvider,
        (previous, next) {
      if (next.isSuccess) {
        var result = next.data;
        result = result.copyWith(
            data: result.data?.copyWith(
                user: UserModel(
                    phone: '$selectedCountryCode${phoneController.text}')));
        context.push(AppRoutes.verifyphonenumber, extra: result);
      }
    });

    return StatusbarWidget(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        appBar: AppBarTemplate.withBackWidget(context),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  // padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Form(
                    key: formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Gap(20.h),

                        /// ---------- Title ----------
                        Text(
                          AppTextConstant.verifyyourphonenumber,
                          style: AppTextStyles.s24w600
                              .copyWith(color: AppColors.white),
                        ),
                        Gap(8.h),

                        Text(
                          AppTextConstant.interphonenumbertoresevecode,
                          style: AppTextStyles.s12w400.copyWith(
                            color: AppColors.white70,
                          ),
                        ),

                        Gap(40.h),

                        /// ----------- Phone Number Field -----------
                        MobilePhoneTextField(
                            controller: phoneController,
                            initialCountryCode: 'AE',
                            onCountryChanged: (country) {
                              selectedCountryCode = country.dialCode;
                            },
                            labelText: AppTextConstant.phonenumber),

                        Gap(25.h),

                        /// --------- Send Code Button ---------
                        Consumer(
                          builder: (_, WidgetRef ref, __) {
                            return PrimaryButton(
                              padding: EdgeInsets.zero,
                              decoration: MyBoxDecoration.b1.copyWith(
                                  border: Border.all(
                                color: AppColors.primary,
                                width: 0,
                              )),
                              isLoading: ref.watch(
                                loginProvider
                                    .select((value) => value.isLoading),
                              ),
                              text: AppTextConstant.Sendcode,
                              onPressed: () {
                                if (formKey.currentState!.validate()) {
                                  final phoneNumber = phoneController.text;
                                  ref.read(loginProvider.notifier).submit(
                                        identifier:
                                            '$selectedCountryCode$phoneNumber',
                                      );
                                }
                              },
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              //Gap(30.h),
              Container(
                //height: 70.h,
                margin: EdgeInsets.only(bottom: 20.h),
                child: NumberKeyBoard(
                  onDelete: () {
                    if (phoneController.text.isNotEmpty) {
                      phoneController.text = phoneController.text
                          .substring(0, phoneController.text.length - 1);
                    }
                  },
                  onKeyPress: (String value) {
                    phoneController.text += value;
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
