import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/data/datasources/remote_events_data_source.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/subscription_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/payment_session_model.dart';
import 'package:app_name/feature/events/events/domain/models/events_filter.dart';
import 'package:app_name/feature/events/events/domain/repositories/events_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final eventsRepositoryProvider = Provider<EventsRepository>((ref) {
  return EventsRepositoryImpl(
    remoteDataSource: ref.read(remoteEventsDataSourceProvider),
  );
});

class EventsRepositoryImpl with HandlingException implements EventsRepository {
  final RemoteEventsDataSource _remoteDataSource;

  EventsRepositoryImpl({required RemoteEventsDataSource remoteDataSource})
      : _remoteDataSource = remoteDataSource;

  @override
  DataResponse<EventResponseModel> getEvents(QueryParams queryParams) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.getEvents(queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<EventDatum> getEvent(String eventId, QueryParams queryParams) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.getEvent(eventId, queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<MediaResponseModel> getEventMedia(
      String eventId, QueryParams queryParams) {
    return checkNetwork(() async {
      final result =
          await _remoteDataSource.getEventMedia(eventId, queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<GiftResponseModel> getEventGifts(
      String eventId, QueryParams queryParams) {
    return checkNetwork(() async {
      final result =
          await _remoteDataSource.getEventGifts(eventId, queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<GuestResponseModel> getEventGuests(
      String eventId, QueryParams queryParams) {
    return checkNetwork(() async {
      final result =
          await _remoteDataSource.getEventGuests(eventId, queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<PrintRequestResponseModel> getPrintRequests(
      String eventId, QueryParams queryParams) {
    return checkNetwork(() async {
      final result =
          await _remoteDataSource.getPrintRequests(eventId, queryParams);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<SubscriptionResponseModel> getEventSubscription(String eventId) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.getEventSubscription(eventId);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<PaymentSessionModel> createPaymentSession(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.createPaymentSession(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<EventDatum> joinEvent(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.joinEvent(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<GiftItem> sendGift(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.sendGift(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<dynamic> updateEventMedia(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.updateEventMedia(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<dynamic> updateEventMediaStatus(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.updateEventMediaStatus(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<dynamic> leaveMessage(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.leaveMessage(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }

  @override
  DataResponse<dynamic> eventMediaPrintRequest(Map<String, dynamic> params) {
    return checkNetwork(() async {
      final result = await _remoteDataSource.eventMediaPrintRequest(params);
      return result.fold(
        (l) => Left(l),
        (r) => Right(r),
      );
    });
  }
}
