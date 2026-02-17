import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/create_event/data/models/price_package_model.dart';
import 'package:app_name/feature/events/events/data/datasources/remote_events_data_source.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final pricePackagesFilterProvider = StateProvider<QueryParams>((ref) {
  return {
    'page': '1',
    'size': '10',
    'isActive': 'true',
  };
});

final pricePackagesProvider =
    FutureProvider.autoDispose<List<PricePackage>>((ref) async {
  final dataSource = ref.watch(remoteEventsDataSourceProvider);
  final filter = ref.watch(pricePackagesFilterProvider);

  final result = await dataSource.getPricePackages(filter);

  return result.fold(
    (l) => throw Exception(l.message),
    (r) => [
      ...(r.data?.data ?? []),
     
    ],
  );
});
