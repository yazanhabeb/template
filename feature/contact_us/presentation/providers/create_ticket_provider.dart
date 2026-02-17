import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/contact_us/data/models/ticket_response_model.dart';
import 'package:app_name/feature/contact_us/domain/usecases/create_ticket_usecase.dart';
import 'package:app_name/core/widgets/app_text_form_field.dart'; // الوصول لـ tEDCProvider
import 'package:app_name/feature/profile/edit_profile/presentation/providers/file_upload_provider.dart';
import 'package:app_name/resource/strings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final createTicketProvider = StateNotifierProvider.autoDispose<_Notifier,
    DataStateModel<TicketResponseModel>>((ref) {
  return _Notifier(
    ref,
    DataStateModel.setDefultValue(defultValue: TicketResponseModel()),
    createTicketUseCase: ref.read(createTicketUseCaseProvider),
  );
});

class _Notifier extends StateNotifier<DataStateModel<TicketResponseModel>> {
  final CreateTicketUseCase createTicketUseCase;
  final Ref ref;

  _Notifier(this.ref, super.state, {required this.createTicketUseCase});

  /// تعديل الدالة لاستقبال البيانات كبراميترات (أكثر نظافة وأماناً)
  Future<void> submit({
    required String subject,
    required String message,
    String? image, // نرسل رابط الصورة المرفوعة
  }) async {
    final List<String> uploadedIds = ref
        .read(fileUploadProvider(Strings.uploadercontactusfiles).notifier)
        .uploadedIds;
    final body = <String, dynamic>{
      'title': subject,
      'description': message,
      'type': '1',
      'media': uploadedIds,
    };

    await state.eventFunction(
      futureFunction: () => createTicketUseCase(body),
      copyWithFuncion: (newState) => state = newState,
      onSuccess: (data) {
        ref.read(tEDCProvider(Strings.subjectinput)).clear();
        ref.read(tEDCProvider(Strings.messageinput)).clear();
        ref
            .read(fileUploadProvider(Strings.uploadercontactusfiles).notifier)
            .resetState();
      },
      getData: (data) => data,
    );
  }

  void resetState() {
    state = DataStateModel.setDefultValue(defultValue: TicketResponseModel());
  }
}
