import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final remoteTransactionDataSourceProvider = Provider<RemoteTransactionDataSource>((ref) {
  return RemoteTransactionDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteTransactionDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteTransactionDataSource({required ApiClient apiClient}) : _apiClient = apiClient;

  DataResponse<TransactionResponseModel> getTransactions(QueryParams queryParameters) async {
    return wrapHandlingApi(
      tryCall: () => _apiClient.get(
        ApiVariables.getPaymentList(queryParameters),
      ),
      jsonConvert: (json) => TransactionResponseModel.fromJson(json),
    );
  }
}
