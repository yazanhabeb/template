import 'package:app_name/core/data_state_model.dart';
 import 'package:app_name/feature/profile/edit_profile/data/models/upload_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/data/repositories/profile_repository_impl.dart';
import 'package:app_name/feature/profile/edit_profile/domain/usecases/upload_file_use_case.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final fileUploadProvider = StateNotifierProvider.family.autoDispose<
    _FileUploadNotifier,
    DataStateModel<List<UploadResponseModel>>,
    String>((ref, id) {
  return _FileUploadNotifier(
    id,
    ref,
    DataStateModel.setDefultValue(defultValue: []),
    uploadFileUseCase: UploadFileUseCase(
      profileRepository: ref.read(profileRepositoryProvider),
    ),
  );
});

class _FileUploadNotifier
    extends StateNotifier<DataStateModel<List<UploadResponseModel>>> {
  final UploadFileUseCase uploadFileUseCase;
  List<UploadResponseModel> get uploadedResponses => state.data;
  List<String> get uploadedIds => state.data
      .map((e) => e.data?.id ?? '')
      .where((id) => id.isNotEmpty)
      .toList();
  String keyId;
  _FileUploadNotifier(this.keyId, this.ref, super.state,
      {required this.uploadFileUseCase});
  late Ref ref;

  Future<void> uploadFile(String filePath) async {
    state = state.copyWith(status: ProviderStatus.loading);
    final result = await uploadFileUseCase(filePath);
    result.fold(
      (l) => state = state.setFaild(errorMessage: l.message),
      (r) {
        if (r.data != null) {
          final newList = [...state.data, r.data!];
          state = state.setSuccess(data: newList);
        } else {
          state = state.setFaild(errorMessage: 'Upload failed');
        }
      },
    );
  }

  void removeFile(String fileId) {
 
    state = state.copyWith(
        data: [...state.data..removeWhere((e) => e.data?.id == fileId)]);
  }

  void resetState() {
    state = DataStateModel.setDefultValue(defultValue: []);
  }
}
