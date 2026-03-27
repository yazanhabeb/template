import 'package:app_name/core/helper/src/locale_keys.dart';
import 'package:app_name/core/network/network/datasource_extension.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:dio/dio.dart';

class ErrorHandler implements Exception {
  // ignore: strict_top_level_inference
  ErrorHandler.handle(error) {
    if (error is DioException) {
      failure = _handleError(error);
    } else {
      failure = ServerFailure(
        message: error.toString(),
        statusCode: ResponseCode.DEFAULT,
      );
    }
  }

  late Failure failure;

  Failure _handleError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return DataSource.CONNECT_TIMEOUT.getFailure();

      case DioExceptionType.sendTimeout:
        return DataSource.SEND_TIMEOUT.getFailure();

      case DioExceptionType.receiveTimeout:
        return DataSource.RECIEVE_TIMEOUT.getFailure();

      case DioExceptionType.cancel:
        return DataSource.CANCEL.getFailure();

      case DioExceptionType.connectionError:
        return DataSource.NO_INTERNET_CONNECTION.getFailure();

      case DioExceptionType.badCertificate:
        return DataSource.BAD_REQUEST.getFailure();

      case DioExceptionType.unknown:
        if (error.message?.contains('SocketException') ?? false) {
          return DataSource.NO_INTERNET_CONNECTION.getFailure();
        }
        return DataSource.DEFAULT.getFailure();

      case DioExceptionType.badResponse:
        return _handleStatusCode(error.response);
    }
  }

  Failure _handleStatusCode(Response? response) {
    final statusCode = response?.statusCode;

    switch (statusCode) {
      case ResponseCode.UNAUTHORISED:
        return UnauthenticatedFailure(
          errors: {},
          message: AppConstants.unauthorizedError.tr(),
        );

      case ResponseCode.FORBIDDEN:
        return DataSource.FORBIDDEN.getFailure(
          error: _extractMessage(response),
        );

      case ResponseCode.NOT_FOUND:
        return DataSource.NOT_FOUND.getFailure();

      case ResponseCode.INTERNAL_SERVER_ERROR:
        return DataSource.INTERNAL_SERVER_ERROR.getFailure();

      default:
        return ServerFailure(
          message: _extractMessage(response),
          statusCode: statusCode ?? ResponseCode.DEFAULT,
        );
    }
  }

  String _extractMessage(Response? response) {
    if (response?.data is Map) {
      return response?.data["message"] ?? response?.data["error"] ?? '';
    }
    return 'Unknown error';
  }
}

class ResponseCode {
  static const int BAD_REQUEST = 400; // ServerFailure, API rejected request
  static const int BAD_REQUEST_Server =
      402; // ServerFailure, API rejected request

  static const int BLOCKED = 420; // failure,blocked
  static const int Bad_Content = 422; // failure, Bad_Content
  static const int CACHE_ERROR = -5;
  static const int CANCEL = -2;
  // local status code
  static const int CONNECT_TIMEOUT = -1;

  static const int DEFAULT = -7;
  static const int FORBIDDEN = 403; //  failure, API rejected request
  static const int INTERNAL_SERVER_ERROR = 500; // failure, crash in server side
  static const int NOT_ALLOWED = 405; // failure, not allowed
  static const int NOT_FOUND = 404; // failure, not found
  static const int NO_CONTENT = 201; // success with no data (no content)
  static const int NO_INTERNET_CONNECTION = -6;
  static const int RECIEVE_TIMEOUT = -3;
  static const int SEND_TIMEOUT = -4;
  static const int SUCCESS = 200; // success with data
  static const int UNAUTHORISED = 401; // failure, user is not authorised
}

class ResponseMessage {
  static const String BAD_REQUEST =
      AppConstants.badRequestError; // failure, API rejected request

  static const String CACHE_ERROR = AppConstants.cacheError;
  static const String CANCEL = AppConstants.defaultError;
  // local status code
  static const String CONNECT_TIMEOUT = AppConstants.timeoutError;

  static const String DEFAULT = AppConstants.defaultError;
  static const String FORBIDDEN =
      AppConstants.forbiddenError; //  failure, API rejected request

  static const String INTERNAL_SERVER_ERROR =
      AppConstants.internalServerError; // failure, crash in server side

  static const String NOT_FOUND =
      AppConstants.notFoundError; // failure, crash in server side

  static const String NO_CONTENT =
      AppConstants.success; // success with no data (no content)

  static const String NO_INTERNET_CONNECTION = AppConstants.noInternetError;
  static const String RECIEVE_TIMEOUT = AppConstants.timeoutError;
  static const String SEND_TIMEOUT = AppConstants.timeoutError;
  static const String SUCCESS = AppConstants.success; // success with data
  static const String UNAUTORISED =
      AppConstants.unauthorizedError; // failure, user is not authorised
}

class AppConstants {
  AppConstants._();

  static const String badRequestError = LocaleKeys.errorMassegeBadrequesterror;
  static const String blockedError = LocaleKeys.errorMassegeBlockederror;
  static const String cacheError = LocaleKeys.errorMassegeCacheerror;
  static const String conflictError = LocaleKeys.errorMassegeConflicterror;
  static const String defaultError = LocaleKeys.errorMassegeDefaulterror;
  static const String forbiddenError = LocaleKeys.errorMassegeForbiddenerror;
  static const String internalServerError =
      LocaleKeys.errorMassegeInternalservererror; //"internal_server_error";

  static const String noContent = LocaleKeys.errorMassegeNocontent;
  static const String noInternetError =
      LocaleKeys.errorMassegeNointerneterror; //"no_internet_error"

  static const String notAllowed =
      LocaleKeys.errorMassegeNotallowed; //"internal_server_error";

  static const String notFoundError = LocaleKeys.errorMassegeNotfounderror;
  // error handler
  static const String success = LocaleKeys.errorMassegeSuccess;

  static const String timeoutError =
      LocaleKeys.errorMassegeTimeouterror; //"timeout_error"

  static const String unauthorizedError =
      LocaleKeys.errorMassegeUnauthorizederror; //"unauthorized_error";

  static const String unknownError = LocaleKeys.errorMassegeUnknownerror;
}

// ignore_for_file: constant_identifier_names
enum DataSource {
  SUCCESS,
  NO_CONTENT,
  BAD_REQUEST,
  FORBIDDEN,
  UNAUTORISED,
  NOT_FOUND,
  INTERNAL_SERVER_ERROR,
  CONNECT_TIMEOUT,
  CANCEL,
  RECIEVE_TIMEOUT,
  SEND_TIMEOUT,
  CACHE_ERROR,
  NO_INTERNET_CONNECTION,
  DEFAULT
}
