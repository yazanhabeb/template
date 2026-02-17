import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_register_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_login_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_verify_model.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';
 
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';

final remoteAuthDataSourceProvider = Provider<RemoteAuthDataSource>((ref) {
  return RemoteAuthDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteAuthDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteAuthDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  DataResponse<AuthResponseModel> login(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.login(),
        data: body,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<AuthResponseModel> register(FormData formData) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.register(),
        data: formData,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<BiometricRegisterOptionsResponse> getBiometricRegisterOptions(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.biometricRegisterOptions(),
        data: body,
      ),
      jsonConvert: biometricRegisterOptionsFromJson,
    );
  }

  DataResponse<AuthResponseModel> verifyBiometricRegister(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.biometricRegisterVerify(),
        data: body,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<BiometricLoginOptionsResponse> getBiometricLoginOptions(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.biometricLoginOptions(),
        data: body,
      ),
      jsonConvert: biometricLoginOptionsFromJson,
    );
  }

  DataResponse<AuthResponseModel> verifyBiometricLogin(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.biometricLoginVerify(),
        data: body,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<AuthResponseModel> verifyOtp(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.verifyOtp(),
        data: body,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<NoResponse> logout() async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.logout(),
      ),
      jsonConvert: (json) => NoResponse(),
    );
  }
}

 
