import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:app_name/feature/transaction/domain/repositories/transaction_repository.dart';
import 'package:app_name/feature/transaction/data/repositories/transaction_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getTransactionsUseCaseProvider = Provider<GetTransactionsUseCase>((ref) {
  return GetTransactionsUseCase(
    repository: ref.read(transactionRepositoryProvider),
  );
});

class GetTransactionsUseCase {
  final TransactionRepository _repository;

  GetTransactionsUseCase({required TransactionRepository repository}) : _repository = repository;

  DataResponse<TransactionResponseModel> call(QueryParams queryParameters) async {
    return _repository.getTransactions(queryParameters);
  }
}
