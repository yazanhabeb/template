import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:app_name/core/providers/request_model.dart';
import 'package:app_name/core/providers/response_model.dart';
import 'package:app_name/feature/auth/data/models/verify_code_request.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:otp_timer_button/otp_timer_button.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class VerifyPhoneNumberPage<Response extends GeneralResponseModel>
    extends StatelessWidget {
  VerifyPhoneNumberPage(
      {super.key,
      required this.title,
      required this.onSuccess,
      required this.phoneNumber,
      this.fromResetPassword = false,
      required this.countryCode,
      required this.apiRequest,
      this.onCompleted,
      required this.onRequest});
  final String title;
  final String phoneNumber;
  final String countryCode;
  final bool fromResetPassword;
  final Function(Response response)? onSuccess;
  final VerifyCodeRequest verifyCodeRequest = VerifyCodeRequest();
  final formKey = GlobalKey<FormState>();
  final Function(
      {GeneralRequestModel? data,
      GeneralRequestModel? queryParameters}) apiRequest;
  final Function(String)? onCompleted;
  final Function(GeneralAsyncNotifier cubit, String? code) onRequest;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: formKey,
        child: Stack(
          alignment: Alignment.bottomCenter,
          children: [
            Column(
              children: [],
            ),
            SafeArea(
              child: SingleChildScrollView(
                child: Container(
                  decoration: const BoxDecoration(
                      borderRadius: BorderRadius.vertical(
                    top: Radius.circular(35),
                  )),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const SizedBox(
                          height: 24,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 8,
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                            RequestModel(
                              onSuccess: onSuccess,
                              requestCallBack: ({data, queryParameters}) =>
                                  apiRequest(
                                      data: data,
                                      queryParameters: queryParameters),
                              builder: (cubit) => MaterialPinFormField(
                                validator: (val) {
                                  if (val == null || val.isEmpty) {
                                    return 'Please Enter The Code'.tr();
                                  }
                                  if (val.length > 6) {
                                    return 'Please Enter The Code'.tr();
                                  }
                                  return null;
                                },
                                onCompleted: (val) {
                                  verifyCodeRequest.code = val;
                                  verifyCodeRequest.phone = phoneNumber;
                                  verifyCodeRequest.countryCode = countryCode;
                                  if (onCompleted != null) onCompleted!(val);
                                  onRequest(cubit, val);
                                },
                                length: 6,
                                autoFocus: true,
                                onChanged: (String value) {},
                              ),
                            ),
                            const SizedBox(
                              height: 32,
                            ),
                            const SizedBox(
                              height: 12,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  '${'Didn\'t receive a Code?'.tr()} ',
                                ),
                                OtpTimerButton(
                                  buttonType: ButtonType.text_button,
                                  backgroundColor: Colors.white,
                                  //controller: controller,
                                  onPressed: () async {
                                    /*try {
                                      await AuthRepo.resendOtp(phoneNumber);
                                      Fluttertoast.showToast(
                                          msg: 'Code Sent'.tr());
                                    } catch (e) {
                                      Fluttertoast.showToast(
                                          msg: 'Error Sending Code'.tr());
                                    }*/
                                  },
                                  text: Text(
                                    'Resend Code'.tr(),
                                  ),
                                  duration: 60,
                                ),
                              ],
                            ),
                            SizedBox(
                              height: MediaQuery.of(context).size.height * 0.48,
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
