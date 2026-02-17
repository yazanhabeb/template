import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:dio/dio.dart'; 
import 'package:flutter_riverpod/flutter_riverpod.dart';

// -------------------------------------------------------------
// 1. تعريف المزود (Provider)
// -------------------------------------------------------------

final remoteFaqsDataSourceProvider =
    Provider<RemoteFaqsDataSource>((ref) {
  return RemoteFaqsDataSource(apiClient: ref.read(apiClientProvider));
});

// -------------------------------------------------------------
// 2.    (DataSource Class)
// -------------------------------------------------------------

class RemoteFaqsDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteFaqsDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  DataResponse<FaqsResponseModel> getFaqsList(
      QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getFaqs(queryParameters),
                   

      ),
     jsonConvert: (json) => FaqsResponseModel.fromJson(json),
    );
  }
}