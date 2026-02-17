import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/events_filter.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventsUseCaseProvider = Provider((ref) {
  return GetEventsUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});


 
class GetEventsUseCase {
  final EventsRepository _eventsRepository;

  GetEventsUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<EventResponseModel> call(QueryParams filter) {
    return _eventsRepository.getEvents(filter);
  }
}
