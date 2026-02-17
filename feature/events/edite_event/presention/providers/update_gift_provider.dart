import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/send_gift_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final addGiftProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<GiftItem>>(
        (ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: const GiftItem()),
    sendGiftUseCase: SendGiftUseCase(
      eventsRepository: ref.read(eventsRepositoryProvider),
    ),
  );
});

class _Notifier extends StateNotifier<DataStateModel<GiftItem>> {
  final SendGiftUseCase sendGiftUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.sendGiftUseCase});

  Future<void> submit({
    required String eventId,
    required double amount,
    required String message,
  }) async {
    final body = <String, dynamic>{
      "eventId": eventId,
      "amount": amount,
      "message": message,
      "returnUrl": "https://thikra.heliumcloud.co/gift/success",
      "cancelUrl": "https://thikra.heliumcloud.co/gift/cancel"
    };

    await state.eventFunction(
      futureFunction: () => sendGiftUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
