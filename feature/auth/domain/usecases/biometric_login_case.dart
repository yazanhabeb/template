import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/biometric_login_options_model.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/core/use_case.dart';

class BiometricLoginOptionsUseCase
    implements UseCase<BaseResponseModel<BiometricLoginOptionsResponse>, BodyMap> {
  final AuthRepository authRepository;

  BiometricLoginOptionsUseCase({required this.authRepository});

  @override
  DataResponse<BiometricLoginOptionsResponse> call(BodyMap params) async {
    return authRepository.getBiometricLoginOptions(params);
  }
}
