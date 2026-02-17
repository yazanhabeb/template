import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/auth/domain/usecases/signup_case.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final signupProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<AuthResponseModel>>(
        (ref) {
  return _Notifier(DataStateModel.setDefultValue(defultValue: AuthResponseModel()),
      signupUseCase:
          SignupUseCase(authRepository: ref.read(authRepositoryProvider)));
});

class _Notifier extends StateNotifier<DataStateModel<AuthResponseModel>> {
  final SignupUseCase signupUseCase;
  _Notifier(super.state, {required this.signupUseCase});

  Future<void> submit({
    required String firstName,
    required String lastName,
    required String email,
    required String password,
    required String confirmPassword,
    required String phone,
  }) async {
    await state.eventFunction(
      futureFunction: () => signupUseCase({
        'first_name': firstName,
        'last_name': lastName,
        'email': email,
        'password': password,
        'password_confirmation': confirmPassword,
        'phone': phone,
      }),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
