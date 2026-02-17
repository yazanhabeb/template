import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/join_event_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final joinEventProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<EventDatum>>((ref) {
  return _Notifier(
    ref,
    const DataStateModel.setDefultValue(defultValue: EventDatum()),
    joinEventUseCase: ref.read(joinEventUseCaseProvider),
  );
});

class _Notifier extends StateNotifier<DataStateModel<EventDatum>> {
  final JoinEventUseCase joinEventUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.joinEventUseCase});

  Future<void> submit({
    required String eventId,
    String? name,
  }) async {
    final body = <String, dynamic>{
      "eventId": eventId,
      "name": name ?? "",
    };

    await state.eventFunction(
      futureFunction: () => joinEventUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
