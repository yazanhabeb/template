import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/feature/profile/edit_profile/data/repositories/profile_repository_impl.dart';
import 'package:app_name/feature/profile/edit_profile/domain/usecases/update_profile_use_case.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/feature/profile/edit_profile/presentation/providers/user_storage_provider.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateProfileProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<AuthResponseModel>>((ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: AuthResponseModel()),
    updateProfileUseCase: UpdateProfileUseCase(
      profileRepository: ref.read(profileRepositoryProvider),
    ),
  );
});

class _Notifier extends StateNotifier<DataStateModel<AuthResponseModel>> {
  final UpdateProfileUseCase updateProfileUseCase;
  _Notifier(this.ref, super.state, {required this.updateProfileUseCase});
  late Ref ref;
  Future<void> submit({
    String? name,
    String? icon,
  }) async {
    final body = <String, dynamic>{
      "name": name,
    };

    try {
      body["icon"] = ref
          .read(fileUploadProvider(Strings.uploaderavatar))
          .data
          .firstOrNull
          ?.data
          ?.id;
      // ignore: empty_catches
    } catch (e) {}

    await state.eventFunction(
      onSuccess: (value) {
        Future(
          () {
            // ignore: unused_result
            ref.refresh(userStorageProvider);
          },
        );
      },
      futureFunction: () => updateProfileUseCase(BodyMap.from(body)),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
