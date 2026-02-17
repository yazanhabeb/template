import 'dart:io';
import 'package:app_name/core/extensions/src/string_extensions.dart';
import 'package:app_name/core/helper/paginated/tools.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/events/domain/usecases/get_event_media_usecase.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

enum MediaFilter { tap1, tap2 }

enum MediaStatus {
  all(''),
  active('1'),
  pending('2'),
  rejected('3');

  final String value;
  const MediaStatus(this.value);
}

enum MediaType {
  all(''),
  photo('1'),
  video('2');

  final String value;
  const MediaType(this.value);
}

class MediaFilterState {
  final MediaFilter filter;
  final MediaStatus status;
  final MediaType type;
  final bool isMine;

  const MediaFilterState({
    required this.filter,
    this.isMine = true,
    this.status = MediaStatus.all,
    this.type = MediaType.all,
  });

  MediaFilterState copyWith({
    MediaFilter? filter,
    bool? isMine,
    MediaStatus? status,
    MediaType? type,
  }) {
    return MediaFilterState(
      filter: filter ?? this.filter,
      status: status ?? this.status,
      isMine: isMine ?? this.isMine,
      type: type ?? this.type,
    );
  }
}

final mediaFilterProvider = StateProvider.autoDispose<MediaFilterState?>((ref) {
  return;
});

typedef MediaDataListState = PaginatedData<MediaItem>;

final mediaSectionProvider = AutoDisposeAsyncNotifierProviderFamily<
    _MediaNotifier, MediaDataListState, String>(
  _MediaNotifier.new,
);

final mediaDownloadLoadingProvider =
    StateProvider.autoDispose<bool>((ref) => false);

class _MediaNotifier extends PaginatedAsyncNotifierFamily<MediaItem> {
  late String eventId;
  @override
  Future<MediaDataListState> build(String eventId) async {
    this.eventId = eventId;
    final getEventMediaUseCase = ref.read(getEventMediaUseCaseProvider);
    final filterState = ref.watch(mediaFilterProvider);
    if (filterState == null) {
      return MediaDataListState(
        items: [],
        page: 1,
        hasMore: false,
      );
    }
    final filterValue = filterState.filter == MediaFilter.tap1
        ? filterState.isMine
            ? "2"
            : "1"
        : "2";
    final queryParams = QueryParams.from({
      'filter': filterValue,
      if (filterState.status != MediaStatus.all)
        'status': filterState.status.value,
      if (filterState.type != MediaType.all) 'type': filterState.type.value,
      'page': '1',
      'size': '10',
    });

    final result = await getEventMediaUseCase(eventId, queryParams);

    return result.fold(
      (l) => MediaDataListState(
        items: [],
        page: 1,
        hasMore: false,
      ),
      (r) => MediaDataListState(
        items: r.data?.data ?? [],
        page: 1,
        hasMore: (r.data?.meta?.page ?? 1) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }

  Future<void> downloadAll() async {
    ref.read(mediaDownloadLoadingProvider.notifier).state = true;
    try {
      final getEventMediaUseCase = ref.read(getEventMediaUseCaseProvider);
      final filterState = ref.read(mediaFilterProvider);

        if (filterState == null) {
      return ;
    }

      final filterValue = filterState.filter == MediaFilter.tap1
          ? filterState.isMine
              ? "2"
              : "1"
          : "2";

      List<MediaItem> allItems = [];
      int currentPage = 1;
      bool hasMore = true;

      while (hasMore) {
        final queryParams = QueryParams.from({
          'filter': filterValue,
          if (filterState.status != MediaStatus.all)
            'status': filterState.status.value,
          if (filterState.type != MediaType.all) 'type': filterState.type.value,
          'page': currentPage.toString(),
          'size': '50',
        });
        final result = await getEventMediaUseCase(eventId, queryParams);
        result.fold((l) {
          hasMore = false;
        }, (r) {
          allItems.addAll(r.data?.data ?? []);
          hasMore = (currentPage) <
              ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 50)).ceil();
          currentPage++;
        });
      }

      if (allItems.isEmpty) return;

      List<XFile> xFiles = [];
      for (var item in allItems) {
        try {
          final url = item.mediaId.getFullUrl();

          final file = await DefaultCacheManager().getSingleFile(url);
          xFiles.add(XFile(file.path));
          // ignore: empty_catches
        } catch (e) {}
      }

      if (xFiles.isNotEmpty) {
        await Share.shareXFiles(xFiles);
      }
    } catch (e) {
      // Handle error
    } finally {
      ref.read(mediaDownloadLoadingProvider.notifier).state = false;
    }
  }

  @override
  Future<MediaDataListState> fetchNext(int page) async {
    final getEventMediaUseCase = ref.read(getEventMediaUseCaseProvider);
    final filterState = ref.read(mediaFilterProvider);
  if (filterState == null) {
      return MediaDataListState(
        items: [],
        page: 1,
        hasMore: false,
      );
    }
    final filterValue = filterState.filter == MediaFilter.tap1
        ? filterState.isMine
            ? "2"
            : "1"
        : "2";
    final queryParams = QueryParams.from({
      'filter': filterValue,
      if (filterState.status != MediaStatus.all)
        'status': filterState.status.value,
      if (filterState.type != MediaType.all) 'type': filterState.type.value,
      'page': page.toString(),
      'size': '10',
    });

    final result = await getEventMediaUseCase(eventId, queryParams);

    return result.fold(
      (l) => throw Exception(l.toString()),
      (r) => MediaDataListState(
        items: r.data?.data ?? [],
        page: page,
        hasMore: (page) <
            ((r.data?.meta?.total ?? 0) / (r.data?.meta?.size ?? 10)).ceil(),
      ),
    );
  }
}
