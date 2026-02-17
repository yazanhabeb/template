import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/chat/data/datasources/remote_chat_data_source.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart';
import 'package:app_name/feature/chat/domain/repositorise/chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final chatRepositoryProvider = Provider<ChatRepository>((ref) {
  return ChatRepositoryImpl(
    remoteDataSource: ref.read(remoteChatDataSourceProvider),
  );
});

class ChatRepositoryImpl implements ChatRepository {
  final RemoteChatDataSource _remoteDataSource;

  ChatRepositoryImpl({required RemoteChatDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<MessagesResponseModel> getEventMessages(String eventId, QueryParams queryParameters) async {
    return _remoteDataSource.getEventMessages(eventId, queryParameters);
  }
}
