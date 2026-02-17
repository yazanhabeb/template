import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/transaction/data/datasources/remote_transaction_data_source.dart';
import 'package:app_name/feature/transaction/data/models/transaction_response_model.dart';
import 'package:app_name/feature/transaction/domain/repositories/transaction_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) {
  return TransactionRepositoryImpl(
    remoteDataSource: ref.read(remoteTransactionDataSourceProvider),
  );
});

class TransactionRepositoryImpl implements TransactionRepository {
  final RemoteTransactionDataSource _remoteDataSource;

  TransactionRepositoryImpl({required RemoteTransactionDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<TransactionResponseModel> getTransactions(QueryParams queryParameters) async {
    return _remoteDataSource.getTransactions(queryParameters);
  }
}
