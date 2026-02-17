import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart';

abstract class ChatRepository {
  DataResponse<MessagesResponseModel> getEventMessages(String eventId, QueryParams queryParameters);
}
