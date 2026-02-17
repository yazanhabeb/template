import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/biometric_register_options_model.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/core/use_case.dart';

class BiometricRegisterOptionsUseCase
    implements UseCase<BaseResponseModel<BiometricRegisterOptionsResponse>, BodyMap> {
  final AuthRepository authRepository;

  BiometricRegisterOptionsUseCase({required this.authRepository});

  @override
  DataResponse<BiometricRegisterOptionsResponse> call(BodyMap params) async {
    return authRepository.getBiometricRegisterOptions(params);
  }
}
