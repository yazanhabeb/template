import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';

abstract class GiftsRepository {
  DataResponse<GiftsResponseModel> getGiftsList(QueryParams queryParameters);
  DataResponse withdrawRequest(BodyMap body);
}
