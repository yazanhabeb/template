import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventDetailsUseCaseProvider = Provider((ref) {
  return GetEventDetailsUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class GetEventDetailsUseCase {
  final EventsRepository _eventsRepository;

  GetEventDetailsUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<EventDatum> call(String eventId, QueryParams params) {
    return _eventsRepository.getEvent(eventId, params);
  }
}
