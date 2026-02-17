import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final requestPrintUseCaseProvider = Provider((ref) {
  return RequestPrintUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class RequestPrintUseCase {
  final EventsRepository eventsRepository;

  RequestPrintUseCase({required this.eventsRepository});

  DataResponse<dynamic> call(Map<String, dynamic> params) {
    return eventsRepository.eventMediaPrintRequest(params);
  }
}
