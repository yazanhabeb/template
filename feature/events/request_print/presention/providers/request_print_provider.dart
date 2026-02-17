import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/request_print_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RequestPrintState {
  final String eventId;
  final List<String> selectedMediaIds;
  final bool isAllPhotos;
  final DataStateModel<dynamic> submitStatus;

  RequestPrintState({
    required this.eventId,
    this.selectedMediaIds = const [],
    this.isAllPhotos = false,
    required this.submitStatus,
  });

  RequestPrintState copyWith({
    String? eventId,
    List<String>? selectedMediaIds,
    bool? isAllPhotos,
    DataStateModel<dynamic>? submitStatus,
  }) {
    return RequestPrintState(
      eventId: eventId ?? this.eventId,
      selectedMediaIds: selectedMediaIds ?? this.selectedMediaIds,
      isAllPhotos: isAllPhotos ?? this.isAllPhotos,
      submitStatus: submitStatus ?? this.submitStatus,
    );
  }
}

final requestPrintProvider =
    StateNotifierProvider.autoDispose.family<RequestPrintNotifier, RequestPrintState, String>(
        (ref, eventId) {
  return RequestPrintNotifier(
    ref: ref,
    useCase: ref.read(requestPrintUseCaseProvider),
    eventId: eventId,
  );
});

class RequestPrintNotifier extends StateNotifier<RequestPrintState> {
  final Ref ref;
  final RequestPrintUseCase useCase;

  RequestPrintNotifier({
    required this.ref,
    required this.useCase,
    required String eventId,
  }) : super(RequestPrintState(
          eventId: eventId,
          submitStatus: const DataStateModel.setDefultValue(defultValue: null),
        ));

  void toggleMediaSelection(String mediaId) {
    final currentSelection = [...state.selectedMediaIds];
    if (currentSelection.contains(mediaId)) {
      currentSelection.remove(mediaId);
    } else {
      currentSelection.add(mediaId);
    }
    state =
        state.copyWith(selectedMediaIds: currentSelection, isAllPhotos: false);
  }

  void toggleAllPhotos(bool value) {
    state = state.copyWith(
        isAllPhotos: value, selectedMediaIds: value ? [] : state.selectedMediaIds);
  }

  Future<void> submit({required void Function() onSuccess}) async {
    final body = {
      "eventId": state.eventId,
      "selectedMediaIds": state.selectedMediaIds,
      "isAllPhotos": state.isAllPhotos,
    };

    await state.submitStatus.eventFunction(
      futureFunction: () => useCase(body),
      copyWithFuncion: (submitStatus) =>
          state = state.copyWith(submitStatus: submitStatus),
      getData: (data) => data,
      onSuccess: (data) => onSuccess(),
    );
  }
}
