import 'package:app_name/core/network/typedef.dart';
import '../../data/models/response_model.dart';

abstract class InterestsRepository {
  // تعريف الدالة التي ستجلب الاهتمامات
  DataResponse<InterestsResponseModel> getInterestsList(QueryParams queryParameters);
  DataResponse<InterestsResponseModel> saveInterests(BodyMap parameters );
}