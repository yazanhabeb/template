import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/payment_session_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final createPaymentSessionUseCaseProvider =
    Provider<CreatePaymentSessionUseCase>((ref) {
  return CreatePaymentSessionUseCase(
    repository: ref.read(eventsRepositoryProvider),
  );
});

class CreatePaymentSessionUseCase {
  final EventsRepository _repository;

  CreatePaymentSessionUseCase({required EventsRepository repository})
      : _repository = repository;

  DataResponse<PaymentSessionModel> call(Map<String, dynamic> params) {
    return _repository.createPaymentSession(params);
  }
}
