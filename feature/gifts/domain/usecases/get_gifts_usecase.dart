import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/models/gifts_response_model.dart';
import 'package:app_name/feature/gifts/data/repositories/gifts_repository_impl.dart';
import 'package:app_name/feature/gifts/domain/repositories/gifts_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final getGiftsUseCaseProvider = Provider<GetGiftsUseCase>((ref) {
  return GetGiftsUseCase(
    repository: ref.read(giftsRepositoryProvider), 
  );
});

class GetGiftsUseCase {
  final GiftsRepository _repository;

  GetGiftsUseCase({required GiftsRepository repository})
      : _repository = repository;

  DataResponse<GiftsResponseModel> call(QueryParams queryParameters) async {
    return _repository.getGiftsList(queryParameters);
  }
}
