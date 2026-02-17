import 'package:app_name/core/network/models/base_models.dart';
import 'package:dartz/dartz.dart';

typedef FromJson<T> = T Function(dynamic body);

typedef QueryParams = Map<String, dynamic>;

typedef BodyMap = Map<String, dynamic>;
//Either<Failure, BaseResponseModel<AuthResponse>>
typedef DataResponse<T> = Future<Either<Failure, BaseResponseModel<T>>>;

abstract class Failure {
  final String message;
  final int? statusCode;

  const Failure({required this.message, this.statusCode = -1});

  @override
  List<Object?> get props => [message, statusCode];
}

class ServerFailure extends Failure {
  const ServerFailure({required super.message, super.statusCode});
}

class UnauthenticatedFailure extends Failure {
  const UnauthenticatedFailure({required super.message});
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
