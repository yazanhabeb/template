import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/domain/repositories/profile_repository.dart';

class UpdateProfileUseCase
    implements UseCase<BaseResponseModel<AuthResponseModel>, BodyMap> {
  final ProfileRepository profileRepository;

  UpdateProfileUseCase({required this.profileRepository});

  @override
  DataResponse<AuthResponseModel> call(BodyMap params) async {
    return profileRepository.updateProfile(params);
  }
}