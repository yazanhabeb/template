import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';

abstract class NotificationRepository {
  DataResponse<NotificationResponseModel> getNotifications(QueryParams queryParameters);
}
