import 'package:app_name/core/network/typedef.dart';

import 'package:app_name/feature/info/data/datasources/remote_faqs_data_source.dart';
import 'package:app_name/feature/info/data/models/faqs_response_model.dart';
import 'package:app_name/feature/info/domain/repositories/faqs_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// -------------------------------------------------------------
// -------------------------------------------------------------

final faqsRepositoryProvider = Provider<FaqsRepository>((ref) {
  return FaqsRepositoryImpl(
    remoteDataSource: ref.read(remoteFaqsDataSourceProvider),
  );
});

// -------------------------------------------------------------
// -------------------------------------------------------------

class FaqsRepositoryImpl implements FaqsRepository {
  final RemoteFaqsDataSource _remoteDataSource;

  FaqsRepositoryImpl({required RemoteFaqsDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  // -------------------------------------------------------------
  // -------------------------------------------------------------
  @override
  DataResponse<FaqsResponseModel> getFaqsList(QueryParams queryParameters) async {
    
    return _remoteDataSource.getFaqsList(  queryParameters);
  }
}