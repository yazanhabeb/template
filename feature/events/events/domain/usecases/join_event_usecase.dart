import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final joinEventUseCaseProvider = Provider((ref) {
  return JoinEventUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class JoinEventUseCase {
  final EventsRepository _eventsRepository;

  JoinEventUseCase({required EventsRepository eventsRepository})
      : _eventsRepository = eventsRepository;

  DataResponse<EventDatum> call(Map<String, dynamic> params) {
    return _eventsRepository.joinEvent(params);
  }
}
