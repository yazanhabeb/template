import 'package:app_name/core/network/typedef.dart';
import 'package:app_name/feature/events/events/domain/models/event_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/media_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/gift_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/guest_response_model.dart';
 
import 'package:app_name/feature/events/events/domain/models/print_request_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/subscription_response_model.dart';
import 'package:app_name/feature/events/events/domain/models/payment_session_model.dart';
 
abstract class EventsRepository {
  DataResponse<EventResponseModel> getEvents(QueryParams filter);
  DataResponse<EventDatum> getEvent(String eventId, QueryParams queryParams);
  DataResponse<MediaResponseModel> getEventMedia(String eventId, QueryParams filter);
  DataResponse<GiftResponseModel> getEventGifts(String eventId, QueryParams filter);
  DataResponse<GuestResponseModel> getEventGuests(String eventId, QueryParams filter);
  DataResponse<PrintRequestResponseModel> getPrintRequests(String eventId, QueryParams filter);
  DataResponse<SubscriptionResponseModel> getEventSubscription(String eventId);
  DataResponse<PaymentSessionModel> createPaymentSession(Map<String, dynamic> params);
  DataResponse<EventDatum> joinEvent(Map<String, dynamic> params);
  DataResponse<GiftItem> sendGift(Map<String, dynamic> params);
  DataResponse<dynamic> updateEventMedia(Map<String, dynamic> params);
  DataResponse<dynamic> updateEventMediaStatus(Map<String, dynamic> params);
  DataResponse<dynamic> leaveMessage(Map<String, dynamic> params);
  DataResponse<dynamic> eventMediaPrintRequest(Map<String, dynamic> params);
}
 