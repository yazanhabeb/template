import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/data/datasources/remote_profile_data_source.dart';
import 'package:app_name/feature/profile/edit_profile/data/models/upload_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/domain/repositories/profile_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepositoryImpl(
    remoteProfileDataSource: ref.read(remoteProfileDataSourceProvider),
  );
});

class ProfileRepositoryImpl extends ProfileRepository with HandlingException {
  final RemoteProfileDataSource _remoteProfileDataSource;

  ProfileRepositoryImpl({
    required RemoteProfileDataSource remoteProfileDataSource,
  }) : _remoteProfileDataSource = remoteProfileDataSource;

  @override
  DataResponse<AuthResponseModel> updateProfile(BodyMap body) {
    return checkNetwork(() async {
      var result = await _remoteProfileDataSource.updateProfile(body);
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
  DataResponse<UploadResponseModel> uploadFile(String filePath) {
    return checkNetwork(() => _remoteProfileDataSource.uploadFile(filePath));
  }
}