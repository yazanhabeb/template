import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventMediaUseCaseProvider = Provider((ref) {
  return GetEventMediaUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class GetEventMediaUseCase {
  final EventsRepository _eventsRepository;

  GetEventMediaUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<MediaResponseModel> call(
      String eventId, QueryParams filter) {
    return _eventsRepository.getEventMedia(eventId, filter);
  }
}
