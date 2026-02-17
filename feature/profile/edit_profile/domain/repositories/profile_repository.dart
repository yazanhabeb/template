import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/data/models/upload_response_model.dart';

abstract class ProfileRepository {
  DataResponse<AuthResponseModel> updateProfile(BodyMap body);
  DataResponse<UploadResponseModel> uploadFile(String filePath);
}