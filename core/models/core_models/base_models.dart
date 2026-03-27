import 'package:app_name/core/models/core_models/general_response_model.dart';
 
class BaseResponseModel<T> extends GeneralResponseModel  {
  bool? success;
  int? statusCode;
  T? data;
  String? message;
  BaseResponseModel({
    this.success,
    this.data,
    this.statusCode,
    this.message,
  });

  factory BaseResponseModel.fromJson(
      Map<String, dynamic> response, int statusCode,
      {   Function(Map<String, dynamic> json)? fromJson, bool isMap = true}) {
    return BaseResponseModel(
        data: isMap
            ? fromJson != null
                ? fromJson(response)
                : response
            : response['data'],
        message: response['message'],
        success: response['success'],
        statusCode: statusCode);
  }

  factory BaseResponseModel.fromJsonPaginated(
      {required Map<String, dynamic> response,
      required T Function(Map<String, dynamic> json) fromJson}) {
    return BaseResponseModel(
        data: fromJson(response['result']),
        success: response['success'],
        statusCode: response['status']);
  }

  BaseResponseEntity toDomain() {
    return BaseResponseEntity(
        data: data, message: message, statusCode: statusCode, success: success);
  }
}

class BaseResponseEntity<E> {
  bool? success;
  int? statusCode;
  E? data;
  String? message;
  BaseResponseEntity({
    this.success,
    this.data,
    this.statusCode,
    this.message,
  });
}
