import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/auth/domain/usecases/login_case.dart';
import 'package:app_name/feature/auth/domain/usecases/logout_case.dart';
import 'package:app_name/feature/auth/data/repositories/auth_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final logoutProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<NoResponse>>(
        (ref) {
  return _Notifier(DataStateModel.setDefultValue(defultValue: NoResponse()),
      logoutUseCase:
          LogoutUseCase(authRepository: ref.read(authRepositoryProvider)));
});

class _Notifier extends StateNotifier<DataStateModel<NoResponse>> {
  final LogoutUseCase logoutUseCase;
  _Notifier(super.state, {required this.logoutUseCase});

  Future<void> submit() async {
    await state.eventFunction(
      futureFunction: () => logoutUseCase(null),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
