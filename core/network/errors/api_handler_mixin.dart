import 'package:app_name/core/models/core_models/base_models.dart';
import 'package:app_name/core/models/core_models/general_response_model.dart';
import 'package:app_name/core/network/errors/error_handler.dart';
import 'package:app_name/core/network/errors/errors_listener.dart';
import 'package:app_name/core/network/network/datasource_extension.dart';
import 'package:app_name/core/network/typedef.dart';
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

mixin ApiHandlerMixin {
  /// 🔥 Main wrapper for API calls
  DataResponse<Model> wrapHandlingApi<Model extends GeneralResponseModel>({
    Model Function(Map<String, dynamic>)? jsonConvert,
    required Future<Response> Function() tryCall,
  }) async {
    return await checkNetwork<Model>(() async {
      try {
        final response = await tryCall();

        if (_isSuccess(response.statusCode)) {
          return Right(
            BaseResponseModel<Model>.fromJson(
              response.data,
              response.statusCode ?? 0,
              fromJson: jsonConvert,
            ),
          );
        }

        return Left(
          ErrorsListeners.instance.addError(
            ServerFailure(
              message: _extractMessage(response),
              statusCode: response.statusCode,
            ),
          ),
        );
      } catch (e, _) {
        final failure = ErrorHandler.handle(e).failure;

        return Left(
          ErrorsListeners.instance.addError(failure),
        );
      }
    });
  }

  /// 🔥 Network checker (centralized)
  DataResponse<T> checkNetwork<T>(
    DataResponse<T> Function() body,
  ) async {
    try {
      // TODO: اربطه لاحقاً بـ connectivity_plus
      final isConnected = true;

      if (!isConnected) {
        final failure = DataSource.NO_INTERNET_CONNECTION.getFailure();

        return Left(
          ErrorsListeners.instance.addError(failure),
        );
      }

      return await body();
    } catch (e) {
      final failure = ErrorHandler.handle(e).failure;

      return Left(
        ErrorsListeners.instance.addError(failure),
      );
    }
  }

  /// ✅ Success checker
  bool _isSuccess(int? statusCode) {
    return statusCode == 200 || statusCode == 201;
  }

  /// ✅ Safe message extractor
  String _extractMessage(Response? response) {
    if (response?.data is Map) {
      return response?.data["message"] ??
          response?.data["error"] ??
          '';
    }
    return 'Unknown error';
  }
}