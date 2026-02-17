import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/chat/data/models/messages_response_model.dart';
import 'package:app_name/feature/chat/data/repositories/chat_repository_impl.dart';
import 'package:app_name/feature/chat/domain/repositorise/chat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getEventMessagesUseCaseProvider = Provider<GetEventMessagesUseCase>((ref) {
  return GetEventMessagesUseCase(
    repository: ref.read(chatRepositoryProvider),
  );
});

class GetEventMessagesUseCase {
  final ChatRepository _repository;

  GetEventMessagesUseCase({required ChatRepository repository})
      : _repository = repository;

  DataResponse<MessagesResponseModel> call(String eventId, QueryParams queryParameters) async {
    return _repository.getEventMessages(eventId, queryParameters);
  }
}
