import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/create_event/data/models/create_event_param_model.dart';
import 'package:app_name/feature/events/events/data/datasources/remote_events_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final updateEventProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<EventDatum>>(
        (ref) {
  return _Notifier(
      DataStateModel.setDefultValue(defultValue: EventDatum()),
      dataSource: ref.read(remoteEventsDataSourceProvider));
});

class _Notifier extends StateNotifier<DataStateModel<EventDatum>> {
  final RemoteEventsDataSource dataSource;

  _Notifier(super.state, {required this.dataSource});

  Future<void> updateEvent({required String eventId, required CreateEventParamModel params}) async {
    await state.eventFunction(
      futureFunction: () => dataSource.updateEvent(eventId, params),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
