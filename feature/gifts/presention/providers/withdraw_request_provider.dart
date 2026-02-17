import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/domain/usecases/withdraw_request_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final withdrawRequestProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<bool>>((ref) {
  return _Notifier(
    ref,
    const DataStateModel.setDefultValue(defultValue: false),
    withdrawRequestUseCase: ref.read(withdrawRequestUseCaseProvider),
  );
});

class _Notifier extends StateNotifier<DataStateModel<bool>> {
  final WithdrawRequestUseCase withdrawRequestUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.withdrawRequestUseCase});

  Future<void> submit({
    required String clientNotes,
  }) async {
    final body = <String, dynamic>{
      "clientNotes": clientNotes,
    };

    await state.eventFunction(
      futureFunction: () => withdrawRequestUseCase(BodyMap.from(body)),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => true,
    );
  }
}
