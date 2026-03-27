 import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

abstract class AppPlugin {
  /// Providers override
  List<Override> get overrides => [];

  /// Dio interceptors
 List<Interceptor> createInterceptors(Ref ref) => [];
}