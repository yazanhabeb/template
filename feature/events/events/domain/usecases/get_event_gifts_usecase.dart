import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventGiftsUseCaseProvider = Provider((ref) {
  return GetEventGiftsUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class GetEventGiftsUseCase {
  final EventsRepository _eventsRepository;

  GetEventGiftsUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<GiftResponseModel> call(
      String eventId, QueryParams filter) {
    return _eventsRepository.getEventGifts(eventId, filter);
  }
}
