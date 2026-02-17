import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/subscription_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:app_name/feature/events/events/data/repositories/events_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventSubscriptionUseCaseProvider =
    Provider<GetEventSubscriptionUseCase>((ref) {
  return GetEventSubscriptionUseCase(
    repository: ref.read(eventsRepositoryProvider),
  );
});

class GetEventSubscriptionUseCase {
  final EventsRepository _repository;

  GetEventSubscriptionUseCase({required EventsRepository repository})
      : _repository = repository;

  DataResponse<SubscriptionResponseModel> call(String eventId) {
    return _repository.getEventSubscription(eventId);
  }
}
