import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/profile/select_intereted/data/datasources/remote_interests_data_source.dart';
 import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/domain/repositorise/interests_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// تعريف الـ Provider الخاص بالمستودع
final interestsRepositoryProvider = Provider<InterestsRepository>((ref) {
  return InterestsRepositoryImpl(
    remoteDataSource: ref.read(remoteInterestsDataSourceProvider),
  );
});

class InterestsRepositoryImpl implements InterestsRepository {
  final RemoteInterestsDataSource _remoteDataSource;

  InterestsRepositoryImpl({required RemoteInterestsDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<InterestsResponseModel> getInterestsList(QueryParams queryParameters) async {
    // استدعاء الدالة من الـ DataSource
    return _remoteDataSource.getInterestsList(queryParameters);
  }
  @override
DataResponse<InterestsResponseModel> saveInterests(BodyMap parameters) async {
  // نمرر البيانات للـ DataSource (يجب إضافة الدالة هناك أيضاً بنفس الطريقة)
  return _remoteDataSource.saveInterests(parameters);
}
}