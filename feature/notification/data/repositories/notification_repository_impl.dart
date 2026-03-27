import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/datasources/remote_notification_data_source.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
 
final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(
    remoteDataSource: ref.read(remoteNotificationDataSourceProvider),
  );
});

class NotificationRepository {
  final RemoteNotificationDataSource _remoteDataSource;

  NotificationRepository(
      {required RemoteNotificationDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  DataResponse<NotificationResponseModel> getNotifications(
      GeneralRequestModel? queryParameters) async {
    var result = await _remoteDataSource.getNotifications(queryParameters);
    result.fold(
      (l) {},
      (r) {},
    );
    return result;
  }
}
