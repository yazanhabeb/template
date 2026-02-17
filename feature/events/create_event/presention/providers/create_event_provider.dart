import 'package:app_name/core/data_state_model.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/create_event/data/models/create_event_param_model.dart';
import 'package:app_name/feature/events/events/data/datasources/remote_events_data_source.dart';
import 'package:app_name/feature/events/events/domain/usecases/create_payment_session_usecase.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_subscription_usecase.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final createEventProvider =
    StateNotifierProvider.autoDispose<_Notifier, DataStateModel<String>>((ref) {
  return _Notifier(ref, DataStateModel.setDefultValue(defultValue: ''),
      dataSource: ref.read(remoteEventsDataSourceProvider));
});

class _Notifier extends StateNotifier<DataStateModel<String>> {
  final RemoteEventsDataSource dataSource;

  _Notifier(this.ref, super.state, {required this.dataSource});
  late Ref ref;
  Future<void> createEvent({required CreateEventParamModel params}) async {
    //  try {
    state = state.setLoading();
    var step1 = await dataSource.createEvent(params);

    await step1.fold((l) => throw l, (event) async {
      final getEventSubscriptionUseCase =
          ref.read(getEventSubscriptionUseCaseProvider);
      if (event.data == null) {
        return;
      }
      final step2 = await getEventSubscriptionUseCase(event.data!.id!);
      await step2.fold((l) => throw l, (subscription) async {
        final body = <String, dynamic>{
          "subscriptionId": subscription.data!.data!.firstOrNull!.id,
          "returnUrl": "https://thikra-ui.heliumcloud.co/payment/success",
          "cancelUrl": "https://thikra-ui.heliumcloud.co/payment/cancel",
        };

        var step3 = await ref.read(createPaymentSessionUseCaseProvider)(body);
        await step3.fold((l) => throw l, (r) async {
          state = state.setSuccess(data: r.data!.paymentUrl!);
        });
      });
    });
    // } catch (e) {
    // state = state.setFaild(errorMessage: e.toString());
    // }
  }
}
