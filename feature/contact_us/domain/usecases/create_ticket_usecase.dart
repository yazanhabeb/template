import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/contact_us/data/models/ticket_response_model.dart';
import 'package:app_name/feature/contact_us/data/repositories/ticket_repository_impl.dart';
import 'package:app_name/feature/contact_us/domain/repositories/ticket_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final createTicketUseCaseProvider = Provider<CreateTicketUseCase>((ref) {
  return CreateTicketUseCase(
    repository: ref.read(ticketRepositoryProvider),
  );
});

typedef Params = Map<String, dynamic>;

class CreateTicketUseCase {
  final TicketRepository _repository;

  CreateTicketUseCase({required TicketRepository repository})
      : _repository = repository;

  DataResponse<TicketResponseModel> call(Params params) async {
    if (!params.containsKey('title') || !params.containsKey('description')) {}

    return _repository.createTicket(params);
  }
}
