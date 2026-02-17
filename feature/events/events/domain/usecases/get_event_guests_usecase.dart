import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventGuestsUseCaseProvider = Provider((ref) {
  return GetEventGuestsUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class GetEventGuestsUseCase {
  final EventsRepository _eventsRepository;

  GetEventGuestsUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<GuestResponseModel> call(
      String eventId, QueryParams filter) {
    return _eventsRepository.getEventGuests(eventId, filter);
  }
}
