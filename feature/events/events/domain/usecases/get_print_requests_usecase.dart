import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getPrintRequestsUseCaseProvider = Provider((ref) {
  return GetPrintRequestsUseCase(
    eventsRepository: ref.read(eventsRepositoryProvider),
  );
});

class GetPrintRequestsUseCase {
  final EventsRepository eventsRepository;

  GetPrintRequestsUseCase({required this.eventsRepository});

  DataResponse<PrintRequestResponseModel> call(
      String eventId, QueryParams params) {
    return eventsRepository.getPrintRequests(eventId, params);
  }
}
