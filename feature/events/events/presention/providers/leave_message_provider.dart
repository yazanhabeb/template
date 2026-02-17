import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/leave_message_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final leaveMessageProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<dynamic>>((ref) {
  return _Notifier(
    ref,
    const DataStateModel.setDefultValue(defultValue: null),
    leaveMessageUseCase: ref.read(leaveMessageUseCaseProvider),
  );
});

class _Notifier extends StateNotifier<DataStateModel<dynamic>> {
  final LeaveMessageUseCase leaveMessageUseCase;
  final Ref ref;
  _Notifier(this.ref, super.state, {required this.leaveMessageUseCase});

  Future<void> submit({
    required String eventId,
    required String message,
    required bool isAnonymous,
  }) async {
    final body = <String, dynamic>{
      "eventId": eventId,
      "message": message,
      "isAnonymous": isAnonymous,
    };

    await state.eventFunction(
      futureFunction: () => leaveMessageUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      getData: (data) => data,
    );
  }
}
