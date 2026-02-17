import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final remoteNotificationDataSourceProvider = Provider<RemoteNotificationDataSource>((ref) {
  return RemoteNotificationDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteNotificationDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteNotificationDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  DataResponse<NotificationResponseModel> getNotifications(QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getNotifications(queryParameters),
      ),
      jsonConvert: (json) => NotificationResponseModel.fromJson(json),
    );
  }
}
