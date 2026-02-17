import 'package:app_name/core/utils/biometric_helper.dart';
import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/auth/domain/usecases/verify_otp_case.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final verifyOtpProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<AuthResponseModel>>((ref) {
  return _Notifier(
      DataStateModel.setDefultValue(defultValue: AuthResponseModel()),
      verifyOtpUseCase:
          VerifyOtpUseCase(authRepository: ref.read(authRepositoryProvider)));
});

class _Notifier extends StateNotifier<DataStateModel<AuthResponseModel>> {
  final VerifyOtpUseCase verifyOtpUseCase;
  _Notifier(super.state, {required this.verifyOtpUseCase});

  Future<void> submit({
    required String identifier,
    required String code,
  }) async {
    final deviceId = await BiometricHelper.getDeviceFingerprint();

    await state.eventFunction(
      futureFunction: () => verifyOtpUseCase({
        'identifier': identifier,
        'code': code,
        'deviceId': deviceId,
      }),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
