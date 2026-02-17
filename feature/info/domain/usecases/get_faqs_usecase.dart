import 'package:app_name/core/network/typedef.dart';
// 💡 استيراد الواجهة المجردة للمستودع
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:app_name/feature/info/data/repositories/faqs_repository_impl.dart';
import 'package:app_name/feature/info/domain/repositories/faqs_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// -------------------------------------------------------------
// 1.   (Provider)
// -------------------------------------------------------------

final getFaqsUseCaseProvider = Provider<GetFaqsUseCase>((ref) {
  return GetFaqsUseCase(
    repository: ref.read(faqsRepositoryProvider), 
  );
});

// -------------------------------------------------------------
// 2.    (Use Case Class)
// -------------------------------------------------------------

class GetFaqsUseCase {
  final FaqsRepository _repository;

  GetFaqsUseCase({required FaqsRepository repository})
      : _repository = repository;

 
  DataResponse<FaqsResponseModel> call(QueryParams queryParameters) async {
   
    
    return _repository.getFaqsList(queryParameters);
  }
}