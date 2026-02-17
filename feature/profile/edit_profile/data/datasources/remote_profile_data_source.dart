import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/data/models/upload_response_model.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final remoteProfileDataSourceProvider =
    Provider<RemoteProfileDataSource>((ref) {
  return RemoteProfileDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteProfileDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteProfileDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  DataResponse<AuthResponseModel> updateProfile(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.updateProfile(),
        data: body,
      ),
      jsonConvert: authResponseModelFromJson,
    );
  }

  DataResponse<UploadResponseModel> uploadFile(String filePath) async {
    final formData = FormData.fromMap({
      'file': await MultipartFile.fromFile(
        filePath,
        filename: filePath.split('/').last,
      ),
    });

    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.uploadMedia(),
        data: formData,
      ),
      jsonConvert: uploadResponseModelFromJson,
    );
  }
}
