import 'package:app_name/core/shared_widgets/appar/app_bar_widget.dart';
import 'package:app_name/core/shared_widgets/my_widgets/pin_code/pin_code_widget.dart';
import 'package:app_name/core/theme/app_decoration.dart';
import 'package:app_name/core/theme/app_text_styles.dart';
import 'package:app_name/core/utils/extension/smart_ui_scale.dart';
import 'package:app_name/core/widgets/countdown.dart';

import 'package:app_name/core/widgets/number_key_board.dart';
import 'package:app_name/core/widgets/primary_button.dart';
import 'package:app_name/core/widgets/statusbar_widget.dart';
import 'package:app_name/feature/auth/presentation/providers/biome_login_provider.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:app_name/route/app_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/auth_response_model.dart';
import '../../../../core/data_state_model.dart';
import '../providers/verify_otp_provider.dart';
import '../providers/login_provider.dart';

class VerifyPhoneNumberPage extends ConsumerStatefulWidget {
  final AuthResponseModel model;
  const VerifyPhoneNumberPage({super.key, required this.model});

  @override
  ConsumerState<VerifyPhoneNumberPage> createState() =>
      _VerifyPhoneNumberPageState();
}

class _VerifyPhoneNumberPageState extends ConsumerState<VerifyPhoneNumberPage> {
  late TextEditingController _pinController;

  @override
  void initState() {
    super.initState();
    _pinController = TextEditingController();
  }

  @override
  void dispose() {
    _pinController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_pinController.text.length == 6) {
      ref.read(verifyOtpProvider.notifier).submit(
            identifier: widget.model.data?.user?.phone ??
                widget.model.data?.user?.email,
            code: _pinController.text,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(biometricLoginProvider, (previous, next) {
      if (next.isSuccess) {
        context.go(AppRoutes.completeAccount);
      }
    });

    ref.listen<DataStateModel<AuthResponseModel>>(verifyOtpProvider,
        (previous, next) {
      if (next.isSuccess) {
        if (widget.model.data!.exist! ) {
          context.go(AppRoutes.nav);
        } else {
          ref.read(biometricLoginProvider.notifier).biometricRegister(
                ref,
                serverOptions: next.data.data!.registrationOptions!,
              );
        }
      } else if (next.isFailed) {
        _pinController.clear();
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
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Gap(20.h),

                      /// ---------- Title ----------
                      Text(
                        widget.model.data?.user?.phone != null
                            ? AppTextConstant.verifyyourphonenumber
                            : 'Verify Your Email',
                        style: AppTextStyles.s24w600
                            .copyWith(color: AppColors.white),
                      ),
                      Gap(8.h),

                      Text(
                        AppTextConstant.entercode,
                        style: AppTextStyles.s12w400.copyWith(
                          color: AppColors.white70,
                        ),
                      ),

                      Gap(20.h),

                      /// ----------- pin Code -----------
                      PinCodeWidget(
                        controller: _pinController,
                        length: 6,
                        onChanged: (value) {},
                      ),

                      Gap(20.h),

                      /// --------- continue Button ---------
                      Consumer(
                        builder: (_, WidgetRef ref, __) {
                          return PrimaryButton(
                            isLoading: ref.watch(
                                  verifyOtpProvider
                                      .select((value) => value.isLoading),
                                ) ||
                                ref.watch(
                                  biometricLoginProvider
                                      .select((value) => value.isLoading),
                                ),
                            padding: EdgeInsets.zero,
                            decoration: MyBoxDecoration.b1.copyWith(
                                border: Border.all(
                              color: AppColors.primary,
                              width: 0,
                            )),
                            text: AppTextConstant.containee,
                            textStyle: AppTextStyles.s16w700
                                .copyWith(color: AppColors.white),
                            onPressed: _submit,
                          );
                        },
                      ),

                      /// --------- countdown Button ---------

                      Gap(20.h),
                      CountdownResendButton(
                        isLoading: ref.watch(loginProvider).isLoading,
                        onResend: () {
                          ref.read(loginProvider.notifier).submit(
                                identifier: widget.model.data?.user?.phone ??
                                    widget.model.data?.user?.email,
                              );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              //Gap(30.h),
              Container(
                margin: EdgeInsets.only(bottom: 20.h),
                child: NumberKeyBoard(
                  onDelete: () {
                    if (_pinController.text.isNotEmpty) {
                      _pinController.text = _pinController.text
                          .substring(0, _pinController.text.length - 1);
                    }
                  },
                  onKeyPress: (String value) {
                    if (_pinController.text.length < 6) {
                      _pinController.text += value;
                      if (_pinController.text.length == 6) {
                        _submit();
                      }
                    }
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
