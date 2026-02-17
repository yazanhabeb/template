import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_register_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_login_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_verify_model.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';
 import 'package:dio/dio.dart';

abstract class AuthRepository {
  DataResponse<AuthResponseModel> login(BodyMap body);

  DataResponse<AuthResponseModel> register(FormData body);

  DataResponse<NoResponse> logout();

  DataResponse<NoResponse> changePassword(BodyMap body);

  DataResponse<NoResponse> resendCode(BodyMap body);

  DataResponse<NoResponse> forgetPassword(BodyMap body);

  DataResponse<NoResponse> verifyCode(BodyMap body);

  DataResponse<NoResponse> resetPassword(BodyMap body);

  DataResponse<BiometricRegisterOptionsResponse> getBiometricRegisterOptions(BodyMap body);

  DataResponse<AuthResponseModel> verifyBiometricRegister(BodyMap body);

  DataResponse<BiometricLoginOptionsResponse> getBiometricLoginOptions(BodyMap body);

  DataResponse<AuthResponseModel> verifyBiometricLogin(BodyMap body);

  DataResponse<AuthResponseModel> verifyOtp(BodyMap body);
}
