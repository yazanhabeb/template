import 'package:app_name/feature/auth/data/models/auth_response_model.dart';
import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final loginProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<AuthResponseModel>>(
        (ref) {
  return _Notifier(DataStateModel.setDefultValue(defultValue: AuthResponseModel()),
      loginUseCase:
          LoginUseCase(authRepository: ref.read(authRepositoryProvider)));
});

class _Notifier extends StateNotifier<DataStateModel<AuthResponseModel>> {
  final LoginUseCase loginUseCase;
  _Notifier(super.state, {required this.loginUseCase});

  Future<void> submit({required String identifier }) async {
    await state.eventFunction(
      futureFunction: () => loginUseCase({
        'identifier': identifier,
       }),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
