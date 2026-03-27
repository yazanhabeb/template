import 'package:app_name/core/models/core_models/base_models.dart';
import 'package:dartz/dartz.dart';

typedef FromJson<T> = T Function(dynamic body);

typedef QueryParams = Map<String, dynamic>;

typedef BodyMap = Map<String, dynamic>;
//Either<Failure, BaseResponseModel<AuthResponse>>
typedef DataResponse<Model> = Future<Either<Failure, BaseResponseModel<Model>>>;

abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode = -1});

  List<Object?> get props => [message, statusCode];
}

class ServerFailure extends Failure {
  final Map<String, dynamic>? errors;

  const ServerFailure({required super.message, super.statusCode, this.errors});
}

class UnauthenticatedFailure extends Failure {
  final Map<String, dynamic> errors;

  const UnauthenticatedFailure({required super.message, required this.errors});
}

class UserNotAllowedFailure extends Failure {
  const UserNotAllowedFailure({required super.message});
}

class UserBlockedFailure extends Failure {
  const UserBlockedFailure({required super.message});
}

class DatabaseFailure extends Failure {
  const DatabaseFailure({required super.message});
}

class ErrorMessageModel {
  final String statusMessage;
  final bool success;
  const ErrorMessageModel({required this.statusMessage, required this.success});
  factory ErrorMessageModel.fromJson(Map<String, dynamic> json) {
    String error = "";
    if (json["message"] is Map) {
      for (var item in (json["message"] as Map<String, dynamic>).entries) {
        error = "${error.isEmpty ? "" : "$error \n"} ${item.value}";
      }
    } else {
      error = json["message"].toString();
    }
    return ErrorMessageModel(
      statusMessage: error,
      success: json["success"] ?? false,
    );
  }

  @override
  List<Object?> get props => [statusMessage, success];
}
