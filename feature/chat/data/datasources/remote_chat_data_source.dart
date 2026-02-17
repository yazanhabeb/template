import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final remoteChatDataSourceProvider = Provider<RemoteChatDataSource>((ref) {
  return RemoteChatDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteChatDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteChatDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  DataResponse<MessagesResponseModel> getEventMessages(String eventId, QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getEventMessages(eventId, queryParameters),
      ), // 
      jsonConvert: (json) => MessagesResponseModel.fromJson(json),
    );
  }
}
