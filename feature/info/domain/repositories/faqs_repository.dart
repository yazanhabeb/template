import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';

abstract class FaqsRepository {
  
  DataResponse<FaqsResponseModel> getFaqsList(QueryParams queryParameters);
}