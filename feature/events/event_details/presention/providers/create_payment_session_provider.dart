import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/models/payment_session_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/create_payment_session_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final createPaymentSessionProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<String?>>((ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: null),
    createPaymentSessionUseCase: ref.read(createPaymentSessionUseCaseProvider),
  );
});

class _Notifier extends StateNotifier<DataStateModel<String?>> {
  final CreatePaymentSessionUseCase createPaymentSessionUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.createPaymentSessionUseCase});

  Future<void> submit({
    required String subscriptionId,
    required String returnUrl,
    required String cancelUrl,
  }) async {
    final body = <String, dynamic>{
      "subscriptionId": subscriptionId,
      "returnUrl": returnUrl,
      "cancelUrl": cancelUrl,
    };

    await state.eventFunction(
      futureFunction: () => createPaymentSessionUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data.paymentUrl,
    );
  }
}
