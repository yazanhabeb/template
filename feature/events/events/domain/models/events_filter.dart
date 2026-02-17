import 'package:freezed_annotation/freezed_annotation.dart';

part 'events_filter.freezed.dart';
part 'events_filter.g.dart';

@freezed
abstract class EventsFilter with _$EventsFilter {
  const factory EventsFilter({
    @Default('1') String page,
    @Default('10') String size,
    String? status,
    String? search,
      @Default('true')   String  withTotals,

    String? startDateFrom,
    String? startDateTo,
  }) = _EventsFilter;

  factory EventsFilter.fromJson(Map<String, dynamic> json) =>
      _$EventsFilterFromJson(json);
}
