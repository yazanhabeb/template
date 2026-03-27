import 'package:app_name/core/network/errors/error_handler.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:easy_localization/easy_localization.dart';

extension DataSourceExtension on DataSource {
  Failure getFailure({String? error}) {
    switch (this) {
      case DataSource.NO_INTERNET_CONNECTION:
        return ServerFailure(
          statusCode: ResponseCode.NO_INTERNET_CONNECTION,
          message: ResponseMessage.NO_INTERNET_CONNECTION.tr(),
        );

      case DataSource.CONNECT_TIMEOUT:
      case DataSource.SEND_TIMEOUT:
      case DataSource.RECIEVE_TIMEOUT:
        return ServerFailure(
          statusCode: ResponseCode.CONNECT_TIMEOUT,
          message: ResponseMessage.CONNECT_TIMEOUT.tr(),
        );

      case DataSource.CANCEL:
        return ServerFailure(
          statusCode: ResponseCode.CANCEL,
          message: ResponseMessage.CANCEL.tr(),
        );
      case DataSource.NOT_FOUND:
        return ServerFailure(
          statusCode: ResponseCode.NOT_FOUND,
          message: ResponseMessage.NOT_FOUND.tr(),
        );

      default:
        return ServerFailure(
          statusCode: ResponseCode.DEFAULT,
          message: error ?? ResponseMessage.DEFAULT.tr(),
        );
    }
  }
}
