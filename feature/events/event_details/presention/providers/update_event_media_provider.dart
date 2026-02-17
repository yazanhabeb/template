import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/usecases/update_event_media_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateEventMediaProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<dynamic>>((ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: null),
    updateEventMediaUseCase: UpdateEventMediaUseCase(
      eventsRepository: ref.read(eventsRepositoryProvider),
    ),
  );
});

class _Notifier extends StateNotifier<DataStateModel<dynamic>> {
  final UpdateEventMediaUseCase updateEventMediaUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.updateEventMediaUseCase});

  Future<void> submit({
    required String eventId,
    required List<Map<String, dynamic>> addedMedias,
    required List<String> removedMedias,
  }) async {
    final body = <String, dynamic>{
      "eventId": eventId,
      "addedMedias": addedMedias,
      "removedMedias": removedMedias,
    };

    await state.eventFunction(
      futureFunction: () => updateEventMediaUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}

/*


{"success":true,"code":200,"message":"Success","meta":{"total":1,"page":1,"size":1},"data":{"addedMedias":[{"id":"c357bddf-6408-4a91-a78e-1067395967cd","mediaId":"d1fd5cc7-026a-4372-81aa-0b04c0fb928e","type":"photo","durationSeconds":0,"message":null,"createdAt":"2026-01-09T14:01:33.182Z","updatedAt":"2026-01-09T14:01:33.182Z"}],"removedMediaIds":[],"totalMediaCount":1},"errors":null}

*/