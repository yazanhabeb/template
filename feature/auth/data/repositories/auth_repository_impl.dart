import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_register_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_login_options_model.dart';
import 'package:app_name/feature/auth/data/models/biometric_verify_model.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/feature/auth/data/datasources/remote_auth_data_source.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authRepositoryProvider = Provider<AuthRepositoryImplement>((ref) {
  return AuthRepositoryImplement(
      remoteAuthDataSource: ref.read(remoteAuthDataSourceProvider));
});

class AuthRepositoryImplement with HandlingException implements AuthRepository {
  final RemoteAuthDataSource _remoteAuthDataSource;

  AuthRepositoryImplement({required RemoteAuthDataSource remoteAuthDataSource})
      : _remoteAuthDataSource = remoteAuthDataSource;
  @override
  DataResponse<AuthResponseModel> login(BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.login(body);
      result.fold(
        (l) {},
        (r) {},
      );
      return result;
    });
  }

  @override
  DataResponse<NoResponse> changePassword(BodyMap body) {
    // TODO: implement changePassword
    throw UnimplementedError();
  }

  @override
  DataResponse<NoResponse> forgetPassword(BodyMap body) {
    // TODO: implement forgetPassword
    throw UnimplementedError();
  }

  @override
  DataResponse<NoResponse> logout() {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.logout();
      result.fold(
        (l) {},
        (r) {
          StorageOperationService.instance.logout();
        },
      );
      return result;
    });
  }

  @override
  DataResponse<AuthResponseModel> register(FormData body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.register(body);
      result.fold(
        (l) {},
        (r) {},
      );
      return result;
    });
  }

  @override
  DataResponse<NoResponse> resendCode(BodyMap body) {
    // TODO: implement resendCode
    throw UnimplementedError();
  }

  @override
  DataResponse<NoResponse> resetPassword(BodyMap body) {
    // TODO: implement resetPassword
    throw UnimplementedError();
  }

  @override
  DataResponse<NoResponse> verifyCode(BodyMap body) {
    // TODO: implement verifyCode
    throw UnimplementedError();
  }

  @override
  DataResponse<BiometricRegisterOptionsResponse> getBiometricRegisterOptions(
      BodyMap body) {
    return checkNetwork(() async {
      var result =
          await _remoteAuthDataSource.getBiometricRegisterOptions(body);
      result.fold(
        (l) {},
        (r) {},
      );
      return result;
    });
  }

  @override
  DataResponse<AuthResponseModel> verifyBiometricRegister(BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.verifyBiometricRegister(body);
      result.fold(
        (l) {},
        (r) {
          StorageOperationService.instance.doLogin(r.data!);
        },
      );
      return result;
    });
  }

  @override
  DataResponse<BiometricLoginOptionsResponse> getBiometricLoginOptions(
      BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.getBiometricLoginOptions(body);
      result.fold(
        (l) {},
        (r) {},
      );
      return result;
    });
  }

  @override
  DataResponse<AuthResponseModel> verifyBiometricLogin(BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.verifyBiometricLogin(body);
      result.fold(
        (l) {},
        (r) {
          StorageOperationService.instance.doLogin(r.data!);
        },
      );
      return result;
    });
  }

  @override
  DataResponse<AuthResponseModel> verifyOtp(BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteAuthDataSource.verifyOtp(body);
      result.fold(
        (l) {},
        (r) {
          if (r.data!.data?.token!=null) {
            StorageOperationService.instance.doLogin(r.data!);
          }
        },
      );
      return result;
    });
  }

//===============
}
