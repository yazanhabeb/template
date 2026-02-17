import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/event_details/presention/providers/media_provider.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/usecases/update_event_media_status_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateMediaStatusProvider = StateNotifierProvider.autoDispose<
    _Notifier, DataStateModel<dynamic>>((ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: {}),
    updateEventMediaStatusUseCase: UpdateEventMediaStatusUseCase(
      eventsRepository: ref.read(eventsRepositoryProvider),
    ),
  );
});

class _Notifier extends StateNotifier<DataStateModel<dynamic>> {
  final UpdateEventMediaStatusUseCase updateEventMediaStatusUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.updateEventMediaStatusUseCase});

  Future<void> submit({
    required String eventMediaId,
    required String status,
    required String eventId,
  }) async {
    final body = <String, dynamic>{
      "eventMediaId": eventMediaId,
      "status": status,
    };

    await state.eventFunction(
      onSuccess: (value) {
        Future(
          () {
            // ignore: unused_result
            ref.refresh(mediaSectionProvider(eventId));
          },
        );
      },
      futureFunction: () => updateEventMediaStatusUseCase(BodyMap.from(body)),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
