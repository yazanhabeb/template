import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/profile/edit_profile/data/models/upload_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/domain/repositories/profile_repository.dart';

class UploadFileUseCase
    implements UseCase<BaseResponseModel<UploadResponseModel>, String> {
  final ProfileRepository profileRepository;

  UploadFileUseCase({required this.profileRepository});

  @override
  DataResponse<UploadResponseModel> call(String filePath) async {
    return profileRepository.uploadFile(filePath);
  }
}
