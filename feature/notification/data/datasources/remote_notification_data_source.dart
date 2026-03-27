import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/errors/api_handler_mixin.dart';
 import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/notification/data/models/notification_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hooks_riverpod/legacy.dart';

final remoteNotificationDataSourceProvider =
    Provider<RemoteNotificationDataSource>((ref) {
  return RemoteNotificationDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteNotificationDataSource with ApiHandlerMixin {
  final ApiClient _apiClient;

  RemoteNotificationDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  DataResponse<NotificationResponseModel> getNotifications(
      GeneralRequestModel? queryParameters) {
    return wrapHandlingApi(
        tryCall: () => _apiClient.get(
              ApiVariables.biometricRegisterOptions(),
            ),
        jsonConvert: NotificationResponseModel.fromJson);
  }
}
