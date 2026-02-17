import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/domain/repositorise/interests_repository.dart';

class SaveInterestsUseCase {
  final InterestsRepository _repository;
  SaveInterestsUseCase({required InterestsRepository repository}) : _repository = repository;

  DataResponse<InterestsResponseModel> call(Map<String, dynamic> data) async {
    // سنفترض وجود دالة saveInterests في المستودع
    return _repository.saveInterests(data); 
  }
}