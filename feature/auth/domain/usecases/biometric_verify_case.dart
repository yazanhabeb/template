import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
 import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/core/use_case.dart';

class BiometricRegisterVerifyUseCase
    implements UseCase<BaseResponseModel<AuthResponseModel>, BodyMap> {
  final AuthRepository authRepository;

  BiometricRegisterVerifyUseCase({required this.authRepository});

  @override
  DataResponse<AuthResponseModel> call(BodyMap params) async {
    return authRepository.verifyBiometricRegister(params);
  }
}

class BiometricLoginVerifyUseCase
    implements UseCase<BaseResponseModel<AuthResponseModel>, BodyMap> {
  final AuthRepository authRepository;

  BiometricLoginVerifyUseCase({required this.authRepository});

  @override
  DataResponse<AuthResponseModel> call(BodyMap params) async {
    return authRepository.verifyBiometricLogin(params);
  }
}
