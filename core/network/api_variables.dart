import 'dart:developer';

import 'package:app_name/core/config/app_config.dart';
import 'package:app_name/core/models/core_models/general_request_model.dart';
import 'package:app_name/core/network/typedef.dart';

import '../extensions/src/log_colors_extension.dart';

class ApiVariables {
  ApiVariables._();
  static final scheme = AppConfig.scheme;
  static final host = AppConfig.host;
 
  static Uri _mainUri({
    required String path,
    QueryParams? queryParameters,
  }) {
    final uri = Uri(
      scheme: scheme,
      host: host,
      path: path,
      queryParameters: queryParameters,
    );
    log(uri.toString().logMagenta);
    return uri;
  }

  ///Auth////

  static Uri _authUri({required String path, QueryParams? queryParameters}) =>
      _mainUri(
        path: path,
        // path: "auth/$path",
        queryParameters: queryParameters,
      );

  static Uri changePassword() => _authUri(path: "change-password");
  static Uri createTicket() => _authUri(path: "tickets");

  static Uri resendCode() => _authUri(path: "resend");
  static Uri register() => _authUri(path: "resend");
  static Uri login() => _authUri(path: "auth/send-otp");

  static Uri forgetPassword() => _authUri(path: "forget-password");

  static Uri verifyCode() => _authUri(path: "verify");

  static Uri resetPassword() => _authUri(path: "reset-password");

  static Uri logout() => _authUri(path: "auth/logout");

  static Uri biometricRegisterOptions() => _authUri(path: "products");

  static Uri biometricRegisterVerify() =>
      _authUri(path: "biometric/register/verify");

  static Uri biometricLoginOptions() =>
      _authUri(path: "biometric/login/options");

  static Uri biometricLoginVerify() => _authUri(path: "biometric/login/verify");
  static Uri refreshToken() => _authUri(path: "auth/refreshToken");

  static Uri verifyOtp() => _authUri(path: "auth/verify-otp");

  ///home///
  static Uri getSliders(QueryParams params) =>
      _mainUri(path: "slider", queryParameters: params);

  static Uri getService(QueryParams params) =>
      _mainUri(path: "service", queryParameters: params);

  static Uri showService(int id) => _mainUri(path: "service/$id");

  static Uri getCategories(QueryParams params) =>
      _mainUri(path: "category", queryParameters: params);

  static Uri getPackages(QueryParams params) =>
      _mainUri(path: "package", queryParameters: params);

  static Uri getBranches(QueryParams params) =>
      _mainUri(path: "brand", queryParameters: params);

  static Uri showBranch(int id) => _mainUri(path: "branches/$id");

  static Uri getProducts(QueryParams params) => _mainUri(
        path: "product",
        queryParameters: params,
      );

  static Uri showProduct(int id) => _mainUri(
        path: "product/$id",
      );

  static Uri getAppointment(QueryParams params) => _mainUri(
        path: "booking",
        queryParameters: params,
      );

  static Uri storeAppointment() => _mainUri(path: "booking");

  static Uri checkoutAppountment() => _mainUri(path: "appointments/checkout");

  static Uri getAvailableDaysByProvider(int id) =>
      _mainUri(path: "appointments/get-available-days/$id");

  static Uri getAvailableShitsByProvider(int id, QueryParams params) =>
      _mainUri(
        path: "appointments/get-available-shifts/$id",
        queryParameters: params,
      );
  static Uri getProfessionals(QueryParams params) => _mainUri(
        path: "profissionals",
        queryParameters: params,
      );
  static Uri getAvailableProfessionals(int id, QueryParams params) => _mainUri(
        path: "profissionals/available/$id",
        queryParameters: params,
      );

  static Uri cancelAppointment(int id) => _mainUri(
        path: "appointments/change-status/$id",
      );
  static Uri showAppointment(int id) => _mainUri(
        path: "appointments/$id",
      );

  static Uri getAddress(QueryParams params) => _mainUri(
        path: "addresses",
        queryParameters: params,
      );

  static Uri addAddress() => _mainUri(path: "addresses");

  static Uri editAddress(int id) => _mainUri(path: "addresses/$id");

  static Uri deleteAddress(int id) => _mainUri(path: "addresses/$id");

  static Uri getCities(QueryParams params) => _mainUri(path: "cities");

  static Uri getNotification(QueryParams params) =>
      _mainUri(path: "notification", queryParameters: params);

  static Uri updateProfile() => _mainUri(path: "profile/updateProfile");

  static Uri getProfile() => _mainUri(path: "profile");

  static Uri toggleFavorite() => _mainUri(path: "favorites");

  static Uri getFavorite(QueryParams params) => _mainUri(
        path: "favorites",
        queryParameters: params,
      );

  static Uri chechOutCart() => _mainUri(path: "orders/checkout");

  static Uri storeOrder() => _mainUri(path: "order");

  static Uri showOrder(int id) => _mainUri(path: "order/$id");

  static Uri getOrders(QueryParams params) => _mainUri(
        path: "order",
        queryParameters: params,
      );

  static Uri changeOrderStatus(int id) =>
      _mainUri(path: "orders/change-status/$id");

  static Uri getPage(QueryParams params) => _mainUri(
        path: "pages",
        queryParameters: params,
      );

  static Uri homeCount() => _mainUri(path: "home-page");

  static Uri rating() => _mainUri(path: "ratings");

  static Uri getPoint() => _mainUri(path: "loyalty-points");

  static Uri getRangePrice(QueryParams params) => _mainUri(
        path: "search/get-price-range",
        queryParameters: params,
      );

  static Uri search(QueryParams params) => _mainUri(
        path: "search",
        queryParameters: params,
      );

  static Uri getUserToGift() => _mainUri(path: "gifts/user");

  static Uri addGift() => _mainUri(path: "gifts");

  static Uri getBalance() => _mainUri(path: "wallets/my-balance");

  static Uri chargeWallet() => _mainUri(path: "wallets/charge");

  static Uri createPaymentSession() => _mainUri(path: "payment/create-session");

  static Uri getEvents(QueryParams params) =>
      _mainUri(path: "events", queryParameters: params);

  static Uri getEvent(String eventId, QueryParams params) =>
      _mainUri(path: "events/$eventId", queryParameters: params);

  static Uri createEvent() => _mainUri(path: "events");

  static Uri updateEvent(String eventId) => _mainUri(path: "events/$eventId");

  static Uri getPricePackages(QueryParams params) =>
      _mainUri(path: "price-packages/list", queryParameters: params);

  static Uri getFaqs(QueryParams params) =>
      _mainUri(path: "faqs/list", queryParameters: params);

  static Uri getNotifications(GeneralRequestModel? queryParameters) => _mainUri(
      path: "notifications/list", queryParameters: queryParameters?.toJson());

  static Uri getEventMedia(String eventId, QueryParams params) =>
      _mainUri(path: "events/$eventId/media", queryParameters: params);

  static Uri getEventGifts(String eventId, QueryParams params) =>
      _mainUri(path: "events/$eventId/gifts", queryParameters: params);

  static Uri getEventGuests(String eventId, QueryParams params) =>
      _mainUri(path: "events/$eventId/guests", queryParameters: params);

  static Uri joinEvent() => _mainUri(path: "events/join");

  static Uri sendGift() => _mainUri(path: "events/gift/payment");

  static Uri getInterests(QueryParams params) =>
      _mainUri(path: "interests/list", queryParameters: params);
  static Uri saveInterests() => _mainUri(path: "interests/select");

  static Uri uploadMedia() => _mainUri(path: "media/upload");

  static Uri updateEventMedia() => _mainUri(path: "events/media");
  static Uri updateEventMediaStatus() => _mainUri(path: "events/media/status");
  static Uri leaveMessage() => _mainUri(path: "events/message");

  static Uri getEventMessages(String eventId, QueryParams params) =>
      _mainUri(path: "events/$eventId/messages", queryParameters: params);

  static Uri getGifts(QueryParams params) =>
      _mainUri(path: "gifts/received", queryParameters: params);

  static Uri eventMediaPrintRequest() =>
      _mainUri(path: "event-media-print-request");

  static Uri getEventSubscription(String eventId) =>
      _mainUri(path: "subscriptions/event/$eventId");

  static Uri getPaymentList(QueryParams params) =>
      _mainUri(path: "payment/list", queryParameters: params);

  static Uri withdrawRequest() => _mainUri(path: "withdraw-requests");
}
