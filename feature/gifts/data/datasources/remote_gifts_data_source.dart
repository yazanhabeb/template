import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// -------------------------------------------------------------
// 1. تعريف المزود (Provider)
// -------------------------------------------------------------

final remoteGiftsDataSourceProvider =
    Provider<RemoteGiftsDataSource>((ref) {
  return RemoteGiftsDataSource(apiClient: ref.read(apiClientProvider));
});

// -------------------------------------------------------------
// 2.    (DataSource Class)
// -------------------------------------------------------------

class RemoteGiftsDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteGiftsDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  DataResponse<GiftsResponseModel> getGiftsList(
      QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getGifts(queryParameters),
      ),
      jsonConvert: (json) => GiftsResponseModel.fromJson(json),
    );
  }

  DataResponse withdrawRequest(BodyMap body) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.post(
        ApiVariables.withdrawRequest(),
        data: body,
      ),
      jsonConvert: (json) => json,
    );
  }
}
