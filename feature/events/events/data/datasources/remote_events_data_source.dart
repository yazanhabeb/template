import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/network/extensions/error_handeler.dart';
import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/network/api_client.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/subscription_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/payment_session_model.dart';
import 'package:app_name/feature/events/create_event/data/models/price_package_model.dart';
import 'package:app_name/feature/events/create_event/data/models/create_event_param_model.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final remoteEventsDataSourceProvider = Provider<RemoteEventsDataSource>((ref) {
  return RemoteEventsDataSource(apiClient: ref.read(apiClientProvider));
});

class RemoteEventsDataSource with HandlingApiManager {
  final ApiClient _apiClient;

  RemoteEventsDataSource({required ApiClient apiClient})
      : _apiClient = apiClient;

  Future<Either<Failure, BaseResponseModel<EventResponseModel>>> getEvents(
      QueryParams queryParams) async {
    return wrapHandlingApi<EventResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEvents(
          queryParams,
        ),
      ),
      jsonConvert: (body) => EventResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<EventDatum>>> getEvent(
      String eventId, QueryParams queryParams) async {
    return wrapHandlingApi<EventDatum>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEvent(eventId, queryParams),
      ),
      jsonConvert: (body) => EventDatum.fromJson(body['data']),
    );
  }

  Future<Either<Failure, BaseResponseModel<EventDatum>>> createEvent(
      CreateEventParamModel params) async {
    return wrapHandlingApi<EventDatum>(
      tryCall: () => _apiClient.post(
        ApiVariables.createEvent(),
        data: params.toJson(),
      ),
      jsonConvert: (body) => EventDatum.fromJson(body['data']),
    );
  }

  Future<Either<Failure, BaseResponseModel<EventDatum>>> updateEvent(
      String eventId, CreateEventParamModel params) async {
    return wrapHandlingApi<EventDatum>(
      tryCall: () => _apiClient.put(
        ApiVariables.updateEvent(eventId),
        data: params.toJson()..removeWhere((key, value) => value == null),
      ),
      jsonConvert: (body) => EventDatum.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<PricePackageResponseModel>>>
      getPricePackages(QueryParams queryParams) async {
    return wrapHandlingApi<PricePackageResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getPricePackages(queryParams),
        data: queryParams,
      ),
      jsonConvert: (body) => PricePackageResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<MediaResponseModel>>> getEventMedia(
      String eventId, QueryParams queryParams) async {
    return wrapHandlingApi<MediaResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEventMedia(eventId, queryParams),
      ),
      jsonConvert: (body) => MediaResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<GiftResponseModel>>> getEventGifts(
      String eventId, QueryParams queryParams) async {
    return wrapHandlingApi<GiftResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEventGifts(eventId, queryParams),
      ),
      jsonConvert: (body) => GiftResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<GuestResponseModel>>> getEventGuests(
      String eventId, QueryParams queryParams) async {
    return wrapHandlingApi<GuestResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEventGuests(eventId, queryParams),
      ),
      jsonConvert: (body) => GuestResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<EventDatum>>> joinEvent(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<EventDatum>(
      tryCall: () => _apiClient.post(
        ApiVariables.joinEvent(),
        data: params,
      ),
      jsonConvert: (body) => EventDatum.fromJson(body['data']['event']),
    );
  }

  Future<Either<Failure, BaseResponseModel<GiftItem>>> sendGift(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<GiftItem>(
      tryCall: () => _apiClient.post(
        ApiVariables.sendGift(),
        data: params,
      ),
      jsonConvert: (body) => GiftItem.fromJson(body['data']),
    );
  }

Future<Either<Failure, BaseResponseModel<dynamic>>> leaveMessage(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<dynamic>(
      tryCall: () => _apiClient.post(
        ApiVariables.leaveMessage(),
        data: params,
      ),
      jsonConvert: (body) => body,
    );
  }
  
  Future<Either<Failure, BaseResponseModel<dynamic>>> updateEventMedia(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<dynamic>(
      tryCall: () => _apiClient.post(
        ApiVariables.updateEventMedia(),
        data: params,
      ),
      jsonConvert: (body) => body,
    );
  }

  Future<Either<Failure, BaseResponseModel<dynamic>>> updateEventMediaStatus(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<dynamic>(
      tryCall: () => _apiClient.put(
        ApiVariables.updateEventMediaStatus(),
        data: params,
      ),
      jsonConvert: (body) => body,
    );
  }

  Future<Either<Failure, BaseResponseModel<PrintRequestResponseModel>>>
      getPrintRequests(String eventId, QueryParams queryParams) async {
    return wrapHandlingApi<PrintRequestResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.eventMediaPrintRequest(),
        data: queryParams..addAll({'eventId': eventId}),
      ),
      jsonConvert: (body) => PrintRequestResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<SubscriptionResponseModel>>>
      getEventSubscription(String eventId) async {
    return wrapHandlingApi<SubscriptionResponseModel>(
      tryCall: () => _apiClient.get(
        ApiVariables.getEventSubscription(eventId),
      ),
      jsonConvert: (body) => SubscriptionResponseModel.fromJson(body),
    );
  }

  Future<Either<Failure, BaseResponseModel<PaymentSessionModel>>> createPaymentSession(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<PaymentSessionModel>(
      tryCall: () => _apiClient.post(
        ApiVariables.createPaymentSession(),
        data: params,
      ),
      jsonConvert: (body) => PaymentSessionModel.fromJson(body['data']),
    );
  }

  Future<Either<Failure, BaseResponseModel<dynamic>>> eventMediaPrintRequest(
      Map<String, dynamic> params) async {
    return wrapHandlingApi<dynamic>(
      tryCall: () => _apiClient.post(
        ApiVariables.eventMediaPrintRequest(),
        data: params,
      ),
      jsonConvert: (body) => body,
    );
  }
}
