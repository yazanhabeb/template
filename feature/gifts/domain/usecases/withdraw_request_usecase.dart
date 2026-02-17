import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/gifts/data/repositories/gifts_repository_impl.dart';
import 'package:app_name/feature/gifts/domain/repositories/gifts_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final withdrawRequestUseCaseProvider = Provider<WithdrawRequestUseCase>((ref) {
  return WithdrawRequestUseCase(
    repository: ref.read(giftsRepositoryProvider), 
  );
});

class WithdrawRequestUseCase {
  final GiftsRepository _repository;

  WithdrawRequestUseCase({required GiftsRepository repository})
      : _repository = repository;

  DataResponse call(BodyMap body) async {
    return _repository.withdrawRequest(body);
  }
}
