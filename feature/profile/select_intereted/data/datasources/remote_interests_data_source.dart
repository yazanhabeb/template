import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
 import 'package:flutter_riverpod/flutter_riverpod.dart';

// 1. تعريف المزود (Provider) لتمكين الوصول للـ DataSource من أي مكان
final remoteInterestsDataSourceProvider = Provider<RemoteInterestsDataSource>((ref) {
  return RemoteInterestsDataSource(apiClient: ref.read(apiClientProvider));
});

// 2. كلاس مصدر البيانات
class RemoteInterestsDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteInterestsDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  // دالة جلب البيانات من السيرفر
  DataResponse<InterestsResponseModel> getInterestsList(QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getInterests(queryParameters), 
      ),
      jsonConvert: (json) => InterestsResponseModel.fromJson(json),
    );
  }
  DataResponse<InterestsResponseModel> saveInterests(Map<String, dynamic> data) async {
  return wrapHandlingApi(
    tryCall: () => _apiClient.post(
      ApiVariables.saveInterests(), // تأكد من تعريفه في ApiVariables
      data: data,
    ),
    jsonConvert: (json) => InterestsResponseModel.fromJson(json),
  );
}
}