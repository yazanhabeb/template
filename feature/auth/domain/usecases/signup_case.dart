import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
  import 'package:dio/dio.dart';

class SignupUseCase
    extends UseCase<BaseResponseModel<AuthResponseModel>, Map<String, dynamic>> {
  final AuthRepository _authRepository;

  SignupUseCase({required AuthRepository authRepository})
      : _authRepository = authRepository;

  @override
  DataResponse<AuthResponseModel> call(Map<String, dynamic> params) async {
    // Convert map to FormData for multipart request if needed
    final formData = FormData.fromMap(params);
    return await _authRepository.register(formData);
  }
}
