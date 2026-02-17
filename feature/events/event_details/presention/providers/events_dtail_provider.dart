import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/subscription_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_details_usecase.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_subscription_usecase.dart';
import 'package:app_name/resource/app_text_constant.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

enum TypesDtaileMediaEvents { approved, pending }

final eventFetchProvider =
    FutureProvider.family.autoDispose<EventDatum, String>((ref, eventId) async {
  final getEventDetailsUseCase = ref.read(getEventDetailsUseCaseProvider);
  final result = await getEventDetailsUseCase(eventId, {'withTotals': 'true'});
  return result.fold(
    (l) => throw Exception(l.message),
    (r) => r.data!,
  );
});

final getEventSubscriptionProvider =
    FutureProvider.family.autoDispose<SubscriptionDatum?, String>((ref, eventId) async {
  final getEventSubscriptionUseCase = ref.read(getEventSubscriptionUseCaseProvider);
  final result = await getEventSubscriptionUseCase(eventId);
  return result.fold(
    (l) => throw Exception(l.message),
    (r) => (r.data != null && r.data!.data!.isNotEmpty)
     ? r.data!.data!.first : null,
  );
});

final typesDtaileEventsProvider =
    StateProvider.autoDispose<TypesDtaileMediaEvents>(
  (ref) => TypesDtaileMediaEvents.approved,
);

class TabState {
  final int tabCounts;
  final List<String> titlsTab;
  TabState({
    required this.tabCounts,
    required this.titlsTab,
  });
  TabState copyWith(int? tabCounts, List<String>? titlsTab) {
    return TabState(
        tabCounts: tabCounts ?? this.tabCounts,
        titlsTab: titlsTab ?? this.titlsTab);
  }
}

class TabStateNotifer extends StateNotifier<TabState> {
  TabStateNotifer()
      : super(TabState(tabCounts: 3, titlsTab: [
          AppTextConstant.media,
          AppTextConstant.gifts,
          AppTextConstant.guestsList,
        ]));
  void addTab() {
    if (state.tabCounts < 4) {
      final newTabsCount = state.tabCounts + 1;
      final nwuTitls = [...state.titlsTab, AppTextConstant.printOrders];
      state = state.copyWith(newTabsCount, nwuTitls);
    }
  }

  void addRemoveTab(int index) {
    if (state.tabCounts > 3) {
      final newTabsCount = state.tabCounts - 1;
      final nwuTitls = state.titlsTab.sublist(0, index);
      state = state.copyWith(newTabsCount, nwuTitls);
    }
  }

  void resetTab(int index) {
    final newTabsCount = 3;
    final nwuTitls = [
      AppTextConstant.media,
      AppTextConstant.gifts,
      AppTextConstant.guestsList,
    ];
    state = TabState(tabCounts: newTabsCount, titlsTab: nwuTitls);
  }
}

final tabStateProvider =
    StateNotifierProvider<TabStateNotifer, TabState>(
  (ref) => TabStateNotifer(),
);
