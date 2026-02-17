import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';

class UpdateEventMediaUseCase {
  final EventsRepository eventsRepository;

  UpdateEventMediaUseCase({required this.eventsRepository});

  DataResponse<dynamic> call(Map<String, dynamic> params) {
    return eventsRepository.updateEventMedia(params);
  }
}
