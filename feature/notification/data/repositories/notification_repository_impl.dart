import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/datasources/remote_notification_data_source.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:app_name/feature/notification/domain/repositories/notification_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepositoryImpl(
    remoteDataSource: ref.read(remoteNotificationDataSourceProvider),
  );
});

class NotificationRepositoryImpl implements NotificationRepository {
  final RemoteNotificationDataSource _remoteDataSource;

  NotificationRepositoryImpl({required RemoteNotificationDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<NotificationResponseModel> getNotifications(QueryParams queryParameters) async {
    return _remoteDataSource.getNotifications(queryParameters);
  }
}
