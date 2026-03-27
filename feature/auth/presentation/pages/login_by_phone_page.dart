import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/providers/request_model.dart';
import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/phone/mobile_phone_text_field.dart';
import 'package:app_name/core/widgets/morph_button.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/models/verify_code_request.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:app_name/feature/auth/presentation/providers/login_form_provider.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:go_router/go_router.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';

import 'package:app_name/core/widgets/number_key_board.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../../../../core/theme/app_colors.dart';

class LoginByPhonePage extends StatefulHookConsumerWidget {
  const LoginByPhonePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _LoginWithPhonePageState();
}

class _LoginWithPhonePageState extends ConsumerState<LoginByPhonePage> {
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
    ref.listenManual(loginPhoneFormProvider, (prev, next) {
      if (phoneController.text != next.phone) {
        phoneController.text = next.phone;
      }
    }, fireImmediately: true);

    final request = useMemoized(
      () => ({data, queryParameters}) => ref.read(authRepositoryProvider).login(
            data,
          ),
    );

    final notifier = ref.read(loginPhoneFormProvider.notifier);

    return SystemUiWrapper(
      child: Scaffold(
        backgroundColor: AppColors.bgDark,
        appBar: CustomAppBar(
          showBack: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
          ),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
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
                            notifier.setCountryCode(country.dialCode);
                          },
                          labelText: AppTextConstant.phonenumber,
                        ),

                        Gap(25.h),

                        /// --------- Send Code Button ---------
                        RequestModel<AuthResponseModel>(
                          requestCallBack: request,
                          showShimmer: false,
                          onSuccess: (model) {
                            goVerifyCode(context);
                          },
                          builder: (notifier) {
                            final form = ref.watch(loginPhoneFormProvider);

                            return Center(
                              child: MorphButton(
                                text: AppTextConstant.Sendcode,
                                enabled: form.isValid,
                                onTap: () async {
                                  if (!form.isValid) return;

                                  await notifier.request(
                                    data: MapRequestModel({
                                      'phone': ref
                                          .read(loginPhoneFormProvider.notifier)
                                          .fullPhone, // 🔥 clean
                                    }),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Container(
                margin: EdgeInsets.only(bottom: 20.h),
                child: NumberKeyBoard(
                  onDelete: () {
                    if (phoneController.text.isNotEmpty) {
                      final newValue = phoneController.text
                          .substring(0, phoneController.text.length - 1);

                      phoneController.text = newValue;
                      notifier.setPhone(newValue); // 🔥
                    }
                  },
                  onKeyPress: (String value) {
                    final newValue = phoneController.text + value;
                    phoneController.text = newValue;

                    notifier.setPhone(newValue); // 🔥
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<Object?> goVerifyCode(BuildContext context) {
    return context.push(
      AppRoutes.verifyphonenumber,
      extra: VerifyPhoneParams(
        onRequest: (cubit, code) => cubit.request(
          data: VerifyCodeRequest(
            code: code,
            countryCode: '',
            phone: '',
          ),
        ),
        apiRequest: ({data, queryParameters}) =>
            ref.read(authRepositoryProvider).login(data),
        countryCode: '3232',
        title: 'Verify phone number.',
        onSuccess: (val) async {
          context.go(AppRoutes.notification);
        },
        phoneNumber: '0967564634',
      ),
    );
  }
}
