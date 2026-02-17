import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/domain/repositories/auth_repository.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';

class LogoutUseCase implements 
UseCase<BaseResponseModel<NoResponse>, void> {
  final AuthRepository authRepository;

  LogoutUseCase({required this.authRepository});

  @override
  DataResponse<NoResponse> call(void params) async {
    return authRepository.logout();
  }
}

 
