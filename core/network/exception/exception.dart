import 'package:dio/dio.dart';

class AppException implements Exception {
  final String _message;
  final String _prefix;
  AppException(this._message, this._prefix);

  @override

  /// Converts the exception to a human-readable string.
  ///
  /// The resulting string is in the format of "$_prefix $_message".
  ///
  /// This is primarily used for debugging purposes, and should not be used
  /// directly in production code.
  String toString() {
    return '$_prefix $_message';
  }
}

enum ServerExceptionType {
  requestCancelled,

  badCertificate,

  unauthorisedRequest,

  connectionError,

  badRequest,

  notFound,

  requestTimeout,

  sendTimeout,

  recieveTimeout,

  conflict,

  internalServerError,

  notImplemented,

  serviceUnavailable,

  socketException,

  formatException,

  unableToProcess,

  defaultError,

  unexpectedError,
}

class ServerException implements Exception {
  final String name, message;
  final int? statusCode;
  final ServerExceptionType exceptionType;

  ServerException._({
    required this.message,
    this.exceptionType = ServerExceptionType.unexpectedError,
    int? statusCode,
  })  : statusCode = statusCode ?? 500,
        name = exceptionType.name;

  factory ServerException(dynamic error) {
    late ServerException serverException;
    try {
      if (error is DioException) {
        switch (error.type) {
          case DioExceptionType.cancel:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.requestCancelled,
                statusCode: error.response?.statusCode,
                message: 'Request to the server has been canceled');
            break;

          case DioExceptionType.connectionTimeout:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.requestTimeout,
                statusCode: error.response?.statusCode,
                message: 'Connection timeout');
            break;

          case DioExceptionType.receiveTimeout:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.recieveTimeout,
                statusCode: error.response?.statusCode,
                message: 'Receive timeout');
            break;

          case DioExceptionType.sendTimeout:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.sendTimeout,
                statusCode: error.response?.statusCode,
                message: 'Send timeout');
            break;

          case DioExceptionType.connectionError:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.connectionError,
                message: 'Connection error');
            break;
          case DioExceptionType.badCertificate:
            serverException = ServerException._(
                exceptionType: ServerExceptionType.badCertificate,
                message: 'Bad certificate');
            break;
          case DioExceptionType.unknown:
            if (error.error
                .toString()
                .contains(ServerExceptionType.socketException.name)) {
              serverException = ServerException._(
                  statusCode: error.response?.statusCode,
                  message: 'Verify your internet connection');
            } else {
              serverException = ServerException._(
                  exceptionType: ServerExceptionType.unexpectedError,
                  statusCode: error.response?.statusCode,
                  message: error.message ?? 'Unexpected error');
            }
            break;

          case DioExceptionType.badResponse:
            switch (error.response?.statusCode) {
              case 400:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.badRequest,
                    message:
                        error.response?.data?['message'] ?? 'Bad request.');
                break;
              case 401:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.unauthorisedRequest,
                    statusCode: 401,
                    message: 'Authentication failure');
                break;
              case 403:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.unauthorisedRequest,
                    message: 'User is not authorized to access API');
                break;
              case 404:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.notFound,
                    message: 'Request ressource does not exist');
                break;
              case 405:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.unauthorisedRequest,
                    message: 'Operation not allowed');
                break;
              case 415:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.notImplemented,
                    message: 'Media type unsupported');
                break;
              case 422:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.unableToProcess,
                    message: error.response?.data?['message'] ?? '');
                break;
              case 429:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.conflict,
                    message: 'too much requests');
                break;
              case 500:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.internalServerError,
                    message: 'Internal server error');
                break;
              case 503:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.serviceUnavailable,
                    message: 'Service unavailable');
                break;
              default:
                serverException = ServerException._(
                    exceptionType: ServerExceptionType.unexpectedError,
                    message: 'Unexpected error');
            }
            break;
        }
      } else {
        serverException = ServerException._(
            exceptionType: ServerExceptionType.unexpectedError,
            message: error.toString() ?? 'Unexpected error');
      }
    } on FormatException catch (e) {
      serverException = ServerException._(
          exceptionType: ServerExceptionType.formatException,
          message: e.message);
    } on Exception catch (_) {
      serverException = ServerException._(
          exceptionType: ServerExceptionType.unexpectedError,
          message: 'Unexpected error');
    }
    return serverException;
  }

  @override
  List<Object?> get props => [name, statusCode, exceptionType];
}
