// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'events_filter.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_EventsFilter _$EventsFilterFromJson(Map<String, dynamic> json) =>
    _EventsFilter(
      page: json['page'] as String? ?? '1',
      size: json['size'] as String? ?? '10',
      status: json['status'] as String?,
      search: json['search'] as String?,
      withTotals: json['withTotals'] as String? ?? 'true',
      startDateFrom: json['startDateFrom'] as String?,
      startDateTo: json['startDateTo'] as String?,
    );

Map<String, dynamic> _$EventsFilterToJson(_EventsFilter instance) =>
    <String, dynamic>{
      'page': instance.page,
      'size': instance.size,
      'status': instance.status,
      'search': instance.search,
      'withTotals': instance.withTotals,
      'startDateFrom': instance.startDateFrom,
      'startDateTo': instance.startDateTo,
    };
