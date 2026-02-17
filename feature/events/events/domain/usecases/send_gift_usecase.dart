import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';

class SendGiftUseCase extends UseCase<BaseResponseModel<GiftItem>, Map<String, dynamic>> {
  final EventsRepository eventsRepository;

  SendGiftUseCase({required this.eventsRepository});

  @override
  DataResponse<GiftItem> call(Map<String, dynamic> params) {
    return eventsRepository.sendGift(params);
  }
}
