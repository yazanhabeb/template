import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/profile/select_intereted/data/models/response_model.dart';
import 'package:app_name/feature/profile/select_intereted/domain/usecases/save_interests_usecase.dart';
import 'package:app_name/feature/profile/select_intereted/data/repositories/interests_repository_impl.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// بروفايدر لتخزين الـ IDs المختارة مؤقتاً في الواجهة
final selectedInterestIdsProvider = StateProvider.autoDispose<List<String>>((ref) => []);

// البروفايدر الرئيسي لإرسال البيانات (بنفس بنية loginProvider)
final saveInterestsProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<InterestsResponseModel>>(
        (ref) {
  return _Notifier(
    DataStateModel.setDefultValue(defultValue: const InterestsResponseModel()),
    saveInterestsUseCase: SaveInterestsUseCase(
      repository: ref.read(interestsRepositoryProvider),
    ),
  );
});

class _Notifier extends StateNotifier<DataStateModel<InterestsResponseModel>> {
  final SaveInterestsUseCase saveInterestsUseCase;
  _Notifier(super.state, {required this.saveInterestsUseCase});

  Future<void> submit(List<String> ids) async {
    await state.eventFunction(
      futureFunction: () => saveInterestsUseCase({
        "interestIds": ids, // الشكل المطلوب: { "interestIds": ["uuid1", ...] }
      }),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}