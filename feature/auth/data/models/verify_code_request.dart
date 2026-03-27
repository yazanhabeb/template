 

import 'package:app_name/core/helper/core.dart';
import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/providers/response_model.dart';

class VerifyCodeRequest extends GeneralRequestModel {
  String? phone;
  String? code;
  String? countryCode;
  String? token;

  VerifyCodeRequest({this.phone, this.code, this.countryCode, this.token});

  VerifyCodeRequest.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    code = json['code'];
    countryCode = json['country_code'];
  }

  @override
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone'] = phone;
    data['token'] = token;
    data['code'] = code;
    //data['deviceId'] = Utils.getDeviceId();

    data['phoneCode'] = countryCode;
    return data;
    return data..removeWhere((key, value) => value == null);
  }
}

class VerifyPhoneParams {
  final Function(GeneralAsyncNotifier cubit, String? code) onRequest;
  final    Function(
      {GeneralRequestModel? data,
      GeneralRequestModel? queryParameters}) apiRequest;
  final String countryCode;
  final String title;
  final Function(dynamic val) onSuccess;
  final String phoneNumber;

  VerifyPhoneParams({
    required this.onRequest,
    required this.apiRequest,
    required this.countryCode,
    required this.title,
    required this.onSuccess,
    required this.phoneNumber,
  });
}