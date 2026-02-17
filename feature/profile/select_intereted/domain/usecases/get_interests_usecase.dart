import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/data/repositories/interests_repository_impl.dart';
import 'package:app_name/feature/profile/select_intereted/domain/repositorise/interests_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// -------------------------------------------------------------
// 1. تعريف المزود (Provider) للـ Use Case
// -------------------------------------------------------------
final getInterestsUseCaseProvider = Provider<GetInterestsUseCase>((ref) {
  return GetInterestsUseCase(
    repository: ref.read(interestsRepositoryProvider), 
  );
});

// -------------------------------------------------------------
// 2. كلاس الـ Use Case
// -------------------------------------------------------------
class GetInterestsUseCase {
  final InterestsRepository _repository;

  GetInterestsUseCase({required InterestsRepository repository})
      : _repository = repository;

  // استدعاء المستودع لجلب البيانات
  DataResponse<InterestsResponseModel> call(QueryParams queryParameters) async {
    return _repository.getInterestsList(queryParameters);
  }
}