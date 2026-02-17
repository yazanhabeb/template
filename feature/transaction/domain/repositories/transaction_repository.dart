import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';

abstract class TransactionRepository {
  DataResponse<TransactionResponseModel> getTransactions(QueryParams queryParameters);
}
