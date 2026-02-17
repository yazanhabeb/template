import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:app_name/feature/notification/data/repositories/notification_repository_impl.dart';
import 'package:app_name/feature/notification/domain/repositories/notification_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getNotificationsUseCaseProvider = Provider<GetNotificationsUseCase>((ref) {
  return GetNotificationsUseCase(
    repository: ref.read(notificationRepositoryProvider),
  );
});

class GetNotificationsUseCase {
  final NotificationRepository _repository;

  GetNotificationsUseCase({required NotificationRepository repository}) : _repository = repository;

  DataResponse<NotificationResponseModel> call(QueryParams queryParameters) async {
    return _repository.getNotifications(queryParameters);
  }
}
