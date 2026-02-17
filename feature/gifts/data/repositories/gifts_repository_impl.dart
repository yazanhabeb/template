import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/datasources/remote_gifts_data_source.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';
import 'package:app_name/feature/gifts/domain/repositories/gifts_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final giftsRepositoryProvider = Provider<GiftsRepository>((ref) {
  return GiftsRepositoryImpl(
    remoteDataSource: ref.read(remoteGiftsDataSourceProvider),
  );
});

class GiftsRepositoryImpl implements GiftsRepository {
  final RemoteGiftsDataSource _remoteDataSource;

  GiftsRepositoryImpl({required RemoteGiftsDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<GiftsResponseModel> getGiftsList(QueryParams queryParameters) async {
    return _remoteDataSource.getGiftsList(queryParameters);
  }

  @override
  DataResponse withdrawRequest(BodyMap body) async {
    return _remoteDataSource.withdrawRequest(body);
  }
}
