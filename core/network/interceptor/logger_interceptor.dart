import 'package:app_name/core/helper/storage_modul.dart';
import 'package:app_name/core/network/api_variables.dart';
import 'package:app_name/core/services/navigation_service.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:logger/logger.dart';

final _dio = Dio();

/// This interceptor is used to show request and response logs
class LoggerInterceptor extends Interceptor {
  Logger logger = Logger(
      printer: PrettyPrinter(
          methodCount: 0,
          dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart));

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final options = err.requestOptions;
    final requestPath = '${options.baseUrl}${options.path}';
    logger.e('${options.method} request ==> $requestPath'); //Error log
    logger.d('Error type: ${err.error} \n '
        'Error message: ${err.message}'); //Debug log
    handler.next(err); //Continue with the Error
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final requestPath = '${options.baseUrl}${options.path}';
    logger.i('${options.method} request ==> $requestPath'); //Info log
    handler.next(options); // continue with the Request
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    logger.d('STATUSCODE: ${response.statusCode} \n '
        'STATUSMESSAGE: ${response.statusMessage} \n'
        'HEADERS: ${response.headers} \n'
        'Data: ${response.data}'); // Debug log
    handler.next(response); // continue with the Response
  }
}

/// This interceptor intercepts GET request and add "Authorization" header
/// and then, send it to the [API]
class AuthorizationInterceptor extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    try {
      //
      // adds the access-token with the header

      options.headers['Authorization'] =
          'Bearer ${StorageOperationService.instance.getAuthToken()}';
      // ignore: empty_catches
    } catch (e) {}
    handler.next(options); // continue with the request
  }
}

class TokenRefreshInterceptor extends Interceptor {
  final Dio dio; // مثيل Dio الذي يستخدم للطلبات العادية
  final Dio refreshDio; // مثيل Dio مخصص لطلب التحديث (بدون Interceptor)
  final Ref ref;
  TokenRefreshInterceptor(this.dio, this.ref) : refreshDio = Dio(BaseOptions());

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) async {
    // 1. اكتشاف انتهاء صلاحية الرمز المميز
    if (err.response?.statusCode == 401) {
      // تحقق من أن المسار ليس هو مسار التحديث نفسه لتجنب حلقة لا نهائية
      if (err.requestOptions.path != ApiVariables.refreshToken().path) {
        try {
          // 2. محاولة تحديث الرمز المميز
          final newTokens = await _refreshToken();

          if (newTokens != null) {
            // 3. تحديث رأس الطلب الأصلي بالرمز الجديد
            err.requestOptions.headers['Authorization'] =
                'Bearer ${newTokens['accessToken']}';

            // 4. إعادة إرسال الطلب الأصلي
            final response = await dio.fetch(err.requestOptions);

            // 5. استئناف المعالجة (الطلب نجح الآن)
            return handler.resolve(response);
          }
        } catch (e) {
          // 6. إذا فشل التحديث (مثل انتهاء صلاحية refreshToken)
          // يمكن هنا تنفيذ دالة لتسجيل خروج المستخدم
          // logoutUser();
          return handler.next(err);
        }
      }
    }
    // تمرير الخطأ لأي حالة أخرى غير 401
    return handler.next(err);
  }

  Future<Map<String, String>?> _refreshToken() async {
    final String? currentRefreshToken =
        StorageOperationService.instance.getRefreshToken();

    if (currentRefreshToken == null) {
      throw Exception("Refresh Token not available.");
    }

    try {
      // 7. إرسال طلب التحديث
      final response = await refreshDio.postUri(
        ApiVariables.refreshToken(),
        options: Options(
          headers: {
            // يجب أن يحتوي طلب التحديث على refreshToken في رأس Authorization
            'Authorization': 'Bearer $currentRefreshToken',
          },
        ),
      );

      if (response.statusCode == 200 && response.data?['success'] == true) {
        final newAccessToken =
            response.data['data']['token']['accessToken'] as String;
        final newRefreshToken =
            response.data['data']['token']['refreshToken'] as String;

        // 8. حفظ الرموز الجديدة
        StorageOperationService.instance.saveToken(newAccessToken);
        StorageOperationService.instance.saveRefreshToken(newRefreshToken);

        return {'accessToken': newAccessToken, 'refreshToken': newRefreshToken};
      } else {
        StorageOperationService.instance.logout();
      }
    } catch (e) {
      StorageOperationService.instance.logout();
      NavigationService().go();
      // فشل طلب التحديث
      rethrow;
    }
    return null;
  }
}
