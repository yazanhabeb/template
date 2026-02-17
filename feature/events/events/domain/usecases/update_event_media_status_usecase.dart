import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/core/use_case.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';

class UpdateEventMediaStatusUseCase
    implements UseCase<BaseResponseModel<dynamic>, BodyMap> {
  final EventsRepository eventsRepository;

  UpdateEventMediaStatusUseCase({required this.eventsRepository});

  @override
  DataResponse<dynamic> call(BodyMap params) async {
    return eventsRepository.updateEventMediaStatus(params);
  }
}
