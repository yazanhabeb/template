import 'package:app_name/core/helper/src/app_varibles.dart';
import 'package:app_name/core/helper/src/helper_func.dart';
import 'package:app_name/core/network/interceptor/logger_interceptor.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  return ApiClient(Dio(), ref);
});

/*


  final StreamController<String> warningStreamController =
      StreamController<String>.broadcast();
  final StreamController<ServerException> errorsStreamController =
      StreamController<ServerException>.broadcast();
  close() {
    errorsStreamController.close();
    warningStreamController.close();
  }
*/
class ApiClient {
  late Dio dio;
  late Ref ref;
  ApiClient(Dio dioC, this.ref) {
    dio = dioC;
    dio
      ..options.connectTimeout = const Duration(milliseconds: 30000)
      ..options.receiveTimeout = const Duration(milliseconds: 30000)
      ..httpClientAdapter
      ..options.headers = {
        'Accept': 'application/json',
        "Accept-Language": AppVariables.locale,
        if (AppVariables.fcmToken != null) "Fcm-Token": AppVariables.fcmToken,
      };
    dio.interceptors.clear();
    dio.interceptors.addAll([
      TokenRefreshInterceptor(dio, ref),
      AuthorizationInterceptor(),
    ]);
  }
  void resetHeader() {
    dio
      ..options.connectTimeout = const Duration(milliseconds: 30000)
      ..options.receiveTimeout = const Duration(milliseconds: 30000)
      ..httpClientAdapter
      ..options.headers = {
        'Accept': 'application/json',
        "Accept-Language": AppVariables.locale,
        if (AppVariables.fcmToken != null) "Fcm-Token": AppVariables.fcmToken,
      };
    dio.interceptors.clear();
    dio.interceptors.addAll([
      TokenRefreshInterceptor(dio, ref),
      AuthorizationInterceptor(),
    ]);
  }

  Future<Response> get(
    Uri uri, {
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
    data,
  }) async {
    return await dio.getUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> post(Uri uri,
      {data,
      Options? options,
      CancelToken? cancelToken,
      ProgressCallback? onSendProgress,
      ProgressCallback? onReceiveProgress}) async {
    return await dio.postUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> put(Uri uri,
      {data,
      Options? options,
      CancelToken? cancelToken,
      ProgressCallback? onSendProgress,
      ProgressCallback? onReceiveProgress}) async {
    return await dio.putUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    );
  }

  Future<Response> delete(
    Uri uri, {
    data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    return await dio.deleteUri(
      uri,
      data: data,
      options: options,
      cancelToken: cancelToken,
    );
  }
}
