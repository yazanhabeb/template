import 'dart:async';
import 'dart:core';

import 'package:app_name/core/helper/src/locale_keys.dart';
import 'package:app_name/core/network/models/base_models.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiErrorsProvider = StreamProvider<Failure>((ref) async* {
  yield* ErrorsListeners.instance.networkErrors.stream;
});

class ErrorsListeners {
  ErrorsListeners._privateConstructor();

  final StreamController<Failure> networkErrors =
      StreamController<Failure>.broadcast();

  static ErrorsListeners? _instance;

  static ErrorsListeners get instance {
    _instance ??= ErrorsListeners._privateConstructor();
    return _instance!;
  }

  addError(error) {
    networkErrors.add(error);
    return error;
  }
}

mixin HandlingApiManager {
  Future<Either<Failure, BaseResponseModel<T>>> wrapHandlingApi<T>(
      {required Future<Response> Function() tryCall,
      required FromJson<T> jsonConvert}) async {
    try {
      final response = await tryCall();
      if (response.statusCode == ResponseCode.SUCCESS ||
          response.statusCode == 201) {
        return Right(
          BaseResponseModel.fromJson(response.data, response.statusCode ?? 0,
              fromJson: jsonConvert),
        );
      } else {
        return Left(ErrorsListeners.instance.addError(ServerFailure(
          message: response.data["message"].toString(),
          statusCode: response.statusCode,
        )));
      }
    } catch (e) {
      if (e is DioException) {
        return Left(
            ErrorsListeners.instance.addError(ErrorHandler.handle(e).failure));
      } else {
        rethrow;
      }
    }
  }
}

typedef FutureEitherOr<T> = Future<Either<Failure, T>> Function();
typedef FutureEitherOrWithToken<T> = Future<Either<Failure, T>> Function(
  String token,
);

mixin HandlingException {
  Future<Either<Failure, T>> checkNetwork<T>(FutureEitherOr<T> body) async {
    if (true) {
      //networkInfo.isConnected
      return body();
    } else {
      // return Left(ServerFailure(ErrorCode.NO_INTERNET_CONNECTION, "noInternet".tr));
      //  AppSnackBar.showToast('No Internet Connection');
      //  throw BaseErrorModel(result: {'message': 'No Internet Connection'});
    }
  }

  Future<Either<Failure, String>> getToken() async {
    // final token = await baseLocalDataSource!.token;
    // SharedPreferences instance = await SharedPreferences.getInstance();
    //final token = instance.getString(SharedPreferencesKeys.TOKEN);
    // log("${LoggerColors.green} token is: ${token.toString()}");
    if ('' != null && 'a'.isNotEmpty) {
      return Right('');
    } else {
      return Left(ServerFailure(message: ''));
    }
  }
  // @override
  // Future<Either<Failure, String>> getFCMToken() async {
  //   final result = await baseLocalDataSource!.fcmToken;
  //   if (result == null) {
  //     return const Right('');
  //   }
  //   return Right(result);
  // }
  // @override
  // Future<Either<Failure, User>> getUser() async {
  //   final user = await baseLocalDataSource!.user;
  //   if (user?.isNotEmpty ?? false) {
  //     return Right(UserModel.fromJson(json.decode(user!)).toDomain());
  //   } else {
  //     return Left(CacheFailure());
  //   }
  // }

  // Future<Either<Failure, bool>> logOutUser() async {
  // baseRemoteDataSource.lo
  //  return Right(await baseLocalDataSource!.logOutUser());
  // }

  Future<Either<Failure, T>> requestWithToken<T>(
    FutureEitherOrWithToken<T> body,
  ) async {
    return await checkNetwork<T>(() async {
      // try {
      final token = await getToken();
      // log('${LoggerColors.green} token is $token');
      return await token.fold(
        (failure) => body(''),
        (token) async {
          return body(token);
        },
      );
      // } catch (e) {
      //   log('e is cauuught $e');
      //   if (e is ServerException) {
      //     log('e is cauuught ${e.errorCode}');
      //     if (e.errorCode == ErrorCode.UNAUTHENTICATED) {
      //       log('token expired ');
      //       final result = await refreshSession();
      //       if (result.isLeft()) {
      //         log('is left');
      //         return Left(ServerFailure(ErrorCode.UNAUTHENTICATED, ""));
      //       } else {
      //         log('retrying');
      //         try {
      //           return await body(await baseLocalDataSource!.token ?? '');
      //         } catch (e) {
      //           log('exception from retry');
      //           return Left(ServerFailure(ErrorCode.UNAUTHENTICATED, ''));
      //         }
      //       }
      //     }
      //     return Left(ServerFailure(e.errorCode, e.message));
      //   } else {
      //     log(e.toString());
      //     return Left(ServerFailure(ErrorCode.TIMEOUT, "timeOut".tr));
      //   }
      // }
    });
  }
}

class ErrorHandler implements Exception {
  ErrorHandler.handle(error) {
    if (error is DioException) {
      // dio error so its an error from response of the API or from dio itself
      failure = _handleError(error);
    } else {
      // default error
      failure = ServerFailure(
        message: error.toString(),
        statusCode: ResponseCode.BAD_REQUEST_Server,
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
      case DioExceptionType.unknown:
        return DataSource.DEFAULT.getFailure();
      case DioExceptionType.badCertificate:
        return DataSource.BAD_REQUEST.getFailure();
      case DioExceptionType.connectionError:
        return DataSource.NO_INTERNET_CONNECTION.getFailure();
      case DioExceptionType.badResponse:
        switch (error.response?.statusCode) {
          case ResponseCode.INTERNAL_SERVER_ERROR:
            return DataSource.INTERNAL_SERVER_ERROR.getFailure();
          case ResponseCode.NOT_FOUND:
            return DataSource.NOT_FOUND.getFailure();
          case ResponseCode.FORBIDDEN:
            return DataSource.FORBIDDEN.getFailure(
              error: error.response?.data["errors"]?.toString() ??
                  error.response?.data["message"]?.toString(),
            );
          case ResponseCode.UNAUTHORISED:
            // getIt<SharedPreferences>().remove(PrefsKeys.token);
            // getIt<SharedPreferences>().remove(PrefsKeys.userInfo);
            // getIt<ApiClient>().resetHeader();
            // AppVariables.navigatorKey.currentContext?.pushNamedAndRemoveUntil(
            //   RouteName.splash,
            //   (route) => false,
            // );
            return UnauthenticatedFailure(
                message: AppConstants.unauthorizedError.tr());
          case ResponseCode.BLOCKED:
            return UserBlockedFailure(message: AppConstants.blockedError.tr());
          case ResponseCode.NOT_ALLOWED:
            return UserNotAllowedFailure(message: AppConstants.notAllowed.tr());
          case ResponseCode.Bad_Content:
            return ServerFailure(
                message: ErrorMessageModel.fromJson(error.response?.data)
                    .statusMessage,
                statusCode: ResponseCode.Bad_Content);
          case ResponseCode.BAD_REQUEST_Server:
            return ServerFailure(
                message: ErrorMessageModel.fromJson(error.response?.data)
                    .statusMessage,
                statusCode: ResponseCode.BAD_REQUEST_Server);
          default:
            return ServerFailure(
                message: error.response?.data is! Map
                    ? ResponseMessage.INTERNAL_SERVER_ERROR.tr()
                    : error.response?.data["errors"]?.toString() ??
                        error.response?.data["message"]?.toString() ??
                        '',
                statusCode:
                    error.response?.statusCode ?? ResponseCode.BAD_REQUEST);
        }
    }
  }
}

extension DataSourceExtension on DataSource {
  Failure getFailure({String? error}) {
    switch (this) {
      case DataSource.SUCCESS:
        return ServerFailure(
            statusCode: ResponseCode.SUCCESS,
            message: ResponseMessage.SUCCESS.tr());
      case DataSource.NO_CONTENT:
        return ServerFailure(
            statusCode: ResponseCode.NO_CONTENT,
            message: ResponseMessage.NO_CONTENT.tr());
      case DataSource.BAD_REQUEST:
        return ServerFailure(
            statusCode: ResponseCode.BAD_REQUEST,
            message: ResponseMessage.BAD_REQUEST.tr());
      case DataSource.FORBIDDEN:
        return ServerFailure(
            statusCode: ResponseCode.FORBIDDEN,
            message: error ?? ResponseMessage.FORBIDDEN.tr());
      case DataSource.UNAUTORISED:
        return ServerFailure(
            statusCode: ResponseCode.UNAUTHORISED,
            message: ResponseMessage.UNAUTORISED.tr());
      case DataSource.NOT_FOUND:
        return ServerFailure(
            statusCode: ResponseCode.NOT_FOUND,
            message: ResponseMessage.NOT_FOUND.tr());
      case DataSource.INTERNAL_SERVER_ERROR:
        return ServerFailure(
            statusCode: ResponseCode.INTERNAL_SERVER_ERROR,
            message: ResponseMessage.INTERNAL_SERVER_ERROR.tr());
      case DataSource.CONNECT_TIMEOUT:
        return ServerFailure(
            statusCode: ResponseCode.CONNECT_TIMEOUT,
            message: ResponseMessage.CONNECT_TIMEOUT.tr());
      case DataSource.CANCEL:
        return ServerFailure(
            statusCode: ResponseCode.CANCEL,
            message: ResponseMessage.CANCEL.tr());
      case DataSource.RECIEVE_TIMEOUT:
        return ServerFailure(
            statusCode: ResponseCode.RECIEVE_TIMEOUT,
            message: ResponseMessage.RECIEVE_TIMEOUT.tr());
      case DataSource.SEND_TIMEOUT:
        return ServerFailure(
            statusCode: ResponseCode.SEND_TIMEOUT,
            message: ResponseMessage.SEND_TIMEOUT.tr());
      case DataSource.CACHE_ERROR:
        return ServerFailure(
            statusCode: ResponseCode.CACHE_ERROR,
            message: ResponseMessage.CACHE_ERROR.tr());
      case DataSource.NO_INTERNET_CONNECTION:
        return ServerFailure(
            statusCode: ResponseCode.NO_INTERNET_CONNECTION,
            message: ResponseMessage.NO_INTERNET_CONNECTION.tr());
      case DataSource.DEFAULT:
        return ServerFailure(
            statusCode: ResponseCode.DEFAULT,
            message: ResponseMessage.DEFAULT.tr());
    }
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

class ApiInternalStatus {
  static const int FAILURE = 1;
  static const int SUCCESS = 0;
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
